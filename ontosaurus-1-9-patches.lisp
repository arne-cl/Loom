;;;-*- Mode: Lisp; Package: (HTTP-USER (:use HTTP CL)) -*-
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;
;;;   THIS IS A ONTOSAURUS PATCH FILE
;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;
;;;  Use of this file:
;;;       This file should replace your existing ontosaurus-1-9-patches.lisp
;;;       file in the ontosaurus source hierarchy.
;;;
;;;       Alternately, you can load this at startup into an existing
;;;       Ontosaurus application.
;;;

(in-package "HTTP-USER")

;;; BEGINNING OF ONTOSAURUS 1.9 PATCHES ----------------------------------------- ;

(eval-when #+(or :CLTL2 :ANSI)(:load-toplevel :execute :compile-toplevel)
	   #-(or :CLTL2 :ANSI)(:load :eval :compile)
  (set-dispatch-macro-character #\# #\u  #'http::sharp-sign-u-reader-helper))

;;; Patch Ontosaurus1-9-1  7/22/2003
;;; Fix printing of values.

#+:loom4
(defun format-unit (value stream unitFormat)
  (cond ((not (loom::extended-number-p value))  ;; Was: ms::dim-number-p
	 (html:fast-format stream "~S" value))
	((consp unitFormat)
	 (ms::print-formatted-dim (ms:dim-value value (first unitFormat))
				  (first unitFormat)
				  (second unitFormat)
				  stream))
	(unitFormat
	 (ms::print-formatted-dim (ms:dim-value value unitFormat)
				  unitFormat
				  nil
				  stream))
	(t (html:fast-format stream "~S" value))))

#+:loom4
(defun write-value (value stream formatString unitFormat)
  (if formatString
    (if unitFormat
      (format stream formatString (format-unit value nil unitFormat))
      (format stream formatString value))
    (progn (when (symbolp value) (write-char #\' stream))
	   (if unitFormat
	     (format-unit value stream unitFormat)
	     (write value :stream stream)))))

;;; Patch Ontosaurus1-9-2  7/22/2003
;;; Fix printing of values.

(defun write-value (value stream formatString #+:loom4 unitFormat)
  (let ((valueString 
	 #+:loom4
	 (if formatString
	   (if unitFormat
	     (format nil formatString (format-unit value nil unitFormat))
	     (format nil formatString value))
	   (if unitFormat
	     (format-unit value nil unitFormat)
	     (html:fast-format nil "~S" value))))
	 #-:loom4
	(if formatString
	  (format nil formatString value)
	  (html:fast-format nil "~S" value)))
    (cond ((loom::extended-number-p value)
	   (write-string valueString stream))
	  ((or (typep value 'LOOM::CLOS-INSTANCE)
	       (typep value 'LOOM::DB-INSTANCE))
	   (write-string valueString stream))
	  ((symbolp value)
	   (write-char #\' stream)
	   (html:write-string-quoting-specials valueString stream))
	  (t
	   (html:write-string-quoting-specials valueString stream)))))

;;; Patch Ontosaurus1-9-3  7/22/2002
;;; 



;;; END OF ONTOSAURUS 1.9 PATCHES ----------------------------------------------- ;

(in-package "HTTP-USER")

(setf *loom-http-patch-level* 2)




