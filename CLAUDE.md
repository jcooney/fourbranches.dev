# fourbranches.dev

One-page Hugo site for Four Branches, deployed to Cloudflare Workers as static assets.

## Where things are

- `hugo.toml`: almost all page text, under `[params.*]`. Start here for copy changes.
- `layouts/`: this site's templates. They override the theme's files of the same path.
- `layouts/partials/head/extensions.html`: custom CSS and extra `<head>` content.
- `themes/hugo-profile/`: the theme, committed to the repo. Don't edit it; copy the file to the same path under `layouts/` and change it there.
- `design/build-og.py`: regenerates the link-preview image. Don't edit `static/images/og.png` by hand.
- `public/` and `resources/_gen/` are build output and aren't committed.

## Build and check

- `build.sh` installs pinned tool versions into `~/.local` and builds the site. GitHub Actions and Cloudflare both run it.
- For local work, run `hugo server` with the Hugo version pinned in `build.sh`. `build.sh` is Linux-only and fails if `~/.local/hugo` already exists.
- The Build check looks for the `about`, `services`, `work`, `approach` and `contact` section ids and the contact email. Update `.github/workflows/build.yml` if you rename one.
- On `renovate/**` branches the check also fails if the rendered site differs from `main`.
- Renovate updates the versions in `build.sh`, so leave routine version bumps to it.

## Making changes

- Branch from the latest `main` and open a pull request, one issue each. Use `Closes #N`.
- **Never merge without Jay's say-so.** Merging to `main` deploys the live site.
- Before calling a change ready, wait for both checks (Build and Cloudflare) and look at the page on the preview Cloudflare links in the pull request. Check light and dark mode, and phone width, if the change is visible.
- If a build fails, read its log before changing anything.
- If Hugo isn't available, say so in the pull request and rely on the checks.

## Content rules

- Use British English, plain and specific. The site speaks as "we".
- Don't invent experience, clients, figures or claims. If a fact isn't on the site or in the issue, ask.
- This repo is public. Keep private business, client and personal details out of files, commits, issues and pull requests.
- Company details in the footer are a legal requirement. Check changes against Companies House.
- Jay's personal site, https://www.jayeffsee.com (`jcooney/jayeffsee.com`), links here and uses a similar `build.sh`. Keep facts consistent, and mention when a fix applies to both.
