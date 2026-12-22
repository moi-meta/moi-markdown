# moi-markdown

**0.1.0-preview.5** for moi 1.1 · [API reference](https://moi-meta.github.io/moi/v1.1.0/#moi-markdown@0.1.0-preview.5) · [Registry](https://moi-meta.github.io/moi-registry/?package=moi-markdown@0.1.0-preview.5) · [For moi 1.0.x](https://github.com/moi-meta/moi-markdown/tree/v0.1.0-preview.4)

Parse headings, paragraphs, lists and fenced code for rich text previews.

This preview has an experimental API. Pin its full prerelease version.

This Scheme package uses public moi libraries. It adds no native plugin or permissions.

**Targets** Windows x64, Android ARM64 and Android x86-64

The [editor metadata](moi-editor.json) ships with this version. Run `moi deps .` in your project to load it in VS Code and Zed.

## Use in a project

Run from the directory containing `moi.json`. The test below needs the built-in toolkit from moi 0.61.0 or later.

```sh
moi add moi-markdown@0.1.0-preview.5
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

Run `moi test --suite package-probe --source ../moi-markdown` from SDK 1.1.0 or later to exercise the [release probe](tests/probe/main.moi).

For the host checks, use [moi 0.61.0 or later](https://github.com/moi-meta/moi/blob/main/docs/testing.md#testing-an-app). Run `scheme --libdirs "src;../moi/scheme" --script tests/check.ss` from this repository beside a moi checkout. On Unix use a colon between directories. Build a deterministic archive with `moi publish . --output out`. The [MIT license](LICENSE) covers this package.

## Public API

Select a call for its parameters, return value, examples and source. For local help use `moi api list moi-markdown`.

### `moi-markdown`

`(import moi-markdown:markdown)`

| Call | Purpose |
| --- | --- |
| [`(markdown/blocks text)`](https://moi-meta.github.io/moi/v1.1.0/#moi-markdown@0.1.0-preview.5/blocks) | Split Markdown into headings, paragraphs, list items and fenced code blocks. |
| [`(markdown/preview key text)`](https://moi-meta.github.io/moi/v1.1.0/#moi-markdown@0.1.0-preview.5/preview) | Create a keyed column of styled labels from Markdown text. |
