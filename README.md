# Nick Gritsenko’s blog

Jekyll builds the Russian site at its original URLs and English at `/en/`.
At the root, the last language choice takes priority over the browser’s language list.
Open `/?lang=ru` to preview Russian regardless of browser preferences.

## Edit content

- **Welcome** copy lives in [Russian](index.md) and [English](en/index.md).
- **Projects** live in [projects.yml](_data/projects.yml). The `goldberry` entry supplies the homepage artwork and the project screenshot. For each screenshot, supply `image`, its original `width` and `height`, and `alt` in both languages. Keep Tavern descriptive and omit external links and game assets.
- **Talks** live in [talks.yml](_data/talks.yml), newest first. The homepage shows the first entry. Set `language` to the recording’s language (`en` or `ru`) and update both language blocks in the same record.
- **Résumé** copy lives in [Russian](_tabs/about.md) and [English](en/about.md).
- **Articles** live in `_posts/` and `en/_posts/`. Use matching `YYYY-MM-DD-slug.md` filenames. Supply `title`, `description`, `lang`, `tags` and `categories`. The image is optional. Set `published: false` on unfinished translations. Source files in this repository are public.
- **Navigation and labels** live in [ui.yml](_data/ui.yml). Shared layouts are in `_layouts/` and styling in [site.css](assets/site.css).

## Preview and verify

Use Ruby 3.3 and Bundler. Run `bundle install`, then `bundle exec jekyll serve`.
Open [the local site](http://127.0.0.1:4000/). For a release check, run

```sh
JEKYLL_ENV=production bundle exec jekyll build
bundle exec ruby tools/check.rb
```

[GitHub Actions](.github/workflows/pages-deploy.yml) runs these checks before publishing to GitHub Pages. See the [original redesign plan](docs/blog-plan.md) for the audit and future editor options.
