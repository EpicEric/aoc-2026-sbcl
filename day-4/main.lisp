(defun try-to-match-barcode (barcode length)
  "Returns whether the barcode can be written with the given length of instructions"
  (let ((instructions (make-list length)) (result t))
    (loop for char across barcode
          for i from 0
          do (let ((instruction (nth (mod i length) instructions)))
               (if (null instruction)
                   (if (not (eql char #\?))
                       (setf (nth (mod i length) instructions) char))
                   (if (not (or (eql char instruction) (eql char #\?)))
                       (setf result nil)))))
    result))
(defun instruction-length (barcode)
  "Returns the minimum amount of instructions to print the barcode"
  (if (equal barcode "")
      0
      (loop for i from 1
            when (try-to-match-barcode barcode i) return i)))
; Part 1
;(print
; (loop for line = (read-line *standard-input* nil :eof)
;       until (eq line :eof)
;       sum (instruction-length line) into total
;       finally (return total)))
; Part 2
(print
 (instruction-length
  (apply #'concatenate 'string
   (loop for line = (read-line *standard-input* nil :eof)
         until (eq line :eof)
         collect line))))
