# Coordinate Transformation

Welcome to Coordinate Transformation on Exercism's Scheme Track.
If you need help running the tests or submitting your code, check out `HELP.md`.
If you get stuck on the exercise, check out `HINTS.md`, but try and solve it without using those first :)

## Introduction

## Lambda

In Scheme, procedures are values, just like numbers and lists.
They can be given names, stored in lists, passed to other procedures and returned from them.

### `lambda`

`lambda` makes a procedure without giving it a name.
It has a list of parameters, then a body:

```scheme
(lambda (x) (* x x))
```

To call it, put it first in a call, as you would put the name of a procedure:

```scheme
((lambda (x) (* x x)) 5)      ; => 25
((lambda (x y) (+ x y)) 3 4)  ; => 7
```

The procedure definitions you have been writing are a shorter way to give a name to a `lambda`.
These two definitions are equivalent:

```scheme
(define (square x) (* x x))
(define square (lambda (x) (* x x)))
```

### Passing and returning procedures

A parameter can be a procedure, which the body calls:

```scheme
(define (apply-twice f x)
  (f (f x)))

(apply-twice square 3)                 ; => 81
(apply-twice (lambda (n) (+ n 10)) 1)  ; => 21
```

A procedure can also return a procedure made by `lambda`:

```scheme
(define (make-adder n)
  (lambda (x) (+ x n)))

(define add5 (make-adder 5))

(add5 10)  ; => 15
```

### Closures

The procedure returned by `make-adder` uses `n`, which is a parameter of `make-adder`, not of the `lambda`.
Even after `make-adder` has returned, the new procedure still has the `n` it was made with.

A procedure that remembers names from the place where it was made is called a *closure*.
Each call to `make-adder` gets its own `n`, so each call makes a different procedure:

```scheme
(define add1 (make-adder 1))
(define add100 (make-adder 100))

(add1 10)    ; => 11
(add100 10)  ; => 110
```

## Instructions

Your design company draws its web pages with transformations that move and resize shapes.
You have decided to write these transformations in Scheme, as reusable procedures.

A *transformation* is a procedure that takes the two coordinates of a point, `x` and `y`, and returns the new coordinates as a list of two numbers.
Each of your procedures in this exercise returns a transformation.

## 1. Translate the coordinates

Define the `translate2d` procedure, which takes two distances, `dx` and `dy`.
It returns a transformation that moves a point by `dx` along x and `dy` along y.

```scheme
(define move-right-2 (translate2d 2 0))

(move-right-2 4 8)
; => (6 8)
```

## 2. Scale the coordinates

Define the `scale2d` procedure, which takes two scale factors, `sx` and `sy`.
It returns a transformation that multiplies x by `sx` and y by `sy`.
Assume that the factors are always positive.

```scheme
(define double (scale2d 2 2))

(double 6 -3)
; => (12 -6)
```

## 3. Combine two transformations

Define the `compose-transform` procedure, which takes two transformations, `f` and `g`.
It returns a transformation that applies `f` to a point, then applies `g` to the result.

```scheme
(define move-then-double (compose-transform (translate2d 2 0) (scale2d 2 2)))

(move-then-double 0 1)
; => (4 2)
```

Moving `(0 1)` 2 to the right gives `(2 1)`, and doubling that gives `(4 2)`.

## 4. Keep shapes on the canvas

The canvas runs from 0 to `width` along x, and from 0 to `height` along y, including the edges.
A transformation should never move a point off the canvas.

Define the `bounded-transform` procedure, which takes a transformation, `f`, and the size of the canvas, `width` and `height`.
It returns a transformation that applies `f` to a point.
If the result is on the canvas, it returns the result; otherwise, it returns the point unchanged.

```scheme
(define safe-move-right (bounded-transform (translate2d 2 0) 10 10))

(safe-move-right 3 4)
; => (5 4)

(safe-move-right 9 4)
; => (9 4), because (11 4) is off the canvas
```

## Source

### Created by

- @colinleach