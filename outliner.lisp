;;; -*- mode: LISP; Syntax: Common-lisp; Package: LOOM; Base: 10. -*-

(in-package "LOOM")

(export '(print-concept-outline print-context-list print-relation-graph
	  print-hierarchical-outline))

(defun print-concept-outline (conceptOrName &key (stream t)
						 (direction :down)
	                                         (separator ": ")
						 (expand-duplicates-p t)
						 raw-p)
  
  "Print an outline of `conceptOrName' and all of its hierarchy to
`:stream'.  `:stream' defaults to T, the standard output.  The hierachy
direction is contolled by `:direction', which defaults to :DOWN -
meaning subconcepts will be shown.  If set to :UP, then superconcepts
will be shown instead.
   Other options are `:separator', which is a string used to indent each
lower levels of the hierarchy.  `conceptOrName' can be either a concept
or a relation or its name.  The string `...*' will be printed after a concept
if it has already been expanded and `:expand-duplicates-p' is NIL.
(Default = T).  The option `:raw-p' (Loom 4.0) determines whether all concepts
(if non-NIL) or only user-defined and named concepts (if NIL) are printed.
  Print-Concept-Outline respects the Common Lisp printer control variables:
     *print-length*     Controls number of items printed at any level
     *print-depth*      Controls the number of levels printed
"
  (print-hierarchical-outline 
   (or (get-concept conceptOrName :no-error-p t)
       (get-relation conceptOrName :no-error-p t)
       (get-concept conceptOrName)	; repeat for error
       )
   #+:loom4 (if (eq direction :down)
	      #'(lambda (concept)
		  (get-subrelations concept :direct-p t
				    :raw-p raw-p))
	      #'(lambda (concept)
		  (get-superrelations concept :direct-p t
				      :raw-p raw-p)))
   #-:loom4 (if (eq direction :down)
	      (if raw-p
		#'loom::sub-concepts
		#'(lambda (concept)
		    (get-subrelations concept :direct-p t)))
	      (if raw-p
		#'loom::super-concepts
		#'(lambda (concept)
		    (get-superrelations concept :direct-p t))))
   :stream stream
   :separator separator
   :expand-duplicates-p expand-duplicates-p) )

(defun print-relation-graph (instanceOrName relationOrName
			     &key (stream t)
				  (separator ": ")
				  (expand-duplicates-p NIL))
  
  "Print a graph of `instanceOrName' following the relation `relationOrName'
transitively.   Output is directed to `:stream'.  `:stream' defaults to T, the
standard output. 
   Other options are `:separator', which is a string used to indent each
lower levels of the hierarchy.  `instanceOrName' can be either an instance
or its name.  `relationOrName' can be either a relation or its name.
The string `...*' will be printed after a concept
if it has already been expanded and `:expand-duplicates-p' is NIL.
(Default = NIL).
  PRINT-RELATION-GRAPH respects the Common Lisp printer control variables:
     *print-length*     Controls number of items printed at any level
     *print-depth*      Controls the number of levels printed
"
  (print-hierarchical-outline instanceOrName
                              #'(lambda (instance)
                                   (get-values instance relationOrName))
                              :stream stream
                              :separator separator
                              :expand-duplicates-p expand-duplicates-p) )

(defun print-hierarchical-outline (instanceOrName successorFunction
				   &key (stream t)
					(separator ": ")
					(expand-duplicates-p NIL)
					(display-name-function #'loom::name))
  
"Print an outline of `instanceOrName' and its transitive graph following
`successorFunction'.  `successorFunction' is a function of one argument
which returns a list of successors to be graphed.
   Output is sent to `:stream'.  `:stream' defaults to T,
the standard output.
   Other options are `:separator', which is a string used to indent each
lower levels of the hierarchy.  `instanceOrName' can be either an instance
(including concepts or relations) or its name.  The string `...*' will be
printed after a instance if it has already been expanded and `:expand-duplicates-p'
is NIL.  (Default = NIL for safety with circular graphs).
   `:display-name-function' specifies the function used to generate a display
string for sorting an printing of the objects.  The default is #'loom::name.
   This function respects the Common Lisp printer control variables:
     *print-length*     Controls number of items printed at any level
     *print-depth*      Controls the number of levels printed
"
  (let ((already-visited-ht (if expand-duplicates-p
			      NIL
			      (make-hash-table))))
    (labels ((format-indented (n object &optional suffix)
	       (loop repeat n do (write-string separator stream))
	       (princ object stream)
               (when suffix (write-string suffix stream))
               (terpri stream))
	     (print-item-and-subs (item level)
	       (if (and (not expand-duplicates-p)
			(gethash item already-visited-ht))
		   (format-indented level (funcall display-name-function item) "...*")
		   (progn 
		     (format-indented level (funcall display-name-function item))
		     (unless expand-duplicates-p
		       (setf (gethash item already-visited-ht) T))
		     (loop with sublevel = (1+ level)
			 for subitem in (sort (funcall successorFunction item)
					      #'string-lessp
					      :key display-name-function)
			 as count upfrom 0
			 when (and *print-length* (>= count *print-length*))
			 do (format-indented level "...")
			    (loop-finish)
			 when (and *print-level* (>= sublevel *print-level*))
			 do (format-indented sublevel "...")
			    (loop-finish)
			 else do (print-item-and-subs subitem sublevel))))))
      (if (or (eql *print-level* 0) (eql *print-length* 0))
	  (format stream "...")
	  (print-item-and-subs (get-instance InstanceOrName :error-p t) 0))
      (values))))


(defun print-context-list (&key (context *context*)
			  (partition :concepts)
			  (stream t))
  "Prints an alphabetic listing of the `:partition' of `:context' on `:stream'.
The defaults are the :concepts partition of the current context on stream T.
This function respects the CommonLisp variable *print-length*."
  (if *print-length*
      (loop for object in (sort (list-context context :partitions partition)
				#'string-lessp :key #'loom::name)
	  as count upfrom 1
	  when (> count *print-length*)
  	    do (format stream "...~%")
	       (loop-finish)
	  do (format stream "~A~%" (object-name object)))
    (loop for object in (sort (list-context context :partitions partition)
			      #'string-lessp :key #'loom::name)
	do (format stream "~A~%" (object-name object)))) )

