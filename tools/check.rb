# frozen_string_literal: true

require "json"
require "rexml/document"
require "uri"

Dir.chdir(ARGV.fetch(0, "_site"))
pages = {
  "" => ['class="welcome"', "Goldberry"],
  "projects/" => ["Goldberry", "Tavern Card Game", "goldberry-charts.webp", "pi4j.png"],
  "speaking/" => ["oOI5VOZO86w", "4elclflGac8", "PDDUxU4SO3o"],
  "about/" => ["linkedin.com/in/nick-gritsenko", "Business Automation and Intelligence"]
}
%w[blog farm posts/farm-intro archives categories categories/rp4-farm
   tags/hardware tags/raspberrypi tags/datacenters].each do |path|
  pages["#{path}/"] = []
end

schemas = { "" => "WebSite", "about/" => "ProfilePage", "posts/farm-intro/" => "BlogPosting" }
%w[java-ui-goldberry pi4j-interview infra-conf-2025 java-ffm iac].each do |id|
  path = "speaking/#{id}/"
  pages[path] = ["<iframe", "<h2", "youtube-nocookie.com/embed/"]
  schemas[path] = "VideoObject"
end

metadata = {}
{ "" => "en", "ru/" => "ru" }.each do |prefix, lang|
  pages.each do |path, expected|
    file = "#{prefix}#{path}index.html"
    html = File.read(file)
    abort "Wrong language in #{file}" unless html.match?(/<html\b[^>]*\blang=["']#{lang}["']/i)
    other = lang == "en" ? "/ru/#{path}" : "/#{path}"
    abort "Missing translation in #{file}" unless html.include?(%Q(class="language-hint wrap")) && html.include?(%Q(href="#{other}"))
    if lang == "en"
      legacy = File.read("en/#{path}index.html")
      abort "Broken /en/#{path} redirect" unless legacy.include?(%Q(content="0; url=/#{path}"))
    end
    abort "Missing or repeated heading in #{file}" unless html.scan(/<h1\b/).one?
    title = html[%r{<title>(.+?)</title>}, 1]
    description = html[/<meta name="description" content="([^"]+)"/, 1]
    [title, description].each do |value|
      abort "Missing title or description in #{file}" unless value
      abort "Duplicate metadata in #{file} and #{metadata[value]}" if metadata[value]
      metadata[value] = file
    end
    if schemas[path]
      data = JSON.parse(html[%r{<script type="application/ld\+json">(.+?)</script>}m, 1] || "{}")
      abort "Invalid structured data in #{file}" unless data["@type"] == schemas[path]
      if data["@type"] == "VideoObject"
        %w[name description thumbnailUrl uploadDate embedUrl].each do |key|
          abort "Missing #{key} in #{file}" if data[key].to_s.empty?
        end
      end
    end
    expected.each do |text|
      abort "#{file} is missing #{text}" unless html.include?(text)
    end
  end

  feed = "#{prefix}feed.xml"
  xml = REXML::Document.new(File.read(feed))
  abort "Wrong language in #{feed}" unless xml.root.attributes["xml:lang"] == lang
  links = xml.root.get_elements("entry/link")
  abort "No posts in #{feed}" if links.empty?
  links.each do |link|
    path = URI.parse(link.attributes["href"]).path
    abort "Unexpected post in #{feed} at #{path}" unless path.start_with?("/#{prefix}posts/")
  end
end

Dir.glob("**/*.html").each do |file|
  File.read(file).scan(%r{\s(?:href|src)\s*=\s*["']/(?!/)([^"?#']*)}i) do |path,|
    path += "index.html" if path.empty? || path.end_with?("/")
    abort "Broken link in #{file} to /#{path}" unless File.file?(path)
  end
end
puts "Bilingual pages, metadata, structured data, feeds and internal links passed."
