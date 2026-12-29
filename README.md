# NepalSangai — नेपालसँगै

A Nepal-focused, guest-first community interface with Nepali as the default language and a 10-language selector.

## Live-ready frontend entry point

- `index.html` is the GitHub Pages entry point.
- `Nepal Sngai.html.html` is the earlier UI concept retained for reference.
- No build step or package installation is required; open `index.html` in a modern browser.

## Included in this preview

- Nepali default interface with English, Hindi, Maithili, Bhojpuri, Bengali, Chinese, Spanish, Arabic, and French options.
- Responsive desktop and mobile layouts.
- Guest-first browsing; no login required to view the demo.
- Local guest display name, post creation, likes, comments, search, saved-post filter, sorting, sharing, and dark mode.
- Browser-local persistence using localStorage.

## Important limitations

This is a **static frontend preview**, not yet a production social network.

- Guest posts, likes, comments, and profile name are stored only in the current browser/device. They are not shared with other visitors and may be cleared by browser data cleanup.
- The guest profile is not real authentication. No password, email account, or secure user identity is created.
- There is no shared database, server-side image upload, real-time chat, notifications, moderation backend, or cross-device sync.
- The language selector translates the interface labels. User-generated post content is not automatically translated.
- Do not enter sensitive personal information.

To make this a real multi-user platform, connect a secure backend/database and authentication provider, then add moderation, reporting, privacy controls, and upload handling.

## Publish with GitHub Pages

1. Open this repository on GitHub.
2. Go to **Settings → Pages**.
3. Under **Build and deployment**, choose **Deploy from a branch**.
4. Select branch **main** and folder **/(root)**, then save.
5. Wait for the Pages deployment to finish. The site will be available at the Pages URL shown in Settings → Pages.

Future commits to the selected branch will update the published site automatically.

## Technology

- HTML, CSS, and vanilla JavaScript
- Google Fonts (DM Sans and Noto Sans Devanagari)
- Browser localStorage for this-device demo state

## License

No explicit repository license is declared. Unless a license is added, reuse and redistribution are not automatically permitted.

## Maintainer

[Manoj Acharya](https://github.com/manojac122)
