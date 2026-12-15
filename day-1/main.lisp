(defparameter *ids* (make-hash-table :test 'equal))

(loop for line = (read-line *standard-input* nil :eof)
      until (eq line :eof)
      do (
          setf
                (gethash line *ids*)
                (+ 1 (gethash line *ids* 0))
)) 

(defparameter *sorted-ids* (list))

(loop :for k :being :the :hash-key :using (hash-value v) :of *ids*
           :do (push (list k v) *sorted-ids*)
)

(print (reduce '* 
                (map 'list
                     (lambda (it) (parse-integer (first it)))
                     (subseq (sort (copy-seq *sorted-ids*) #'> :key #'second) 0 3))))

(print (reduce '* 
                (map 'list
                     (lambda (it) (parse-integer (first it)))
                     (subseq (sort (copy-seq *sorted-ids*) #'< :key #'second) 0 3))))
