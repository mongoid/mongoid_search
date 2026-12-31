# Upgrading

## Upgrading To 0.7.0

### Searches Without Keywords Return No Results

A search with no usable keywords, such as `!`, a single letter, or only ignored words, is now treated like a blank search. It returns no results by default. Previously, it returned every document, except in relevance search.

Blank searches and searches without keywords now return an empty criteria instead of an empty array, so they can be chained like any other search. Relevance search still returns an array.

To return every document for these searches, set `allow_empty_search`:

```ruby
Product.full_text_search('!', allow_empty_search: true)
```

### Match Must Be Any or All

`match` now raises `ArgumentError` unless it is `:any` or `:all`. With Mongoid 8 and 9, the undocumented value `:none` returned the documents that did not match. Use a Mongoid query for that instead.

### Search Settings Are No Longer Available on Documents

This release fixes a security issue, [GHSA-x6g8-8vcf-58wf](https://github.com/mongoid/mongoid_search/security/advisories/GHSA-x6g8-8vcf-58wf). Mass assignment with unfiltered input could change `search_fields` and the `Mongoid::Search` settings for the whole process.

Documents no longer have a `search_fields=` method, or methods to read or change settings such as `match` and `minimum_word_size`. Passing these names to `new`, `assign_attributes`, or `update` now raises an error, usually `Mongoid::Errors::UnknownAttribute`, unless the model includes `Mongoid::Attributes::Dynamic`, which stores them as ordinary attributes.

Use the module to read or change settings:

```ruby
Mongoid::Search.minimum_word_size
Mongoid::Search.minimum_word_size = 3
```

Reading `search_fields` on a document, and reading or changing it on a model class, still work.

## Upgrading To 0.6.0

### Relevance Search Returns Highest-Relevance Results First

Searches with `relevant_search: true`, or with `Mongoid::Search.relevant_search = true`, now return results sorted by **decreasing numeric relevance**. Previously, results were sorted in ascending order, putting lower scores first; the map-reduce reducer could also return arrays instead of numeric scores. Relevance scores are now numeric counts of matching indexed keywords.

For example, a search matching documents with relevance scores of `1` and `2` now returns the document with score `2` first:

```ruby
Product.full_text_search('amazing apple', relevant_search: true).map(&:relevance)
# => [2.0, 1.0]
```

Remove any application-side `.reverse` or other sorting workaround used to put the most relevant results first. If your application intentionally needs the least relevant results first, sort the returned array explicitly:

```ruby
Product.full_text_search('amazing apple', relevant_search: true).sort_by(&:relevance)
```

Relevance search still returns an `Array`, not a Mongoid criteria. Searches with relevance disabled (the default) are unaffected. No keyword reindexing is needed.
