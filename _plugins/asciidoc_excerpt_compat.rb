# Compatibility shim for jekyll-asciidoc 3.0.x with jemoji >= 0.13.0,
# which calls `doc.write?` and `doc.permalink` on objects passed to
# `:documents, :post_render` hooks, including Jekyll::AsciiDoc::Excerpt.
require "jekyll-asciidoc"
require "jekyll-asciidoc/excerpt"

module Jekyll
  module AsciiDoc
    class Excerpt
      def write?
        false
      end unless method_defined?(:write?)

      def permalink
        nil
      end unless method_defined?(:permalink)
    end
  end
end
