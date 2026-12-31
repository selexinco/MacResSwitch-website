# ResSwitch website

The website for ResSwitch, a Mac menu bar app for switching display resolution. Plain HTML and CSS, hosted on GitHub Pages; there's no build step.

| Page | File | Used for |
|---|---|---|
| Home | `index.html` | Marketing page |
| Privacy Policy | `privacy/index.html` | App Store Connect "Privacy Policy URL" |
| Support | `support/index.html` | App Store Connect "Support URL" |

## Updating

- **Screenshots:** rebuild them in the app project (`swift scripts/render-screenshots.swift`), then run `./update-screenshots.sh` here.
- **Privacy policy:** if it changes, update the "Last updated" date. The App Store links to it, so keep the address (`/privacy/`) the same.
- **When the app is live:** in `index.html`, replace "Coming soon to the Mac App Store" with Apple's official badge and the app's link (see the comment there), and set `og:image` to a full URL.

## Previewing locally

```bash
python3 -m http.server 8000
```

Then open http://localhost:8000.

## Notes

- `.nojekyll` tells GitHub Pages to serve the files as they are.
- `404.html` uses links from the site root (`/`), so it only works on a custom domain or a `username.github.io` site. Every other page uses relative links and works anywhere.
