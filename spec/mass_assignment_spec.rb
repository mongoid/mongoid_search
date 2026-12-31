# frozen_string_literal: true

require File.expand_path("#{File.dirname(__FILE__)}/spec_helper")

describe 'Mass assignment' do
  settings = %i[
    match allow_empty_search relevant_search stem_keywords stem_proc ignore_list
    regex_search regex ligatures minimum_word_size maximum_keywords
    strip_symbols strip_accents
  ]

  def define_model(name, *modules)
    model = stub_const(name, Class.new)
    [Mongoid::Document, *modules, Mongoid::Search].each { |mod| model.include mod }
    model.field :title
    model.search_in :title
    model
  end

  before do
    @classes = Mongoid::Search.classes.dup
    @settings = settings.to_h { |name| [name, Mongoid::Search.public_send(name)] }
  end

  after do
    model.delete_all
    Mongoid::Search.classes.replace(@classes)
    @settings.each { |name, value| Mongoid::Search.public_send("#{name}=", value) }
  end

  context 'without dynamic attributes' do
    let!(:model) { define_model('Article') }

    # Mongoid 6 fails to build its own error message on Ruby 3
    let(:rejection) { Mongoid::VERSION.to_i < 7 ? ArgumentError : Mongoid::Errors::UnknownAttribute }

    settings.each do |name|
      it "rejects the #{name} setting" do
        expect { model.new(name => 'changed') }.to raise_error(rejection)
        expect(Mongoid::Search.public_send(name)).to eq @settings[name]
      end

      it "does not expose the #{name} setting on documents" do
        expect(model.new).not_to respond_to(name)
      end
    end

    it 'rejects search_fields on a new document' do
      expect { model.new('search_fields' => { '_keywords' => ['id'] }) }.to raise_error(rejection)
      expect(model.search_fields).to eq(_keywords: [:title])
    end

    it 'rejects search_fields on an existing document' do
      article = model.create!(title: 'hello')
      expect { article.update('search_fields' => { '_keywords' => ['id'] }) }.to raise_error(rejection)
      expect(model.search_fields).to eq(_keywords: [:title])
    end

    it 'keeps search_fields readable on documents' do
      expect(model.new.search_fields).to eq(_keywords: [:title])
    end
  end

  context 'with dynamic attributes' do
    let!(:model) { define_model('Article', Mongoid::Attributes::Dynamic) }

    settings.each do |name|
      it "does not change the #{name} setting" do
        model.new(name => 'changed')
        expect(Mongoid::Search.public_send(name)).to eq @settings[name]
      end
    end

    it 'does not change search_fields' do
      article = model.create!(title: 'hello', 'search_fields' => { '_keywords' => ['id'] })
      expect(article._keywords).to eq ['hello']
      expect(model.search_fields).to eq(_keywords: [:title])
    end

    it 'does not call methods named in search_fields' do
      model.create!(title: 'hello')
      model.create!(title: 'world', 'search_fields' => { '_keywords' => { 'class' => { 'delete_all' => ['to_s'] } } })
      expect(model.count).to eq 2
    end
  end
end
