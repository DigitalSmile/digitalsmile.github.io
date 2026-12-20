# frozen_string_literal: true

# Only link to a translation when the other language has published content.
Jekyll::Hooks.register :site, :post_read do |site|
  posts = site.posts.docs
  # Jekyll treats the directory above _posts as a category.
  posts.each { |post| post.data["categories"].delete("ru") if post.data["lang"] == "ru" }
  posts.group_by { |post| post.data.fetch("lang") }.each do |lang, entries|
    %w[categories tags].each do |field|
      entries.flat_map { |post| Array(post.data[field]) }.uniq.each do |term|
        latest = entries.select { |post| Array(post.data[field]).include?(term) }.max_by(&:date)
        description = site.data["ui"][lang]["topic_description"] % [term, latest.data["title"]]
        slug = Jekyll::Utils.slugify(term)
        path = [lang == "ru" ? "ru" : nil, field, slug].compact.join("/")
        page = Jekyll::PageWithoutAFile.new(site, site.source, path, "index.html")
        page.data.merge!("lang" => lang, "layout" => "blog", "title" => term, "filter" => field, "description" => description)
        site.pages << page
      end
    end
  end
  documents = posts + site.pages.select { |page| page.data["filter"] }
  documents.group_by { |doc| doc.url.delete_prefix("/ru/").delete_prefix("/") }.each_value do |pair|
    pair.first.data["unpaired"] = true if pair.one?
  end
end
