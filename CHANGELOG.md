## 0.8.0 (Next)

* [#175](https://github.com/mongoid/mongoid_search/pull/175): Load relevance search results from the database unchanged, and use an aggregation instead of map-reduce - [@dblock](https://github.com/dblock).
* [#176](https://github.com/mongoid/mongoid_search/pull/176): Add `maximum_keywords` to limit the number of keywords in a search - [@dblock](https://github.com/dblock).
* Your contribution here.

## 0.7.0 (2026/12/31)

* [#163](https://github.com/mongoid/mongoid_search/pull/163): Update danger-pr-comment to 0.4.0 - [@dblock](https://github.com/dblock).
* [#162](https://github.com/mongoid/mongoid_search/pull/162): Pin GitHub Actions to commit SHAs, and have Dependabot update ruby-gem-release and its release workflow in one pull request - [@dblock](https://github.com/dblock).
* [#162](https://github.com/mongoid/mongoid_search/pull/162): Upgrade ruby-gem-release to 0.12.0 - [@dblock](https://github.com/dblock).
* [#168](https://github.com/mongoid/mongoid_search/pull/168): Run tests in CI with a read-only token - [@dblock](https://github.com/dblock).
* [#169](https://github.com/mongoid/mongoid_search/pull/169): Return no results for searches without keywords, such as `!`, unless `allow_empty_search` is set (see [UPGRADING](UPGRADING.md)) - [@dblock](https://github.com/dblock).
* [#170](https://github.com/mongoid/mongoid_search/pull/170): Raise `ArgumentError` when `match` is not `:any` or `:all` - [@dblock](https://github.com/dblock).
* [#171](https://github.com/mongoid/mongoid_search/pull/171): Support index names that are not JavaScript identifiers in relevance search - [@dblock](https://github.com/dblock).
* [GHSA-x6g8-8vcf-58wf](https://github.com/mongoid/mongoid_search/security/advisories/GHSA-x6g8-8vcf-58wf): Prevent mass assignment from changing `search_fields` and search settings (see [UPGRADING](UPGRADING.md)) - [@dblock](https://github.com/dblock).

## 0.6.0 (2026/11/24)

* [#156](https://github.com/mongoid/mongoid_search/pull/156): Cover relevance search, configuration, output and Rails indexing tasks; fix scalar relevance scores and highest-relevance-first ordering (see [UPGRADING](UPGRADING.md)) - [@dblock](https://github.com/dblock).
* [#161](https://github.com/mongoid/mongoid_search/pull/161): Upgrade danger-pr-comment to 0.3.0 from the `danger` organization and skip empty Danger report comments - [@dblock](https://github.com/dblock).
* [#155](https://github.com/mongoid/mongoid_search/pull/155): Replace Code Climate with SimpleCov and Coveralls reporting in CI and update status badges - [@dblock](https://github.com/dblock).
* [#154](https://github.com/mongoid/mongoid_search/pull/154): Test through Ruby 4.0, Mongoid 9, and MongoDB 8.0 with representative legacy coverage and explicitly bundle OpenStruct - [@dblock](https://github.com/dblock).
* [#157](https://github.com/mongoid/mongoid_search/pull/157): Lint Markdown, YAML, and spelling with rubocop-md, rubocop-prose, rubocop-spellcheck, and rubocop-yaml in a separate Lint workflow, and clean up documentation - [@dblock](https://github.com/dblock).
* [#158](https://github.com/mongoid/mongoid_search/pull/158): Run CI pushes only on the default branch, cancel superseded pull request runs, skip duplicate lint in the test matrix, and bound job times - [@dblock](https://github.com/dblock).
* [#159](https://github.com/mongoid/mongoid_search/pull/159): Release with ruby-gem-release from a manually dispatched GitHub Actions workflow using RubyGems Trusted Publishing, with dry runs - [@dblock](https://github.com/dblock).

## 0.5.0

* [#153](https://github.com/mongoid/mongoid_search/pull/153): Update to newer version of ruby and fix cops - [@yads](https://github.com/yads).
* [#152](https://github.com/mongoid/mongoid_search/pull/152): Migrate Danger to use danger-pr-comment workflow - [@dblock](https://github.com/dblock).
* [#151](https://github.com/mongoid/mongoid_search/pull/151): Remove deprecated `mb_chars` call (Rails 8.1) - [@stanley90](https://github.com/stanley90).
* [#146](https://github.com/mongoid/mongoid_search/pull/146): Update dependencies and switch to Github Actions - [@yads](https://github.com/yads).

## 0.4.0

* [#138](https://github.com/mongoid/mongoid_search/pull/138): Update `Mongoid::Search::Util.normalize_keywords` - [@yads](https://github.com/yads).
* [#132](https://github.com/mongoid/mongoid_search/pull/132): Add RELEASING and CONTRIBUTING - [@rtrv](https://github.com/rtrv).

## 0.3.6

* [#127](https://github.com/mongoid/mongoid_search/pull/127): Multiple searches - [@pacop](https://github.com/pacop).

## 0.3.5 (2018/06/02)

* [#129](https://github.com/mongoid/mongoid_search/pull/129): Add CHANGELOG and Danger - [@rtrv](https://github.com/rtrv).
* [#128](https://github.com/mongoid/mongoid_search/pull/128): Escape regexp special characters - [@chiibis](https://github.com/chiibis).
