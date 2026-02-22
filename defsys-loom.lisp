;-*- Mode:Lisp; Package:CL-USER; Base:10 -*-

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;                                                                          ;
;  COPYRIGHT (C) UNIVERSITY OF SOUTHERN CALIFORNIA, 1996                   ; 
;  University of Southern California, Information Sciences Institute       ;
;  4676 Admiralty Way                                                      ;
;  Marina Del Rey, California 90292                                        ;
;                                                                          ;
;  This software was developed under the terms and conditions of Contract  ;
;  No. MDA903 81 C 0335 between the Defense Advanced Research Projects     ;
;  Agency and the University of Southern California, Information Sciences  ; 
;  Institute.  Use and distribution of this software is further subject    ;
;  to the provisions of that contract and any other agreements developed   ;
;  between the user of the software and the University of Southern         ;
;  California, Information Sciences Institute.  It is supplied "AS IS",    ;
;  without any warranties of any kind.  It is furnished only on the basis  ;
;  that any party who receives it indemnifies and holds harmless the       ;
;  parties who furnish and originate it against any claims, demands, or    ;
;  liabilities connected with using it, furnishing it to others or         ;
;  providing it to a third party.  THIS NOTICE MUST NOT BE REMOVED FROM    ;
;  THE SOFTWARE, AND IN THE EVENT THAT THE SOFTWARE IS DIVIDED, IT SHOULD  ;
;  BE ATTACHED TO EVERY PART.                                              ;
;                                                                          ;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
 
(in-package "CL-USER")

;;; DEFSYS.LISP ()

(defvar *http-home-dir* 
    (namestring 
     (truename (make-pathname :directory (pathname-directory *load-truename*)))))

#-:MCL
(setf (logical-pathname-translations "ontosaurus")
  `(("htdocs;**;*.*" ,(format nil "~Ahtdocs/" *http-home-dir*))
    ("htdocs;*.*" ,(format nil "~Ahtdocs/" *http-home-dir*))))
#+:MCL
(setf (logical-pathname-translations "ontosaurus")
  `(("htdocs;**;*.*" ,(format nil "~A:htdocs:**:*.*" *http-home-dir*))))


(make:defsystem loom-ontosaurus
  :source-pathname *http-home-dir*
  :source-extension #-:ACLPC "lisp" #+:ACLPC "lsp"
  :binary-pathname (format nil #+:MCL "~ABIN:~A:~A~@[~A:~]"
			   #-:MCL "~ABIN/~A/~A~@[~A/~]"
			   *http-home-dir*
			   #+:loom2 "loom2"
			   #+:loom3 "loom3"
			   #+:loom4 "loom4"
			   (cond ((member :hpprism *features*)
				  "HP")
				 (t ""))
			   (cond ((member :excl *features*)
				  (cond ((member :ALLEGRO-V5.0.1 *features*) "ACL5.0.1")
					((member :ALLEGRO-V5.0 *features*) "ACL5.0")
					((member :ALLEGRO-V4.3.2 *features*)
					 "ACL4.3.2")
					((member :ALLEGRO-V4.3.1 *features*)
					 "ACL4.3.1")
					((member :ALLEGRO-V4.3 *features*) "ACL4.3")
					((member :ALLEGRO-V4.2 *features*) "ACL4.2")
					((member :ALLEGRO-V4.1 *features*) "ACL4.1")
					(t "ACL")))
				 ((member :lucid *features*)
				  (cond ((member :LCL4.2 *features*) "LCL4.2")
					((member :LCL4.1 *features*) "LCL4.1")
					((member :LCL4.0 *features*) "LCL4.0")
					(t "LCL")))
				 ((member :mcl *features*)
				  (cond ((member :ccl-4 *features*) "MCL4.0")
					((member :ccl-3.9 *features*) "MCL3.9")
					((member :ccl-3 *features*) "MCL3")
					((member :ccl-2 *features*) "MCL2")
					(t "MCL")))
				 ((member :cmu *features*)
				  "CMUCL")
				 (t nil)))
  :initially-do (progn
		  (loom:load-loom-patches :compile-if-needed-p t)
		  (loom:unset-features :emit-match-stars :emit-classify-dots
				       :display-match-changes)
		  (http:add-realm :browser :basic)
		  (http:add-groups :browser :browse :edit :load :save :hack)
		  (http:restore-authentication-data :if-does-not-exists nil)
		  (unless (find-package "HTTP-USER")
		    (defpackage HTTP-USER (:use "HTTP" "CL" "HTML2" "URL" "WWW-UTILS"))))
  :components
    ((:module cl-http-support
        :source-pathname ""
        :components ((:file "cl-http-bug-fixes")
		     (:file "form-enhancements" :depends-on ("cl-http-bug-fixes"))
		     ))
     (:module loom-support
	      :source-pathname ""
	      :components ((:file "loom-bug-fixes")
			   (:file "loom-interface")
			   )
	      :depends-on (cl-http-support))
     (:module utility
        :source-pathname ""
	:components ((:file "variables")
		    (:file "macros" :depends-on ("variables"))
		    (:file "edit-lock" :depends-on ("variables"))
		    #-:loom4
		    (:file "regex")
		    (:file "general-utilities"
			   :depends-on ("macros" "variables" #-:loom4 "regex"
						 "edit-lock"))
		    (:file "script" :depends-on ("macros" "variables"))
		    (:file "forms-utilities"
			   :depends-on ("macros" "variables" "edit-lock"))
		    (:file "preferences"
			   :depends-on ("macros" "variables"))
		    (:file "preference-data"
			   :depends-on ("macros" "variables")))
	      :depends-on (cl-http-support loom-support))
     (:module control
	      :source-pathname ""
	      :components ((:file "top-window")
			   (:file "bookmarks"))
	      :depends-on (utility))
     (:module browse
	      :source-pathname ""
	      :components ((:file "browse-instance")
			   (:file "browse-tbox")
			   (:file "browse-context")
			   (:file "browse-any"))
	      :depends-on (loom-support utility))
     (:module edit
	      :source-pathname ""
	      :components ((:file "edit-instance")
			   (:file "edit-concept")
			   (:file "edit-relation")
			   (:file "edit-context")
			   (:file "edit-tuples"))
	      :depends-on (loom-support utility))
     (:module query
	      :source-pathname ""
	      :components ((:file "query-forms"))
	      :depends-on (loom-support utility))
     (:module files
	      :source-pathname ""
	      :components ((:file "data-file-upload")
			   (:file "submit-files")
			   (:file "view-files"))
	      :depends-on (loom-support utility))
     (:module merge
	      :source-pathname ""
	      :components ((:file "dwim-symbols")
			   (:file "working-notes" :depends-on ("dwim-symbols"))
			   (:file "translation-table"
				  :depends-on ("dwim-symbols" "working-notes"))
			   (:file "merge-concept")
			   (:file "export-concept"
				  :depends-on ("translation-table")))
	      :depends-on (loom-support utility))
     (:module java
	      :source-pathname ""
	      :components ())
     (:module url
         :source-pathname ""
         :components ((:file "url"))
	 :depends-on (edit browse query control))
     (:module patch
         :source-pathname ""
         :components ((:file "ontosaurus-1-8-patches"))
	 :depends-on (url edit browse query java))
     )
    :finally-do (progn
		  (funcall (intern "READ-PREFERENCE-FILES" "HTTP-USER"))
		  )
   :depends-on ( #+ignore loom))


