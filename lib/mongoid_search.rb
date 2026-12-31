# frozen_string_literal: true

require 'mongoid_search/mongoid_search'

require 'mongoid_search/railtie' if defined?(Rails)

module Mongoid::Search
  ## Default matching type. Match :any or :all searched keywords
  mattr_accessor :match, instance_accessor: false
  @@match = :any

  ## If true, an empty search will return all objects
  mattr_accessor :allow_empty_search, instance_accessor: false
  @@allow_empty_search = false

  ## If true, will search with relevance information
  mattr_accessor :relevant_search, instance_accessor: false
  @@relevant_search = false

  ## Stem keywords
  mattr_accessor :stem_keywords, instance_accessor: false
  @@stem_keywords = false

  ## Stem procedure
  mattr_accessor :stem_proc, instance_accessor: false
  @@stem_proc = proc { |word| word.stem }

  ## Words to ignore
  mattr_accessor :ignore_list, instance_accessor: false
  @@ignore_list = []

  ## An array of words
  # @@ignore_list = %w{ a an to from as }

  ## Or from a file
  # @@ignore_list = YAML.load(File.open(File.dirname(__FILE__) + '/config/ignorelist.yml'))["ignorelist"]

  ## Search using regex (slower)
  mattr_accessor :regex_search, instance_accessor: false
  @@regex_search = true

  ## Regex to search
  mattr_accessor :regex, instance_accessor: false

  ## Match partial words on both sides (slower)
  @@regex = proc { |query| /#{query}/ }

  ## Match partial words on the beginning or in the end (slightly faster)
  # @@regex = Proc.new { |query| /^#{query}/ }
  # @@regex = Proc.new { |query| /#{query}$/ }

  # Ligatures to be replaced
  # http://en.wikipedia.org/wiki/Typographic_ligature
  mattr_accessor :ligatures, instance_accessor: false
  @@ligatures = { 'œ' => 'oe', 'æ' => 'ae', 'ꜵ' => 'ao' }

  # Minimum word size. Words smaller than it won't be indexed
  mattr_accessor :minimum_word_size, instance_accessor: false
  @@minimum_word_size = 2

  # Maximum number of keywords in a search, including repeated ones, nil means no limit
  mattr_accessor :maximum_keywords, instance_accessor: false
  @@maximum_keywords = nil

  # Strip special symbols
  mattr_accessor :strip_symbols, instance_accessor: false
  @@strip_symbols = /[._:;'"`,?|+={}()!@#%^&*<>~$\-\\\/\[\]]/

  # Strip accents
  mattr_accessor :strip_accents, instance_accessor: false
  @@strip_accents = /[^\s\p{Alnum}]/

  def self.setup
    yield self
  end
end

require 'mongoid_search/util'
require 'mongoid_search/log'
