(defmacro loom-prompt ()
  (let ((lname (find-symbol "NAME" "LOOM"))
	(lkb (find-symbol "*KNOWLEDGE-BASE*" "LOOM"))
	(lcxt (find-symbol "*CONTEXT*" "LOOM")))
    (cond ((and lname lcxt)
	   `(setq tpl:*prompt*
	      #'(lambda (stream process focus stepping break-level
			 continuable inspecting package-name
			 command-number)
		  (declare (ignore process focus command-number))
		  (fresh-line stream)
		  (if stepping
		      (format stream "[step] ")
		    (when break-level
		      (format stream "[~D~@[c~*~]~@[i~*~]]"
			      break-level continuable inspecting)))
		  (format stream "~A:~A> " package-name (,lname ,lcxt)))) )
	  ((and lname lkb)
	   `(setq tpl:*prompt*
	      #'(lambda (stream process focus stepping break-level
			 continuable inspecting package-name
			 command-number)
		  (declare (ignore process focus command-number))
		  (fresh-line stream)
		  (if stepping
		      (format stream "[step] ")
		    (when break-level
		      (format stream "[~D~@[c~*~]~@[i~*~]]"
			      break-level continuable inspecting)))
		  (format stream "~A:~A> " package-name (,lname ,lkb)))) )
	  (t `(warn "LOOM must be loaded for this to work"))) ))
