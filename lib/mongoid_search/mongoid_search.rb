# frozen_string_literal: true

module Mongoid::Search
  extend ActiveSupport::Concern

  included do
    cattr_accessor :search_fields, instance_writer: false
    @@classes ||= []
    @@classes << self
  end

  def self.classes
    @@classes
  end

  module ClassMethods # :nodoc:
    # Set a field or a number of fields as sources for search
    def search_in(*args)
      args, options = args_and_options(args)
      set_search_fields(options[:index], args)

      field options[:index], type: Array

      index({ options[:index] => 1 }, background: true)

      before_save :set_keywords
    end

    def full_text_search(query, options = {})
      options = extract_options(options)
      attr_accessor :relevance if options[:relevant_search].eql? true

      keywords = Util.normalize_keywords(query)
      return empty_search(options) if keywords.empty?

      check_maximum_keywords(keywords)

      if options[:relevant_search]
        search_relevant(keywords, options)
      else
        query(keywords, options)
      end
    end

    # Keeping these aliases for compatibility purposes
    alias csearch full_text_search
    alias search full_text_search

    # Goes through all documents in the class that includes Mongoid::Search
    # and indexes the keywords.
    def index_keywords!
      all.each { |d| d.index_keywords! ? Log.green('.') : Log.red('F') }
    end

    private

    def set_search_fields(index, fields)
      self.search_fields ||= {}

      (self.search_fields[index] ||= []).concat fields
    end

    def check_maximum_keywords(keywords)
      maximum = Mongoid::Search.maximum_keywords
      return if maximum.nil? || keywords.size <= maximum

      raise ArgumentError, "Too many keywords (#{keywords.size}), the maximum is #{maximum}."
    end

    def query(keywords, options)
      keywords_hash = keywords.map do |kw|
        if Mongoid::Search.regex_search
          escaped_kw = Regexp.escape(kw)
          kw = Mongoid::Search.regex.call(escaped_kw)
        end

        { options[:index] => kw }
      end

      criteria.send("#{options[:match]}_of", *keywords_hash)
    end

    def args_and_options(args)
      options = args.last.is_a?(Hash) &&
        %i[match
           allow_empty_search
           index
           relevant_search].include?(args.last.keys.first) ? args.pop : {}

      [args, extract_options(options)]
    end

    def extract_options(options)
      match = options[:match] || Mongoid::Search.match
      unless %w[any all].include?(match.to_s)
        raise ArgumentError, "Invalid match #{match.inspect}, expected :any or :all."
      end

      {
        match: match,
        allow_empty_search: options[:allow_empty_search] || Mongoid::Search.allow_empty_search,
        relevant_search: options[:relevant_search] || Mongoid::Search.relevant_search,
        index: options[:index] || :_keywords
      }
    end

    def empty_search(options)
      return criteria.all if options[:allow_empty_search]

      options[:relevant_search] ? [] : criteria.none
    end

    def search_relevant(keywords, options)
      results_with_relevance(keywords, options).sort_by { |o| -o['relevance'] }.map do |r|
        Mongoid::Factory.from_db(self, r['document']).tap { |o| o.relevance = r['relevance'].to_f }
      end
    end

    def results_with_relevance(keywords, options)
      view = query(keywords, options).context.view
      pipeline = [{ '$match' => view.filter }]
      pipeline << { '$sort' => view.sort } if view.sort
      pipeline << { '$skip' => view.skip } if view.skip
      pipeline << { '$limit' => view.limit } if view.limit
      pipeline << { '$project' => { document: '$$ROOT', relevance: relevance_expression(keywords, options[:index]) } }
      pipeline << { '$match' => { relevance: { '$gt' => 0 } } }

      # The driver does not pass the options of the view, such as its session, to the aggregation by default
      view.aggregate(pipeline, view.options.dup)
    end

    # Counts the indexed keywords equal to each searched keyword
    def relevance_expression(keywords, index)
      field = "$#{index}"
      indexed = { '$cond' => [{ '$isArray' => field }, field, []] }

      { '$sum' => keywords.map do |keyword|
        { '$size' => { '$filter' => { input: indexed, cond: { '$eq' => ['$$this', { '$literal' => keyword }] } } } }
      end }
    end
  end

  def index_keywords!
    search_fields.map do |index, fields|
      update_attribute(index, get_keywords(fields))
    end
  end

  def set_keywords
    search_fields.each do |index, fields|
      send("#{index}=", get_keywords(fields))
    end
  end

  def get_keywords(fields)
    Mongoid::Search::Util.keywords(self, fields)
                         .flatten.reject { |k| k.nil? || k.empty? }.uniq.sort
  end
end
