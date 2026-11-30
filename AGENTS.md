# AGENTS.md

This file provides guidance to coding agents when working with code in this repository.

## Overview

Personal website/blog (https://linhns.github.io) built with Jekyll on GitHub Pages, using the Minima theme pulled in via `remote_theme: "jekyll/minima@c27c54a"` (pinned to a Minima v3 commit, not the `minima ~> 2.5` gem listed in the Gemfile). The default branch is `v4`; pushing to it triggers `.github/workflows/jekyll-gh-pages.yml`, which builds with `actions/jekyll-build-pages` and deploys to Pages.

## Commands

- Install deps: `bundle install`
- Local preview: `bundle exec jekyll serve` (add `--drafts` to render `_drafts/`)
- Create missing tag pages: `make tags` (see Tags below)
- Format Markdown: `make format` — runs `mdformat` via `uvx` with gfm, frontmatter, footnote and gfm-alerts plugins. Config in `.mdformat.toml` (`wrap = "keep"`, so existing line breaks are preserved).

There are no tests or linters beyond the formatter.

## Commits

Always use semantic (Conventional Commits) messages: `<type>: <lowercase imperative summary>`, e.g. `style: beautify blockquotes`, `fix: use light theme for comments`. Common types: `feat`, `fix`, `style`, `chore`, `ci`, `docs`, `refactor`. A scope is optional (`feat(tags): ...`).

## Architecture

- **Theme overrides**: Files in `_layouts/`, `_includes/`, and `_sass/minima/` shadow the same-named files in the remote Minima theme. Styling lives in `_sass/minima/custom-variables.scss` / `custom-styles.scss`; the active skin is `modernblue-light` (set in `_config.yml` under `minima.skin`, skins in `_sass/minima/skins/`).
- **Nav**: Header nav pages are listed explicitly in `_config.yml` → `minima.nav_pages`.
- **Blog index summaries**: `blog.md` front matter has a `summaries` map keyed by post slug (filename without date). `_includes/blog-posts.html` uses that summary if present, otherwise falls back to the truncated post excerpt. When adding a post, add a summary entry here.
- **Tags**: Post tags link to `/tags/<slug>/`, but tag pages are not auto-generated (GitHub Pages plugin whitelist). Each tag needs a stub `tags/<slug>.md` containing just `tag: <tag>` front matter; `_config.yml` defaults give it the `tag` layout and permalink. `make tags` (`scripts/sync-tags.rb`) creates stubs for any tags in `_posts/` that lack one (it never deletes stubs). The deploy workflow runs it before building, so new tags get pages on the live site automatically; run it locally only to preview tag pages or to commit the stubs.
- **Projects**: `_projects/` is a Jekyll collection (output to `/projects/<name>`, `project` layout by default). Front matter fields: `title`, `description`, `date`, `tech` (list), `links` (list of `name`/`url`).
- **Head scripts**: `_includes/custom-head.html` loads MathJax and Mermaid on every page; Mermaid renders fenced ```` ```mermaid ```` blocks (`.language-mermaid`). Some posts set `mermaid: true` in front matter, but nothing reads it — the scripts load regardless.
- **Comments**: Giscus (`_includes/comments.html`) is included on posts only when `jekyll.environment == 'production'`; set `comments: false` in a post's front matter to disable.
- `_site/` is build output (gitignored).
