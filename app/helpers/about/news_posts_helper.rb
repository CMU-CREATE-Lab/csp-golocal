module About::NewsPostsHelper

  # Elements left out of the News index preview: headings, pictures, code and tables.
  NEWS_EXCERPT_SKIP = "h1, h2, h3, h4, h5, h6, img, figure, picture, pre, table, hr, script, style"
  # Block elements whose text should be separated by a space in the preview.
  NEWS_EXCERPT_BLOCKS = "p, li, blockquote, div, br, dt, dd"

  # Plain-text preview of a post's markdown, for the News index cards. Renders the markdown
  # like the show page does, drops the elements above and keeps the readable text. The
  # result is plain text (entities decoded), so ERB escapes it once when it is output.
  def news_post_excerpt(news_post, length: 220)
    html = Redcarpet::Markdown.new(
      Redcarpet::Render::HTML.new(hard_wrap: true),
      autolink: true, tables: true, fenced_code_blocks: true, strikethrough: true,
      lax_spacing: true, space_after_headers: true, superscript: true
    ).render(news_post.content.to_s)

    doc = Nokogiri::HTML::DocumentFragment.parse(html)
    doc.css(NEWS_EXCERPT_SKIP).each(&:remove)
    doc.css(NEWS_EXCERPT_BLOCKS).each { |node| node.add_next_sibling(" ") }
    truncate(doc.text.squish, length: length, separator: " ")
  end

  def news_post_date(news_post)
    news_post.created_at.strftime("%B %-d, %Y")
  end

end
