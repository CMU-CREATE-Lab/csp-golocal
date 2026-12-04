module About::NewsPostsHelper

  # Plain-text preview of a post's markdown, for the News index cards.
  def news_post_excerpt(news_post, length: 220)
    html = Redcarpet::Markdown.new(Redcarpet::Render::HTML.new(skip_images: true)).render(news_post.content.to_s)
    truncate(strip_tags(html).squish, length: length, separator: " ")
  end

  def news_post_date(news_post)
    news_post.created_at.strftime("%B %-d, %Y")
  end

end
