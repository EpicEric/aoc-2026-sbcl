(defparameter *waypoints* (list #\r #\o #\y #\g #\b #\v))
(defparameter *program* (read-line *standard-input*))
(defparameter *curr-pos* 0)
(defparameter *prev* #\r)
(defparameter *counts* (make-hash-table))
(loop for char across *program*
      do (let* ((curr (position *prev* *waypoints*))
                (pos (position char *waypoints*)))
           (setf *curr-pos*
                   (+ *curr-pos*
                      (if (eq pos curr)
                          6
                          (if (> 0 (- pos curr))
                              (+ 6 (- pos curr))
                              (- pos curr)))))
           (setf *prev* char)
           (setf (gethash char *counts*) (+ 1 (gethash char *counts* 0)))))
(print *curr-pos*)
(print
 (-
  (* 6
     (loop :for v :being :the :hash-value :of *counts*
           sum v into total
           finally (return total)))
  5))
