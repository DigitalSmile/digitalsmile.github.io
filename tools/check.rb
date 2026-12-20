# frozen_string_literal: true

require "rexml/document"
require "uri"

Dir.chdir(ARGV.fetch(0, "_site"))
pages = {
  "" => ['class="welcome"', "Goldberry"],
  "projects/" => ["Goldberry", "Tavern Card Game", "goldberry-charts.webp", "pi4j.png"],
  "speaking/" => ["4elclflGac8", "PDDUxU4SO3o"],
  "about/" => ["linkedin.com/in/nick-gritsenko", "Business Automation and Intelligence"]
}
%w[blog farm posts/farm-intro archives categories categories/rp4-farm
   tags/hardware tags/raspberrypi tags/datacenters].each do |path|
  pages["#{path}/"] = []
end

{ "" => "ru", "en/" => "en" }.each do |prefix, lang|
  pages.each do |path, expected|
    file = "#{prefix}#{path}index.html"
    html = File.read(file)
    abort "Wrong language in #{file}" unless html.match?(/<html\b[^>]*\blang=["']#{lang}["']/i)
    abort "Missing or repeated heading in #{file}" unless html.scan(/<h1\b/).one?
    expected.each do |text|
      abort "#{file} is missing #{text}" unless html.include?(text)
    end
  end

  feed = "#{prefix}feed.xml"
  xml = REXML::Document.new(File.read(feed))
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
puts "Bilingual pages, feeds and internal links passed."
