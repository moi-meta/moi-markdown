(import (chezscheme) (moi test) (prefix (moi test screen) screen/) (moi-markdown))

(test "Markdown blocks, code and previews"
  (expect (blocks "") => '())
  (expect (blocks "# Title\r\nHello\nworld\n\n- first\n* second") => '((heading "Title") (paragraph "Hello world") (item "first") (item "second")))
  (expect (blocks "```scm\n# string\nx\n```") => '((code "# string\nx")))
  (expect (blocks "<script>") => '((paragraph "<script>")))
  (define page (screen/mount (preview 'content "# Heading\n\n- Foo") 320 180))
  (expect (screen/text page 0) => "Heading")
  (preview 'empty ""))
