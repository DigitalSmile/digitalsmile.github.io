# Nick Gritsenko’s blog

English is the default at `/`. Russian pages live under `/ru/`.
When a translation matches the reader’s preferred language, the site offers a dismissible link once per session. The language switcher and dismissal save a preference without redirecting future visits.
Older `/en/` links forward to English pages. The explicit `/?lang=ru` link still opens Russian.
The English Atom feed is at `/feed.xml` and the Russian feed is at `/ru/feed.xml`. The old `/en/feed.xml` still serves English.

## Edit content

- **Welcome** copy lives in [English](index.md) and [Russian](ru/index.md).
- **Projects** live in [projects.yml](_data/projects.yml). The `goldberry` entry supplies the homepage artwork and the project screenshot. For each screenshot, supply `image`, its original `width` and `height`, and `alt` in both languages. Keep Tavern descriptive and omit external links and game assets.
- **Talks** live in [talks.yml](_data/talks.yml), newest first. The homepage shows the first entry. Each `id` generates pages at `/speaking/<id>/` and `/ru/speaking/<id>/`. Write Markdown `notes` and a distinct `description` in both language blocks. Set `language` to the recording’s language (`en` or `ru`), `date` to the event date and `uploaded` to the quoted YouTube publication timestamp. Use the player URL for `embed`, including `start` in seconds for a shared recording.
- **Résumé** copy lives in [English](_tabs/about.md) and [Russian](ru/about.md).
- **Articles** live in `_posts/` and `ru/_posts/`. Use matching `YYYY-MM-DD-slug.md` filenames. Supply `title`, `description`, `lang`, `tags` and `categories`. The image is optional. Set `published: false` on unfinished translations. Source files in this repository are public.
- **Images** for talks and articles can include a 480-pixel-wide `thumbnail` for previews. Use the full-size `image` dimensions for `width` and `height`.
- **Navigation and labels** live in [ui.yml](_data/ui.yml). Shared layouts are in `_layouts/` and styling in [site.css](assets/site.css).

## Preview and verify

Use Ruby 3.3 and Bundler. Run `bundle install`, then `bundle exec jekyll serve`.
Open [the local site](http://127.0.0.1:4000/). For a release check, run

```sh
JEKYLL_ENV=production bundle exec jekyll build
bundle exec ruby tools/check.rb
```

[GitHub Actions](.github/workflows/pages-deploy.yml) runs these checks before publishing to GitHub Pages. See the [original redesign plan](docs/blog-plan.md) for the audit and future editor options.
