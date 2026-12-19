# Nick Gritsenko’s blog · redesign and publishing plan

> **Implementation update.** The redesign uses custom Jekyll layouts, Goldberry as the lead project, Russian at the existing URLs and English under `/en/`. The editor and engine migration below remain proposals. See the [current editing workflow](../README.md).

**Recommendation** — Fix the live pages first. Keep GitHub Pages and the Markdown archive. Try **Hugo with Pages CMS** on one bilingual article before replacing Jekyll. Pages CMS can simplify editing on either engine. The reason to switch to Hugo is its built-in support for linking translations and generating language-specific pages.

**Audience assumption** — Lead with practical engineering stories for developers. Give recruiters and conference organizers a direct route to a profile, contact details and recorded talks. Keep personal interests on About. The proposed priorities come from the site and repository, without traffic data.

## 1. Fix the live site first

Reviewed on 19 December 2026 at 1440 × 900 and 390 × 844, against commit `2c51a48`. The [blog](https://digitalsmile.github.io/blog/) has one Russian article from June 2024, [four projects](https://digitalsmile.github.io/projects/) and [two talks](https://digitalsmile.github.io/speaking/). The original hardware photo, first-person story and timestamped recordings are worth keeping.

| What a visitor encounters | First change on Jekyll |
| --- | --- |
| The [homepage](https://digitalsmile.github.io/) sends recruiters to [theme instructions](https://digitalsmile.github.io/about/). The email icon generates `mailto:@` and X opens its generic homepage. | Replace [About](../_tabs/about.md) with a short verified bio, selected work, GitHub and a confirmed contact method. Label it “About” until a résumé exists. Remove unconfigured [contact icons](https://github.com/DigitalSmile/digitalsmile.github.io/blob/2c51a48/_data/contact.yml). |
| The [farm page](https://digitalsmile.github.io/farm/) reads `dfsdf`. The speaking-notes link returns 404. | Give [the farm](../farm/index.md) a photo, purpose, current status and direct article link. Point [the homepage](../index.md) to the talks instead of the empty category. |
| GPIO appears as a current library and example. | Mark it archived wherever featured. Its [README](https://github.com/DigitalSmile/gpio#readme) directs new users to [Pi4J](https://github.com/Pi4J/pi4j). Keep the original code for readers following the 2024 talk. |
| The [Atom feed](https://digitalsmile.github.io/feed.xml) references a missing 96 px logo. The [deployment workflow](../.github/workflows/pages-deploy.yml) skips link checks. | Point the feed at an existing icon. Check generated HTML links, images and feed URLs before deployment. Test the production CSS on the cards first. Commit `3da4692` switched to a development build after CSS problems. |

**Ready when** a first-time visitor can read the article, reach a working contact and open a recording from Home, with no placeholders or dead internal links.

## 2. Make the work visible

On mobile the introduction occupies the first screen, the Russian blog header says “Posts”, and the Java talk title cuts off before “Raspberry Pi”. On desktop seven navigation entries and two sidebars surround a blog listing that repeats the same article.

| Area | Proposed layout and content |
| --- | --- |
| Header | Link the author’s name to Home. Use **Blog · Projects · Talks · About** and a visible **RU / EN** switch. Let the links wrap beneath the name on small screens. Move archive, categories and tags under Blog. Keep search and the feed accessible there. |
| Home | Start with a one-line description and one featured story. Pair the headline, outcome and reading link with [the actual rack photo](../assets/img/farm.png). Put text first on phones. Follow with selected projects, a talk and a contact link. Remove the repeated “recently updated” panel. |
| Reading | Use a 65–72 character column, 18 px body type, generous line spacing and a Cyrillic-capable font. Use dark ink, a quiet background and one blue link color in light mode, with equivalent contrast in dark mode. Keep the contents list for long posts. Add a short takeaway, headings, diagrams where useful and a next step. |
| Projects and talks | Lead with the problem solved, status and a direct action. Replace tiny code screenshots with tested, copyable snippets. Show event, date, recording language and full titles as text. Preserve both video timestamps. Give photos localized alt text and dimensions. Serve a smaller responsive version of the 1.1 MB farm PNG. |

### First editorial release

1. **Rewrite the opening of [part one](../_posts/2024-06-27-farm-intro.md).** Lead with the boot failures, then explain the CM4 choice. Add a parts table and a dated update to the 2024 CM5 prediction. Keep the original publication date, byline and CC BY 4.0 notice.
2. **Use a specific headline in each language.** “Шесть SSD для Raspberry Pi. Загрузиться удалось с двух.” / “Six SSDs for a Raspberry Pi. Only two booted.” The [original report](https://github.com/raspberrypi/rpi-eeprom/issues/505) and [follow-up](https://github.com/raspberrypi/rpi-eeprom/issues/505#issuecomment-1879987577) document the test and the working Transcend TS256GMTE300S. Distinguish the successful swap from a proven root cause.
3. **Connect the work.** Link the farm to the Java FFM talk and the GPIO migration. Proofread the Russian copy and technical names before translating. Review [Goldberry](https://github.com/DigitalSmile/goldberry) as a candidate for the current featured project. Verify maintenance status before describing any project as active.
4. **Next two stories** — Document the NVMe troubleshooting procedure and then explain the move from standalone GPIO to Pi4J with one runnable example. Publish each when tested. Avoid links to future installments.

## 3. Serve Russian and English predictably

Use a neutral `/` and static pages at `/ru/…` and `/en/…`. Interpret arrival preference as **browser language**, since location is a poor proxy for language. No IP lookup or extra hosting service is needed.

| Arrival or action | Expected result |
| --- | --- |
| First visit to `/` | Read [browser preferences](https://developer.mozilla.org/en-US/docs/Web/API/Navigator/languages) in order. Match the first supported base language, so `de, ru-RU, en` opens `/ru/`. Default to English for other languages. Use a single history-replacing navigation from this entry page only. |
| Reader chooses a language | Open the same translated page and remember the explicit choice locally for future visits to `/`. Keep the switch usable when storage is blocked. |
| Shared URL or old bookmark | Always honor the URL, even if the saved preference differs. Route old Russian bookmarks to their exact Russian equivalents. Never send a deep link to Home. |
| No JavaScript or missing translation | The root offers ordinary links to both homepages. On an untranslated page, label the available language and offer a clearly named link to the other language’s section. Never advertise a nonexistent translation. |

Launch with both versions of Home, Blog, About, Projects, Talks, the farm overview and the article. Localize navigation, metadata, dates, search, errors, image descriptions and feed text. Keep each search index and feed in its own language. Set HTML `lang`, self-canonicals and [reciprocal hreflang links](https://developers.google.com/search/docs/specialty/international/localized-versions) for published pairs. Use `x-default` for the root chooser on the homepage pair.

## 4. Simplify publishing and test the engine

The [current Jekyll/Chirpy setup](../_config.yml) assumes one language. [The sidebar](https://github.com/DigitalSmile/digitalsmile.github.io/blob/2c51a48/_includes/sidebar.html) hardcodes “БЛОГ”. Home, [Projects](../_tabs/projects.html) and [Talks](../_tabs/speaking.html) repeat HTML and CSS. A routine update should touch one record.

- **Editor** — Configure [Pages CMS](https://pagescms.org/docs/) for this repository only. Offer Posts, Pages, Projects, Talks and Media. Keep Markdown editable directly in Git. Use [localized fields](https://pagescms.org/docs/configuration/localization/) for titles, summaries and alt text in project and talk records. Share URLs, dates, images, status and a featured flag. Render Home and listings from those records.
- **Engine pilot** — On a separate branch, use [Hugo’s translation pairing](https://gohugo.io/content-management/multilingual/) for `farm-intro.ru.md` and `farm-intro.en.md`, with one stable basename independent of titles. Build both homepages, the post and one featured project. [Disable Hugo’s default root redirect](https://gohugo.io/configuration/all/) so the entry page can select the language. Keep the [GitHub Pages deployment](https://gohugo.io/host-and-deploy/deploy-to-github-pages/) unchanged until the pilot passes.
- **Publishing** — Default new posts to [draft](https://gohugo.io/getting-started/usage/). Each [save commits to GitHub](https://pagescms.org/docs/how-it-works/). Have Actions render draft previews as downloadable screenshots in both languages. Publish when the editor clears the draft flag and the production build passes. A public repository exposes draft source, so keep private notes elsewhere.
- **Author test** — Save a draft, upload a photo, add English, preview both layouts and publish a test post on the pilot branch. Change the featured project once and verify both placements. Target under five minutes of hands-on admin work with copy ready, zero HTML edits and no local build required.
- **Decision** — Adopt Hugo if the test passes, old links and discussion mappings survive, and one template set handles both languages. Otherwise keep Jekyll with the same editor and shared records. Generate language-specific lists and pages in Liquid, use [`published: false`](https://jekyllrb.com/docs/front-matter/) for drafts and repeat the publishing test.

## 5. Release in small steps

| Order | Deliverable | Estimated effort |
| --- | --- | --- |
| 1 | Repair content, links and checks on the existing site | ½–1 day |
| 2 | Test the bilingual homepage, article and editor on a branch | 1–2 days |
| 3 | Build the remaining templates, migrate content, translate and review | 3–5 days |
| 4 | Verify production output, switch the build and check the live site | 1 day |

These are working estimates for one developer with author review available. New articles and waiting for approved résumé details are outside the estimate.

**Release checks**

- Map all 13 [current sitemap URLs](https://digitalsmile.github.io/sitemap.xml). For example, keep `/posts/farm-intro/` working via a [static alias](https://gohugo.io/content-management/urls/) to `/ru/posts/farm-intro/`. Keep `/feed.xml` as a working Russian Atom feed with stable entry IDs. Add an English feed. Test old links directly with JavaScript off.
- [Giscus](https://giscus.app/) currently matches titles. Only the welcome thread appeared in the [public discussion list](https://github.com/DigitalSmile/digitalsmile.github.io/discussions) during the audit. Recheck before retitling. Reuse any existing discussion number or assign a stable shared term for both versions. Inspect the generated mapping before launch and verify comments on the live site because [the origin allowlist](../giscus.json) excludes previews.
- Verify the Google and Yandex site tags, GoatCounter and returning visitors’ caches. Keep the current contact method and analytics settings only after confirming they work.
- Check both languages at 390 px and 1440 px, in both themes, by keyboard and at 200% zoom. Require visible focus, readable contrast, full titles and no page-wide horizontal scrolling. Test every arrival case above. Make broken links, missing translation targets and leaked drafts fail the build.
- Keep the previous working deployment and its commit. If key routes, feeds or styles break, redeploy that version and fix the candidate on the branch. After two weeks, review 404s, article opens, project clicks and language switches where measurement is available. Repeat the timed publishing test.
