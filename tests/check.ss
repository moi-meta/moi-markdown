(import (chezscheme) (moi test) (moi-markdown))

(test "Markdown blocks, code and previews"
  (expect (blocks "") => '())
  (expect (blocks "# Title\r\nHello\nworld\n\n- first\n* second") => '((heading "Title") (paragraph "Hello world") (item "first") (item "second")))
  (expect (blocks "```scm\n# string\nx\n```") => '((code "# string\nx")))
  (expect (blocks "<script>") => '((paragraph "<script>")))
  (preview 'content "# Heading\n\n- Foo")
  (preview 'empty ""))
