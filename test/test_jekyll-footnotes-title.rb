# frozen_string_literal: true

require "test_helper"

class TestJekyllFootnotesTitle < Minitest::Test
  PAGE_WITH_FOOTNOTE = <<~MARKDOWN
    ---
    title: About
    ---

    Some text.[^1]

    [^1]: A footnote.
  MARKDOWN

  PAGE_WITHOUT_FOOTNOTE = <<~MARKDOWN
    ---
    title: About
    ---

    Some text.
  MARKDOWN

  def setup
    @source = Dir.mktmpdir("jekyll-footnotes-title-source")
    @destination = Dir.mktmpdir("jekyll-footnotes-title-destination")
  end

  def teardown
    FileUtils.remove_entry(@source)
    FileUtils.remove_entry(@destination)
  end

  def test_adds_default_title_to_page_footnotes
    write_source("about.md", PAGE_WITH_FOOTNOTE)

    build.process

    assert_includes read_output("about.html"), <<~HTML
      <div class="footnotes" role="doc-endnotes">
        <h2 id="footnotes">Footnotes</h2>
        <ol>
    HTML
  end

  def test_adds_title_to_post_footnotes
    write_source("_posts/1970-01-01-post.md", PAGE_WITH_FOOTNOTE)

    build.process

    assert_includes read_output("1970/01/01/post.html"), <<~HTML
      <div class="footnotes" role="doc-endnotes">
        <h2 id="footnotes">Footnotes</h2>
        <ol>
    HTML
  end

  def test_adds_title_to_collection_document_footnotes
    write_source("_recipes/pasta.md", PAGE_WITH_FOOTNOTE)

    build("collections" => {"recipes" => {"output" => true}}).process

    assert_includes read_output("recipes/pasta.html"), <<~HTML
      <div class="footnotes" role="doc-endnotes">
        <h2 id="footnotes">Footnotes</h2>
        <ol>
    HTML
  end

  def test_uses_configured_footnotes_title
    write_source("about.md", PAGE_WITH_FOOTNOTE)

    build("footnotes_title" => "Notes").process

    assert_includes read_output("about.html"), <<~HTML
      <div class="footnotes" role="doc-endnotes">
        <h2 id="footnotes">Notes</h2>
        <ol>
    HTML
  end

  def test_leaves_pages_without_footnotes_unchanged
    write_source("about.md", PAGE_WITHOUT_FOOTNOTE)

    build.process

    refute_includes read_output("about.html"), '<h2 id="footnotes">'
  end

  def test_works_with_layouts
    write_source("_layouts/default.html", "<main>{{ content }}</main>")
    write_source("about.md", "---\nlayout: default\n---\n\nSome text.[^1]\n\n[^1]: A footnote.\n")

    build.process

    output = read_output("about.html")
    assert_includes output, "<main>"
    assert_includes output, <<~HTML
      <div class="footnotes" role="doc-endnotes">
        <h2 id="footnotes">Footnotes</h2>
        <ol>
    HTML
  end

  private

  def build(config = {})
    Jekyll::Site.new(
      Jekyll.configuration(
        {"source" => @source, "destination" => @destination, "quiet" => true}.merge(config)
      )
    )
  end

  def write_source(path, content)
    path = File.join(@source, path)
    FileUtils.mkdir_p(File.dirname(path))
    File.write(path, content)
  end

  def read_output(path)
    File.read(File.join(@destination, path))
  end
end
