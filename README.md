# Bangka Studio

Three bundled, browser-based creative editors from Palawan Collective.

| Editor | Purpose | Path |
|---|---|---|
| Binturong (PhotoCraft) | Photo editing | /editors/binturong/ |
| Tandikan (VectorCraft) | Vector design | /editors/tandikan/ |
| Pawikan (PdfCraft) | PDF editing | /editors/pawikan/ |

## Local preview

The branded WebAssembly builds, fonts, assets and test fixtures are committed in this repository. Clone or download the complete repository. No Rust build, npm installation, AI API key or external editor download is required.

On Windows, run START-STUDIO.bat (Python 3 required). On other platforms run `python3 STUDIO.py`. Open http://127.0.0.1:8780/. The launcher and editors share one origin. Keep the terminal open.

## Hosting

Serve the existing static files and editor directories from the same HTTPS origin. Use application/wasm for WASM and application/x-gzip for the already compressed .part-* assets (do not double-compress). Preserve all relative paths and upstream notices. The existing deployment address is https://studio.palawancollective.com/. Infrastructure restoration is separate from this repository.

## Testing

See [VERIFICATION.md](VERIFICATION.md) for the November 23, 2026 import/edit/export/reopen tests and previous deployment checks. Retest all three after restoration using test-assets/. A successful HTML response or asset check alone is not proof that an editor has booted or exported a valid file.

The first launch downloads the editor assets to the browser. Memory use varies with the editor and document; use small files initially on modest devices. No GPU server or AI subscription is needed.

## Licensing

Keep the upstream LICENSE, NOTICE, ATTRIBUTION and asset/font license files in each editor directory. The editor code is based on PhotoCraft, VectorCraft and PdfCraft. Branding modifications do not remove attribution obligations.
