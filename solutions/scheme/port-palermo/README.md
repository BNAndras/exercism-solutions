# Port of Palermo

Welcome to Port of Palermo on Exercism's Scheme Track.
If you need help running the tests or submitting your code, check out `HELP.md`.
If you get stuck on the exercise, check out `HINTS.md`, but try and solve it without using those first :)

## Introduction

## Symbols

A *symbol* is a name used as a value.
It looks like a variable name, such as `apple` or `in-stock`, but its value is just that name.

Symbols are useful wherever a value is one of a fixed set of names, like an enum in other languages.

### Quoting

A name on its own is a variable: Scheme looks up the value it names.
A quote mark `'` before a name stops Scheme from looking it up, and gives the symbol instead.

```scheme
(define color 'red)

color   ; => red, the value of the variable color
'color  ; => color, the symbol itself
```

`'x` is short for `(quote x)`.
It is the same quote mark that writes a list literally, so a quoted list can hold symbols:

```scheme
'(red green blue)        ; => (red green blue)
(car '(red green blue))  ; => red
```

Symbols are case-sensitive, so `'apple` and `'Apple` are different symbols.

`symbol?` tests whether a value is a symbol.
A symbol is not a string:

```scheme
(symbol? 'apple)   ; => #t
(symbol? "apple")  ; => #f
```

### Comparing symbols

Scheme keeps only one copy of each symbol in memory, so two symbols with the same name are the same *object*: one value, in one place.
`eq?` tests whether two values are the same object, which makes it the usual way to compare symbols:

```scheme
(eq? 'apple 'apple)   ; => #t
(eq? 'apple 'orange)  ; => #f
```

Two strings with the same characters are usually *different* objects, so keep using `string=?` for strings.

### Converting between symbols and strings

`symbol->string` returns the name of a symbol as a string, and `string->symbol` returns the symbol with a given name:

```scheme
(symbol->string 'apple)   ; => "apple"
(string->symbol "apple")  ; => apple
```

So to look at the characters of a symbol, convert it to a string first, and use the string procedures.

## Instructions

The port of Palermo is a busy harbor, with a lot of ships coming and going.
For a long time it has used a manual system to keep track of the ships in the harbor.
That system makes a lot of mistakes, so the harbor chief has decided to replace it with a computer system.
The chief has hired you to write it.

The system has to handle identifiers for ports and for ships.
The system compares identifiers, but never changes them, so it stores them as symbols.

## 1. Create the identifier for Palermo

The identifier of a port is the first four letters of its name, in uppercase.

Define `palermo-identifier` as the identifier of the port of Palermo, the symbol `PALE`:

```scheme
palermo-identifier
; => PALE
```

## 2. Get the identifiers of other ports

The system also handles other ports, and should work out their identifiers from their names.

Define the `port-identifier` procedure, which takes the name of a port as a string, `name`, and returns its identifier as a symbol.
The name may be in any case, and always has at least four letters.

```scheme
(port-identifier "Hamburg")
; => HAMB
```

## 3. Find the cargo of a ship

The identifier of a ship is a symbol made of two parts: three uppercase letters for the cargo the ship carries, then three digits that are unique to the ship.

Define the `ship-cargo` procedure, which takes the identifier of a ship, `ship-id`, and returns its cargo as a symbol:

```scheme
(ship-cargo 'OIL123)
; => OIL
```

## 4. Decide which terminal a ship should dock at

The port has two terminals.
A ship carrying oil (`OIL`) or gas (`GAS`) docks at terminal `A`, and every other ship docks at terminal `B`.

Define the `terminal` procedure, which takes the identifier of a ship, `ship-id`, and returns the terminal as a symbol:

```scheme
(terminal 'OIL123)
; => A

(terminal 'CAR786)
; => B
```

## 5. Check a port identifier

Data from other ports sometimes has mistakes in it.

Define the `valid-identifier?` predicate, which takes any value, `value`.
It returns `#t` if the value is a symbol of exactly four characters, with no lowercase letters, and `#f` otherwise.

```scheme
(valid-identifier? 'PALE)
; => #t

(valid-identifier? "PALE")
; => #f

(valid-identifier? 'Pale)
; => #f
```

## Source

### Created by

- @colinleach