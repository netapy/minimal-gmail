# Chrome Web Store Listing

Copy-paste source for the Developer Dashboard form, plus the submission checklist.

## Name

Focused Mail

## Summary (132 char max)

A calmer, dark-by-default inbox list for Gmail™, with hover-to-act shortcuts.

## Description

Focused Mail makes the Gmail™ inbox list quieter and easier to scan. It restyles the
message list in place with cleaner spacing, softer label pills, date sections, a small
unread accent, and a dark theme — a calm, text-first inbox without leaving Gmail. No
new mail client, no migration, no server.

Hover a row and press a shortcut to archive, delete, mark read or unread, star,
snooze, or select that message. The extension clicks Gmail's own visible controls, so
archive and delete still use Gmail's normal undo flow.

WHAT IT CHANGES
• Calmer message list: no separator lines, one-line subjects, right-aligned dates,
  Gmail's labels turned into soft pills, an unread accent dot.
• Date sections: Today / Yesterday / Last 7 days / Older headers, drawn on the
  existing rows — no row is inserted or reordered, so clicks always open the right
  message.
• Hover-to-act shortcuts: e archive, Backspace delete, u read/unread, s star,
  b snooze, x select. All remappable.
• Dark mode: a calm dark theme for the inbox list, on by default and switchable
  from the settings popup.
• Settings popup: remap every key and toggle each behavior. Applied live.

WHAT IT DOES NOT DO
• No network requests, no analytics, no remote code, no account access.
• No changes to the sidebar, reading pane, search, or compose.
• Settings live in chrome.storage.sync; nothing else is stored or sent.

Section headers follow your browser language (English or French). Gmail's hover
controls are matched in English and French UI languages.

Focused Mail is not affiliated with, endorsed by, or sponsored by Google. Gmail is a
trademark of Google LLC. Use of this trademark is subject to Google Permissions.

## Category

Productivity

## Language

English (add French as a secondary listing language if desired)

## Single Purpose

Focused Mail restyles the Gmail™ inbox list and adds local hover-to-act keyboard
shortcuts for that list.

## Permission Justification

`storage`: saves shortcut mappings and display toggles in `chrome.storage.sync`.
No other permission is requested.

## Host Permission Justification

`https://mail.google.com/*`: required to apply the list styling and local keyboard
shortcuts inside Gmail™. This is the only host the extension runs on, and it is
declared through `content_scripts` — the extension requests no broad host access.

## Remote Code

No. All CSS and JS ship inside the package; nothing is fetched or evaluated at runtime.

## Privacy Practices (data disclosure form)

Answer "no" to every data-collection category. The extension collects, transmits,
sells, shares, and stores nothing.

Required certifications — check all three:
- Does not sell or transfer user data to third parties outside of approved use cases.
- Does not use or transfer user data for purposes unrelated to the item's single purpose.
- Does not use or transfer user data to determine creditworthiness or for lending purposes.

The extension observes Gmail™ page content locally only to render its UI changes and
trigger Gmail controls selected by the user. It does not collect, transmit, sell,
share, or use this data for analytics, advertising, or profiling.

## Privacy Policy URL

https://github.com/netapy/focused-gmail/blob/main/PRIVACY.md

(The repository must be public for the reviewer to open this URL.)

## Support / Homepage URL

https://github.com/netapy/focused-gmail

## Store Assets

| Asset | File | Size |
|---|---|---|
| Store icon | `icons/icon128.png` | 128×128 |
| Screenshot 1 | `store-assets/screenshots/focused-inbox-1280x800.png` | 1280×800 |
| Screenshot 2 | `store-assets/screenshots/settings-1280x800.png` | 1280×800 |
| Small promo tile | `store-assets/promo/small-promo-440x280.png` | 440×280 |

Screenshots and the promo tile are rendered from the synthetic mockups in
`store-assets/source/` by `./scripts/render-screenshots.sh`, in the extension's
default dark theme. They contain no real Gmail account or email
content. `focused-inbox-real-1280x800.png` is an optional third screenshot taken in a
live Gmail window with synthetic messages; its right edge is cropped mid-column, so
re-capture it before uploading or leave it out.

## Package

```sh
./scripts/package.sh   # builds focused-mail-<manifest version>-webstore.zip
```

Current upload: `focused-mail-1.0.0-webstore.zip`.

## Submission Checklist

1. Make the GitHub repository public (the privacy policy URL must resolve).
2. Register the Chrome Web Store developer account ($5 one-time fee) at
   https://chrome.google.com/webstore/devconsole
3. Run `./scripts/package.sh` and upload the zip.
4. Fill the listing from the sections above; upload the icon, two screenshots, and
   the promo tile.
5. Complete the Privacy tab: single purpose, permission justifications, "no remote
   code", data disclosure (nothing collected), privacy policy URL, three certifications.
6. Set distribution to Public, then Submit for review. First review typically takes a
   few days; extensions that request only `storage` and a single host usually clear
   faster.
