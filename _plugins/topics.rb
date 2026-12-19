# frozen_string_literal: true

# Only link to a translation when the other language has published content.
Jekyll::Hooks.register :site, :post_read do |site|
  posts = site.posts.docs
  # Jekyll treats the directory above _posts as a category.
  posts.each { |post| post.data["categories"].delete("en") if post.data["lang"] == "en" }
  posts.group_by { |post| post.data.fetch("lang") }.each do |lang, entries|
    %w[categories tags].each do |field|
      entries.flat_map { |post| Array(post.data[field]) }.uniq.each do |term|
        slug = Jekyll::Utils.slugify(term)
        path = [lang == "en" ? "en" : nil, field, slug].compact.join("/")
        page = Jekyll::PageWithoutAFile.new(site, site.source, path, "index.html")
        page.data.merge!("lang" => lang, "layout" => "blog", "title" => term, "filter" => field)
        site.pages << page
      end
    end
  end
  documents = posts + site.pages.select { |page| page.data["filter"] }
  documents.group_by { |doc| doc.url.delete_prefix("/en/").delete_prefix("/") }.each_value do |pair|
    pair.first.data["unpaired"] = true if pair.one?
  end
end
