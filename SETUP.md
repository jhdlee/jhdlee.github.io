# Hyun Dong Lee’s academic website

## Preview locally

Start the preview from the repository directory.

```sh
bash setup.sh
```

Open [the local preview](http://127.0.0.1:4000/). Jekyll rebuilds as you edit. Press Ctrl+C to stop it, and restart after editing `_config.yml`.

The script uses Ruby 3.3 or newer, Bundler and Node.js. It installs the locked gems in `vendor/bundle`. On a fresh Mac with Homebrew, the following commands install the preview tools.

```sh
brew install ruby@3.3 node
export PATH="$(brew --prefix ruby@3.3)/bin:$PATH"
gem install bundler -v 4.0.6
bash setup.sh
```

## Update the site

| Content                                         | Source                                          |
| ----------------------------------------------- | ----------------------------------------------- |
| Home page, research interests and contact links | `_pages/about.md`                               |
| Education                                       | `_pages/education.md`                           |
| Papers and their links                          | `_bibliography/papers.bib`                      |
| Publications page and citation layout           | `_pages/publications.md`, `_layouts/bib.liquid` |
| Profile photo                                   | `assets/img/prof_pic.jpg`                       |
| Downloadable CV                                 | `assets/pdf/HyunDongLee_CV.pdf`                 |
| CV source (compile with pdfLaTeX)               | `cv/HyunDongLee_CV.tex`                         |
| Site title, URL and navigation settings         | `_config.yml` and page front matter             |

## Publish with GitHub Pages

Push site changes to `main`. The **Deploy site** workflow builds the site and pushes its output to `gh-pages`. In **Settings → Pages**, the publishing source is **Deploy from a branch**, with `gh-pages` and `/ (root)` selected. Keep `baseurl` empty because this site is served at the root of the domain.

Check the [deployment workflow](https://github.com/jhdlee/jhdlee.github.io/actions/workflows/deploy.yml) and visit [jhdlee.github.io](https://jhdlee.github.io/).
