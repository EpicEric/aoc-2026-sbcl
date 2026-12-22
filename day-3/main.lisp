(defparameter *trees* (make-hash-table :test 'equal))
(defparameter *size* 0)
(loop for line = (read-line *standard-input* nil :eof)
      for y from 0
      until (eq line :eof)
      do (loop for cell across line
               for x from 0
               do (if (eql #\# cell)
                      (setf (gethash (list x y) *trees*) t)))
      finally (setf *size* (+ 1 y)))
(defparameter *squares* 0)
(loop :for xy :being :the :hash-key :of *trees*
      do (loop for x from (+ 1 (first xy))
               for y from (+ 1 (second xy))
               while (and (< x *size*) (< y *size*))
               do (if (and
                       (and (gethash (list x y) *trees*)
                            (gethash (list (first xy) y) *trees*)
                            (gethash (list x (second xy)) *trees*)))
                      (setf *squares* (+ 1 *squares*)))))
(print *squares*)
(defparameter *rotated-squares* 0)
(loop :for xy :being :the :hash-key :of *trees*
      do (loop for rotation from 0
               until (> rotation *size*)
               do (loop for x from (+ 1 (first xy))
                        for y from (+ 1 (second xy))
                        while (and (< x *size*) (< y *size*))
                        do (if (and
                                (and
                                 (gethash (list (- x rotation) (+ y rotation))
                                          *trees*)
                                 (gethash (list (- (first xy) rotation) y)
                                          *trees*))
                                (gethash (list x (+ (second xy) rotation))
                                         *trees*))
                               (setf *rotated-squares*
                                       (+ 1 *rotated-squares*))))))
(print *rotated-squares*)
