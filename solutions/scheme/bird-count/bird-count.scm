(import (rnrs))

(define (today birds)
  (if (null? birds) #f (car birds)))

(define (increment-day-count birds)
  (if (null? birds) '(1) (cons (+ 1 (car birds)) (cdr birds))))

(define (has-day-without-birds? birds)
  (cond
    ((null? birds) #f)
    ((zero? (car birds)) #t)
    (else (has-day-without-birds? (cdr birds)))))

(define (total birds)
  (cond
    ((null? birds) 0)
    (else (+ (car birds) (total (cdr birds))))))

(define (busy-days birds)
  (cond
    ((null? birds) 0)
    ((<= 5 (car birds)) (+ 1 (busy-days (cdr birds))))
    (else (busy-days (cdr birds)))))

(define (fix-counts birds)
  (cond
    ((null? birds) '())
    (else (cons (+ 1 (car birds)) (fix-counts (cdr birds))))))
