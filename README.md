# Jekyll Footnotes Title plugin

[![Ruby](https://github.com/bangseongbeom/jekyll-footnotes-title/actions/workflows/main.yml/badge.svg)](https://github.com/bangseongbeom/jekyll-footnotes-title/actions/workflows/main.yml)
[![Ruby Code Style](https://img.shields.io/badge/code_style-standard-brightgreen.svg)](https://github.com/standardrb/standard)
[![Gem Version](https://badge.fury.io/rb/jekyll-footnotes-title.svg)](https://badge.fury.io/rb/jekyll-footnotes-title)

A Jekyll plugin that adds a heading to the footnotes section.

Inserts an `<h2>` heading into the footnotes section of pages and documents.

## Installation

Add the gem to your site's `Gemfile`:

```ruby
group :jekyll_plugins do
  gem "jekyll-footnotes-title"
end
```

Then add it to the plugins in your site's `_config.yml`:

```yaml
plugins:
  - jekyll-footnotes-title
```

## Usage

When a page, post or collection document contains footnotes:

```md
Some text.[^1]

[^1]: A footnote.
```

The plugin inserts a heading at the top of the footnotes section after Markdown conversion:

```html
<div class="footnotes" role="doc-endnotes">
  <h2 id="footnotes">Footnotes</h2>
  <ol>
    ...
  </ol>
</div>
```

By default, the heading text is `Footnotes`. To customize it, set `footnotes_title` in your site's `_config.yml`:

```yaml
footnotes_title: Notes
```

## Development

After checking out the repo, run `bin/setup` to install dependencies. Then, run `rake test` to run the tests. You can also run `bin/console` for an interactive prompt that will allow you to experiment.

To install this gem onto your local machine, run `bundle exec rake install`. To release a new version, update the version number in `version.rb`, and then run `bundle exec rake release`, which will create a git tag for the version, push git commits and the created tag, and push the `.gem` file to [rubygems.org](https://rubygems.org).

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/bangseongbeom/jekyll-footnotes-title. This project is intended to be a safe, welcoming space for collaboration, and contributors are expected to adhere to the [code of conduct](https://github.com/bangseongbeom/jekyll-footnotes-title/blob/main/CODE_OF_CONDUCT.md).

## License

The gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).

## Code of Conduct

Everyone interacting in the Jekyll Footnotes Title plugin's codebases, issue trackers, chat rooms and mailing lists is expected to follow the [code of conduct](https://github.com/bangseongbeom/jekyll-footnotes-title/blob/main/CODE_OF_CONDUCT.md).
