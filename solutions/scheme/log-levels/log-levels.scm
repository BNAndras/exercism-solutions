(import (rnrs))

(define (log-level line)
  (let ((fragment (substring line 1 5)))
    (cond
      ((string=? fragment "INFO") "INFO")
      ((string=? fragment "WARN") "WARNING")
      (else "ERROR"))))

(define (message line)
  (let* ((level (log-level line))
         (start (+ 4 (string-length level)))
         (end (string-length line)))
    (substring line start end)))

(define (reformat line)
  (let ((level (log-level line))
        (msg (message line)))
    (string-append msg " (" (string-downcase level) ")")))

(define (short-format line)
    (let* ((level (log-level line))
           (code (cond
                   ((string=? level "INFO") "1")
                   ((string=? level "WARNING") "2")
                   (else "3")))
           (msg (message line)))
      (string-append code ":" msg)))

(define (long-format short-line)
  (let* ((message (substring short-line 2 (string-length short-line)))
         (level (cond
                  ((string=? "1" (substring short-line 0 1)) "INFO")
                  ((string=? "2" (substring short-line 0 1)) "WARNING")
                  (else "ERROR"))))
  (string-append "[" level "]: " message)))
