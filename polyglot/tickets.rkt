#lang racket
(provide make-ticket unfinished? normalize-fragment)
(define (make-ticket n) (format "~a-~a" (~r (modulo n 999) #:min-width 3 #:pad-string "0") (integer->char (+ 65 (modulo n 7)))))
(define (normalize-fragment text) (string-trim (regexp-replace* #px"\\s+" text " ")))
(define (unfinished? text) (regexp-match? #px"(…|—|because|when|until|unless|but|and)$" (string-downcase (normalize-fragment text))))
