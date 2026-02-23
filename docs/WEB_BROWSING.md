# Web Browsing Notes

This project uses a lightweight, scriptable approach instead of a full browser.
The goal is to fetch pages reproducibly and store text or HTML with metadata.

## Recommended workflow
1. Fetch pages with `scripts/web_fetch.ps1`.
2. Use the Jina AI reader when you want plain text instead of raw HTML.
3. Store all fetched pages under `sources/` for traceability.

## Examples

Fetch raw HTML:

```powershell
./scripts/web_fetch.ps1 -Url "https://example.com"
```

Fetch plain text via Jina reader:

```powershell
./scripts/web_fetch.ps1 -Url "https://example.com" -Reader
```

## Notes
- This is not a full browser. It will not run JavaScript-heavy sites.
- For dynamic pages, fetch the static version or use a source that exposes text.
- Keep license and attribution info alongside any external images used in the book.

