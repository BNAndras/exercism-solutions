(import (rnrs))

(define palermo-identifier 'PALE)

(define (port-identifier name)
  (string->symbol (string-upcase (substring name 0 4))))

(define (ship-cargo ship-id)
 (string->symbol (substring (symbol->string ship-id) 0 3)))

(define (terminal ship-id)
  (let ((cargo (ship-cargo ship-id)))
    (if (or (symbol=? cargo 'OIL)
            (symbol=? cargo 'GAS))
      'A 'B)))

(define (valid-identifier? value)
  (and
    (symbol? value)
    (let ((name (symbol->string value)))
      (and
        (= 4 (string-length name))
        (string=? (string-upcase name) name)))))