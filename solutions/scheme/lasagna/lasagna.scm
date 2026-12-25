(import (rnrs))

;; Define `expected-bake-time`.
(define expected-bake-time 60)

;; Define the `(preparation-time layers)` procedure.
(define (preparation-time layers)
  (* 2 layers))

;; Define the `(remaining-time time-in-oven)` procedure.
(define (remaining-time time-in-oven)
  (- expected-bake-time time-in-oven))

;; Define the `(total-working-time layers time-in-oven)` procedure.
(define (total-working-time layers time-in-oven)
  (+ (preparation-time layers) time-in-oven))
