(import (rnrs))

(define (success-rate speed)
  (cond ((zero? speed) 0.0)
        ((<= speed 4) 1.0)
        ((<= speed 8) 0.9)
        ((= speed 9) 0.8)
        ((= speed 10) 0.77)
        (else 0.0)))

(define base-production-per-hour 221)

(define (production-rate-per-hour speed)
  (* base-production-per-hour speed (success-rate speed)))

(define (working-items-per-minute speed)
  (/ (production-rate-per-hour speed) 60))
