# frozen_string_literal: true

# Keep old /en/ bookmarks working after English moved to the site root.
class EnglishRedirects < Jekyll::Generator
  def generate(site)
    (site.pages + site.docs_to_write).each do |page|
      next unless page.url.end_with?("/") && page.data["lang"] == "en"

      redirect = Jekyll::PageWithoutAFile.new(site, site.source, "en#{page.url}", "index.html")
      redirect.data.merge!("layout" => "redirect", "target" => page.url, "sitemap" => false)
      site.pages << redirect
    end
  end
end
