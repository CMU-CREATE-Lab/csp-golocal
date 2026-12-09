module LandingHelper

  LANDING_INSTAGRAM_HANDLE = "@golocalpgh"

  # Links in the main navigation bar (same pages as layouts/_header_front).
  def landing_nav_links
    [
      { label: "About Us", path: about_us_path },
      { label: "Join GoLocal", path: about_join_golocal_path },
      { label: "Catering Tips", path: about_catering_tips_path },
      { label: "Our Partners", path: about_our_partners_path },
      { label: "News", path: about_news_index_path },
      { label: "Testimonials", path: about_testimonials_path },
    ]
  end

  # Organizations shown on the About Us and Our Partners pages (demo: mission.tsx, partners.tsx).
  def landing_made_by_orgs
    [
      { name: "Center for Shared Prosperity", logo: "landing/partners/csp-logo.webp", url: "https://www.centerforsharedprosperity.org/", role: "Created by" },
      { name: "CREATE Lab", logo: "landing/partners/create_lab_logo.avif", url: "https://www.cmucreatelab.org/", role: "Hosted by" },
    ]
  end

  def landing_community_partners
    [
      { name: "Pittsburgh Hispanic Development Corporation", logo: "landing/partners/PHDC-logo.png", url: "https://phdcincubator.org/en/home/",
        description: "Empowering Pittsburgh's Hispanic community through business incubation, workforce development, and economic opportunity." },
      { name: "BEAM Collaborative", logo: "landing/partners/BEAM_logo.svg", url: "https://beamcollaborative.org",
        description: "A design-forward nonprofit building community through creative placemaking, economic inclusion, and equitable development." },
    ]
  end

  # Links saved without a scheme ("foo.com") are treated by browsers as paths on this site
  # (127.0.0.1:3000/foo.com), so add https:// unless the URL already has a scheme or is
  # site-relative. Also accepts protocol-relative ("//foo.com") URLs.
  def landing_external_url(url)
    url = url.to_s.strip
    return nil if url.empty?
    return url if url.match?(%r{\A([a-z][a-z0-9+.\-]*://|mailto:|tel:)}i) || url.start_with?("/")
    "https://#{url}"
  end

  def landing_instagram_url
    "https://www.instagram.com/golocalpgh/"
  end

  def landing_icon(name, css_class: "landing-icon", alt: "")
    image_tag("landing/icons/#{name}.png", class: css_class, alt: alt)
  end

  # Photo for a business card: featured image, then logo, then nothing.
  def landing_business_image_url(business)
    if business.featured_image.attached?
      url_for(business.featured_image)
    elsif business.logo.attached?
      url_for(business.logo)
    end
  end

  # Directory filter groups: [title, filter keywords, category]. The category picks the color
  # of a selected filter chip and of the matching pills on business cards and pages
  # (.landing-filter-chip-<category>, .landing-pill-<category> in landing.scss).
  def landing_filter_groups
    [
      ["Services", %w[offers_delivery offers_catering tax_exempt], "services"],
      ["Dietary Options", Business.keywords_dietary_restrictions, "dietary"],
      ["Catering Options", Business.keywords_catering_options, "catering"],
      ["Event Size", Business.keywords_event_sizes, "event-size"],
    ]
  end

  # Pill class for a filter category ("services", "dietary", "catering", "event-size").
  def landing_pill_class(category)
    "landing-pill-#{category}"
  end

  # [label, icon, pill css class] for each dietary option a business offers.
  def landing_dietary_badges(business)
    [
      [business.vegan_options, "Vegan", "vegan"],
      [business.vegetarian_options, "Vegetarian", "vegetarian"],
      [business.gluten_free_options, "Gluten-Free", "gluten-free"],
      [business.halal_options, "Halal", "halal"],
      [business.kosher_options, "Kosher/Kosher-Style", "kosher"],
    ].select(&:first).map { |_, label, icon| [label, icon, landing_pill_class("dietary")] }
  end

  # Inline SVG for the few icons the demo takes from lucide-react.
  def landing_svg_icon(name, size: 20)
    paths = {
      instagram: '<rect width="20" height="20" x="2" y="2" rx="5" ry="5"/><path d="M16 11.37A4 4 0 1 1 12.63 8 4 4 0 0 1 16 11.37z"/><line x1="17.5" x2="17.51" y1="6.5" y2="6.5"/>',
      menu: '<line x1="4" x2="20" y1="12" y2="12"/><line x1="4" x2="20" y1="6" y2="6"/><line x1="4" x2="20" y1="18" y2="18"/>',
      heart: '<path d="M19 14c1.49-1.46 3-3.21 3-5.5A5.5 5.5 0 0 0 16.5 3c-1.76 0-3 .5-4.5 2-1.5-1.5-2.74-2-4.5-2A5.5 5.5 0 0 0 2 8.5c0 2.3 1.5 4.05 3 5.5l7 7Z"/>',
      chevron_left: '<path d="m15 18-6-6 6-6"/>',
      chevron_right: '<path d="m9 18 6-6-6-6"/>',
      x: '<path d="M18 6 6 18"/><path d="m6 6 12 12"/>',
      search: '<circle cx="11" cy="11" r="8"/><path d="m21 21-4.3-4.3"/>',
      external_link: '<path d="M15 3h6v6"/><path d="M10 14 21 3"/><path d="M18 13v6a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h6"/>',
    }
    fill = name == :heart ? "currentColor" : "none"
    %(<svg xmlns="http://www.w3.org/2000/svg" width="#{size}" height="#{size}" viewBox="0 0 24 24" fill="#{fill}" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">#{paths.fetch(name)}</svg>).html_safe
  end

end
