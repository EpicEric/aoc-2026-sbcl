(ql:quickload "alexandria")
(ql:quickload "cl-ppcre")
(ql:quickload "str")
(defun put-digit (digit display)
  "Add a digit to the end of the display"
  (if (= display 0) (parse-integer digit) (parse-integer (format nil "~d~a" display digit))))
(defun mul-digit (digit display)
  "Multiply the display by the digit"
  (* display (parse-integer digit)))
(defun div-digit (digit display)
  "Divide the display by the digit"
  (floor display (parse-integer digit)))
(defun sub-digit (orig new display)
  "Substitute one digit in the display by another"
  (parse-integer (str:replace-all orig new (format nil "~d" display))))
(defun oct-display (display)
  "Replace the display with its octal representation"
  (parse-integer (format nil "~o" display)))
(defun bskp-display (display)
  "Remove the last digit of the display"
  (floor display 10)) 
(defparameter *buttons* '())
(ppcre:do-register-groups
  (first second third fourth fifth sixth)
  ("\\[(?:(\\d+)|(?:\\*(\\d+))|(?:/(\\d+))|(?:(\\d+)->(\\d+))|(oct)|(?:bksp))\\]" (read-line *standard-input*))
  (if (null first) (if (null second) (if (null third) (if (null fourth) (if (null sixth) (setf *buttons* (push #'bskp-display *buttons*)) (setf *buttons* (push #'oct-display *buttons*))) (setf *buttons* (push (alexandria:curry #'sub-digit fourth fifth) *buttons*))) (setf *buttons* (push (alexandria:curry #'div-digit third) *buttons*))) (setf *buttons* (push (alexandria:curry #'mul-digit second) *buttons*))) (setf *buttons* (push (alexandria:curry #'put-digit first) *buttons*))))
(defparameter *combinations* (make-hash-table))
(setf (gethash 0 *combinations*) '(0))
(dotimes (i 3) (dolist (display (gethash i *combinations*)) (dolist (button *buttons*)
  (let ((result (funcall button display)))
    (push result (gethash (+ i 1) *combinations*))))))
(print (reduce '+ (remove-duplicates (reduce 'union (loop :for v :being :the :hash-value :of *combinations* :collect v)))))
(defparameter *stack* '(0))
(defparameter *all-combos* '())
(loop until (atom *stack*)
      do (let
           ((new-stack '()))
           (dolist (display *stack*) (dolist (button *buttons*)
             (let ((result (funcall button display)))
               (if (and (< result 10000) (not (position result *all-combos*)))
                 (let () (push result *all-combos*)
                  (push result new-stack))))))
           (setf *stack* new-stack)))
(print (reduce '+ *all-combos*))
