# moi-markdown

Parse headings, paragraphs, lists and fenced code for rich text previews.

This preview has an experimental API. Pin its full prerelease version.

Requires moi 0.34.0 or later in 0.x. Supports Windows x64, Android ARM64 and Android x86_64. Uses public moi libraries with no native plugins, permissions or external dependencies.

```sh
moi add moi-markdown@0.1.0-preview.1
```

```scheme
(import (prefix (moi-markdown) md/))
(md/blocks "# Notes\n\n- First idea")
```

Use `blocks` to obtain ordered pairs in the form `(kind text)` for headings (levels 1–3), paragraphs, unordered items and backtick-fenced code. Render a short preview with `(md/preview :body text)`, or supply your own layout. Raw HTML is displayed as text. Inline formatting, interactive links, nested lists and full CommonMark compliance are outside this preview.

## Development

Run the host checks with `scheme --libdirs "src;../moi/scheme" --script tests/check.ss` from this repository beside a moi checkout. On Unix use a colon between directories. Build a deterministic archive with `moi publish . --output out`. The [MIT license](LICENSE) covers this package.
