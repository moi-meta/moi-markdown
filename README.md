# moi-markdown

Use [moi-markdown 0.1.0-preview.4](https://github.com/moi-meta/moi-markdown/tree/v0.1.0-preview.4) with [moi 0.85](https://github.com/moi-meta/moi/blob/v0.85.0/docs/sdk-upgrades.md). The catalog also admits 1.0.0-rc.1, 1.0.0-rc.2 and stable 1.0.x. For an older SDK, keep [0.1.0-preview.3](https://github.com/moi-meta/moi-markdown/tree/v0.1.0-preview.3) and its original pins.

Parse headings, paragraphs, lists and fenced code for rich text previews.

This preview has an experimental API. Pin its full prerelease version.

This Scheme package uses public moi libraries. It adds no native plugin or permissions.

**Targets** Windows x64, Android ARM64 and Android x86-64

The [editor metadata](moi-editor.json) ships with this version. Run `moi deps .` in your project to load it in VS Code and Zed. For an older SDK, keep the [previous release](https://github.com/moi-meta/moi-markdown/releases/tag/v0.1.0-preview.2).

## Use in a project

Run from the directory containing `moi.json`. The test below needs the built-in toolkit from moi 0.61.0 or later.

```sh
moi add moi-markdown@0.1.0-preview.4
```

```scheme
(import
  moi-markdown:markdown
  (open moi/test))

(def note "# Notes\n\n- First idea")
(test "Parse a note"
  (expect (markdown/blocks note) => '((heading "Notes") (item "First idea"))))
```

Use `blocks` to obtain two-element lists in the form `(kind text)` for headings (levels 1–3), paragraphs, unordered items and backtick-fenced code. Render a short preview with `(markdown/preview :body note)`, or supply your own layout. Raw HTML is displayed as text. Inline formatting, interactive links, nested lists and full CommonMark compliance are outside this preview.

See [Report](https://github.com/moi-meta/moi/blob/main/tests/ecosystem/main.moi) for a working example.

## Development

Run `moi test --suite package-probe --source ../moi-markdown` from SDK 0.85.0 or later to exercise the [release probe](tests/probe/main.moi).

For the host checks, use [moi 0.61.0 or later](https://github.com/moi-meta/moi/blob/main/docs/testing.md#testing-an-app). Run `scheme --libdirs "src;../moi/scheme" --script tests/check.ss` from this repository beside a moi checkout. On Unix use a colon between directories. Build a deterministic archive with `moi publish . --output out`. The [MIT license](LICENSE) covers this package.
