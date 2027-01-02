(import (rnrs))

(define (translate2d dx dy)
  (lambda (x y) (list (+ x dx) (+ y dy))))

(define (scale2d sx sy)
  (lambda (x y) (list (* x sx) (* y sy))))

(define (compose-transform f g)
  (lambda (x y)
    (let* ((result (f x y))
           (fx (car result))
           (fy (cadr result)))
      (g fx fy))))

(define (bounded-transform f width height)
  (lambda (x y)
    (let* ((result (f x y))
           (fx (car result))
           (fy (cadr result)))
      (if (and
            (<= fx width)
            (>= fx 0)
            (<= fy height)
            (>= fy 0))
        (list fx fy)
        (list x y)))))
