(defparameter *waypoints* (list #\r #\o #\y #\g #\b #\v))
(defparameter *program* (read-line *standard-input*))
(defparameter *curr-pos* 0)
(defparameter *prev* #\r)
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
           (setf *prev* char)))
(print *curr-pos*)
