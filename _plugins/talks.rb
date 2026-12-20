# frozen_string_literal: true

Jekyll::Hooks.register :site, :post_read do |site|
  site.data.fetch("talks").each do |talk|
    { "en" => "speaking", "ru" => "ru/speaking" }.each do |lang, path|
      copy = talk.fetch(lang)
      page = Jekyll::PageWithoutAFile.new(site, site.source, "#{path}/#{talk.fetch('id')}", "index.html")
      page.data.merge!("lang" => lang, "layout" => "talk", "talk" => talk,
                       "title" => copy.fetch("title"), "description" => copy.fetch("description"),
                       "image" => talk.fetch("image"))
      site.pages << page
    end
  end
end
