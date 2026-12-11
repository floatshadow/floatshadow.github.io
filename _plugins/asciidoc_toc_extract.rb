# Liquid filters to split Asciidoctor's `<div id="toc" class="toc">...</div>`
# from converted post HTML at build time, allowing layouts to place the TOC
# in a dedicated sticky sidebar without altering any other HTML or MathJax.

module AsciiDocTocFilters
  def extract_asciidoc_toc(html)
    toc, _body = split_asciidoc_toc(html)
    toc
  end

  def strip_asciidoc_toc(html)
    _toc, body = split_asciidoc_toc(html)
    body
  end

  private

  def split_asciidoc_toc(html)
    return ["", html.to_s] unless html.is_a?(String)
    start_idx = html.index('<div id="toc"')
    return ["", html] unless start_idx

    pos = start_idx
    depth = 0
    end_idx = nil

    while pos < html.length
      next_open = html.index("<div", pos)
      next_close = html.index("</div>", pos)
      break unless next_close

      if next_open && next_open < next_close
        depth += 1
        pos = next_open + 4
      else
        depth -= 1
        pos = next_close + 6
        if depth == 0
          end_idx = pos
          break
        end
      end
    end

    return ["", html] unless end_idx

    [html[start_idx...end_idx], html[0...start_idx] + html[end_idx..]]
  end
end

Liquid::Template.register_filter(AsciiDocTocFilters)
