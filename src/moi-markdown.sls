(library (moi-markdown)
  (export blocks preview)
  (import (chezscheme) (prefix (moi view tree) u:))
  (define (prefix? line start)
    (and (>= (string-length line) (string-length start))
         (string=? start (substring line 0 (string-length start)))))
  (define (blocks text)
    (define input (open-input-string text))
    (define (join lines sep)
      (if (null? lines) ""
          (let ([p (open-output-string)])
            (let loop ([xs (reverse lines)])
              (display (car xs) p)
              (unless (null? (cdr xs)) (display sep p) (loop (cdr xs))))
            (get-output-string p))))
    (define (flush lines out kind)
      (if (null? lines) out
          (cons (list kind (join lines (if (eq? kind 'code) "\n" " "))) out)))
    (let loop ([out '()] [lines '()] [code? #f])
      (let ([raw (get-line input)])
        (if (eof-object? raw) (reverse (flush lines out (if code? 'code 'paragraph)))
            (let* ([n (string-length raw)]
                   [s (if (and (> n 0) (char=? (string-ref raw (- n 1)) #\return))
                          (substring raw 0 (- n 1)) raw)])
              (cond
                [(prefix? s "```") (loop (flush lines out (if code? 'code 'paragraph)) '() (not code?))]
                [code? (loop out (cons s lines) #t)]
                [(string=? s "") (loop (flush lines out 'paragraph) '() #f)]
                [(or (prefix? s "# ") (prefix? s "## ") (prefix? s "### ")
                     (prefix? s "- ") (prefix? s "* "))
                 (let* ([skip (cond [(prefix? s "### ") 4] [(prefix? s "## ") 3] [else 2])]
                        [kind (if (char=? (string-ref s 0) #\#) 'heading 'item)])
                   (loop (cons (list kind (substring s skip (string-length s)))
                               (flush lines out 'paragraph)) '() #f))]
                [else (loop out (cons s lines) #f)]))))))
  (define (preview key text)
    (define parts (blocks text))
    (define (view entry index)
      (let ([kind (car entry)] [s (cadr entry)])
        (u:paragraph (if (eq? kind 'code) 'grapheme 'word)
          (u:type-style (case kind [(heading) 'title] [(code) 'caption] [else 'body])
            (u:label index (cond [(eq? kind 'item) (string-append "• " s)]
                                 [(string=? s "") " "]
                                 [else s]))))))
    (apply u:column key 6 'start (map view parts (iota (length parts))))))
