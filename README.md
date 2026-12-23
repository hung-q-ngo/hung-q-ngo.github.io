# hung-q-ngo.github.io

My homepage, built with Jekyll and the [Academic Pages](https://github.com/academicpages/academicpages.github.io) theme.

## Preview locally

```sh
bundle install
npm run uglify            # once: builds assets/js/main.min.js (CI does this on deploy)
bundle exec jekyll serve --livereload
```

Then open <http://localhost:4000>. Restart the server after editing `_config.yml`.

## Where things are

| What | File |
| --- | --- |
| Front page | `_pages/about.md` |
| Publications | generated from `CV/HungNgo.bib` by `_plugins/bib_publications.rb`; the page template is `_pages/publications.html` |
| Students | `_data/students.csv` |
| PDFs (articles, etc.) | `files/` (e.g. `files/writings/`), linked as `/files/...` |
| Blog entries | `_posts/YYYY-MM-DD-name.md` (or `.html`), served at `/writings/name/`; images in `images/writings/name/` |
| Writings | `_data/writings.yml` for articles published elsewhere; `_posts/YYYY-MM-DD-title.md` for posts on this site (example in `_drafts/`) |
| Top menu | `_data/navigation.yml` |
| Sidebar, site settings | `_config.yml` |
| Custom styles | `_sass/_custom.scss` |

## Adding a publication

Add the entry to `CV/HungNgo.bib`; it appears on the Publications page on the next build.
Its category (journal, conference, ...) comes from the matching `\nocite<category>{key}` line
in `CV/hqn-cv.tex` if one exists, otherwise from the BibTeX entry type.

Optional extra fields (BibTeX ignores them, so the CV is unaffected):

```bibtex
  arxiv   = {https://arxiv.org/abs/...},   % also picked up from eprint or a note "arXiv:XXXX.XXXXX"
  pdf     = {https://...},
  slides  = {https://...},
  video   = {https://...},
  code    = {https://...},
  award   = {Best Paper Award},            % shown as a badge
  webnote = {Free HTML shown under the entry},
```

To hide an entry from the website, add its key to `publications.exclude` in `_config.yml`.

## Deploying

`.github/workflows/jekyll.yml` builds and deploys the site on every push to `master`.
It needs **Settings → Pages → Source: GitHub Actions** (the site uses a custom plugin,
which the classic "Deploy from a branch" build does not run).
