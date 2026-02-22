;;; -*- Mode: LISP; Syntax: Common-lisp; Package: LOOM; Base: 10. -*-
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;                                                                             ;
; (c) Copyright 1998, 2003-2004 University of Southern California             ;
;                       All rights reserved.                                  ;
;                                                                             ;
;                               LICENSE                                       ;
;                                                                             ;
;  1) The "SOFTWARE", below, refers to the LOOM software (in either           ;
;     source-code, or binary form) and a "work based on the SOFTWARE"         ;
;     means a work based on either the SOFTWARE, on part of the SOFTWARE,     ;
;     or on any derivative work of the SOFTWARE under copyright law:          ;
;     that is, a work containing all or a portion of the SOFTWARE             ;
;     either verbatim or with modifications.  Each licensee is                ;
;     addressed as "you" or "LICENSEE".                                       ;
;                                                                             ;
;  2) The University of Southern California on behalf of its Information      ;
;     Sciences Institute having an address of 4676 Admiralty Way, Suite       ;
;     1001, Marina del Rey, CA 90292 is the copyright holder in the           ;
;     SOFTWARE.  The copyright holder reserve all rights except those         ;
;     expressly granted to the LICENSEE herein and U.S. Government            ;
;     license rights.                                                         ;
;                                                                             ;
;  3) A copy or copies of the SOFTWARE may be given to others, if you         ;
;     meet the following conditions:                                          ;
;                                                                             ;
;     a) Copies in source code must include the copyright notice and this     ;
;        license.                                                             ;
;                                                                             ;
;     b) Copies in binary form must include the copyright notice and          ;
;        this license in the documentation and/or other materials             ;
;        provided with the copy.                                              ;
;                                                                             ;
;  4) All advertising materials, journal articles and documentation           ;
;     mentioning features derived from or use of the SOFTWARE must            ;
;     display the following acknowledgement:                                  ;
;                                                                             ;
;     "This product includes software developed by and/or derived from        ;
;     the LOOM project (http://www.isi.edu/isd/LOOM/LOOM-HOME.html)."         ;
;                                                                             ;
;     In the event that the product being advertised includes an intact       ;
;     distribution (with copyright and license included) then this            ;
;     clause is waived.                                                       ;
;                                                                             ;
;  5) You are encouraged to package modifications to the SOFTWARE             ;
;     separately, as patches to the SOFTWARE.                                 ;
;                                                                             ;
;  6) If you modify a copy or copies of the SOFTWARE or any portion of        ;
;     it, thus forming a work based on the SOFTWARE, and give a copy or       ;
;     copies of such work to others, either in source code or binary          ;
;     form, you must meet the following conditions:                           ;
;                                                                             ;
;     a) The SOFTWARE must carry prominent notices stating that you           ;
;        changed specified portions of the SOFTWARE.                          ;
;                                                                             ;
;     b) The SOFTWARE must display the following acknowledgement:             ;
;                                                                             ;
;        "This product includes software developed by and/or derived from     ;
;        the LOOM Project (http://www.isi.edu/isd/LOOM/LOOM-HOME.html) to     ;
;        which the U.S. Government retains certain rights."                   ;
;                                                                             ;
;  7) LICENSEE AGREES THAT THE EXPORT OF GOODS AND/OR TECHNICAL DATA FROM     ;
;     THE UNITED STATES MAY REQUIRE SOME FORM OF EXPORT CONTROL LICENSE       ;
;     FROM THE U.S. GOVERNMENT AND THAT FAILURE TO OBTAIN SUCH EXPORT         ;
;     CONTROL LICENSE MAY RESULT IN CRIMINAL LIABILITY UNDER U.S. LAW.        ;
;                                                                             ;
;  8) Portions of the SOFTWARE resulted from work developed under a           ;
;     U.S. Government contract and are subject to the following license:      ;
;     the Government is granted for itself and others acting on its           ;
;     behalf a paid-up, nonexclusive, irrevocable worldwide license in        ;
;     this SOFTWARE to reproduce, prepare derivative works, and perform       ;
;     publicly and display publicly.                                          ;
;                                                                             ;
;  9) The SOFTWARE was prepared, in part, as an account of work sponsored     ;
;     by an agency of the United States Government.  Neither the United       ;
;     States, nor the University of Southern California, nor any of their     ;
;     employees, makes any warranty express or implied, or assumes any        ;
;     legal liability or responsibility for the accuracy, completeness,       ;
;     or usefulness of any information, apparatus, product, or process        ;
;     disclosed, or represents that its use would not infringe privately      ;
;     owned rights.                                                           ;
;                                                                             ;
;  10) IN NO EVENT WILL THE UNITED STATES OR THE UNIVERSITY OF SOUTHERN       ;
;      CALIFORNIA BE LIABLE FOR ANY DAMAGES, INCLUDING DIRECT, INCIDENTAL,    ;
;      SPECIAL, OR CONSEQUENTIAL DAMAGES RESULTING FROM EXERCISE OF THIS      ;
;      LICENSE AGREEMENT OR THE USE OF THE SOFTWARE.                          ;
;                                                                             ;
;  11) THIS SOFTWARE IS PROVIDED BY THE UNIVERSITY OF SOUTHERN CALIFORNIA     ;
;      "AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT      ;
;      LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY, AND FITNESS     ;
;      FOR A PARTICULAR PURPOSE OR USE ARE DISCLAIMED.  THE UNIVERSITY OF     ;
;      SOUTHERN CALIFORNIA MAKES NO REPRESENTATION THAT THE SOFTWARE,         ;
;      MODIFICATIONS, ENHANCEMENTS OR DERIVATIVE WORKS THEREOF, WILL NOT      ;
;      INFRINGE ANY PATENT, COPYRIGHT, TRADE SECRET OR OTHER PROPRIETARY      ;
;      RIGHT.                                                                 ;
;                                                                             ;
;                                END OF LICENSE                               ;
;                                                                             ;
;   Permission to use, copy, modify, and distribute this software and its     ;
;   documentation in source and binary forms for non-commercial purposes      ;
;   and without fee is hereby granted, provided that this notice              ;
;   be reproduced in any copy or modification thereof, and that               ;
;   any documentation, advertising materials, and other materials related     ;
;   to such distribution and use acknowledge that the software was            ;
;   developed by the University of Southern California, Information           ;
;   Sciences Institute.  The name of the University may not be used to        ;
;   endorse or promote products derived from this software without            ;
;   specific prior written permission.                                        ;
;                                                                             ;
;   THE UNIVERSITY OF SOUTHERN CALIFORNIA MAKES NO REPRESENTATIONS ABOUT THE  ;
;   SUITABILITY OF THIS SOFTWARE FOR ANY PURPOSE.  THIS SOFTWARE IS PROVIDED  ;
;   "AS IS" AND WITHOUT ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING,         ;
;   WITHOUT LIMITATION, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND         ;
;   FITNESS FOR A PARTICULAR PURPOSE.                                         ;
;                                                                             ;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;
;;;   THIS IS A LOOM PATCH FILE
;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;
;;;  Use of this file:
;;;       This file should replace your existing loom-patches.lisp
;;;       file in the patch directory of your loom source hierarchy.
;;;       You may need to rename this file to "loom-patches.lisp".
;;;       That will allow the load-loom.lisp and compile-loom.lisp
;;;       files to get the most current version.
;;;
;;;       Alternately, you can load this at startup into an existing
;;;       Loom application.
;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;


(in-package "LOOM") 


#+TI(eval-when (eval load compile)
      (defparameter inhibitRedefinitionWarningsP TICL::inhibit-fdefine-warnings)
      (unless TICL::inhibit-fdefine-warnings 
	(setq TICL::inhibit-fdefine-warnings :just-warn)))

#+:LUCID(eval-when (eval load compile)
           (defparameter inhibitRedefinitionWarningsP USER::*redefinition-action*)
	   (setq USER::*redefinition-action* nil))

#+:EXCL(eval-when #-:allegro-v4.1(eval load compile)
                  #+:allegro-v4.1(:execute :load-toplevel :compile-toplevel)
	  (defparameter inhibitRedefinitionWarningsP EXCL::*redefinition-warnings*)
	  (setq EXCL::*redefinition-warnings* nil))

#+:MCL(eval-when (:execute :load-toplevel :compile-toplevel)
	(defparameter inhibitRedefinitionWarningsP CCL::*warn-if-redefine*)
	(setq CCL::*warn-if-redefine* nil))

;;; BEGINNING OF LOOM 2.1 PATCHES -------------------------------------------- ;

(eval-when (eval compile load) 
  (set-dispatch-macro-character #\# #\L #'trace-char-reader)
  ) ;; end eval-when

;;; Patch 2-1-1    11/4/93
;;; Special case to allow equality tests to ignore domain & range

(defun check-argument-type (argument concept)
  ;; Make sure "argument" is a subconcept of "concept";
  (or (eql concept *thing*)
      (and (intrinsic-concept argument)
           (subconcept-p (intrinsic-concept argument) concept))   ; Quicker 
      (let ((types (find-type&residue-features argument)))
        (if (consp types)      ; NB Incoherent
          (loop for type in types thereis (subconcept-p type concept))
          (subconcept-p types concept)))) )

(defun run-time-apply-predicate (relation arguments)
  ;; Referenced by "form-n-ary-test";
  ;; Apply the predicate for "relation" to "arguments" after checking for
  ;;   valid domain and range;
  ;; Designed to evaluate everything at run-time;
  ;; TO DO: FIRST CHECK CAN BE ELIMINATED IF QUERIES USE DOMAIN GENERATORS
  ;;        FOR RELATION!
  (unless (typep relation 'TBOX-RELATION)      ; TAR 10/8/93
    (return-from run-time-apply-predicate nil))
  (when (and (temporal-p relation)      ; TAR 10/8/93
             (not (boundp '*query-world-time-suffix*)))
    (inform "Temporal relation ~S called outside a temporal context" relation)
    (return-from run-time-apply-predicate nil))
  (let ((symbol (predicate-symbol relation))
        (nArgs (length arguments))
        compiledPredicate)
    (flet ((help-check-argument-type ()        ; TAR 9/27/93
             ;; KLUDGE:  Domain and range tests screw up with equality
             ;;    predicates, so disable them until we fix built-in ontology;
             (or (eq relation (loom-constant same-as))    ; KLUDGE ; TAR 11/3/93
                 (eq relation (loom-constant =))          ; KLUDGE ; TAR 11/3/93
                 (and (= (arity relation) nArgs)        ; TAR 9/27/93
                      (check-argument-type (car (last arguments))
                                           (implied-range relation))
                      (if (= nArgs 2)
                        (check-argument-type (first arguments)
                                             (implied-domain relation))
                        (loop for arg in (butlast arguments)
                              as domain in (implied-domain relation)
                              always (check-argument-type arg domain)))))))
      (unless (help-check-argument-type)
        (return-from run-time-apply-predicate nil))
      (cond
       ((primitive-n-ary-relation-p relation)
        (tuple-satisfies-relation-p arguments relation))
       ((setq compiledPredicate (get symbol :loom-compiled-predicate))
        (apply compiledPredicate arguments))
       ((relation-is-single-valued-p relation)      ; TAR 9/27/93.  Removed
        (equal (car (last arguments))           ; list-of below.
               (apply symbol (butlast arguments))))
       (t					; use function
        (member (car (last arguments))
                (apply symbol (butlast arguments)) :test #'equal))) )))

(defun run-time-apply-role-predicate (relation argument1 argument2)
  ;; Called by "probe-binary-tuple-p";
  ;; Apply the predicate for "relation" to "argument1" and "argument2";
  ;; Designed to evaluate everything at run-time;
  (let ((symbol (predicate-symbol relation))
	compiledPredicate)
    (flet ((help-check-argument-type ()        ; TAR 9/27/93
             ;; KLUDGE:  Domain and range tests screw up with equality
             ;;    predicates, so disable them until we fix built-in ontology;
             (or (eq relation (loom-constant same-as))    ; KLUDGE ; TAR 11/3/93
                 (eq relation (loom-constant =))          ; KLUDGE ; TAR 11/3/93
                 (and (check-argument-type argument2
                                           (implied-range relation))
                      (check-argument-type argument1
                                           (implied-domain relation))))))
    (unless (help-check-argument-type)          ;TAR 9/27/93
      (return-from run-time-apply-role-predicate nil))
    (cond ((setq compiledPredicate (get symbol :loom-compiled-predicate))
	   (funcall compiledPredicate argument1 argument2))
          ((role-is-single-valued-p relation)   ; TAR 9/27/93.  Removed
           (equal argument2 (funcall symbol argument1)))  ; list-of below.
          (t 
	   (member argument2	; use function
		   (funcall symbol argument1) :test #'equal))) )))

;;; Patch 2-1-2    11/4/93
;;; Add policy validation code;

(defun creation-policy (&optional policy)
  "Set the creation policy of the current context to `policy'.  Legal values are
:classified-instance, :lite-instance, or :clos-instance.  If `policy' is null or
invalid return the creation policy of the current context."
  (when policy
    (if (member policy '(:classified-instance :lite-instance :clos-instance))
      (setf (instantiation-class *context*)
            (compute-instantiation-class *context* policy))
      (progn
        (complain "The creation policy ~S is not one of ~S"
                  policy
                  '(:classified-instance :lite-instance :clos-instance))
        (setf policy nil) )))               ; to return current policy
    ;; return the new current policy:
  (or policy
      (compute-instantiation-policy (instantiation-class *context*))) )

;;; Patch 2-1-3    11/8/93
;;; Reinitialize instance when it is recycled.

(defun define-kb (name parentKbs &key path-name package-name creation-policy
                       export-names-p)
  ;; Create a new knowledge base called "name";
  ;; Keyword options are ":path-name", ":package", and ":export-names-p."
  (setq name (validate-kb-name name))
  (let* ((oldKB (find-kb name))
         (identifier (intern name "LOOM"))
         (homeContext (get-context 'BUILT-IN-THEORY))
         (redefiningCurrentKBp (and oldKB
                                    (member *context* (contexts oldKB))))
	 (newKB (or oldKb
                    (create identifier 'KNOWLEDGE-BASE
                            :context homeContext
                            :clos-instance-p t))))
    (when export-names-p
      (grumble "The `export-names-p' option for knowledge bases is obsolete.
Call the function `export-knowledge-base-names' to export the names of
instances in all contexts of a knowledge base."))
    ;; destroy old knowledge base and its children recursively if
    ;;    an old knowledge base with the same name exists
    (when oldKB
      (destroy-kb oldKB)
    ;; Note that since we recycle an old destroyed KB, we need to rerun
    ;;   the initialization code to set things up properly;     ;tar 11/8/93
      (coerce&initialize-clos-instance newKB identifier homeContext))
    ;; assure that "parentKbs" is a list:
    (when (not (listp parentKbs))
      (setq parentKbs (list parentKbs)))
    
    (setf (name newKB) name)
    ;; record the package associated with this knowledge base
    (when package-name                                                     
      (setq package-name                                                
	    (if (symbolp package-name)
              (symbol-name package-name)   
              (string-upcase package-name))))                  
    (setf (kb-package-name newKB) (or package-name
                                      (package-name *package*)))
    ;; assign its parents (which are still symbols at this point)
    (setf (parent-kbs newKB) parentKbs)
    (setf (path-name newKB) path-name)
    (setf (kb-creation-policy newKb) creation-policy)
    ;; finish the initialization
    (initialize-knowledge-base newKb)
    (when redefiningCurrentKBp
      ; kb containing current context was destroyed, create a new context:
      (change-kb newKb))
    newKB ))

;;; Patch 2-1-4    11/9/93
;;; Software Engineering Update:  obsolete warning macros.

(defmacro obsolete (name &optional newName)
  ;; Warns of obsolete usage;
  `(when (member :warn-about-syntax-corrections *loom-dialogue-features*)
     (inform "~%~A is obsolete.~@[  Use ~A instead.~]"
             ',name ',newName)) )

(defmacro obsolete-argument (functionName oldArgument &optional newArgument
								transformFunction)
  ;; Warns of obsolete argument usage and performs a transformation to
  ;;   the new argument;
  `(when ,oldArgument
     (when (member :warn-about-syntax-corrections *loom-dialogue-features*)
       (inform "~%Argument ~A to ~A is obsolete.~@[  Use ~A instead.~]"
               ',oldArgument ',functionName ',newArgument))
     ,@(when newArgument
         `((unless ,newArgument
             (setq ,newArgument
	       ,(if transformFunction
		    `(funcall ,transformFunction ,oldArgument)
		  oldArgument)))))) )

;;; Patch 2-1-5    11/9/93
;;; Fix knowledge base problems with instances and save-kb

;; save-kb patched below

(defun coerce-to-knowledge-base (knowledgeBaseOrNameOrNull &key dont-break-p)
  ;; Return a knowledge base corresponding to "knowledgeBaseOrNameOrNull";
  (let (kb (errorP nil))
    (setq kb
	  (cond
	    ((null knowledgeBaseOrNameOrNull)
             (loop for kb in (list-knowledge-bases)
                   when (eq (first (contexts kb)) *context*)
                     return kb
                   finally (if dont-break-p
		             (setq errorP t)
		             (error "Can't find a knowledge base associated with ~S" *context*))))
	    ((or (symbolp knowledgeBaseOrNameOrNull)
		 (stringp knowledgeBaseOrNameOrNull))
	     (or (find-kb knowledgeBaseOrNameOrNull)
		 (if dont-break-p
		     (setq errorP t)
		     (error "Non-existent knowledge base ~S" knowledgeBaseOrNameOrNull))))
	    (t
	     (when (not (typep knowledgeBaseOrNameOrNull 'KNOWLEDGE-BASE))
	       (if dont-break-p
		   (setq errorP t)
		   (error "The object ~S is not a knowledge base"
			  knowledgeBaseOrNameOrNull)))
	     knowledgeBaseOrNameOrNull)))
    (values kb errorP) ))

(defun initialize-network (&key destroy-contexts-p destroy-kbs-p)
  "Create the top level Loom context BUILT-IN-THEORY and define built-in
Loom concepts and relations, such as Thing, Set, etc.  `initialize-network' must
be called before any other Loom functions.  A subsequent call to
`initialize-network' destroys all user-defined concepts, relations, instances,
productions, etc.  User-defined contexts are preserved (except that they
are now empty) unless `destroy-contexts-p' is set."
  ;; Create THING, BINARY-TUPLE, SET-MEMBER, etc.
  ;; Reinitialize all global variables;
  (obsolete-argument initialize-network destroy-kbs-p destroy-contexts-p)
  (let ((savedCurrentCxt (unless destroy-contexts-p *context*))
	#+MCL(CCL::*warn-if-redefine* nil)
	#+:EXCL(EXCL::*redefinition-warnings* nil)
	#+:LUCID(USER::*redefinition-action* nil)
	#+TI(TICL::inhibit-fdefine-warnings t))
    (undefine-built-in-theory)
    (reset-global-variables)
    (reset-database-variables)
    (change-context 'BUILT-IN-THEORY)
    (disable-classifier)
    
    ;; clear BUILT-IN-THEORY, and either clear or destroy all
    ;;    contexts below BUILT-IN-THEORY
    (if destroy-contexts-p
;	(progn
;	  (loop for cxt in (list-contexts)
;	       unless (eq cxt (find-context 'BUILT-IN-THEORY))
;	       do (destroy-context-sublattice cxt :fast-p t))
;	  (clear-context-sublattice
;	    (find-context 'BUILT-IN-THEORY) nil :fast-p t)
;          (setq *knowledge-base-table* nil)
;          (setq *context-table*
;                (list (get-context 'BUILT-IN-THEORY)
;                      (get-context 'BOTTOM-THEORY))))
        (progn
          (setq *knowledge-base-table* nil)
          (destroy-all-contexts)
          (defcontext BUILT-IN-THEORY :theory ())
          (change-context 'BUILT-IN-THEORY))
        (loop for cxt in (list-contexts)
              do (clear-context-sublattice cxt nil :fast-p t)))

    ;; define the archetypical concept THING, the archetypical
    ;;    relation BINARY-TUPLE, the top-most min-1-restriction, ...
    (let* ((thing
	     (define-concept :name 'THING
	       :identifier 'Thing
	       :characteristics :clos-class
               :mixin-classes '(CLOS-INSTANCE)
	       :classify-immediately 'no))
           (unaryTuple
            (define-property :name 'UNARY-TUPLE
	       :identifier 'UNARY-TUPLE
	       :classify-immediately 'no))
	   (binaryTuple
	     (define-relation :name 'BINARY-TUPLE
	       ;; NO COMPLETION LEAVES DOMAIN A LIST:
	       :range thing
	       :characteristics :symmetric
               :predicate '((?x ?y) (declare (ignore ?x ?y)) t)
	       :classify-immediately 'no))
	   (nAryTuple
	     (define-relation :name 'N-ARY-TUPLE
	       :range thing
	       :arity 999			; must be an integer
	       :classify-immediately 'no))
	   (bootstrapConcepts
	     (list thing unaryTuple binaryTuple nAryTuple)))

      (bind-identifier&predicate-symbol thing)
      (setq *Thing* thing)
      (setq *binary-tuple* binaryTuple)
      (setq *list-of-thing* (list thing)) 
      (setf (top-of-hierarchy thing) thing)
      (setf (top-of-hierarchy unaryTuple) unaryTuple)
      (setf (top-of-hierarchy binaryTuple) binaryTuple)
      (change-class nAryTuple 'N-ARY-RELATION)
      (setf (top-of-hierarchy nAryTuple) nAryTuple)
      #+TI (setf (loom-concept nAryTuple) nil)	; Work around TI class slot bug.

      ;; TO DO: TRY TO CLEAN THIS UP, MOVING MORE INTO THE ORIGINAL
      ;;    DEFINITIONS OF N-ARY-TUPLE, ETC.:
      ;; simulate conditioning of concepts: 
      (loop for relation in bootstrapConcepts
	   do  (incorporate-parsed-expressions relation))

      ;; undo making "unary-tuple", "binary-tuple" and "n-ary-tuple" primitive:
      (setf (primitive-p unaryTuple) nil)
      (setf (primitive-p binaryTuple) nil)
      (setf (primitive-p nAryTuple) nil)
      
      ;; now simulate classification:
      (setf (arity binaryTuple) 2)
      (loop for concept in bootstrapConcepts
	   do (pseudo-classify-bootstrap-concept concept))
      
      ;; remove THING, BINARY-TUPLE, ... from the list of unclassified concepts
      (setq *top-level-unclassified-concepts* nil)
      (setq *count-of-unclassified-concepts* 0)

      ;; Define some additional built-in concepts, and then enable
      ;;   the classifier
      (initialize-set-features)
      (define-built-in-theory)
      (enable-classifier)
     
      ;; initialize the Loom ABox environment
      (initialize-tasks)			; create task queues
      (initialize-patterns)			; create top-level pattern
      (create-non-existent-instance)
      ;; erase nil, the previous value of *non-existent-*agent-time*-instance*:
      (setq *list-of-*agent-time*-histories* nil)
      (setq *the-unelaborated-instance* 
	    (make-instance 'UNELABORATED-INSTANCE))

      ;; create ABox context objects:
      (bind-identifier&predicate-symbol
	(get-concept 'context) :identifier 'context)
      ;; THIS MAY BE UNNECESSARY WHEN WE ELIMINATE THE KBCLASSES contextS:
      (loop for cxt in (list-of-assoc *context-table*)
	   unless (in-local-instances-index-p 
		    cxt (get-concept 'context))
	   do (add-to-local-instances-index
		(get-concept 'context) cxt))
      ;; Add KB instances back into BUILT-IN-THEORY;
      (loop for (name . kb) in *knowledge-base-table*   ; TAR 11/9/93
            do (coerce&initialize-clos-instance kb
                                                (intern name "LOOM")
                                                *context*))     ; = BUILT-IN-THEORY


      (seal-predicate-symbol binaryTuple)    ; TAR 10/19/93 ; Need to seal!
      (new-time-point)
      ;; restore current context (which is now empty):
      (when savedCurrentCxt
	(change-context savedCurrentCxt))
      *context* )))

;;; Patch 2-1-6    11/11/93
;;; Fix missing part branch.

(defun find-context-of-instance (instance)
  ;; Return the context which contains "instance";
  (let ((id (identifier instance)))
    (if (eq instance (evaluate-identifier-locally id :INSTANCES *context*))
      *context*
      (loop for cxt in (context-precedence-list (find-context 'BOTTOM-THEORY))
            when (eq instance (evaluate-identifier-locally id :INSTANCES cxt))
            return cxt)) ))

;;; Patch 2-1-7    11/15/93
;;; Accommodate obsolete "kb" argument;

(defun get-context-from-kb (kb)
  (first (contexts kb)) )

(defun make-get-context-from-kb (kb)
  (if (symbolp kb)
      `(get-context-from-kb (find-kb ',kb))
      `(get-context-from-kb ,kb)))

(defun find-instance (instanceOrSymbol &key no-warning-p context kb ignore-package-p)
  ;; Return the ABox instance corresponding to "symbol";
  (obsolete-argument find-instance kb context #'get-context-from-kb)
  (let ((permitWarning (not no-warning-p))
	instance)
    (when (stringp instanceOrSymbol)
      (setq instanceOrSymbol (intern (string-upcase instanceOrSymbol))))
    (when (null instanceOrSymbol)
      (when permitWarning
	(warn "Can't find an instance named NIL~%"))
      (return-from find-instance nil))
    (when (or (instance-identifier-p instanceOrSymbol)
	      (typep instanceOrSymbol 'DB-INSTANCE))
      (setq instance 
	    (if ignore-package-p
		(help-find-object instanceOrSymbol :instances t context)
		(get-instance instanceOrSymbol :context context))))
    (when (and instance
	       (mergeable-instance-p instance)
               (discarded-p instance))
      (setq instance nil))
    (when (and (null instance) permitWarning)
      (warn "'~S' is not an instance" instanceOrSymbol))
    instance ))

(defmacro fi (instanceSymbol &key context kb)
  (obsolete-argument fi kb context #'make-get-context-from-kb)
  `(find-or-evaluate-and-find ',instanceSymbol :instances :context ',context) )

(defun copy-instance (instance &key identifier copy-into join-worlds-p context kb add-suffix-p)
  "Create an (unmatched) instance containing assertions equivalent to those
   found in the instance `instance'.  The identifier of the new instance
   will be system-generated unless it is indicated by `identifier'."
  ;; "join-worlds-p" indicates that the "join-worlds" function is performing
  ;;    a copy into, and that special parameters are to be passed to
  ;;    "copy-role-fillers";
  ;; TO DO:  MAKE THIS WORK FOR LITE AND CLOS INSTANCES AS WELL;
  (obsolete-argument copy-instance kb context #'get-context-from-kb)
  (unless (typep instance 'DB-INSTANCE)         ; TAR 9/9/93
    (grumble "Copy-instance only works for CLASSIFIED-INSTANCES.~%~
              The instance ~A is not of that type." instance)
    (return-from copy-instance nil))
  (let* ((assertedType 
	   (loop for entry in (conjuncts-table instance)
		when (assertion-p (cdr entry))
		collect (car entry)))
	 ;; TO DO: REWORK LOGIC HERE AFTER PRIMARY CONCEPTS HAVE
	 ;;    BEEN IMPLEMENTED:
	 (copy (or copy-into
		   (create identifier (car assertedType)
                           :creation-policy :classified-instance        ; TAR 9/9/93
			   :context context :add-suffix-p add-suffix-p))))
    (loop for c in (if copy-into assertedType (cdr assertedType))
	 do (assert-conjunct copy c :assertion))
    
    (if join-worlds-p
	(copy-role-fillers instance copy t :phantoms)
	(copy-role-fillers instance copy nil nil))
    ;; DOES THIS CODE WORK BOTH FOR COPYING CLASSIFIED AND LOCAL RESTRICTIONS???:
    (loop for f in (asserted-features instance)
	 do (push f (asserted-features copy)))
    copy ))

;; get-value, get-values patched below
;; set-value and set-values patched again below (#52)

(defun add-value (instanceOrId roleOrName fillerOrId &key context kb no-error-p)
  "Add the filler `fillerOrId' to the role `roleOrName' on the instance
`instanceOrId'.  If the role is single-valued and already has a filler,
or if the new value clashes with the role's type (range), abort the update
and signal an error."
  (obsolete-argument add-value kb context #'get-context-from-kb)
  (let (instance role filler)
    (evaluate-tweak-value-inputs add-value)
    (evaluate-tweak-value-filler add-value)
    (when (and (role-is-single-valued-p role)
	       (get-slot-value instance role))
      (return-from add-value 
	(signal-tweak-value-error
	  :too-many-fillers no-error-p nil role 'add-value)))
    (help-add-value instance role filler)
    filler ))

(defun remove-value (instanceOrId roleOrName fillerOrId &key context kb no-error-p)
  "Remove the filler `fillerOrId' from the role `roleOrName' on the instance
`instanceOrId'."
  (obsolete-argument remove-value kb context #'get-context-from-kb)
  (let (instance role filler)
    (evaluate-tweak-value-inputs remove-value)
    (evaluate-tweak-value-filler remove-value :skip-type-check-p t)
    (retract-role-filler instance role filler :retraction)
    filler ))

(defun add-type (instanceOrId conceptOrName &key context kb no-error-p)
  "Assert that the instance `instanceOrId' satisfies the concept
`conceptOrName'."
  (obsolete-argument add-type kb context #'get-context-from-kb)
  (let (instance concept)
    (evaluate-tweak-type-inputs add-type)
    (assert-conjunct instance concept :assertion)
    concept ))

(defun remove-type (instanceOrId conceptOrName &key context kb no-error-p)
  "Retract that the instance `instanceOrId' satisfies the concept
`conceptOrName'."
  (obsolete-argument remove-type kb context #'get-context-from-kb)
  (let (instance concept)
    (evaluate-tweak-type-inputs remove-type)
    (retract-conjunct instance concept :retraction)
    concept ))

(defun create (identifier concept &key context kb creation-policy
                          add-suffix-p suffix-p clos-instance-p)
  "Create a new instance of `concept' and assign it the identifier `identifier'.
The type of instance created is determined by the creation policy of the indicated
or current context, unless overridden explictly by the keyword `creation-policy'.
If the policy :clos-instance is indicated but no appropriate CLOS class exists, a
:classified-instance or :lite-instance will be created, and a warning issued.
If `add-suffix-p', then add a suffix if necessary to assure that the identifier 
is unique."
  ;; Note: keyword identifiers are disallowed because Loom can't distinguish
  ;;    between an unquoted keyword intended as a constant, and an unquoted keyword
  ;;    intended as the name of an instance;
  (obsolete-argument create kb context #'get-context-from-kb)
  (setq identifier (validate-instance-identifier identifier))
  (when (or suffix-p add-suffix-p)
    (setq identifier (generate-unique-instance-identifier identifier)))
  (create-instance-safely identifier concept context
			  (or creation-policy
			      (and clos-instance-p :clos-instance))) )

(defmacro createm (identifier concept &key context kb creation-policy
                          add-suffix-p clos-instance-p)
"Create a new instance of `concept' and assign it the identifier `identifier'.
The type of instance created is determined by the creation policy of the indicated
or current context, unless overridden explictly by the keyword `creation-policy'.
If the policy :clos-instance is indicated but no appropriate CLOS class exists, a
:classified-instance or :lite-instance will be created, and a warning issued.
If `add-suffix-p', then add a suffix if necessary to assure that the identifier 
is unique.  After instance creation, invoke the recognizer."
  (obsolete-argument createm kb context #'make-get-context-from-kb)
  `(prog1
     (create ,identifier ,concept :context ,context
             :creation-policy ,creation-policy
             :add-suffix-p ,add-suffix-p
             :clos-instance-p ,clos-instance-p)
     (new-time-point)) )

(defun get-instance (self &key context kb error-p)
  "Return the instance with identifier `self' if `self' is a symbol.  Otherwise,
return `self', or a surrogate instance (if one exists) local to the 
current context or to `context' that shadows `self'."
  ;; TO DO: MAKE THIS TIME-SENSITIVE!!!
  ;; Retrieval is made relative to the current world or context;
  ;; "get-instance" can be used to find an instance visible in the
  ;;    current world that shadows "self";
  ;; CAUTION: The cache variables MUST be cleared whenever the current
  ;;    symbol tables are swapped (when "change-context" or "change-world" is
  ;;    called), or whenever the instances symbol table is updated
  ;;    by "intern-object", "unintern-object", "intern-instance-in-world"
  ;;    and "unintern-instance-in-world";
  ;;    The cache also MUST NOT be set if the context argument is given;
  ;; TO DO: FIGURE OUT IF WE CAN AVOID INTEGER IDENTIFIERS IN WORLDS CODE --
  ;;    THE CODE BELOW ELIMINATES SPECIAL CASING FOR INTEGERS;
  (obsolete-argument get-instance kb context #'get-context-from-kb)
  (labels ((signal-missing-instance ()
             (setq *get-instance-cached-instance* nil)
             (setq *get-instance-cached-value* nil)
             (if error-p
               (cerror "Return the value NIL."
                       "There is no instance named '~S'." self)
               nil))
           (help-get-instance ()
             (cond
               ((symbolp self)
                (or (if (null context)
                      (eval-instance-id self)
                      (evaluate-identifier self :instances context))
                    (when (extended-identifier-p self)
                      (evaluate-extended-identifier self :instances))
                    (signal-missing-instance)))
               ((quoted-p self)         ; RMM 5/12/93
                (second self))
               (t self))))
    (if (null context)
      (if (eq self *get-instance-cached-instance*)
        *get-instance-cached-value*
        (progn
          (setq *get-instance-cached-instance* self)
          (setq *get-instance-cached-value* (help-get-instance))))
      (help-get-instance)) ))

(defun list-monitors (&key context kb)
  "Return a list of the monitors in all contexts,
   or in the context `context'"
  (obsolete-argument list-monitors kb context #'get-context-from-kb)
  (loop for k in (or (list-of context)
		(list-contexts))
       append
       (loop for p in (list-context k :partitions :behaviors)
	    when (typep p 'MONITOR)
	    collect p)) )

(defun list-productions (&key context kb)
  "Return a list of the production rules in all contexts,
   or in the context `context'"
  (obsolete-argument list-productions kb context #'get-context-from-kb)
  (loop for k in (or (list-of context)
		(list-contexts))
       append
       (loop for p in (list-context k :partitions :behaviors)
	    when (typep p 'PRODUCTION)
	    collect p)) )

(defmacro fp (productionName &key context kb)
  "Return the production rule named `productionName'"
  (obsolete-argument fp kb context #'make-get-context-from-kb)
  `(find-or-evaluate-and-find ',productionName :behaviors :context ',context))

(defmacro retrieve (outputVariables query &key context kb generators)
   "Create a Lisp form corresponding to the logical expression `query',
      and evaluate it against the current context;
      Return the relation indicated by `outputVariables'"
  (obsolete-argument retrieve kb context #'make-get-context-from-kb)
  (wrap-with-query-clean-up-instances-code
    (form-query outputVariables query :context context :generators generators)
    :context context) )

(defmacro ask (query &key context kb generators 3-valued-p)
  "Create a Lisp predicate corresponding to the logical expression `query',
       and evaluate it against the current knowledge base;
       Return T or NIL"
  (obsolete-argument ask kb context #'make-get-context-from-kb)
  (let ((formedQuery (form-query nil query :context context
				 :generators generators))
	(formedNegativeQuery (when 3-valued-p
			       (form-query nil `(:not ,query)
					   :context context
					   :generators generators))))
    (wrap-with-query-clean-up-instances-code
     (if 3-valued-p			; Constant Optimizations ; tar 6/7/93
	 (cond ((eql formedQuery t) :true)
	       ((eql formedNegativeQuery t) :false)
	       (t `(cond (,formedQuery :true)
		         (,formedNegativeQuery :false)
		         (t :unknown))))
	 (cond ((eql formedQuery t) t)
	       ((eql formedQuery nil) nil)
	       (t `(when ,formedQuery t))))) ))

(defmacro find-all (term &key context kb)
  "Create a Lisp form corresponding to the logical term `term', and
     evaluate it against the current context;
     Return a list of  values of `term'."
  (obsolete-argument find-all kb context #'make-get-context-from-kb)
  (wrap-with-query-clean-up-instances-code
    `(retrieve ?x (:same-as ?x ,term):context ,context)) )

(defmacro find-the (term &key context kb)
  "Create a Lisp form corresponding to the logical term `term', and
     evaluate it against the current context;
     Return the unique value for `term'."
  (obsolete-argument find-the kb context #'make-get-context-from-kb)
  (flet ((single-valued-term-p
	   ()
	   (let ((relation (get-sealed-relation (first term) :context context)))
	     (and relation
		  (relation-is-single-valued-p relation)
		  (loop for arg in (cdr term)
		       always (atom arg))))))
  (wrap-with-query-clean-up-instances-code
    `(,(if (single-valued-term-p)
	   'car
	   'check-the-role-value )
       (retrieve ?x (:same-as ?x ,term) :context ,context))) ))

(defmacro fretrieve (outputVariables query &key context kb generators)
   "Create a Lisp form corresponding to the logical expression `query',
      and evaluate it against the current context;
      Return the relation indicated by `outputVariables'"
  (obsolete-argument fretrieve kb context #'make-get-context-from-kb)
  (wrap-with-query-clean-up-instances-code
    (form-query outputVariables query :context context :generators generators)
    :dont-seal-or-revise-p t) )

(defmacro fask (query &key context kb generators 3-valued-p)
  "Create a Lisp predicate corresponding to the logical expression `query',
       and evaluate it against the current context;
       Return T or NIL"
  (obsolete-argument fask kb context #'make-get-context-from-kb)
  (wrap-with-query-clean-up-instances-code
    (if 3-valued-p
	`(cond
	   (,(form-query nil query :context context :generators generators)
	    :true)
	   (,(form-query nil `(:not ,query) :context context :generators generators)
	    :false)
	   (t :unknown))
	`(when ,(form-query nil query :context context :generators generators)
	   t))
    :dont-seal-or-revise-p t) )

(defun get-concept (conceptOrName &key context kb no-error-p)
  "Return the concept named `conceptOrName', or `conceptOrName' itself if its
not a symbol.  Search looks in `context' (or the current context) and its
super contexts.  If no such concept exists, return nil if `no-error-p' is set;
otherwise, generate an error."
  (obsolete-argument get-concept kb context #'get-context-from-kb)
  (if (symbolp conceptOrName)
      (or (evaluate-identifier conceptOrName :concepts context)
          (and (extended-identifier-p conceptOrName)
	       (evaluate-extended-identifier conceptOrName :concepts))
	  (if no-error-p
	      nil
	      (cerror "Return the value NIL" 
		      "There is no concept named `~S'" conceptOrName)))
      conceptOrName) )

(defun get-relation (relationOrName &key context kb arity no-error-p)
  "Return the relation named `relationOrName', or `relationOrName' itself if its
not a symbol.  Search looks in `context' (or the current context) and its
super contexts.  If no such relation exists, return nil if `no-error-p' is set;
otherwise, generate an error."
  (obsolete-argument get-relation kb context #'get-context-from-kb)
  (when (eql arity 1)
    (return-from get-relation
      (get-concept relationOrName :context context :no-error-p no-error-p)))
  (if (symbolp relationOrName)
      (or (evaluate-identifier relationOrName :relations context)
          (and (extended-identifier-p relationOrName)
	       (evaluate-extended-identifier relationOrName :relations))
	  (if no-error-p
	      nil
	      (cerror "Return the value NIL" 
		      "There is no relation named `~S'" relationOrName)))
      relationOrName) )

(defmacro fc (conceptName &key context kb)
  (obsolete-argument fc kb context #'make-get-context-from-kb)
  `(find-or-evaluate-and-find ',conceptName :concepts :context ',context) )

(defmacro fr (relationName &key context kb)
  (obsolete-argument fr kb context #'make-get-context-from-kb)
  `(find-or-evaluate-and-find ',relationName :relations :context ',context) )

(defun find-concept (conceptOrName &key no-warning-p ignore-package-p context kb)
  ;; Return the concept corresponding to "conceptOrName";
  ;; Return NIL if no object is found;
  (obsolete-argument find-concept kb context #'get-context-from-kb)
  (let ((permitWarning (not no-warning-p))
	concept extendedIdCxt)
    (when (stringp conceptOrName)         ; DGB 7/23/92
      (setq conceptOrName (intern (string-upcase conceptOrName))))
    (cond
      ((null conceptOrName)
       (when permitWarning
	 (warn "Can't find a concept named NIL~%"))
       (return-from find-concept nil))
      ((symbolp conceptOrName)
       (multiple-value-setq (conceptOrName extendedIdCxt)
	 (parse-extended-identifier conceptOrName))
       (setq concept 
	     (if ignore-package-p
		 (help-find-object conceptOrName :concepts t (or context extendedIdCxt))
		 (evaluate-identifier conceptOrName :concepts (or context extendedIdCxt))))
       (when (and (null concept) permitWarning)
	 (warn "No concept with the name ~S exists in the current context~%"
	       conceptOrName)))
      ((typep conceptOrName 'UNARY-ENTITY)
       (setq concept conceptOrName) )
      (permitWarning				; "conceptOrName" has illegal type
       (warn "'~S' is not a concept" conceptOrName)))
    concept ))
 
(defun find-relation (relationOrName &key no-warning-p ignore-package-p context kb)
  ;; Return the relation corresponding to "relationOrName";
  ;; Return NIL if no object is found;
  (obsolete-argument find-relation kb context #'get-context-from-kb)
  (let ((permitWarning (not no-warning-p))
	relation extendedIdCxt)
    (when (stringp relationOrName)         ; DGB 7/23/92
      (setq relationOrName (intern (string-upcase relationOrName))))
    (cond
      ((null relationOrName)
       (when permitWarning
	 (warn "Can't find a relation named NIL~%"))
       (return-from find-relation nil))
      ((symbolp relationOrName)
       (multiple-value-setq (relationOrName extendedIdCxt)
	 (parse-extended-identifier relationOrName))
       (setq relation 
	     (if ignore-package-p
		 (help-find-object relationOrName :relations t (or context extendedIdCxt))
		 (evaluate-identifier relationOrName :relations (or context extendedIdCxt))))
       (when (and (null relation) permitWarning)
	 (warn "No relation with the name ~S exists in the current context~%"
	       relationOrName)))
      ((typep relationOrName 'TBOX-RELATION)
       (setq relation relationOrName) )
      (permitWarning				; "relationOrName" has illegal type
       (warn "'~S' is not a relation" relationOrName)))
    relation ))

;;; Patch 2-1-8    11/16/93
;;; Fix non-list initial value of *predicatesBeingCompiled*
;;;    and handle symbol names for predicates being returned!

(eval-when (load eval compile)
  (defun compile-predicate-test-code-p (relation)
    ;; Try to ensure that a predicate test for "relation" has been formed, compiled,
    ;;    and stored in the property list for "relation";
    ;; Return t if that attempt was successful;
    ;; Special variable *predicateBeingCompiled* is employed to prevent
    ;;    recursive invocation of this function;
    (declare (special *predicatesBeingCompiled*))
    (flet ((compile-the-predicate ()
             (let ((testCode (form-predicate-test-code relation)))
               (cond ((null testCode) nil)
                     ((symbolp testCode)
                      (when (fboundp testCode)
                        (or (compiled-function-p (symbol-function testCode))
                            (compile testCode))
                        (setf (get (predicate-symbol relation) :loom-compiled-predicate)
                              (symbol-function testCode))))
                     (t
                      (setf (get (predicate-symbol relation) :loom-compiled-predicate)
                            (compile nil testCode)))) )))
      (if (boundp '*predicatesBeingCompiled*)
        (if (member relation *predicatesBeingCompiled*)
          t
          (progn
            (push relation *predicatesBeingCompiled*)
            (compile-the-predicate)))
        (let ((*predicatesBeingCompiled* (list relation)))
          (declare (special *predicatesBeingCompiled*))
          (compile-the-predicate))) ))
  )

;;; Patch 2-1-9    11/17/93
;;; More obsolete function support

(export 'current-kb)

(defun current-kb ()
  (obsolete current-kb current-context)
  (coerce-to-knowledge-base nil))


;;; Patch 2-1-10    11/17/93
;;; Fix code for planting, detonating, and discarding bombs;

(defun plant-type-or-conflict-bomb
       (bombType originator monitoredFeature featureIsSatisfiedP defaultP
        triggerConcept conceptIsSatisfiedP triggerInstances)
  ;; Create a remote type or conflict bomb and install it on each
  ;;    member of "triggerInstances";
  (let (bomb)
    (flet ((check-for-matching-bomb ()
             ;; look for duplicate bomb -- if found, attach it to any trigger
             ;;    instances that don't already point to that bomb, and then exit;
             (let (matchingBomb)
               (loop for entry in (bomb-removal-index originator)
                    when (and (eq (car entry) monitoredFeature)
                              (setq matchingBomb (cdr entry))
                              ;(eq (tested-in-default-mode-p matchingBomb) defaultP)  ; RMM 9/7/93
                              (eq (trigger-concept matchingBomb) triggerConcept)
                              (eq (feature-was-satisfied-p matchingBomb) featureIsSatisfiedP)
                              (eq (concept-was-satisfied-p matchingBomb) conceptIsSatisfiedP)
                              (eq (bomb-type matchingBomb) bombType)
                              (eq (bomb-world matchingBomb) *world*))
                    do
                    (loop for i in triggerInstances
                         when (not (member matchingBomb (remote-type-bombs i))) 
                         do
                         (push matchingBomb (remote-type-bombs i))
                         (incf (trigger-instances-counter matchingBomb))) 
                    (return-from plant-type-or-conflict-bomb nil)))))
      (check-for-matching-bomb)
      ;; have to create new bomb; first, we do some housekeeping:
      (loop for instance in triggerInstances
           do
           ;; dispose of top-most deactivated type bombs on trigger instance
           ;;    (we're too lazy to dispose of ALL deactivated bombs):
           (loop for tail on (remote-type-bombs instance)
                when (car tail)                 ; skip already deleted bombs
                do
                (when (not (deactivated-p (car tail)))
                  (return nil))
                (discard-remote-bomb (car tail))
                (setf (remote-type-bombs instance)
                      (cdr tail))))
      
      (setq bomb (or (pop *recycled-remote-bombs*)
                     (make-REMOTE-BOMB)))
      (setf (bomb-type bomb) bombType)  ; 
      (setf (originator bomb) originator)
      (setf (trigger-instances-counter bomb)
            (length triggerInstances))
      (setf (trigger-concept bomb) triggerConcept)
      (setf (monitored-feature bomb) monitoredFeature)
      (setf (feature-was-satisfied-p bomb) featureIsSatisfiedP)
      (setf (tested-in-default-mode-p bomb) defaultP)
      (setf (concept-was-satisfied-p bomb) conceptIsSatisfiedP)
      ;; install bomb in "originator"'s bomb index, and in the "type-bombs"
      ;;    slot for each trigger instance;
      (push (cons monitoredFeature bomb)
            (bomb-removal-index originator))
      (loop for i in triggerInstances
           do (push bomb (remote-type-bombs i)))
      (when *world*
        (integrity-check (eq (world originator) *world*))
        (setf (bomb-world bomb) *world*))
      bomb )))

(defun detonate-type-bombs-on-new-conjuncts (triggerInstance newType oldType)
  ;; Called by "process-strict-assertion-queue" and "process-default-assertion-queue";
  ;; Look for type and conflict bombs to detonate on these new conjuncts;
  ;; THIS FUNCTION USED TO CHECK IF "newType" SPECIALIZED "oldType", BUT THAT DIDN'T
  ;;    WORK FOR CONFLICT BOMBS:
  (declare (ignore oldType))
  (when (remote-type-bombs triggerInstance)
    (detonate-type&conflict-bombs triggerInstance newType :assertion (default-mode-p)) ))

(defun detonate-type&conflict-bombs 
       (triggerInstance newType assertion/retraction defaultModeP)
  ;; Situation: The TYPE of "triggerInstance" has changed to "newType";
  ;; Examine each of the bombs in "(remote-type-bombs triggerInstance)"
  ;;    to see if any of them should detonate;
  ;; Discard all detonated bombs;
  ;; Note: For the :retraction case, "newType" may not strictly specialize the
  ;;    old type -- this is deliberately ignored, since the assertion phase is
  ;;    supposed to detect any newly-added conjuncts; 
  (let ((expectingSatisfiedTypeP (eq assertion/retraction :assertion))
        bomb bombDeletionOccurredP)
    (when (consp newType)                       ; if "newType" is incoherent, arbitrarily
      (setq newType (first newType)))           ;    use the first conjunct as the new type;
    (loop for tail on (remote-type-bombs triggerInstance)
         when (setq bomb (car tail))
         do
         (when (cond
                ((deactivated-p bomb)
                 t)
                ((xor expectingSatisfiedTypeP (concept-was-satisfied-p bomb))
                 (case (bomb-type bomb)
                   (:type
                    (when (logically-equal-p
                           expectingSatisfiedTypeP
                           (subconcept-p newType (trigger-concept bomb)))
                      (detonate-type-bomb bomb defaultModeP)
                      t))
                   (:conflict
                    (when (logically-equal-p
                           expectingSatisfiedTypeP
                           (disjoint-concepts-p newType (trigger-concept bomb)))
                      (detonate-conflict-bomb bomb defaultModeP)
                      t)))))
           ;; discard bomb UNCONDITIONALLY   RMM 11/17/93
           (discard-remote-bomb bomb)           ; decrement counter on bomb
           (unless (deactivated-p bomb) 
             (remove-bomb-from-originator
              (originator bomb) (monitored-feature bomb)))
           ;; unlink "bomb" from "(remote-type-bombs triggerInstance)":
           (setf (car tail) nil)
           (setq bombDeletionOccurredP t)))
    (when bombDeletionOccurredP
      (delf (remote-type-bombs triggerInstance) nil)) ))


;;; PATCH-2-1-11  12/1/93
;;; Get instances from inverse of phantom role;

(defun retract-phantom-inverse-role-filler (phantomRole filler instance)
  ;; Retract that "instance" is a filler of the phantom role on "filler";
  ;; TO DO: FIGURE OUT IF WE *ALWAYS* RECORD HISTORY OF PHANTOMS, OR JUST
  ;;    RECORD IF "justification" = :assertion;
  (let ((oldInstances (get-slot-values filler (phantom-inverse-relation phantomRole))))
    ;; record value of old phantom inverse fillers:
    ;; add new phantom role filler:
    (set-slot-values filler (phantom-inverse-relation phantomRole)
      (if (cdr oldInstances)
	  (remove instance oldInstances :test #'equal)
	  nil)) ))


;;; Patch 2-1-12    12/6/93
;;; Add "with-features" and related functions;

;  compute-bindable-features patched below


(defmacro with-feature-changes ((&key set unset) &body body)
  "Set `:set' and unset `:unset' features only for the execution of `body'."
  (if (or set unset)
    `(let ((*prefer-clos-instances-p* *prefer-clos-instances-p*)
           (*global-closed-world-p* *global-closed-world-p*)
           (*recognizer-disabled-p* *recognizer-disabled-p*)
           (*loom-features* *loom-features*)
           (*loom-dialogue-features* *loom-dialogue-features*)
           (*loom-match-features* *loom-match-features*))
       ,@(when set
           `((apply #'set-features (compute-bindable-features 
                                    "SET" ,set "with-feature-changes"))))
       ,@(when unset
           `((apply #'unset-features (compute-bindable-features
                                      "UNSET" ,unset "with-feature-changes"))))
       ,@body)
    `(progn ,@body)) )

(defmacro with-features ((&rest features) &body body)
  "Set only `features' for the execution of `body'."
  `(let ((*prefer-clos-instances-p* nil)
         (*global-closed-world-p* nil)
         (*recognizer-disabled-p* nil)
         (*loom-features* nil)
         (*loom-dialogue-features* nil)
         (*loom-match-features* nil))
     ,@(when features
           `((apply #'set-features (compute-bindable-features
                                    "SET" ',features "with-features"))))
     ,@body) )

(defmacro with-default-features (&body body)
  "Set the default features for the execution of `body'."
  `(let ((*prefer-clos-instances-p* nil)
         (*global-closed-world-p* nil)
         (*recognizer-disabled-p* nil)
         (*loom-features* nil)
         (*loom-dialogue-features* nil)
         (*loom-match-features* nil))
     (reset-features)
     ,@body) )


;;; Patch 2-1-13    12/9/93
;;; Modify code-generation for single-valued relations;

(defun combine-query-code (relation code1 code2 &key predicate-p)
  ;; Called by "form-completed-predicate-code" and ???
  ;; Produce a query representing the union of the query code "code1" and
  ;;    "code2";
  (if (and code1 code2)
    (if (or predicate-p
            ;; single valued "or" avoids recursion if asserted
            ;;    filler is located:
            (role-is-single-valued-p relation))
      `(or ,code1 ,code2)
      `(bag-append ,code1 ,code2))
    (or code1 code2)) )
 
;; form-non-primitive-generator-code patched below


;;; Patch 2-1-14    12/9/93
;;; Implement asserted equivalences;

(setq *loom-non-terminals*
      '((C-EXPR :primitive
		SYMBOL
		C-AND C-OR C-NOT
		(:at-least) (:at-most) (:exactly)
		(:all) (:the) (:some) (:filled-by) (:not-filled-by)
		(:same-as) (:subset) (:contains) (:not-same-as)
		(:relates) (:exists (:coref) (:includes-coref) (:within-coref))
		(:not-relates) (:not-exists)
		(:one-of) (:the-ordered-set)
		(:satisfies QUERY) (:predicate))
	(C-AND (:and C-EXPR))
	(C-OR (:or C-EXPR))
	(C-NOT (:not C-EXPR))

	(VALUE-RESTRICTION C-EXPR (:through))

	(R-EXPR :primitive
		R-AND R-OR R-NOT
		(:range C-EXPR) (:domain C-EXPR)
		(:inverse R-EXPR) (:composition R-EXPR)
		(:transitive-closure R-EXPR)
		(:predicate) (:function) (:satisfies QUERY))
	(R-AND (:and R-EXPR))
	(R-OR (:or R-EXPR))
	(R-NOT (:not R-EXPR))
 
	(INT-EXPR INT-AND INT-OR INT-NOT
		  (:one-of) (:the-ordered-set) (:through))
	(QUERY (:and) (:or) (:not) (:fail) (:provable)
	       (:exists) (:forall) (:one-of) (:implies) 
	       (:about) (:filled-by-list)
	       (:set-of) (:collect) (:predcall) (:funcall)
	       (:previously) (:at-agent-time)
	       (:at-world-time) (:at-world-time+) (:at-world-time-) 
	       (:becomes) (:ceases)  (:persists-forward) (:persists-backward)
	       (:detects) (:undetects) (:changes)
               (:create)
	       (:equivalent-roles)
	       )

	(SYSTEM-ATTRIBUTES
	  (:system-characteristics :definition-only :dont-set-inverse-link
			      :being-classified :system-generated-name
			      :recursive :directly-recursive
			      :temporary))
	))

(setq *loom-parse-graph*
      '((:defconcept (:is C-EXPR) (:is-primitive C-EXPR)
	  (:implies)
	  (:characteristics :base-set :individual :incoherent
                       :monotonic :perfect
		       :clos-class
		       :predicate-specializes-parents         ; OBSOLETE
		       :closed-world 
		       :forward-chaining :backward-chaining
                       :non-exported
		       :temporal
		       :system-defined :undefined)
	  (:defaults C-EXPR)
	  (:disjoint-covering)
	  (:partitions :exhaustive-partitions)
	  (:in-partition)
	  (:annotations)
          (:keys)
          (:indices)
	  SYSTEM-ATTRIBUTES
	  (:identifier) 
	  (:context)
	  (:mixin-classes)
          (:class-name) (:existing-class-name)
          (:mixin-slots))
	(:defrelation (:is R-EXPR) (:is-primitive R-EXPR)
	  (:implies R-EXPR)
	  (:characteristics :single-valued :multiple-valued
		       :ordered
		       :symmetric :commutative :transitive
                       :total           ; PROLOG
		       :closed-world :open-world :clip-roles
		       :monotonic :perfect
		       :predicate-specializes-parents         ; OBSOLETE
                       :cache-computation
		       :read-only :read-write
		       :forward-chaining :backward-chaining
                       :non-exported :hash-on-domains
		       :temporal
		       :system-defined :undefined :reified)
	  (:domain) (:domains) (:domains-kludge) (:range)
	  (:arity)
	  (:antecedents R-EXPR)
	  (:disjoint-covering)
	  (:partitions :exhaustive-partitions)
	  (:in-partition)
          (:roles)
          ((:properties :predicate))
	  (:annotations)
	  (:inheritance-link)
	  (:inheritance-method :union :nearest-neighbor)
	  SYSTEM-ATTRIBUTES
	  (:identifier) (:context))
	;; the following just contains some additional keywords that are necessary
	(:defreified-relation :concept :relation :from :to)
	))

(setq *loom-keyword-lookup-table*
      '((:constraint  . :implies)
        (:constraints . :implies)
        (:default     . :defaults) 
	(:characteristic . :characteristics)
	(:attribute   . :characteristics)
	(:attributes  . :characteristics)
	(:antecedent  . :antecedents)
	(:disjoint-cover . :disjoint-covering)
;	(:trans-closure  . :transitive-closure)
	(:compose     . :composition)
	(:components  . :composition)
	(:sameas      . :same-as)
	(:sub-set     . :subset)
	(:co-ref      . :coref)
	(:has         . :filled-by)
	(:has-list-elements . :filled-by-list)
	(:has-expression . :filled-by-expression)
	(:the-set     . :one-of)
	(:partition   . :partitions)
	(:exhaustive-partition	  . :exhaustive-partitions)
        (:key         . :keys)
        (:index       . :indices)
        (:indexes     . :indices)
        (:atleast     . :at-least)
        (:atmost      . :at-most)
	(:forsome     . :exists)
        (:for-some    . :exists)
	(:for-all     . :forall)
	(:at          . :at-world-time)
	(:at-time     . :at-world-time)
	(:attime      . :at-world-time)
	(:atworldtime . :at-world-time)
	(:at-         . :at-world-time-)
	(:at-time-    . :at-world-time-)
	(:attime-     . :at-world-time-)
	(:atworldtime-	. :at-world-time-)
	(:at+         . :at-world-time+)
	(:at-time+    . :at-world-time+)
	(:attime+     . :at-world-time+)
	(:atworldtime+	. :at-world-time+)
	(:atagenttime . :at-agent-time)
	(:became      . :becomes)
	(:ceased      . :ceases)
	(:detected    . :detects)
	(:undetected  . :undetects)
	(:un-detects  . :undetects)
	(:un-detected . :undetects)
	(:changed     . :changes)
	(:previous    . :previously)
	))

(initialize-loom-parser)

(defun normalize-propositions (propositions)
  ;; Return a validated list of propositions for which all instance,
  ;;    concept, and relation references have been replaced by objects;
  ;; Also, possibly bind the variable *subject*;
  ;; Note: The special variable *predicateReferences* is filled inside of
  ;;    "forcing-get-predicate" (during validation);
  ;; TO DO: INSTANCE REFS DON'T ALWAYS GET TURNED INTO OBJECTS;
  (let ((*validatingAssertionP* t)
	*predicateReferences* validatedProps)
    (declare (special *validatingAssertionP* *predicateReferences*))
    (loop for prop in propositions
	 append
	 (progn
	   (search-for-subject prop)
	   (setq validatedProps (simplify-wff
				  (validate-query
				    (expand-temporal-clauses prop nil)) nil))
	   (cond
	     ((null validatedProps)
	      nil)
	     ((and (consp validatedProps)
		   (eq (first validatedProps) :and))
	      (rest validatedProps))
	     (t
	      (list validatedProps))))) ))

;; validate&expand-about-clause patched in #87 below

(defun condition-one-proposition (proposition temporalCheckP)
  ;; Helping function for "condition-propositions";
  (cond
    ((keywordp (car proposition))
     (setq proposition (normalize-keyword-proposition proposition))
     (case (car proposition)
       (:filled-by (condition-filled-by-proposition proposition))
       (:filled-by-list (condition-filled-by-list-proposition proposition))
       (:filled-by-expression (condition-filled-by-expression-proposition proposition))
       ((:at-least :at-most :exactly)
	(condition-existential-proposition proposition))
       ((:all :some) (condition-quantified-proposition proposition))
       (:same-as (condition-equivalence-proposition proposition))
       (:equivalent-roles (condition-equivalent-roles-proposition proposition))
     ;  (:at-agent-time (condition-agent-time-proposition proposition)) ; No agent time in TELL
       ((:at-world-time :at-world-time+ :at-world-time-) 
	(condition-world-time-proposition proposition))
       (:create
        (condition-create-proposition proposition))
       (:not
        (condition-negated-proposition proposition))
       (otherwise 
	(form-query-error "The keyword ~S is undefined" (car proposition)))))
    ((indexed-expression-p (second proposition))
     (condition-sequence-proposition proposition))
    (t
     (case (length proposition)
       (2 (condition-unary-proposition proposition temporalCheckP))
       (3 (condition-binary-proposition proposition temporalCheckP))
       (otherwise (condition-n-ary-proposition proposition temporalCheckP))))) )

(defun condition-equivalent-roles-proposition (proposition)
  ;; Condition "proposition" of the form (:equivalent-roles <instance> <role1> <role2>);
  `(:equivalent-roles
    ,(form-conditioned-instance (second proposition))
    ,(form-conditioned-predicate (third proposition))
    ,(form-conditioned-predicate (fourth proposition))) )

(defun form-one-assertion (clause)
  ;; Return a result form corresponding to "clause" which will execute
  ;;    an assertion;
  (if (keywordp (car clause))
      (case (car clause)
	((:filled-by :filled-by-list)
	 (form-list-assertion clause))
	((:at-least :at-most :exactly :all :some :equivalent-roles :same-as
		    :not-in :not-filled-by)
	 (form-descriptive-assertion clause))
	((:becomes :ceases :persists-forward :persists-backward)
	 (form-world-time-assertion clause))
	; This is an internal error.  Should it call FORM-QUERY-ERROR?  tar 8/10/92:
	; For now, make it just complain, so that other results are returned for testing.
	(otherwise			
	 (complain "~2%Unrecognized leading keyword in clause:~%   ~S~2%"
		   clause)
	 nil))
      (case (length clause)
	(2 (form-unary-assertion clause))
	(3 (form-binary-assertion clause))
	(otherwise (form-n-ary-assertion clause)))) )

(defun form-descriptive-assertion (clause)
  ;; Form code that evaluates a clause containing a descriptive (non grounded)
  ;;    a assertion (except that :not-filled-by is grounded);
  ;; BUG: QUALIFIED "relation" REFERENCES DON'T GET EXPANDED!!!;
  (let ((keyword (car clause)))
    (case keyword
      (:all
       `(add-asserted-value-restriction 
	  ,(second clause) ,(third clause) ,(fourth clause)))
      (:some
       `(add-asserted-number-restriction
	  ,(second clause) ,(third clause) 1 'INFINITY ,(fourth clause)))
      (:at-least
       `(add-asserted-number-restriction
	  ,(second clause) ,(fourth clause) ,(third clause) 'INFINITY
	  ,(fifth clause)))
      (:at-most
       `(add-asserted-number-restriction
	  ,(second clause) ,(fourth clause) 0 ,(third clause) ,(fifth clause)))
      (:exactly
       `(add-asserted-number-restriction
	  ,(second clause) ,(fourth clause) ,(third clause) ,(third clause)
	  ,(fifth clause)))
      (:not-in
       `(assert-not-in ,(second clause) ,(third clause)))
      (:not-filled-by
       `(add-asserted-not-filled-by-restriction
         ,(second clause) ,(third clause) ,(fourth clause)))
      (:equivalent-roles
       `(add-asserted-equivalence-restriction
	 ,(second clause) ,(third clause) ,(fourth clause)))
      (:same-as
       `(merge-instances ,(second clause) ,(third clause) :assertion))) ))

(defun add-asserted-equivalence-restriction (instance role1 role2)
  ;; Create a comparison feature equating "role1" and "role2", and add the
  ;;    comparison to the asserted features of "instance";
  (assert-feature
   instance
   (make-loom-instance 
    'COMPARISON-FEATURE
    :feature-type :same-as
    :relationship (get-relation 'same-as)
    :roles (list role1 role2))) )

(defun group-restrictions-by-relation (restrictions)
  ;; Helping function for "generate-list-of-restrictions";
  ;; Return a list of triples of the form
  ;;    <relation, qualification, list of restrictions>;
  (let (table entry relation qualification)
    (loop for res in restrictions
	 when (typep res 'RESTRICTION-FEATURE)
	 do
	 (setq relation (relation res))
	 (setq qualification (qualification res))
	 (setq entry
	       (loop for e in table 
                    when (and (eq (first e) relation)
			 (eq (second e) qualification))
                    return e))
	 (if entry
	     (push res (cddr entry))
	     (push (list relation qualification res) table)))
    table ))

;; generate-instance-attributes patched below (p110)


;;; Patch 2-1-15    12/9/93
;;; Fix malformed CERROR call

(defun coerce-to-context (contextOrNameOrNull &key dont-break-p)
  ;; Return a context corresponding to "contextOrNameOrNull";
  (let ((errorP nil) cxt)
    (setq cxt
	  (cond
	    ((null contextOrNameOrNull) *context*)
	    ((or (symbolp contextOrNameOrNull)
		 (stringp contextOrNameOrNull))
	     (or (find-context contextOrNameOrNull)
		 (if dont-break-p
		     (setq errorP t)
		     (progn (cerror "Return current context"          ;  TAR 12/9/93
                                    "Non-existent context ~S"
                                    contextOrNameOrNull)
                            (current-context)))))
            ((quoted-p contextOrNameOrNull)     ; RMM 4/13/93
             (coerce-to-context (second contextOrNameOrNull)))
            ((not (typep contextOrNameOrNull 'CONTEXT))
             (if dont-break-p
		   (progn (setq errorP t) contextOrNameOrNull)
                   (progn (cerror "Return current context"
                                  "The object ~S is not a context"
			          contextOrNameOrNull)
                          (current-context))))
	    (t 
	     contextOrNameOrNull)))
    (values cxt errorP) ))


;;; Patch 2-1-16    12/10/93
;;; Make this a method.

(defmethod generate-asserted-equivalences ((self T))
  ;; Helping function for "generate-instance-attributes";
  nil)

(defmethod generate-asserted-equivalences ((self NEGATION-MIXIN))  
  ;; Helping function for "generate-instance-attributes";
  ;; Return a list of definitions representing the equivalences in the 
  ;;    asserted restrictions of "self";
  (loop for feat in (asserted-features self)
       when (typep feat 'COMPARISON-FEATURE)
       collect (generate-comparison-clause feat)) )


;;; Patch 2-1-17    12/14/93
;;; Fix calling sequence to conform to with-features, etc.

(export '(with-features with-feature-changes with-default-features))

(defun compute-bindable-features (operation featureList formName)
  ;; Situation:  "with-features" and friends will be setting "featureList";
  ;; Returns only those features in "featureList" which can be legally bound
  ;;    by "formName", complaining about illegal ones;
  (let* ((bannedFeatures '(:disable-classifier :disable-completion 
                           :closed-world :open-world :disable-recognizer))
         (illegalFeatures (intersection bannedFeatures featureList)))
    (if illegalFeatures
      (progn (complain "Can't ~A the feature~P ~{~S~^, ~} inside ~A"
                  operation (length illegalFeatures) illegalFeatures formName)
             (set-difference featureList illegalFeatures))
      featureList) ))


;;; Patch 2-1-18    12/14/93
;;; Speed up "classify-all-concepts";
      
(defun classify-all-concepts ()
  ;; Classify all concepts, together with their sub-concepts, listed in
  ;;    *top-level-unclassified-concepts*;
  ;; Because concepts may be created in the middle of this process, we
  ;;    are careful to pull things off of the TOP of the stack of
  ;;    unclassified concepts (rather than just iterating through
  ;;    a LIST of unclassified concepts);
  (let (concept undefinedConcepts)
    (loop
      (when (null *top-level-unclassified-concepts*)
	(return nil))
      (setq concept (pop *top-level-unclassified-concepts*))
      (unless (or (member :garbage-concept (system-attributes concept))
                  (member :discarded-by-merge (system-attributes concept)))
	(if (and (undefined-p concept)
		 (not (referenced-by-role-p concept)))
	    (push concept undefinedConcepts) 
	    (condition&classify-subgraph concept))))
;    (setq *top-level-unclassified-concepts* undefinedConcepts)  ; RMM 12/14/93
    ))


;;; Patch 2-1-19    12/15/93
;;; Fix problem with calling define-concept with concept object

(defun define-concept--internal (type name options)
  ;; Helping function for "define-concept" and "define-relation";
  ;; ??? BUG: CAN'T CLASSIFY IMMEDIATELY IF THERE IS AN EMBEDDED EXPRESSION:
  (let* ((classifyImmediatelyP (get&remf options :classify-immediately))
	 (sourceOptions options)
	 (*parserContextStack* (list *loom-parse-graph*))
	 *conceptBeingParsed* newConcept)
    (declare (special *parserContextStack* *conceptBeingParsed*))
    (when name
      (setq name (validate-concept-name name))
      (when (not classifyImmediatelyP) 
	(return-from define-concept--internal
	  ;; BUG: need to replace objects in "sourceOptions" with names or expressions
          ;;   Fixed by the "generate-dereferenced-expression" call?  TAR 12/13/93
	  (redefine-concept
           `(,name ,@(generate-dereferenced-expression sourceOptions)) ;  TAR 12/13/93
           type))))
    ;; if name is nil, or "classify-immediately", we assume we are creating
    ;;    a new concept, so we skip some of the checks
    (setq newConcept
	  (create-concept
	    name type (compute-context-from-source-options sourceOptions)
	    :dont-list-as-uninterned
	    (member :temporary (getf options :system-characteristics))))
    (setq *network-is-sealed-p* nil)
    (setq *conceptBeingParsed* newConcept)
    (catch 'parse-concept-definition-catcher
      (parse-source-clauses newConcept sourceOptions)
      ;; NOTE: For unnamed concepts, we delay installation of source until
      ;;    revision is necessary, because the source may be big for unnamed concepts:
      (when (name newConcept)
	(install-source-definition newConcept))
      (case (normalized-3-valued-truth-value classifyImmediatelyP)
	(true
	 (setq newConcept (condition&classify-subgraph newConcept))
	 (cond
	   ((classified-p newConcept)
	    (post-uncompleted-concept newConcept))
	   ((not (member :bad-concept-definition (system-attributes newConcept)))
	    (parsing-error "Can't immediately classify concept ~S" newConcept))))
	(false
	 (post-unclassified-concept newConcept))
	(otherwise
	 (post-unclassified-concept newConcept)
	 (when (not (member :disable-classifier *loom-features*))
	   (classify&complete-all-concepts)
	   (when (member :discarded-by-merge (system-attributes newConcept))
	     (setq newConcept
		   (prog1 
		     (merged-into-concept newConcept) 
		     (setf (merged-into-concept newConcept) nil))))))))
    newConcept ))


(defun generate-dereferenced-expression (expression &key name-unnamed-concepts-p)
  ;; Return a copy of "expression" for which all concept objects have
  ;;    been replaced by symbolic references;
  ;; TO DO:  DECIDE IF WE SHOULD RETURN (name expression) FOR ALL NAMED OBJECTS?
  (typecase expression
    (CONS (if (eq (car expression) :relates)
	      (loop for e in (cdr expression)
		    collect (generate-dereferenced-expression e) into result
		    finally (if (member (car result) '(< > <= >= = <> /=))
				(return result)
			        (return (cons :relates result))))
	    (loop for e in expression
		  collect (generate-dereferenced-expression e))))
    (TBOX-CONCEPT (cond
                   (name-unnamed-concepts-p
	            (let ((*forceNamingOfUnnamedConcepts* t))
	              (declare (special *forceNamingOfUnnamedConcepts*))
	              (generate-reference-definition expression)))
                   ((name expression)
	            (generate-context-compatible-reference expression))
                   (t
	            (generate-dereferenced-expression
	             (getf (parsed-expressions expression) :definition)))))
   ; (CONTEXT (name expression))         ;  TAR 12/13/93
    (otherwise (or (name expression) expression))) )

;;; Patch 2-1-20    12/15/93
;;; Fix merging problem with :compose'd relations

(defun change-source-definition (self &key force-a-change context)
  ;; Generate the current definition of "self", and place that
  ;;    definition into (source-definitions self);
  ;; If "context" is set, temporarily switch to that context
  ;;    so that references to objects not visible from "context" will
  ;;    be prefixed by extended identifiers;
  (let ((savedCxt *context*))
    (unwind-protect
	(progn
	  (change-context context)
	  (if (and (cdr (source-definitions self))
		   (not force-a-change))
	      (complain "Can't change the original definition of ~A because ~A ~%~
                    has multiple definitions.  They must be unmerged first."
		      (name self) (name self))
	      (if (incoherent-p self)
		  ;; conditioned slots are unreliable for incohernt concepts
		  (install-source-definition self)
		  (setf (source-definitions self)
                        `((,(name self)
                          ,@(generate-definition-body
                             self :name-depend-ons-p nil)))))))         ;  TAR 12/13/93
      (change-context savedCxt)) ))

(defun generate-definition-body (self &key augment-p name-depend-ons-p)
  ;; Generate the body of a definition for the concept "self" which is LEGAL
  ;;    in the sense that it can be parsed successfully;
  ;; Note: *dontSubstituteNamesP* is true if the generate places
  ;;    objects rather than names in expanded concept defintions;
  (let ((*dontSuppressNonLegalClausesP* augment-p)
	(*forceNamingOfUnnamedConcepts* name-depend-ons-p)
        (*expandSystemDefinedConceptsP* (not name-depend-ons-p))        ;  TAR 12/13/93
	(*dontSubstituteNamesP* nil))
    (declare (special *dontSuppressNonLegalClausesP* 
		      *forceNamingOfUnnamedConcepts* 
                      *expandSystemDefinedConceptsP*
                      *dontSubstituteNamesP*))
    (help-generate-concept-definition self)) )

;;; Patch 2-1-21    12/15/93
;;; Fix temporal inference for concepts

;; <Patched below>

;;; Patch 2-1-22    12/15/93
;;; Eliminate extraneous empty tell statements; Add Suthers private function;

(export '(save-context-items))

(defun save-context-items (context &key pathName stream path-name
                                   relations concepts behaviors instances)
  "Saves the selected items from `context' to a file names `:pathName' or to
the output stream `:stream'.  The items to be saved are passed as lists of 
objects of the proper type in the arguments `:relations', `:concepts',
`:behaviors' and `:instances'.  These lists may be NIL."

  (obsolete-argument save-context-items path-name pathName)
  (let ((savedContext *context*)
        (*print-level* nil)
        (*print-length* nil)
        #+:CLTL2 (*print-readably* t)
        (*print-array* t)
        (*saving-to-a-file* t))
    (declare (special *saving-to-a-file*))
    (flet ((save-items-to-stream (toStream)
             (format toStream ";;; -*- Mode: LISP; Syntax: Common-Lisp; ~
                               Package: ~A; Base: 10. -*-~%~%" 
                     (package-name *package*))
             (format toStream "(~(~S~) ~S)~%~%"
                     'in-package (package-name *package*))
             (format toStream ";;;       Context:   ~S~%"
                     (name context))
             (format toStream ";;; Last Saved On:    ~A~%~%"
                     (current-time-string))
             (format toStream "(~(~S~) savedContext ~(~S~))~%"
                     'defparameter '(current-context))	; was '*context*  -TAR 4/6/93
             (format toStream "(~(~S~) savedCreationPolicy ~(~S~))~2%"
                     'defparameter nil)
             (help-save-one-context context toStream relations concepts 
                                    behaviors instances)
             (change-context savedContext)
             (format toStream "~%(~(~S~) savedContext)~%" 'change-context)))

      (cond (pathName
             (with-open-file (outputStream pathName :direction :output)
               (save-items-to-stream outputStream))
             (truename pathName))
            (stream
             (save-items-to-stream stream)
             stream)
            (t (grumble "No output file specified for saving context items")
               nil)) )))

;; help-save-one-context patched below:

;; save-one-context patched below


;;; Patch 2-1-23    12/20/93
;;; Return two values when a "get-xxx" function fails with ":no-error-p" set;

(defun signal-tweak-value-error
    (errorType noErrorP instanceOrValue roleOrConcept tweakFn)
  ;; Helping function for "get-value", "set-value", etc.;
  (if noErrorP
      (values nil errorType)
      (progn
	(complain "Error in function `~A'.  "
		  (string-downcase (symbol-name tweakFn)))
	(ecase errorType
	  (:type-clash
	   (cerror """Type clash -- can't assign the value ~S to the role ~S~%~
                  because ~S cannot be of type ~S."
		   instanceOrValue (generate-external-reference roleOrConcept)
		   instanceOrValue (implied-range roleOrConcept)))
	  (:too-many-fillers
	   (cerror """Can't assign multiple fillers to the single-valued role ~S."
		   (generate-external-reference roleOrConcept)))
	  (:missing-instance
	   (cerror """Can't find an instance with identifier ~S." instanceOrValue))
	  ((:missing-role :missing-concept)
	   (let ((metaConcept (case errorType
				(:missing-role "role")
				(otherwise "concept"))))
	     (if (null roleOrConcept)
		 (cerror """Null role passed to set- or add-value function.")
		 (cerror """Can't find a ~A with name ~S." 
			 metaConcept roleOrConcept))))))) )


;;; Patch 2-1-24    12/20/93
;;; Add ":existing-class-name" to legal keywords for formatting;

; patched again below

;;; Patch 2-1-25    12/20/93
;;; Modify "save-kb" so that it doesn't create large "eval-when" forms:

;;  help-save-one-context patched below (p110)

;;; Patch 2-1-26    12/21/93
;;; Fix negated-concepts inheritance and make disjoint-ness test better

(defun condition-negations (self)       ;  RMM 12/21/93
  ;; Inherit negated concepts from parents of "self";
  (loop for super in (super-concepts self)
        do
        (loop for nc in (negated-concepts super)
              do (pushnew nc (negated-concepts self)))) )

(defmethod condition-concept ((self UNARY-ENTITY))
  ;; Achieve a canonical form for "self" in which redundant information
  ;;    has been removed, forward inferences which further restrict
  ;;    the definition have been deduced, and incoherence has been
  ;;    detected;
  ;; A dialogue with the user will ensue before the more significant
  ;;    types of modifications are applied
 #L:trace-cond (trace-values "condition-concept:" self (restrictions self))
  (let ((*hasLocallyDefinedSetFeatureP* (defined-set-feature self))
	*restrictionInducedConjuncts*
	mostSpecificRestrictions mostSpecificCMPs)
    (declare (special *hasLocallyDefinedSetFeatureP* *restrictionInducedConjuncts*))
    ;; NOTE: Nested labels are required here because of a Lucid compiler bug  ; DGB 2/20/91
    (labels ((condition-conjuncts&features ()
	       (condition-conjuncts self)
               (condition-negations self)       ;  RMM 12/21/93
	       (condition-computed-features self)
	       ;; comparisons are conditioned before restrictions so that
	       ;;    :same-as equivalences can cause merging of restrictions:
	       (setq mostSpecificCMPs (condition-comparisons self :tbox)) 
	       (multiple-value-setq (mostSpecificRestrictions mostSpecificCMPs)
		 (condition-restrictions self mostSpecificCMPs :tbox))))
      (labels ((fold-in-restriction-induced-conjuncts ()
		 ;; Note: "propagate-within-restrictions" fills the
		 ;;    special variable *restrictionInducedConjuncts*;
		 (let (foundMoreSpecificConjunctP)
		   (loop for c in *restrictionInducedConjuncts*
			when (or (null (conjuncts self))
				 (not (typelist-specializes-concept-p (conjuncts self) c)))
			do 
			(pushnew c (conjuncts self))
			(setq foundMoreSpecificConjunctP t))
		   (setq *restrictionInducedConjuncts* nil)
		   (when foundMoreSpecificConjunctP
		     (condition-conjuncts&features)
		     (when *restrictionInducedConjuncts*
		       (fold-in-restriction-induced-conjuncts))))))
	(when (pure-set-definition-p self)
	  (integrity-check (null (defined-as self)))
	  (setf (defined-as self) :set))
	(case (defined-as self)
	  (:disjunction (condition-disjuncts self)))
	;; possible side-effect -- set-conditioning may create a new conjunct:
	(condition-set-features self :tbox)
	(convert-comparisons-to-restrictions self :tbox)
	(condition-conjuncts&features)
	(when *restrictionInducedConjuncts*
	  (fold-in-restriction-induced-conjuncts))
	;; now we install the completed restrictions and comparisons
	(setf (restrictions self) mostSpecificRestrictions)
	(setf (comparisons self) mostSpecificCMPs)
;	(attempt-to-change-source-definition self)
	(loop for feature in (bag-append mostSpecificCMPs mostSpecificRestrictions)
	     do (addf (dependents feature) self))
	#L:trace-cond (trace-values "end condition-concept:" (restrictions self))
	self ))))

(defmethod disjoint-concepts-p (concept1 concept2)
  ;; Return true if "concept1" and "concept2" are disjoint;
  ;; Strategy:  Define their conjunction, and see if it is incoherent;
  ;; If there are exactly two "concepts", try to avoid classification
  ;;    by checking caches;  if classification is necessary, update
  ;;    one cache afterward;
  ;; "dont-classify-meet-concept-p" indicates that we can't reenter the
  ;;    classifier, so completion on the meet concept cannot be performed;
  ;; Note: "complete-one-concept" avoids sealing concepts marked as
  ;;    :temporary;
  ;; Note: The special variable *disjointnessDepth*  is tested within
  ;;    "condition-consequents";
  (let ((completeP nil)
        (incoherentP nil)
        commonSub)
    (declare (special *disjointnessDepth*))
    (cond
     ((or (eq concept1 concept2)
          (member concept1 (non-disjoint-concepts-cache concept2)))
      (return-from disjoint-concepts-p nil))
     ((member concept1 (disjoint-concepts-cache concept2))
      (return-from disjoint-concepts-p t)))
    (setq concept1 (consequent-concept concept1))
    (setq concept2 (consequent-concept concept2))
    (cond
     ((or (subconcept-p concept1 concept2)
          (subconcept-p concept2 concept1))
      (setq completeP t))			; incoherentP = nil
     ((setq commonSub (find-shallow-common-subconcept concept1 concept2))
      (setq incoherentP (incoherent-p commonSub))
      (setq completeP t))
     ((or (loop for nc1 in (negated-concepts concept1)
                thereis (subconcept-p concept2 nc1))
          (loop for nc2 in (negated-concepts concept2)
                thereis (subconcept-p concept1 nc2)))
      (setq incoherentP t)
      (setq completeP t))
     (t
      (if (boundp '*disjointnessDepth*)
        ;; compute disjointness unless we exceed the depth bound:
        (when  (< *disjointnessDepth* *disjoint-concepts-p-max-depth*)
          (incf *disjointnessDepth*)
          (multiple-value-setq (incoherentP completeP)
            (compute-disjointness-p concept1 concept2)))
        ;; top-level computation of disjointness:
        (let ((*disjointnessDepth* 0))
          (declare (special *disjointnessDepth*))
          (multiple-value-setq (incoherentP completeP)
            (compute-disjointness-p concept1 concept2))))))
    (cond
     (incoherentP 
      (addf (disjoint-concepts-cache concept1) concept2)
      (addf (disjoint-concepts-cache concept2) concept1))
     (completeP
      (addf (non-disjoint-concepts-cache concept1) concept2)
      (addf (non-disjoint-concepts-cache concept2) concept1)))
    #L:trace-types (trace-values "disjoint-concepts-p" concept1 concept2 incoherentP completeP)
    (when incoherentP t) ))

;;; Patch 2-1-27    12/21/93
;;; Fix incoherent concept reasoning in has-bc-instance-p

;  has-bc-instance-p patched below


;;; Patch 2-1-28    12/22/93
;;; CMU conditionalization for macro obsolete-argument.  It is patched above
;;;   since it is invoked in this file.

;;; Patch 2-1-29    12/22/93
;;; Make "...instance-of-p" more robust, fix "has-instance-p" for built-in types.

(defun instance-of-p (instance concept)
  ;; Return t iff "instance" is an instance of "concept";
  (ensure-visibility-of-updates)        ;  TAR 12/22/93
  (execute-query (has-instance-p concept instance)) )

(defun not-instance-of-p (instance concept)
  ;; Return t iff "instance" is provably not an instance of "concept";
  (ensure-visibility-of-updates)        ;  TAR 12/22/93
  (execute-query (not-has-instance-p concept instance)) )

(defmethod has-instance-p ((concept UNARY-ENTITY) instance)
  ;; Situation: "instance" is a non-LOOM object which is being matched
  ;;    against the concept "concept";
  ;; Instance is "built-in", i.e., it does not have an explicit type
  ;;    that can be used in a subconcept computation -- instead, its
  ;;    satisfaction of a concept can only be evaluated by probing
  ;;    the features of the concept, or by checking to see if it
  ;;    has been explicitly placed in the "local-instances" slot of a concept;
  ;; Return t iff "instance" is an instance of the concept "concept";
  (when (read-only-p concept)
    (return-from has-instance-p (has-bc-instance-p concept instance nil nil)))
  (when (eq concept *thing*) (return-from has-instance-p t))
  (let ((assertedTypes nil))
    (labels ((has-local-instance-p (c)
               (let ((compiledTest 
                      (get (predicate-symbol c) :loom-compiled-predicate)))
                 (if compiledTest
                   (funcall compiledTest instance)
                   (in-local-instances-index-p instance c))))
             (scan-for-types (c)
               (when (has-local-instance-p c)
                 (when (subconcept-p c concept)
                   (return-from has-instance-p t))
                 (pushnew c assertedTypes))
               (loop for sub in (sub-concepts c) 
                     do (scan-for-types sub))))
      (loop for prim in (most-specific-concepts (primitive-concepts concept))
            do (scan-for-types prim))
      (if (primitive-p concept)
        nil
        (progn
          (setq assertedTypes (most-specific-conjuncts
                               (most-specific-concepts assertedTypes)
                               :destructive-p t))
          (loop for type in assertedTypes
                thereis
                (satisfies-concept-definition-p instance concept type)))) )))


;;; Patch 2-1-30    12/22/93
;;; Make "instance--concepts" work for set members;

(eval-when (compile eval load)
  (defmethod duplicate-free-predicate-p ((self UNARY-ENTITY))
    ;; Return t if a retrieve of instances of "self" is guaranteed
    ;;    to be free of duplicates;
    (and (primitive-p self)
	 (null (sub-concepts self))) ))

(defun load-built-in-concepts ()
  ;; Define set concepts and operators that populate the Loom built-in
  ;;    context;
  (change-context 'BUILT-IN-THEORY)

  (defrelation name :characteristics :non-exported :domain Meta-Concept)
  (defrelation parents :characteristics (:non-exported :multiple-valued))
  (defrelation arity :characteristics :single-valued)
  (defrelation roles :characteristics :multiple-valued)
  (defrelation characteristics :characteristics :multiple-valued)

  (defconcept CONS-OR-NULL
    :is-primitive Constant
    :predicate listp)

  ;; Knowledge Bases and Contexts:

  (defconcept Knowledge-Base
    :roles ((name :function name)
            (parents :function parent-kbs))
    :implies (:and (:the name Symbol)
                   (:all parents Knowledge-Base))
    :existing-class-name Knowledge-Base)

  (defconcept Context
    :roles ((name :function name)
            (parents :function parent-contexts))
    :implies (:and (:the name Symbol)
                   (:all parents Context))
    :existing-class-name Context)

  ;; Collections, and Sets:

  (defrelation members
    :domain Collection
    :characteristics :multiple-valued)

  (defconcept Collection
    :roles (members 
            count))

  (defconcept Set
    :is-primitive Collection
    :roles (members
            member-type
            (cardinality :function ((?self) (length (members ?self))))
;; CAN'T GENERATE ROLE ACCESSOR HERE:
;            (count :function ((?self) (length (members ?self))))
            )
    :mixin-classes CLOS-INSTANCE )

  (defconcept List
    :is-primitive (:and Collection Cons-Or-Null)
    :roles ((members :function identity)
;; CAN'T GENERATE ROLE ACCESSOR HERE:
;            (count :function length)
;            (length :function length) ; Can't make this a method!!
            ;; this is for Loom's use only:
            (cardinality :function length))
    :existing-class-name CONS
    :predicate listp)

  (defrelation member-of
    :is (:inverse members)
    :range Collection
    :predicate ((?item ?collection)
                (member ?item (compute-members-of-instance ?collection)
                        :test #'equal)))

  (defrelation cardinality
    :domain Collection :range Integer
    :characteristics (:read-only :single-valued)) ; TAR 10/26/93

  (defrelation subset
    :domain Set :range Set
    :predicate ((set1 set2) (subset-of-set-p set1 set2)))
  (defrelation same-as
    :is-primitive subset
    :characteristics (:symmetric :perfect :read-only)
    :function ((arg1) arg1)
    :predicate ((arg1 arg2) (same-as-p arg1 arg2)))

  ;; Asserted within "detect-incoherence-p":
  ;; TO DO: MAKE THIS A PROPERTY:
  (defconcept Incoherent
    :function (() (list-local-instances (loom-constant Incoherent)))    ; TAR 8/13/93
    :predicate ((?self) (consp (find-type&residue-features ?self))) )
  (defproperty Badly-Defined            ;  TAR 7/19/94
    :function (() (remove :bad-definition 
                          (generate-instances (loom-constant meta-concept))
                          :key #'system-attributes :test-not #'member))
    :predicate bad-definition-p
    :domain Meta-Concept)
  ;; Asserted within "update-time-line":
  (defconcept Temporal-Incoherent	; TAR 8/18/93
    :characteristics (:temporal :read-only)) ;Does :read-only do anything here?
  
  ;; Lattice of Numeric-comparison Operators

;; TO DO: REWRITE THESE TO WORK WITH SYMBOLIC-SCALARS ALSO:
;;        THEN MODIFY THEIR DOMAINS!
  
  (defrelation >= 
    :domain Number :range Number
    :characteristics (:perfect :read-only)
    :predicate >= )
  (defrelation <= :is (:inverse >=) :predicate <=)
  (defrelation /=
    :domain Number :range Number
    :characteristics (:symmetric :perfect)
    :predicate /= )
  (defrelation <> :is /=)
  (defrelation >
    :domain Number :range Number
    :is (:and /= >=)
    :predicate >
    :characteristics (:perfect :read-only))
  (defrelation < :is (:inverse >) :predicate <)
  ;; "=" is defined to work with everything, not just scalars:
  (defrelation =
    :is (:and >= <=)
    :function ((arg1) arg1)
    :predicate equal
    :characteristics (:symmetric :perfect :read-only))
  
  ;; Arithmetic
  
  (defrelation +
    :arity 3
    :domains (Number Number) :range Number
    :characteristics (:commutative :perfect)
    :function +)
  (defrelation -
    :arity 3
    :domains (Number Number) :range Number
    :characteristics :perfect
    :function -)
  (defrelation *
    :arity 3
    :domains (Number Number) :range Number
    :characteristics (:commutative :perfect)
    :function *)
  (defrelation /
    :arity 3
    :domains (Number Number) :range Number
    :characteristics (:perfect)
    :function /)
  (defrelation max
    :domain Collection :range Number
    :function ((?numbers) (apply (function max) ?numbers)))
  (defrelation min
    :domain Collection :range Number
    :function ((?numbers) (apply (function min) ?numbers)))

  (defrelation sum
    :domain Collection  :range Number
    :function ((?numbers) (loop for i in ?numbers sum i)))
  (defrelation count
    :domain Collection  :range Number
;; REMOVE THIS WHEN WE RESOLVE THE PACKAGE PROBLEM WHEN count ROLES
;;    DEFINE THEIR OWN LOCAL PREDICATES (METHODS):     RMM 8/13/93
    :function ((?set) (first (retrieve ?r (cardinality ?set ?r))))
    )


  ;; Reified Relations

  (defconcept A-Reified-Relation
     :implies (:and (:at-least 1 domain)
                    (:at-least 1 range)))
  (defrelation domain)
  (defrelation range)
  )

(defun load-meta-concepts ()
  ;; Define meta-concepts that populate the Loom built-in context; 
  (change-context 'BUILT-IN-THEORY)

  ;; THIS SHOULD BE A PROPERTY, BUT PROPERTIES CAN'T HAVE ROLES!!!
  ;; BUG: COMPUTED ROLES DON'T WORK IF THERE IS NO SHADOW CLASS:
  (defconcept Loom-Thing
    :roles ((xidentifier :function identifier)
            (xtype :function find-type&residue-features)
;; REDEFINE "types", "asserted-concepts", and "cached-concepts" AS RELATIONS,
;;    NOT AS ROLES!!!:
;            (types
;             :function ((?self) (find-named-superconcepts-of-supers
;                                 (execute-query
;                                  (compute-more-specific-type ?self :backward-chaining-p t)))))
;            (asserted-concepts 
;             :function ((?self) (find-named-superconcepts-of-supers
;			         (loop for entry in (conjuncts-table ?self)
;			              when (assertion-p (cdr entry))
;			              collect (car entry)))))
;            (cached-concepts :function ((?self) (find-named-superconcepts-of-supers 
;			                         (db-type ?self))))
            )
    :implies (:and (:the xidentifier Symbol)
                   (:the xtype Concept)
;                       (:all types Concept)
;                       (:all asserted-concepts Concept)
;                       (:all cached-concepts Concept)
                   )
    :characteristics :system-defined
    :predicate ((?self) (typep ?self '(or BASIC-INSTANCE CLOS-INSTANCE))) )

  ;; THIS REDEFINES A CONCEPT DEFINED IN "sets.lisp" AND CAUSES EVERYTHING TO BREAK:
;  (defproperty Non-Loom-Thing :is (not Loom-Thing))
  
  ;; the-relation

  (defrelation the-relation
    :arity 3
    :domains (THING INTEGER) :range Meta-Concept
    :function the-relation )

  ;; TO DO: REDEFINE THIS TO INCLUDE ROLES (BUT THEN THERE WOULD BE NO ASSOCIATED CLOS
  ;;    CLASS, AND THE ROLES DEFINED BELOW WOULD NOT BE APPROPRIATE):
  (defconcept Meta-Concept
    :roles ((name :function name)
            (arity :function arity)
            (characteristics :function ((?self) (attributes ?self))))
    :implies (:and (:all roles Role)
                   (:the name Symbol)
                   (:all properties Symbol))
    :existing-class-name TBOX-CONCEPT )
  
  (defconcept Concept-or-Property
    :is (:or Concept Property)
    :roles (properties
;            (restrictions :function restrictions)
;            (components :function ((?self) 
;                                   (append (restrictions ?self)
;                                           (comparisons ?self)
;                                           (computed-features ?self))))
            )
;    :implies (:all restrictions Restriction)
    )

  (defconcept Concept
    :is-primitive Meta-Concept
    :roles ((roles :function get-roles)
            (instances :function
	               ((?self)
	                (let ((set (defined-set-feature ?self)))
	                  (if set
		            (typecase set
		              (SYMBOLIC-INTERVAL (symbols set))
		              (SET-FEATURE (members set)))
		            (generate-instances ?self))))))
    :existing-class-name UNARY-CONCEPT
    :function (() (let ((result nil))
		    (do-concepts (concept) (push concept result))
		    result)) )

  (defrelation instances :characteristics :multiple-valued) ;; override :single-valued inference

  ;; BUG: (ask (Property Non-Loom-Thing)) RETURNS NIL:
  (defconcept Property
    :is-primitive Meta-Concept
    :roles ((domain :function implied-domain))
    :implies (:the domain Concept)
    :existing-class-name UNARY-RELATION )

  (defconcept Relation
    :is-primitive Meta-Concept
    :roles ((domain :function implied-domain)
            (range :function implied-range)
            (inverse :function ((?self) (when (typep ?self 'BINARY-RELATION)
                                          (inverse ?self)))))
    :implies (:and (:the domain Concept)
                   (:the range Concept))
    :existing-class-name TBOX-RELATION )

  (defrelation direct-subrelations
    :characteristics (:multiple-valued :read-only)
    :domain Meta-Concept :range Meta-Concept
    :function ((?self) (find-named-subconcepts-of-subs (sub-concepts ?self))))
  (defrelation direct-superrelations
    :is (:inverse direct-subrelations)
    :characteristics (:multiple-valued :read-only)
    :function ((?self) (find-named-superconcepts-of-supers (super-concepts ?self))))
  (defrelation subrelations
    :characteristics (:multiple-valued :read-only)
    :domain Meta-Concept :range Meta-Concept
    :function ((?self) (append-transitively 
			  ?self sub-concepts 
			  (lambda (sub) 
			    (unless (or (eq sub ?self)
					(system-defined-name-p sub)) 
			      (list sub)))
			  :use-pass-counter t))
    :predicate ((super sub) (member super (all-super-concepts sub))))    
  (defrelation superrelations
    :is (:inverse subrelations)
    :characteristics (:multiple-valued :read-only)
    :function ((?self) (remove-system-named-concepts (all-super-concepts ?self)))
    :predicate ((sub super) (member super (all-super-concepts sub))))

  (defrelation most-specific-concepts
    :domain Set
    :characteristics :multiple-valued
    :function ((?self) (most-specific-concepts ?self)) )

;  (defrelation supers--named-super-concepts
;    :domain Set :range Concept
;    :characteristics :multiple-valued
;    :function ((?supers) (find-named-superconcepts-of-supers ?supers)) )
; 
; (defrelation subs--named-sub-concepts
;    :domain Set :range Concept
;    :characteristics :multiple-valued
;    :function ((?subs) (find-named-subconcepts-of-subs ?subs)) )
	       
  (defrelation instance-of
    :is (:inverse instances)
    :range Concept
    :predicate ((?instance ?concept) (has-instance-p ?concept ?instance)) )

  (defrelation isa
    :range Concept
    :predicate ((?object ?concept) 
                (typecase ?object
                  (TBOX-CONCEPT 
                   (subconcept-p ?object ?concept))
                  ((OR DB-INSTANCE CLOS-INSTANCE)       ; TAR 8/12/93
                   (has-instance-p ?concept ?object)))) )

  (defproperty user-defined
    :domain Meta-Concept
    :predicate ((?c) (not (system-defined-p ?c))) )
  (defproperty primitive
    :domain Meta-Concept
    :predicate ((?self) (primitive-p ?self)) )
  (defproperty incoherent-concept
    :domain Meta-Concept
    :predicate ((?self) (member :incoherent (attributes ?self))) )
  (defproperty single-valued
    :domain Relation
    :predicate relation-is-single-valued-p
    ;; Was: ((?self) (member :single-valued (attributes ?self)))
    )
  (defproperty single-valued
    :domain Relation
    :predicate ((?self) (member :single-valued (attributes ?self))) )
  (defproperty closed
    :domain Meta-Concept
    :predicate ((?r) (concept-is-closed-p ?r)) )
  ;; Temporal properties of numbers:
  (defproperty past
    :domain Number
    :predicate ((?self) (if (eql *query-world-time-suffix* '+)
                          (<= ?self *query-world-time*)
                          (< ?self *query-world-time*))))
  (defproperty future
    :domain Number
    :predicate ((?self) (if (eql *query-world-time-suffix* '-)
                          (>= ?self *query-world-time*)
                          (> ?self *query-world-time*))))
    
  (defconcept Binary-Relation
    :is (:and Relation (:the arity 2)))
  (defconcept Unary-Function
    :is-primitive Binary-Relation
    :predicate ((?r) (and (typep ?r 'BINARY-RELATION)   ; TAR 9/28/93
                          (role-is-single-valued-p ?r))) )

  (defrelation implies
    :is (:function (?c) (remove-system-named-concepts 
			  (let ((consequentConcept (consequent-concept ?c)))
			    (cons consequentConcept
				  (all-super-concepts consequentConcept)))))
    :domain Concept :range Concept
    :characteristics :multiple-valued)

  (defrelation term-implies
    :characteristics :multiple-valued
    :function ((?self)
               (remove-system-named-concepts
                (remove-duplicates
                 (typecase ?self
                   (UNARY-CONCEPT
                    (let ((consequentConcept (consequent-concept ?self)))
                      (cons consequentConcept
                            (all-super-concepts consequentConcept))))
                   (CLASSIFIABLE-OBJECT ; was otherwise ; TAR 10/18/93
                    (let ((consequentRelations
                           (loop for dep in (non-tbox-dependents ?self)
                                when (and (meta-concept-p dep)
                                          (member ?self (antecedents dep)))
                                collect dep)))
                      (cons ?self
                            (append (all-super-concepts ?self)
                                    consequentRelations
                                    (loop for rel in consequentRelations
                                         append (all-super-concepts rel)))))))))) )



  ;;
;;;;;; Roles
  ;;

  (defconcept Role
    :roles (concept
            relation
            (name :function ((?self) (name (relation ?self))))
            (types :function ((?self) (get-role-types
                                       (concept ?self) (relation ?self))))
            (min-cardinality :function ((?self) (get-role-min-cardinality
                                                 (concept ?self) (relation ?self))))
            (max-cardinality :function ((?self) (get-role-max-cardinality
                                                 (concept ?self) (relation ?self))))
            (cardinality :function ((?self) (get-role-cardinality
                                             (concept ?self) (relation ?self)))))
    :implies (:and (:the concept Concept)
                   (:the relation Relation)
                   (:the min-cardinality Integer)
                   (:the cardinality Integer))
    :existing-class-name Role)

  (defrelation the-role
    :domains (Concept Relation) :range Role
    :function ((?concept ?relation) (get-role ?concept ?relation)) )

  (defrelation concept :domain Role :range Concept 
    :characteristics :single-valued)    ;; override :multiple-valued inference
  (defrelation relation :domain Role :range Relation
    :characteristics :single-valued)    ;; override :multiple-valued inference
  (defrelation types :characteristics :multiple-valued) ;; override :single-valued inference



  ;;
;;;;;; relations that have ONTOLINGUA counterparts with similar names:
  ;;

  (defrelation role-values
    "Given an instance or concept and a relation, return the fillers of the
     corresponding role."
    :domains (Thing Relation)
    :characteristics :multiple-valued
    :function ((?concept ?relation) (get-role-values ?concept ?relation)) )
  (defrelation role-types
    :domains (Thing Relation) :range Concept
    :function ((?concept ?relation) (get-role-types ?concept ?relation)))
  (defrelation role-cardinality
    :domains (Thing Relation) :range Integer
    :is (:and role-min-cardinality role-max-cardinality)
    :function ((?concept ?relation)
               (let ((min (get-role-min-cardinality ?concept ?relation)))
                 (when (eql min (get-role-max-cardinality ?concept ?relation))
                   min)))
    :characteristics :single-valued)
  (defrelation role-min-cardinality
    :domains (Thing Relation) :range Integer
    :function ((?concept ?relation) (get-role-min-cardinality ?concept ?relation)) )
  (defrelation role-max-cardinality
    :domains (Thing Relation) :range Integer
    :function ((?concept ?relation) (get-role-max-cardinality ?concept ?relation)) )


  ;;
;;;;;; Other non-Ontolingua relations
  ;;
  
  (defrelation predecessor
    :domains (Concept Constant) :range Constant
    :function ((set member)
               (let ((feature (defined-set-feature (get-concept set))))
	         (when feature 
	           (compute-predecessor-in-interval feature member)))) )

  (defrelation successor
    :domains (Concept Constant) :range Constant
    :function ((set member)
               (let ((feature (defined-set-feature (get-concept set))))
	         (when feature 
	           (compute-successor-in-interval feature member)))) )
  ) ;; end "load-meta-concepts"

(defun load-obsolete-concepts ()
  ;; Compatibility function;
  (change-context 'BUILT-IN-THEORY)

  (defrelation identifier--instance
    :is (:function (?id) (get-instance ?id))
    :domain Symbol)
  (defrelation name--concept
    :is (:function (?name) (get-concept ?name))
    :domain Symbol :range Concept)
  (defrelation name--relation
    :is (:function (?id) (get-relation ?id))
    :domain Symbol :range Relation)

  (defrelation concept--name
    :is (:function (?concept) (name ?concept))
    :domain Concept :range Symbol)
  (defrelation relation--name
    :is (:function (?relation) (name ?relation))
    :domain Relation :range Symbol)
  (defrelation relation--domain
    :is (:function (?r) (implied-domain ?r))
    :domain Relation :range Concept)
  (defrelation relation--range
    :is (:function (?r) (implied-range ?r))
    :domain Relation :range Concept)
  (defrelation concept--instances
    :is (:function
	  (?concept)
	  (let ((set (defined-set-feature ?concept)))
	    (if set
		(typecase set
		  (SYMBOLIC-INTERVAL (symbols set))
		  (SET-FEATURE (members set)))
		(generate-instances ?concept))))
    :domain Concept
    :characteristics :multiple-valued)

  (defrelation subconcepts
    :is (:function (?c) (append-transitively 
			  ?c sub-concepts 
			  (lambda (self) 
			    (unless (or (eq self ?c)
					(system-defined-name-p self)) 
			      (list self)))
			  :use-pass-counter t))
    :characteristics (:multiple-valued :read-only)
    :domain Meta-Concept :range Meta-Concept
    :predicate ((super sub) (member super (all-super-concepts sub))))    
  (defrelation direct-subconcepts
    :is (:inverse direct-superconcepts)
    :function ((?c) (find-named-subconcepts-of-subs 
                     (sub-concepts ?c)))
    :characteristics (:multiple-valued :read-only))
  (defrelation subconcept*
    :is (:function (?c) (append-transitively 
			  ?c sub-concepts 
			  (lambda (self) 
			    (unless (or (eq self ?c)
					(system-defined-name-p self)) 
			      (list self)))
			  :use-pass-counter t))
    :domain Meta-Concept :range Meta-Concept
    :characteristics (:multiple-valued :read-only))
  (defrelation superconcepts
    :is (:inverse subconcepts)
    :characteristics (:multiple-valued :read-only)
    :function ((?c) (remove-system-named-concepts (all-super-concepts ?c)))
    :predicate ((sub super) (member super (all-super-concepts sub))))
  (defrelation direct-superconcepts
    :function ((?c) (find-named-superconcepts-of-supers 
                     (super-concepts ?c)))
    :domain Meta-Concept :range Meta-Concept
    :characteristics (:multiple-valued :read-only)) 
  (defrelation superconcept+
    :is (:function (?c) (remove-system-named-concepts 
			  (all-super-concepts ?c)))
    :domain Meta-Concept :range Meta-Concept
    :characteristics (:multiple-valued :read-only))
  (defrelation superconcept*
    :is (:function (?c) (remove-system-named-concepts 
			  (cons ?c (all-super-concepts ?c))))
    :domain Meta-Concept :range Meta-Concept
    :characteristics (:multiple-valued :read-only))
  (defrelation concept--characteristics
    :is (:function (?c) (attributes ?c))
    :domain Concept
    :characteristics :multiple-valued)
  (defrelation concept--attributes
    :is (:function (?c) (attributes ?c))
    :domain Concept
    :characteristics :multiple-valued)
  (defrelation instance-of
    :is (:predicate (?instance ?concept)
          (has-instance-p ?concept ?instance))
    :range Concept)
  (defconcept named-p
    :is (:and Meta-Concept
	      (:predicate (?c) (and (typep ?c 'tbox-concept)   ; TAR 9/16/93
                                    (not (system-defined-p ?c))))))
  (defrelation instance--type
    :is (:function (?i) (values (find-type&residue-features ?i))))
  (defrelation instance--identifier
    :is (:function (?i) (object-name ?i)))
  (defrelation instance--value-restriction
    :domains (Thing Relation)
    :is (:function (?instance ?relation)
		   (compute-value-restriction-of-instance ?instance ?relation)))
  (defrelation instance--min-restriction
    :domains (Thing Relation)
    :is (:function (?instance ?relation)
		   (compute-min-restriction-of-instance ?instance ?relation)))
  (defrelation instance--max-restriction
    :domains (Thing Relation)
    :is (:function (?instance ?relation)
		   (compute-max-restriction-of-instance ?instance ?relation)))
  (defrelation instance--concepts
    :is (:function (?i) (if (symbolp ?i)
			    (get-types `',?i)
			    (get-types ?i)))
    :characteristics :multiple-valued)
  (defrelation instance--asserted-concepts
    :is (:function (?i) (get-types ?i :asserted-p t))
    :characteristics :multiple-valued)
  (defrelation instance--cached-concepts
    :is (:function (?i) (get-types ?i :direct-p t))
    :characteristics :multiple-valued)
  (defrelation instance--forward-chaining-type
    :is (:function (?i) (and (typep ?i 'LOOM::BASIC-INSTANCE)    ; TAR 9/27/93
                             (find-named-superconcepts-of-supers 
			      (list-of	; DGB 8/13/93
			       (db-type ?i)))))
    :characteristics :multiple-valued)

  ;;
;;;;;; Restriction predicates
  ;; 

  (defconcept Restriction
      :roles (relation
              (value-type :function ((?self) (when (typep ?self 'VALUE-RESTRICTION)
                                              (value-restriction ?self))))
              (minimum :function ((?self) (when (typep ?self 'MIN-RESTRICTION)
                                            (lower-bound ?self))))
              (maximum :function ((?self) (when (typep ?self 'MAX-RESTRICTION)
                                            (upper-bound ?self))))
              (direct-dependents :function ((?self) 
                                   (loop for dep 
                                         in (union (dependents ?self) (non-tbox-dependents ?self))
			                 when (concept-p dep)
			                 collect dep))))
      :implies (:and (:the relation Relation)
                     (:the value-type Concept)
                     (:the minimum Integer)
                     (:the maximum Integer)
                     (:all direct-dependents Concept))
      :existing-class-name RESTRICTION-FEATURE
      :predicate ((?self) (typep ?self 'RESTRICTION-FEATURE)) )

    (defrelation direct-dependents :characteristics :multiple-valued) ;; override :single-valued inference


  (defconcept value-restriction
    :is-primitive restriction
    :characteristics :perfect
    :existing-class-name Value-Restriction
    :predicate ((?r) (typep ?r 'VALUE-RESTRICTION)) )
  (defconcept min-restriction
    :is-primitive restriction
    :characteristics :perfect
    :existing-class-name Min-Restriction
    :predicate ((?r) (typep ?r 'MIN-RESTRICTION)) )
  (defconcept max-restriction
    :is-primitive restriction
    :characteristics :perfect
    :existing-class-name Max-Restriction
    :predicate ((?r) (typep ?r 'MAX-RESTRICTION)) )

  (defrelation concept--restrictions
    :is (:function (?c) (implied-restrictions ?c))
    :characteristics :multiple-valued
    :domain Concept)
  (defrelation restriction--concepts
    :is (:inverse concept--restrictions)
    :range Concept :domain restriction-p
    :characteristics :multiple-valued
    :function ((res) (loop for dep 
			   in (union (dependents res) (non-tbox-dependents res))
			   when (concept-p dep)
			   collect dep)))
  (defrelation restriction--relation
    :is (:function (?r) (relation ?r))
    :range Relation :domain restriction-p)
  (defrelation relation--restrictions
    :is (:inverse restriction--relation)
    :characteristics :multiple-valued
    :function ((r) (loop for dep 
			 in (union (dependents r) (non-tbox-dependents r))
			 when (typep dep 'RESTRICTION-FEATURE)
			 collect dep)))
  (defrelation restriction--value-restriction
    :is (:function (?r) (when (typep ?r 'VALUE-RESTRICTION)
			  (value-restriction ?r)))
    :domain restriction-p)
  (defrelation restriction--qualification
    :function qualification
    :domain restriction-p)
  (defrelation restriction--min
    :is (:function (?r) (when (typep ?r 'MIN-RESTRICTION)
			  (lower-bound ?r)))
    :domain restriction-p)
  (defrelation restriction--max
    :is (:function (?r) (when (typep ?r 'MAX-RESTRICTION)
			  (upper-bound ?r)))
    :domain restriction-p)
  (defconcept restriction-p
    :is (:predicate (?r) (typep ?r 'RESTRICTION-FEATURE))
    :characteristics :perfect)
  (defconcept value-restriction-p
    :is (:and restriction-p
	      (:predicate (?r) (typep ?r 'VALUE-RESTRICTION)))
    :characteristics (:perfect :predicate-specializes-parents))
  (defconcept min-restriction-p
    :is (:and restriction-p
	      (:predicate (?r) (typep ?r 'min-RESTRICTION)))
    :characteristics (:perfect :predicate-specializes-parents))
  (defconcept max-restriction-p
    :is (:and restriction-p
	      (:predicate (?r) (typep ?r 'max-RESTRICTION)))
    :characteristics (:perfect :predicate-specializes-parents))

;; THESE "role" PREDICATES ARE NOW OBSOLETE BECAUSE WE HAVE RE-INVENTED ROLES:
  (defconcept Old-Role
    :is-primitive Meta-Concept
    :implies (:and (:exactly 1 role--relation)
                   (:exactly 1 role--instance)))	; RMM 5/20/92

  (defrelation has-role
    :domain Meta-Concept)
  (defrelation role-members
    "Given an instance or concept and a relation, return the fillers of the
     corresponding role."
    :domains (Thing Relation)
    :characteristics :multiple-valued
    :function ((?concept ?relation) (get-role-values ?concept ?relation)) )
  (defrelation role--relation
    :domain Role :range Relation
    :characteristics :single-valued)
  (defrelation role--instance
    :domain Role
    :characteristics :single-valued)
  (defrelation role--concept
    :is (:and role--instance
              (:range Concept))
    :characteristics :single-valued)
  (defrelation role--value
    :is (:satisfies (?role ?value) 
		    (role-values
		      (role--instance ?role)
		      (role--relation ?role)
		      ?value))
    :domain Role
    :characteristics :single-valued)

  ;;
;;;;;; Renaming
  ;; 


  (defproperty primitive-p :is primitive)
  (defproperty single-valued-p :is single-valued)
  (defproperty user-defined-p :is user-defined)

  (defrelation direct-subconcept :is direct-subconcepts)
  (defrelation direct-superconcept :is direct-superconcepts)
  (defrelation instance-of-p :is instance-of)
  (defrelation isa-p :is isa)
  (defrelation instance--asserted-type :is instance--asserted-concepts
    :characteristics :multiple-valued)

  ) ;; end "load-obsolete-concepts"
 



;; Redefine Tbox elements, etc. to get the effect of the above patch
;;    without necessarily reinitializing the network;

(defmethod get-role-types ((self T) relation)
  (declare (ignore relation))
  nil)
(defmethod get-role-min-cardinality ((self T) relation)
  (declare (ignore relation))
  nil)
(defmethod get-role-max-cardinality ((self T) relation)
  (declare (ignore relation))
  nil)
(defmethod get-role-values ((self T) relation)
  (declare (ignore relation))
  nil)

(defmethod seal-relation ((self N-ARY-RELATION))
  ;; Called by "help-seal-one-concept";
  ;; "self" is a non-binary computed relation;
  ;; Insure that its predicate function gets sealed;
  ;; Create tuple index if necessary;
  (declare (special *unsealedRelationPredicates*))
  (pushnew :unsealed-predicate (system-attributes self))
  (push self *unsealedRelationPredicates*)
  (if (hashed-relation-p self)
      (progn
	(when (null (tuple-index self))
	  (setf (tuple-index self) (make-hash-table :test #'equal)))
	(setf (key-matches-tuple-p-fn self) #'equal))
       (setf (key-matches-tuple-p-fn self) 
	 (if (and (single-valued-p self)
		  (not (hashed-relation-p self)))
	     (let ((keyLength (1- (arity self))))
	       (case keyLength
		 (2 #'equal-places-1&2-p)
		 (3 #'equal-places-1&2&3-p)
		 (otherwise
		  (find-or-create-key-matches-tuple-fn keyLength))))
	      #'equal))) )



(let ((savedCxt (current-context))
      (*error-output* (make-string-output-stream)))
  (export '(role-members restriction--qualification))
  (change-context (find-context "BUILT-IN-THEORY"))
  (defproperty single-valued
    :domain Relation
    :predicate relation-is-single-valued-p)
  (defrelation /=
    :domain Number :range Number
    :characteristics (:symmetric :perfect)
    :predicate /= )
  (defrelation <> :is /=)
  (defrelation < :is (:inverse >) :predicate <)
  (defrelation <= :is (:inverse >=) :predicate <=)
  (defrelation roles :characteristics :multiple-valued)
  (defrelation characteristics :characteristics :multiple-valued)
  (defrelation role-types
    :domains (Concept Relation) :range Concept
    :characteristics :multiple-valued
    :function ((?concept ?relation) (get-role-types ?concept ?relation)))
  (defrelation instance--concepts
    :is (:function (?i) (if (symbolp ?i)
			    (get-types `',?i)
			    (get-types ?i)))
    :characteristics :multiple-valued)
  (defrelation restriction--qualification
    :function qualification
    :domain restriction-p)
  (defrelation restriction--concepts
    :is (:inverse concept--restrictions)
    :range Concept :domain restriction-p
    :characteristics :multiple-valued
    :function ((res) (loop for dep 
			   in (union (dependents res) (non-tbox-dependents res))
			   when (concept-p dep)
			   collect dep)))
  (defrelation relation--restrictions
    :is (:inverse restriction--relation)
    :characteristics :multiple-valued
    :function ((r) (loop for dep 
			 in (union (dependents r) (non-tbox-dependents r))
			 when (typep dep 'RESTRICTION-FEATURE)
			 collect dep)))
  (defrelation role-members
    "Given an instance or concept and a relation, return the fillers of the
     corresponding role."
    :domains (Thing Relation)
    :characteristics :multiple-valued
    :function ((?concept ?relation) (get-role-values ?concept ?relation)) )
  (defrelation role-types
    :domains (Thing Relation) :range Concept
    :function ((?concept ?relation) (get-role-types ?concept ?relation)))
  (defrelation role-cardinality
    :domains (Thing Relation) :range Integer
    :is (:and role-min-cardinality role-max-cardinality)
    :function ((?concept ?relation)
               (let ((min (get-role-min-cardinality ?concept ?relation)))
                 (when (eql min (get-role-max-cardinality ?concept ?relation))
                   min)))
    :characteristics :single-valued)
  (defrelation role-min-cardinality
    :domains (Thing Relation) :range Integer
    :function ((?concept ?relation) (get-role-min-cardinality ?concept ?relation)) )
  (defrelation role-max-cardinality
    :domains (Thing Relation) :range Integer
    :function ((?concept ?relation) (get-role-max-cardinality ?concept ?relation)) )
  (defproperty Badly-Defined            ;  TAR 7/19/94
    :function (() (remove :bad-definition 
                          (generate-instances (loom-constant meta-concept))
                          :key #'system-attributes :test-not #'member))
    :predicate bad-definition-p
    :domain Meta-Concept)
   (defconcept List
     :is (:and Collection Cons-Or-Null)
     :roles ((members :function identity)
 ;; CAN'T GENERATE ROLE ACCESSOR HERE:
 ;            (count :function length)
 ;            (length :function length) ; Can't make this a method!!
             ;; this is for Loom's use only:
             (cardinality :function length))
     :existing-class-name CONS
     :predicate listp)

  (finalize-definitions)
  (loop for name in '(constant number integer character string symbol)          ;  TAR 11/30/94
        do (setf (defined-as (find-concept name)) :set))
  (close *error-output*)
  (change-context savedCxt) )


;;; Patch 2-1-31    12/22/93
;;; Change calling sequences to reduce consing.

(defun monitor-rete-instrumented-test 
       (node instance satisfiedP roleGenerators conceptTests conceptGenerators)
  ;; Helping function for "monitor-rete-feature-p";
  ;; Situation: The outcome "satisfiedP" of evaluating "feature" on
  ;;    "instance" depends on tests collected into the three lists
  ;;    "roleGenerators", "conceptTests" and "conceptGenerators";
  ;; Plant local and/or remote rete bombs on appropriate instances to detect
  ;;    possible changes in support for this computation;
  (loop for entry in roleGenerators	; role generators
	 do
	 (plant-rete-role-bomb 
	   instance node			; dependent instance
	   (cdr entry)				; trigger role
	   satisfiedP
	   (car entry)))			; trigger instance
  (loop for (triggerInstance triggerConcept . conceptSatisfiedP) in conceptTests
        do
        (if (consp triggerConcept)
          (plant-rete-conflict-bomb
           instance node			; dependent instance
           (second triggerConcept)      	; actual concept
           satisfiedP
           triggerInstance			; trigger instance
           conceptSatisfiedP)			; concept-was-satisfied-p
          (plant-rete-concept-bomb
           instance node			; dependent instance
           triggerConcept satisfiedP
           triggerInstance			; trigger instance
           conceptSatisfiedP)))			; concept-was-satisfied-p
    (loop for type in conceptGenerators
	 do 
	 (plant-rete-concept-generator-bomb type instance node satisfiedP)) )


(defun monitor-non-totally-primitive-concept-p (node instance)
  ;; Situation: "concept" is a complex anchored concept;
  ;; Set up instrumentation, perform the query, install bombs, and
  ;;    return query result;
  (let ((*collectedRoleGenerators* nil)
	(*collectedConceptTests* nil)
	(*collectedConceptGenerators* nil)
	satisfiedP)		       
    (declare (special *collectedRoleGenerators* *collectedConceptTests*
		      *collectedConceptGenerators*))
    (setq satisfiedP (has-instance-p (rete-test-object node) instance))
    (monitor-rete-instrumented-test 
      node instance satisfiedP *collectedRoleGenerators*
      *collectedConceptTests* *collectedConceptGenerators*)
    satisfiedP ) )

(defun monitor-rete-feature-p (node instance &key disjunction-p)
  ;; Plant rete bombs on "instance" to monitor the feature
  ;;    "(rete-test-object node)" and inform "node" if the feature 
  ;;    status changes wrt "instance";
  ;; Return t if "instance" satisfies the test feature on "node";
  ;; Note: Some callers of this function have already performed a
  ;;    feature probe, and don't make use of the returned value;
  (let ((feature (rete-test-object node))
	satisfiedP)
    (if (or disjunction-p
	    (instrument-p feature)
 ;; THIS SHORT-CIRCUIT MAY BECOME PERMANENT:
            t)
	(let ((*collectedRoleGenerators* nil)
	      (*collectedConceptTests* nil)
	      (*collectedConceptGenerators* nil))		       
	  (declare (special *collectedRoleGenerators* *collectedConceptTests*
			    *collectedConceptGenerators*))
	  (setq satisfiedP 
		(if disjunction-p
		    (loop for c in feature
			 thereis (has-instance-p c instance))
		    (rete-feature-is-satisfied-p feature instance)))
	  (monitor-rete-instrumented-test 
	    node instance satisfiedP *collectedRoleGenerators*
            *collectedConceptTests* *collectedConceptGenerators*))
	(let ((*collectedTriggerInstances* nil))
	  (declare (special *collectedTriggerInstances*))
	  (setq satisfiedP (rete-feature-is-satisfied-p feature instance))
	  (monitor-rete-simple-feature feature node instance satisfiedP
					    *collectedTriggerInstances*)))
    satisfiedP ))


(defun monitor-instrumented-feature (feature instance satisfiedP defaultP
                                             roleGenerators conceptTests conceptGenerators)
  ;; Situation: The outcome "satisfiedP" of evaluating "feature" on
  ;;    "instance" depends on tests collected into the three lists
  ;;    "roleGenerators", "conceptTests" and "conceptGenerators";
  ;; Plant local and/or remote bombs on appropriate instances to detect
  ;;    possible changes in support for this computation;
  ;; Note: Because we can't reliably evaulate the satisfiability of
  ;;    instrumented features within "analyze-features-p", we must be
  (when roleGenerators
    (let ((localRoles nil)
          (remoteEntries nil))
      (loop for entry in roleGenerators	; role generators
            do
            (if (eq (car entry) instance)	; trigger instance = "instance"
              (push (cdr entry) localRoles)	; push trigger role
              (push entry remoteEntries)))
      (when localRoles
        (loop for role in localRoles
              do
              (cond
               (defaultP
                 (plant-trigger-role-bomb 
                  instance role feature satisfiedP t
                  :if-added-p t :if-removed-p t))
               (satisfiedP
                (plant-trigger-role-bomb 
                 instance role feature t nil
                 :if-removed-p t))
               (t
                (plant-trigger-role-bomb 
                 instance role feature nil nil
                 :if-added-p t)))))		   
      (when remoteEntries
        (let ((bomb 
               (create-remote-bomb
                instance feature satisfiedP defaultP)))
          (loop for entry in remoteEntries
                do
                (plant-remote-role-bomb 
                 (car entry) (cdr entry) bomb
                 :if-added-p t :if-removed-p t))))))
  (loop for (triggerInstance concept . conceptWasSatisfiedP) in conceptTests
        do
        (if (consp concept)
          (plant-conflict-bomb
           instance feature satisfiedP defaultP
           (second concept) conceptWasSatisfiedP triggerInstance)
          (plant-type-bomb
           instance feature satisfiedP defaultP
           concept conceptWasSatisfiedP (list triggerInstance))))
  (loop for type in conceptGenerators
        do (plant-concept-generator-bomb instance type feature satisfiedP)) )

(defun monitor-feature (instance feature defaultP)
  ;; Called by "analyze-features-p" and "test&mark-feature-p";
  ;; Plant local and remote role bombs and remote type and conflict
  ;;    bombs to monitor changes in support that could affect
  ;;    this computation;
;;; IT APPEARS THAT ALL CALLS TO "monitor-feature" EMANATE FROM WITHIN THE
;;; CLASSIFIER, SO THIS CODE IS UNNECESSARY:
;  (when (query-mode-p)
;    ;; avoid planting bombs during a query:
;    (return-from monitor-feature nil))
  (let (satisfiedP)
    (if (instrument-p feature)
	(let ((*collectedRoleGenerators* nil)
	      (*collectedConceptTests* nil)
	      (*collectedConceptGenerators* nil))		       
	  (declare (special *collectedRoleGenerators* *collectedConceptTests*
			    *collectedConceptGenerators*))
	  (setq satisfiedP (feature-is-satisfied-p feature instance))
	  (monitor-instrumented-feature 
	    feature instance satisfiedP defaultP *collectedRoleGenerators*
            *collectedConceptTests* *collectedConceptGenerators*))
	(let ((*collectedTriggerInstances* nil))
	  (declare (special *collectedTriggerInstances*))
	  (setq satisfiedP (feature-is-satisfied-p feature instance))
	  (monitor-simple-feature feature instance satisfiedP defaultP
			   *collectedTriggerInstances*))) ))

;;; Patch 2-1-32    12/22/93
;;; Fix rete bug with built-in types introduced by patch 29

;  has-bc-instance-p patched below


(defun instrumented-subconcept-p (type testConcept instance)
  ;; Return t if "type" specializes "testConcept", and if
  ;;    instrumentation is in effect, record the test;
  (declare (special *collectedConceptTests*))
  (let ((resultP (subconcept-p type testConcept)))
    (when (and (boundp '*collectedConceptTests*)
               (or (typep instance 'DB-INSTANCE)        ;  TAR 12/22/93
                   (typep instance 'INSTANCE-IN-MATCH-NETWORK)))
      (push (list* instance testConcept resultP)
            *collectedConceptTests*))
    resultP ))


;;; Patch 2-1-33    12/23/93
;;; Add "test-type-p" and "test-not-type-p";

(export '(test-type-p test-not-type-p))

(defun test-type-p (instanceOrId conceptOrName &key context kb no-error-p)
  "Return t if the instance `instanceOrId' satisfies the concept
`conceptOrName'. If either the instance or concept references are symbols
look for the corresponding objects in the knowledge base `kb', or in the
current knowledge base."
  (obsolete-argument test-type-p kb context #'get-context-from-kb)
  (let (instance concept)
    (evaluate-tweak-type-inputs test-type-p)
    (instance-of-p instance concept) ))

(defun test-not-type-p (instanceOrId conceptOrName &key context kb no-error-p)
  "Return t if the instance `instanceOrId' is provably not an instance of
the concept `conceptOrName'. If either the instance or concept references
are symbols look for the corresponding objects in the knowledge base `kb',
or in the current knowledge base."
  (obsolete-argument test-not-type-p kb context #'get-context-from-kb)
  (let (instance concept)
    (evaluate-tweak-type-inputs test-not-type-p)
    (not-instance-of-p instance concept) ))


;;; Patch 2-1-34    12/27/93
;;; Prevent "find-named-subconcepts-of-subs" from eliminating too many
;;;    named subconcepts;

(defun find-named-subconcepts-of-subs (listOfSubs)
  "Return a list of the most general subconcepts at or below
      those in `listOfSubs' that are user-defined";
  ;; Assumption: concepts in "listOfSubs" do not subsume one another;
  ;; We optimize for the case when most of the subconcepts are user defined;
  (let ((namedConcepts (copy-list listOfSubs))
        (systemDefinedConcepts nil)
        (alternativeConcepts nil))
    (labels ((help-find-named-subconcepts (subConcept)
	       (if (user-defined-p subConcept)
                 (pushnew subConcept alternativeConcepts)
                 (loop for sub in (sub-concepts subConcept)
                       do (help-find-named-subconcepts sub)))))
      (loop for tail on namedConcepts
            when (not (user-defined-p (car tail)))
            do
            (push (car tail) systemDefinedConcepts)
            (setf (car tail) nil))
      (when systemDefinedConcepts
        (setq namedConcepts
              (delete nil namedConcepts))
        ;; collect subconcepts of system-defined concepts:
        (loop for sub in systemDefinedConcepts
	      do (help-find-named-subconcepts  sub))
        ;; eliminate alternative concepts that are not most general:
        (loop for alt in alternativeConcepts
              unless (or (loop for nc in namedConcepts
                               thereis (subconcept-p alt nc))
                         (loop for ac in alternativeConcepts
                               thereis (subconcept-p alt ac     ; TAR 12/27/93
						     :cant-be-equal-p t)))
              do  (push alt namedConcepts)))
      namedConcepts )))

;;; Patch 2-1-35    1/3/94
;;; Fix single-valued print-out of dynamic roles

(defun list-dynamic-slot-role-names&values (self)
  ;; Called by "DB-INSTANCE.list-role-names&values" and
  ;;    "INSTANCE-WITH-DYNAMIC-SLOTS.list-role-names&values";
  ;; Return a list of pairs of role names and fillers retrieved from
  ;;    dynamically allocated slots of "self";
  ;; Tricky:  Use the "get-slot-values" call to allow easier changes to
  ;;     the storage of slot fillers;
  (loop for (slotName . value) in (dynamic-variables self)
        as role = (get-relation slotName :no-error-p t)
        when (and role
                  value          ; non-empty list of fillers
                  (symbolp slotName))         ; avoid phantom inverse
        collect 
        (cons slotName (get-slot-values self role))) )

;;; Patch 2-1-36    1/3/94
;;; Make this function work on incoherent instances:

(defun withdraw-unsupported-forward-inferences (instance &key all-p)
  ;; Withdraw forward inferences that no longer apply now that the
  ;;    the type of "instance" has been down graded;
  ;; "cumulative-value-restrictions" contains all value restrictions
  ;;    that previously applied to "instance";  Note: Default restrictions
  ;;    may already have been withdrawn, in which case we are only retracting
  ;;    strict propagations here;
  ;; Strategy: Withdraw any value restrictions not specialized by some
  ;;    asserted or inherited feature, and
  ;;    revise the "cumulative-value-restrictions" slot;
  ;; Revise the value of "(strict-max-restrictions instance)";
  ;; If "all-p", withdraw all value restrictions instead of just those
  ;;    that no longer apply;
  ;; Comment: This process is complicated because inherited features
  ;;    only contains MOST-SPECIFIC value restrictions, while
  ;;    "cumulative-value-restrictions" contains ALL value restrictions;
  (let ((cumulativeValueRestrictions (cumulative-value-restrictions instance))
        (strictDBType (strict-db-type instance))
	*survivingValueRestrictions* *survivingMaxRestrictions* concept)
    (declare (special *survivingValueRestrictions* *survivingMaxRestrictions*))
    (unless all-p
      (if (consp strictDBType)     ; For incoherent instances, get them all.
        (progn                          ;  TAR 1/3/94
          (loop for DBType in strictDBType
                do (collect-surviving-restrictions
	            (implied-restrictions DBType) cumulativeValueRestrictions))
          (setq *survivingValueRestrictions* 
                (remove-duplicates *survivingValueRestrictions*))
          (setq *survivingMaxRestrictions* 
                (remove-duplicates *survivingMaxRestrictions*)))
        (collect-surviving-restrictions
         (implied-restrictions strictDBType) cumulativeValueRestrictions))
      (collect-surviving-restrictions 
	(asserted-features instance) cumulativeValueRestrictions))
    (when (incoherent-instance-p instance)
      ;; if incoherent, leave max restrictions, but eliminate value restrictions:
      (setq *survivingValueRestrictions* nil))
    (loop for res in cumulativeValueRestrictions
	 when res
	 do
	 (setq concept (value-restriction res))
	 (loop for filler in (collect-all-role-fillers instance (relation res))
	      do (retract-conjunct filler concept :strict)))
    (setf (cumulative-value-restrictions instance)
	  *survivingValueRestrictions*)
    (setf (strict-cumulative-value-restrictions instance)
	  *survivingValueRestrictions*)
    (setf (strict-max-restrictions instance)
	  *survivingMaxRestrictions*) ))

;;; Patch 2-1-37    1/3/94
;;; Fix bad argument order in maphash:

;  project-range-of-n-ary-relation patched below

;;; Patch 2-1-38    1/5/94
;;; Fix n-ary relations with merges.


(defparameter *last-merged-instance-agent-time* -1 
  "Most recent agent time when an instance merge occurred.")

;; In RL, make this a dynamic allocation slot:

(defmethod merge-updated ((self N-ARY-RELATION))
  (or (dynamic-slot-value self 'merge-updated) 0) )

(defmethod (setf merge-updated) ((value t) (self N-ARY-RELATION))
  (set-dynamic-slot-value self 'merge-updated value) )


(defun update-list-for-merged-instances (list)
  ;; Update all top-level elements of list by following merge pointers;
  ;; Tricky: optimized to eliminate unnecessary consing;
  (loop for element in list
        when (and (mergeable-instance-p element)
                  (merged-into-instance element))
        return (loop for item in list 
                     when (and (mergeable-instance-p item)
                               (merged-into-instance item)) 
                        collect (follow-merge-pointers item)
                     else collect item)
        finally (return list)) )

(defun update-tuple-index-for-merges (relation)
  ;; Destructively update the tuple index of n-ary "relation" by following
  ;;    merge pointers;
  (when (< *last-merged-instance-agent-time* (merge-updated relation))
    (return-from update-tuple-index-for-merges nil))
  (let ((tupleIndex (tuple-index relation))
        (reindexList nil))
    (flet ((update-a-tuple-for-merges (tuple)
             (let ((changedTupleP nil))
               (loop for item on tuple
                     when (and (mergeable-instance-p (car item))
                               (merged-into-instance (car item)))
                     do (setf (car item) (follow-merge-pointers (car item)))
                        (setq changedTupleP t))
               changedTupleP )))
      (typecase tupleIndex
        ;; For LIST case, consider doing a remove duplicates if any tuples
        ;;   are changed.
	(LIST (loop for tuple in tupleIndex
                    do (update-a-tuple-for-merges tuple)))
	(otherwise				; hash table
	 (maphash #'(lambda (k v)
                     (when (update-a-tuple-for-merges v)
                       (push (cons k v) reindexList)) )
		  tupleIndex)
         ;; Must be done outside the "maphash" call:
         (loop for (k . v) in reindexList
               do (setf (gethash k tupleIndex) nil)
                  (setf (gethash v tupleIndex) v)))) ))
  (setf (merge-updated relation) *agent-time*))

(defun assert-tuple (tuple relation)
  ;; Add the tuple "tuple" to the relation "relation";
  ;; TO DO: UPGRADE WITH A TEST THAT AVOIDS MAKING A HISTORY INDEX IF
  ;;    WE AREN'T GENERATING HISTORIES;
  (update-tuple-index-for-merges relation)
  (let* ((singleValuedP (single-valued-p relation))
	 (key (if singleValuedP (butlast tuple) tuple))
	 (matchingTuple (find-matching-tuple relation key))
	 (tupleIndex (tuple-index relation))
	 historyIndex)
    (when (and matchingTuple
	       (or (not singleValuedP)
		   (equal tuple matchingTuple)))
      ;; exit if tuple has already been asserted
      (return-from assert-tuple nil))
    (when singleValuedP
      (when (not (member :clip-roles *loom-match-features*))
	(warn "Clipping tuple ~S from the relation ~S" matchingTuple relation))
      ;; clip old tuple:
      (retract-tuple matchingTuple relation :guaranteed-p t))
    (setq historyIndex (find-or-create-history-index relation))
    (if (member tuple (removed-next-time-quantum historyIndex) :test #'equal)
	(delf (removed-next-time-quantum historyIndex) tuple)
	(addf (added-next-time-quantum historyIndex) tuple))
    (setq *match-is-pending-p* t)
    (typecase tupleIndex
      (LIST (push tuple (tuple-index relation)))
      (otherwise (setf (gethash key tupleIndex) tuple))) ))

(defun retract-tuple (tuple relation &key guaranteed-p)
  ;; Remove the tuple "tuple" from the relation "relation";
  ;; "guaranteed-p" indicates that "tuple" is guaranteed to exist
  ;;    in the extension of "relation";
  ;; TO DO: UPGRADE WITH A TEST THAT AVOIDS MAKING A HISTORY INDEX IF
  ;;    WE AREN'T GENERATING HISTORIES;
  (update-tuple-index-for-merges relation)
  (let* ((singleValuedP (single-valued-p relation)) 
	 (tupleIndex (tuple-index relation))
	 historyIndex key)
    (setq historyIndex (find-or-create-history-index relation))
    (if (member tuple (added-next-time-quantum historyIndex) :test #'equal)
	(delf (added-next-time-quantum historyIndex) tuple)
	(addf (removed-next-time-quantum historyIndex) tuple))
    (setq *match-is-pending-p* t)
    (typecase tupleIndex
      (LIST
       (loop for tail on tupleIndex
	    when (equal tuple (car tail))
	    do ;; nullify tuple and exit loom:
	    (setf (car tail) nil)
	    (return nil))
       (delf (tuple-index relation) nil))
      (otherwise
       (setq key (if singleValuedP (butlast tuple) tuple))
       ;; note: if "relation" is single-valued, the "gethash" makes sure that
       ;;    the tuple we are deleting really exists
       (unless (and singleValuedP
		    (not guaranteed-p)
		    (not (tuple-satisfies-relation-p tuple relation)))
	 ;; SHOULD WE BE CALLING "remhash" OR SETTING THE ENTRY TO NIL???:
	 (remhash key tupleIndex)))) ))

; generate-tuples-in-query patched below

(defun find-matching-tuple (relation key)
  ;; Scan the tuples for "relation" and return a tuple that matches
  ;;    "key";
  ;; TO DO: UPGRADE TO HANDLE TEMPORAL QUERIES;
  (update-tuple-index-for-merges relation)
  (let ((tupleIndex (tuple-index relation)))
    (typecase tupleIndex
      (LIST (find key tupleIndex
                  :test (key-matches-tuple-p-fn relation)))
      (otherwise				; hash table
       (gethash key tupleIndex))) ))


(defun list-tuples (relation)
  ;; Return a list of tuples in the n-ary relation "relation"
  ;; BUG: THERE IS NO CHECK THAT "relation" IS N-ARY;
  (update-tuple-index-for-merges relation)
  (let ((tupleIndex (tuple-index relation)))
    (typecase tupleIndex
      (LIST tupleIndex)
      (otherwise
       (KBCLASSES::coerce-hash-table-to-value-list tupleIndex))) ))

(defun project-range-of-n-ary-relation (relation butLastPlaces)
  ;; Called by "form-n-ary-generator" and "run-time-apply-function";
  ;; Situation: The range (last place) of "relation" is not single-valued
  ;;    wrt the preceeding places;
  ;; Scan all tuples in "relation" and for those that match "butLastPlaces"
  ;;    on all but the last place, project out the value of the last place;
  (update-tuple-index-for-merges relation)
  (let ((tupleIndex (tuple-index relation))
	result)
    (flet ((collect-from-matching-tuples
	     (dummy tuple)
	     (declare (ignore dummy))
	     (when (loop for v1 in butLastPlaces
			 as v2 in tuple
			 always (equal v1 v2))
	       (push (car (last tuple)) result))))
      (typecase tupleIndex
	(LIST (loop for tuple in tupleIndex
		    do (collect-from-matching-tuples nil tuple)))
	(otherwise				; hash table
	 (maphash #'collect-from-matching-tuples
		  tupleIndex)))
      result )))


;; modify.lisp

(defun merge-instances (fromId intoId justification)
  ;; Merge (or unify) all knowledge about fromInstance with intoInstance;
  ;; This may require recursively merging other instances,
  ;;    so a queue is kept of merges that remain to be performed;
  (declare (special *exitIncoherentWorldP*))
  (let ((fromInstance (get-instance fromId))
	(intoInstance (get-instance intoId)))
    (unless (and (classified-instance-p fromInstance)         ; RMM 4/7/93
                 (classified-instance-p intoInstance))
      (grumble "Instance merging is not supported for non-classified instances
such as ~S and ~S." fromInstance intoInstance)
      (return-from merge-instances nil))
    (cond
      ((eq justification :retraction)
       (warn "Retraction of :same-as not supported yet."))
      ((not (and fromInstance intoInstance))	; at least one of the instances does not exist
       (when (not intoInstance)
	 (cond
	   (fromInstance			; swap variables
	    (let ((tempId intoId))
	      (setq intoId fromId)
	      (setq intoInstance fromInstance)
	      (setq fromId tempId)))
	   (t					; must create a new instance
	    (setq intoInstance (create-loom-instance intoId nil nil))
	    (setf (multiple-identifiers intoInstance) (list intoID)))))
       ;; Now, there is an instance for intoInstance, but none for fromInstance
       ;; Save source definitions of instances before anything is merged
       (push fromId (multiple-identifiers intoInstance))
       ;; Result cannot be a skolem, since a new designator has been introduced
       (when (skolem-instance-p intoInstance)
	 (delf (db-attributes intoInstance) :skolem)
	 (setf (identifier intoInstance) fromId))
       ;; Change symbol table entries for fromInstance
       (if *world*
	   (intern-instance-in-world intoInstance *world*)
	   (intern-object fromid intoInstance :instances nil)))
      ((eq fromInstance intoInstance)) ;; no action needed
      (t
       #L:trace-modify (trace-values "merge-instances" fromInstance "into" intoInstance *world*)
       (when *world*
	 ;; Look for conflicting types before actually merging:
	 (when (and (boundp '*exitIncoherentWorldP*)
		    ;; one of the instances may not have been matched yet:
		    (and (strict-db-type fromInstance)
			 (strict-db-type intoInstance))
		    (disjoint-concepts-p (strict-db-type fromInstance)
					 (strict-db-type intoInstance)))
	   #L:trace-merge (trace-values "merge instances: type conflict"
					fromInstance intoInstance *world*)
;	   #L:trace-merge (break "merge-instances")
	   (setq *exitIncoherentWorldP* (list fromInstance intoInstance))
	   (throw 'incoherent-world-catcher :incoherent)))
       ;; Save multiple-definitions of fromInstances before anything is discarded
       (merge-multiple-definitions fromInstance intoInstance)
       ;; Very Tricky: we deactivate any equivalence-bombs that point
       ;;              at either instance (now all merged into intoInstance)
       ;; so that equivalence classes will not be seen while role fillers
       ;; are redirected from fromInstance to intoInstance
       (loop for bomb in (equivalence-memberships intoInstance) do
	    (deactivate-equivalence-bomb bomb))
       (loop for bomb in (equivalence-bombs intoInstance) do
	    (deactivate-equivalence-bomb bomb))
       ;; Merge asserted knowledge:
       (addf (db-attributes intoInstance) :instance-being-merged)
       (copy-role-fillers fromInstance intoInstance t :inverses-of-phantoms)
       ;; Conjuncts
       (loop for conjunct-support in (conjuncts-table fromInstance) do
	    (when (assertion-p (cdr conjunct-support))
	      (assert-conjunct intoInstance (car conjunct-support) :assertion)))
       ;; Features
       (loop for feature in (asserted-features fromInstance) do
	    (assert-feature intoInstance feature))
       (delf (db-attributes intoInstance) :instance-being-merged)
       ;; Reactivate bombs that point at intoInstance
       (loop for bomb in (equivalence-memberships intoInstance) do
	    (reactivate-equivalence-bomb bomb))
       (loop for bomb in (equivalence-bombs intoInstance) do
	    (reactivate-equivalence-bomb bomb))
       ;; Redirect all pointers to fromInstance
       (if (or (not *world*)
	       (eq (world fromInstance) *world*))
	   ;; fromInstance is in current world: eliminate all pointers to it;
	   (eliminate-merging-instance fromInstance intoInstance)
	   ;; fromInstance is shadowed by intoInstance
	   (setf (shadowed-p fromInstance) t))
       ;; Change symbol table entries for fromInstance
       ;; FIXED BUG: interns one ID n times in *world*
       (if *world*
	   (intern-instance-in-world intoInstance *world*)
	   (let ((ids (or (multiple-identifiers fromInstance)
			  (list-of (identifier fromInstance)))))
	     (loop for id in ids do
		  (intern-object id intoInstance :instances nil))))
       ;; Result should not be a skolem, if a rigid designator has been introduced
       (when (and (skolem-instance-p intoInstance)
		  (not (skolem-instance-p fromInstance)))
	 (delf (db-attributes intoInstance) :skolem)
	 (setf (identifier intoInstance) fromId))
       ;; tell matcher to recompute derived knowledge for this instance
       (post-non-analyzable-modified-instance intoInstance :assertion (default-mode-p))
       ;; Note that instances have been merged.  Other code uses this to do
       ;;   clean-up work in a lazy fashion.
       (setf *last-merged-instance-agent-time* *agent-time*)))          ;  TAR 1/3/94
    intoInstance ))

;;; Patch 2-1-39    1/5/94
;;; Fix single valued relation bugs.

(defun translate-relational-formula (formula predicate/function 
                                             &key inverted-p dont-listify-p)
  ;; Return a Lisp form equivalent to the logical expression "formula";
  ;; "formula" applies a concept or relation to a list of arguments, either
  ;;     as a predicate or as a function (indicated by "predicate/function");
  (let ((predicateP (eq predicate/function :predicate))
	*outerCodeLayers* innerCode)
    (declare (special *outerCodeLayers*))
    (setq innerCode (help-translate-formula 
		      formula nil :predicate-p predicateP
                      :dont-listify-p dont-listify-p
		      :inverted-p inverted-p))
    (if (null *outerCodeLayers*)
	;; assumes generator produces a list-valued result:
        innerCode
	;; assumes generator produces an atomic value, or a set intended as
	;;    a value:
	`(let (queryResult)
	   ,(subst
	      (if predicateP
		  `(when ,innerCode
		     (setq queryResult t))
		  `(let ((innerResult ,innerCode))
		     (when innerResult
                       ,(if dont-listify-p      ;  TAR 1/5/94
                          '(setq queryResult innerResult)
		          '(push innerResult queryResult)))))
	      'DUMMYBODY
	      *outerCodeLayers*)
	   queryResult)) ))

;; Wrong function call bug for n-ary relations.

(defun help-translate-non-constant-formula
       (formula resultDomain &key predicate-p inverted-p agentTime-offset
                dont-listify-p)
  ;; "formula" contains a relation applied to some arguments;
  ;; Translate each of the arguments, and then translate the
  ;;    top-level formula;
  ;; If "resultDomain", then the result will be substituted into
  ;;    *outerCodeLayers* (and the value returned will name a
  ;;    variable bound to the result of the query) UNLESS
  ;;    "resultDomain" specializes COLLECTION, in which case a subquery
  ;;    is returned (i.e., no outer code layers are generated);
  ;; If "agentTime-offset", then "resultDomain" must be non-nil, and the agent time
  ;;    wrapper it to be placed into an outer code layer;
  ;; If "dont-listify-p", then don't wrap a list form around single-valued
  ;;    relation generators.  Passed through.
  ;; Tricky: If a generator function is produced, it generates atomic values
  ;;    if *outerCodeLayers* exist, and list values otherwise;
  (declare (special *outerCodeLayers*))
 #L:trace-query  (trace-values "help-t-n-c-formula" formula resultDomain agentTime-offset)
  (when (and resultDomain
	     (collection-concept-p resultDomain))
    ;; QUESTION: ARE WE MISSING OUT ON AGENTTIME COERSION HERE???:
    (let ((subQuery (translate-relational-formula formula :function
                                                  :dont-listify-p dont-listify-p)))     ; TAR 9/1/93
      ;; TRY TO MAKE THIS DUPLICATE REMOVAL LOGIC MORE ELEGANT:
      (when (and (subconcept-p resultDomain (loom-constant Set))
		 (not (duplicate-free-generator-p formula)))
	(setq subQuery `(fast-remove-duplicates ,subQuery)))
      (return-from help-translate-non-constant-formula
	subQuery)))
  (let ((relation (car formula)) 
	simpleDomainArgs simpleRangeArg)
    (multiple-value-setq (simpleDomainArgs simpleRangeArg)
      (translate-formula-arguments formula predicate-p))
    (integrity-check (or (null agentTime-offset) resultDomain))
    (cond
      (predicate-p				; top level predicate
       (translate-top-level-predicate 
	 relation simpleDomainArgs simpleRangeArg
	 :inverted-p inverted-p))
      (resultDomain
       ;; must be a function used as an argument -- translate it into an
       ;;    outer layer of code:
       (translate-into-outer-layer
	     relation simpleDomainArgs resultDomain
	     :agentTime-offset agentTime-offset))
      ((null simpleDomainArgs)
       (form-unary-generator
	 nil :concept relation))
      ((and *outerCodeLayers*
            (or (question-mark-variable-p relation)
	        (not (relation-is-single-valued-p relation))))
       ;; multiple-valued top level function form with outer layers  --
       ;;    "translate-relational-formula" requires that it also be an outer layer:
       (translate-into-outer-layer
	     relation simpleDomainArgs (loom-constant THING)
	     :agentTime-offset agentTime-offset))
      (t ;; single-valued top level function form
       (let ((resultForm
	       (form-n-ary-generator
		 nil simpleDomainArgs
		 :relation relation
		 :dont-listify-atomic-result-p (or dont-listify-p     ; TAR 9/1/93
                                                   *outerCodeLayers*)
		 :dont-remove-duplicates-p t)))
	 (if *outerCodeLayers*
	     ;; insure atomic-valued result:
	     (if (relation-is-single-valued-p relation)        ;  TAR 1/5/94
		 resultForm
		 `(first ,resultForm))
	     ;; generator insures list-valued result:
	     resultForm)))) ))

;;; Patch 2-1-40    1/5/94
;;; Fix single valued history bugs with classified instances.

(defmethod assert-half-role-filler
	   ((instance BASIC-INSTANCE) role filler oldValues justification)
  ;; Assert to the database that "filler" is a filler of "role" of
  ;;    "instance";
  ;; Return the correct value of "filler" (possibly changed if a merge occurred);
  ;; "assert-role-filler" is responsible for asserting the inverse link,
  ;;    if there is one;
  ;; If "role" is single-valued, retract the old filler;
  ;; Notify the TMS of changes which it needs to know about;
  ;; Note: Caching the slot "strict-max-restrictions" enables clipping
  ;;    computations to be reasonably fast;
  ;; TO DO: WE CONJECTURE THAT WHEN "filler" REPRESENTS THE ORIGINAL
  ;;    INSTANCE IN "assert-role-filler" THAT SKOLEM TESTS CAN BE ELIMINATED;
  (declare (inline update-query-indices))
  (let ((singleValuedP (role-is-single-valued-p role))
        upperBound clippedOldFiller bomb negatedFeatures)
    (when (strict-max-restrictions instance)
      ;; see if there is an inferred upper bound on "role":
      (loop for maxRes in (strict-max-restrictions instance)
            when (subconcept-p role (relation maxRes))
            do (setq upperBound
                     (if upperBound
                       (min upperBound (upper-bound maxRes))
                       (upper-bound maxRes))))
;; THIS CONFUSES CLIPPING SEMANTICS, AND TEST FOR ATOMIC OLD VALUE:
;      (when (eql upperBound 1)
;        (setq singleValuedP t))
      )
    (cond
      ((not singleValuedP)
       (add-to-role-fillers-table
	 instance role filler oldValues justification)
       (when (and upperBound
		  (>= (length oldValues) upperBound))
         (pushnew (loop for maxRes in (strict-max-restrictions instance)
                        when (and (eql upperBound (upper-bound maxRes))
                                  (subconcept-p role (relation maxRes)))
                        return maxRes)          ; RMM 9/21/93
                  (violated-features instance))
	 (post-incoherent-instance instance)))
      ;; "role" is single-valued:
      ((null oldValues)
       (add-to-role-fillers-table instance role filler nil justification)
       (when (and upperBound (zerop upperBound))
	 (post-incoherent-instance instance)))
      ((or (skolem-instance-p filler)
	   (skolem-instance-p (first oldValues)))
       ;; one of filler or oldValues is a skolem
       (setq filler (replace-or-merge-skolem-filler
		      instance role filler (first oldValues) justification)))
      ((not (and (eq justification :assertion)
                 (clipping-enabled-p role)
		 (not (member :instance-being-merged (db-attributes instance)))
		 (let ((roleFillersRecord (rest (assoc role (role-fillers-table instance)))))
		   (or (null roleFillersRecord)
		       (not (member (first oldValues)
				    (strict-fillers roleFillersRecord) :test #'equal))))))
       ;; "role" is single-valued, but we allow clipping only if justification
       ;;    is :assertion and there is no strict support for the old filler.  
       ;;    Since thats not the case, we MAY permit multiple fillers (which
       ;;    causes "instance" to become incoherent):
       (add-to-role-fillers-table instance role filler oldValues justification)
       ;; record constraint violation:
       (pushnew (max-1-restriction role) (violated-features instance))
       (pushnew instance (dependent-instances role))
       (post-incoherent-instance instance))
      (t  ;; clip old filler
       (setq clippedOldFiller (first oldValues))
 #L:trace-modify (trace-values "clipping" instance role clippedOldFiller filler)
       (retract-role-filler instance role clippedOldFiller :retraction
			    :dont-retract-domain-conjunct-p t)
       ;; harmless bug??: a default filler may still exist in the role table, but
       ;;    it gets eliminated from the dynamic variables table here:
       (add-to-role-fillers-table instance role filler nil justification)
       ;; check if there is an equivalence class for this (instance.role)
       (when (setq bomb (find-equivalence-bomb instance role))
	 (assert/retract-fillers-of-equivalent-roles
	   :assertion instance role filler justification bomb))))
    ;; propagate forward constraints implied by value-restrictions
    (when (role-is-value-restricted-p role)
      (propagate-forward-inferences-to-filler filler instance role))
    ;; post role-modified instance if a role-bomb needs to be analyzed:
    (scan-trigger-role-bombs instance role :assertion) 
    ;; update query indices attached to "role":
    (update-query-indices instance role filler :assertion)
    ;; record value of old fillers if we've advanced into a new time quantum:
    (when (eq justification :assertion)
      (save-now-role-fillers instance role 
                             (slot-values-to-value oldValues role))     ;  TAR 1/5/94
      ;; react within cohort queues and rete network:
      (react-to-role-modification-on-rete-instance 
       instance role filler :assertion))
    ;; clip any not-filled-by features that clash with "filler" and
    ;;  recognize if needed:   ;  TAR 4/1/94
    (when (setq negatedFeatures 
                (clip-not-filled-by-features instance role filler))
      (loop for ftr in negatedFeatures
            do (push ftr (violated-features instance)))
      (post-incoherent-instance instance))
    ;; return the (possibly-replaced-by-merge) filler:
    filler ))

;; method BASIC-INSTNANCE.retract-half-role-filler patched below


;;; Patch 2-1-41    1/5/94
;;; Change sparse-append of "get-slot-value" to "get-slot-values"

(defun form-role&subrole-fillers-query (listOfRelations inputParameter topRelation)
  ;; Helping function for "form-primitive-generator-function";
  ;; Return a form that computes the set of asserted fillers of the
  ;;    relations in "listOfRelations" applied to "inputParameter";
  ;; BUG:  WHEN ONE OF THE ListOfRelations IS COMPUTED, IT IS NECESSARY TO CALL
  ;;       THE FUNCTION AS WELL AS JUST DOING THE get-slot-value CALL. tar 5/17/93
  ;;
  (cond
   ((null (rest listOfRelations))
    `(get-slot-value ,inputParameter
                     ,(predicate-symbol (first listOfRelations))))
   ;; if multiple relations combine to generate fillers, some form of 
   ;;    dynamic append must be inserted into the code:
   ((> (length listOfRelations) 10)
    `(let ((predicateSymbols
            ',(loop for role in listOfRelations
                    collect (predicate-symbol role)))
           (fillers nil))
       (loop for pred in predicateSymbols
             do
             (setq fillers
                   (bag-append
                    (get-slot-values ,inputParameter (symbol-value pred))
                    fillers)))
       ,(if (role-is-single-valued-p topRelation)
          '(first fillers)
          'fillers)))
   ((role-is-single-valued-p topRelation)
    `(or ,@(loop for role in listOfRelations
                 collect
                 `(get-slot-value ,inputParameter ,(predicate-symbol role)))))
   (t
    `(sparse-append
      ,@(loop for role in listOfRelations
              collect
              `(get-slot-values ,inputParameter ,(predicate-symbol role)))))) )

;;; Patch 2-1-42    1/10/94
;;; Allow queries before backward chaining complexity is computed.

(defmacro wrap-with-recursion (applyForm)
  (wrap-with-recursion-declaration applyForm))

(defmethod default-feature-collides-with-strict-feature-p
	   ((self FILLED-BY-FEATURE) strictFeatures)
  ;; Return t if the feature "self" is incompatible with some feature in
  ;;    "strictFeatures";
  ;; A conflict will occur if
  ;;    (i)  asserting the filler would violate an upper bound constraint, OR
  ;;    (ii) a filler's type conflicts with an implied value restriction;
  (let* ((role (relation self))
	 (defaultFillers (role-fillers self))
	 (fillerCount (length defaultFillers)))
    (if (role-is-single-valued-p role)
      (or (cdr defaultFillers)
	  (wrap-with-recursion
	   (filler-conflicts-with-value-restriction-p
	    (car defaultFillers) role strictFeatures))) 
      (or (loop for res in strictFeatures
                thereis (and (eq (feature-type res) :max-restriction)
                             (subconcept-p role (relation res))
                             (< (upper-bound res) fillerCount)))
	  (wrap-with-recursion
	   (loop for filler in defaultFillers
		 thereis (filler-conflicts-with-value-restriction-p
			  filler role strictFeatures))))) ))

(defun has-bc-instance-p (concept instance forwardP useReteCacheP)
  ;; Return t iff "instance" is an instance of the concept "concept";
  ;; Possibly collect <instance, concept> pair if within an instrumented
  ;;    query;
  ;; "instance" may be a Loom instance or a CLOS instance;
  ;; "forwardP" indicates that "instance" is or will be classified, and that
  ;;     the computation should fail if the type of "instance" does not
  ;;     specialize "concept";
  (declare (special *collectedConceptTests*))
  (let ((compiledTest 
         (get (predicate-symbol concept) :loom-compiled-predicate)))
    (when compiledTest
      (return-from has-bc-instance-p (funcall compiledTest instance))))
  (let (resultP currentType)
    (setq resultP
          (if useReteCacheP
            (get-rete-node-support instance (rete-node concept))
            (progn
              (setq currentType 
                    (if (temporal-p concept)    ;  TAR 12/14/93
                      (if (time-map instance)
                        (find-type&residue-features (time-map instance))
                        (return-from has-bc-instance-p nil))
                      (find-type&residue-features instance)))
	      (cond
	       ((consp currentType)
	        ;; incoherent instance returns t iff all members of its
	        ;;    type specialize "concept":
                (or (and (intrinsic-concept instance)   ;  TAR 12/21/93
                         (subconcept-p (intrinsic-concept instance) concept))
	            (loop for c in currentType
                          always (or (eq c (loom-constant incoherent))
                                     (subconcept-p c concept)))))
	       ((subconcept-p currentType concept))
	       (forwardP ;; fail if both "concept" and "instance" are forward chaining
	        nil)
	       ((and (primitive-p concept)
                     (null (most-general-antecedents concept)))
	        nil)
	       (t
	        (ecase (backward-chaining-complexity concept)
                  (:standard            ; non-recursive proof
                   (standard-has-instance-p concept instance currentType))
                  ((:backtrack nil) ;; duplicate subgoals detected during proof
                   (backtracking-has-instance-p 
                    concept instance currentType))))))))
      (when (and (boundp '*collectedConceptTests*)
                 (or (typep instance 'DB-INSTANCE)      ;  TAR 12/22/93
                     (typep instance 'INSTANCE-IN-MATCH-NETWORK)))
	(push (list* instance concept resultP)
	      *collectedConceptTests*))
      resultP ))

;;; Patch 2-1-43    1/10/94
;;; Patch to fix :not and incoherent concepts

;  post-classify-concept patched below


;;; Patch 2-1-44    1/10/94
;;; Random Output improvements.

(defun compute-unified-type (conjuncts &key temporary-p)
  ;; Return a concept representing the unification of the concepts in
  ;;    "conjuncts" unless two of the conjuncts are disjoint, in which
  ;;    case return the list of conjuncts unchanged;
  (flet ((create-conjunction-concept ()
	   (let ((conjunctionConcept
		   (define-concept
		     :type :concept
		     :is `(:and ,@conjuncts)
		     :characteristics '(:system-defined)
		     :system-characteristics 
		     (if temporary-p 
			 '(:temporary :definition-only) 
			 '(:definition-only)))))
	     (when (boundp '*insideMatch/FireLoopP*)
	       ;; if we are in the middle of a match seal immediately:
	       ;; PREVIOUS VERSION TEMPORARILY DISABLED DEFAULT MODE, BUT WE
	       ;;    CAN'T DO THAT IN THIS VERSION.  IS THAT A PROBLEM???:
	       (seal-unsealed-concepts))
	     conjunctionConcept)))
    (cond 
      ((null (rest conjuncts))
       (first conjuncts))
      ((disjoint-set-of-concepts-p conjuncts)
       conjuncts)
      ;; short-circuit call to "define-concept" for case of bc conjunct:
      ((and  (loop for c in conjuncts thereis (backward-chaining-p c))
	     (null (cdr (setq conjuncts (most-specific-conjuncts conjuncts)))))
       (first conjuncts))
      (t
       (emit-classify-string "T")
       (let ((concept (create-conjunction-concept)))
	 (if (incoherent-p concept)
	     (list concept)
	     concept)))) ))


(defun update-query-index (index instance role newFiller assertion/retraction)
  ;; Add an index entry for "instance" if all roles of index are filled;
  ;; Also, if the index has a unique key, flag an attempt to insert a second
  ;;    index entry on the same key;
  (let* ((roles (index-roles index))
         (key (if (null (rest roles))
                newFiller
                (loop for r in roles
                      collect
                      (if (eq r role)
                        newFiller
                        (or (get-slot-value instance r) ; was (first (probe-local-role-fillers instance r));tar 7/1/93
                            (return-from update-query-index nil)))))))
    (if (unique-key-p index)
      (case assertion/retraction
        (:assertion
         (if (gethash key (index-hash-table index))
           (grumble "Key violation:  Instances ~S and ~S have identical keys
on the role~P ~{~S~^, ~}.  Violation occured while updating the role ~S."
                    instance (gethash key (index-hash-table index))
                    (length roles) roles role)
           (setf (gethash key (index-hash-table index)) instance)))
        (otherwise                      ; retraction
         (setf (gethash key (index-hash-table index)) nil)))
      (case assertion/retraction
        (:assertion
         (push instance (gethash key (index-hash-table index))))
        (otherwise                      ; retraction
         (setf (gethash key (index-hash-table index))
               (delete instance 
                       (gethash key (index-hash-table index))
                       :test #'equal))))) ))


;;; Patch 2-1-45    1/14/94
;;; Don't generate identifier clause for reified relations;

(defun generate-identifier-clause (self)
  ;; Return a list containing "(:identifier xxx)" or nil if "self" has
  ;;    none (other than one matching its name);
  (when (typep self 'REIFIED-RELATION)          ;  TAR 1/14/94 ; No identifiers
    (return-from generate-identifier-clause nil))       ; Éfor reified relations
  (let ((identifier
         (or (getf (cdar (source-definitions self)) :identifier)
             (and (neq (identifier self) (name self))
                  (identifier self)))))
    (when identifier
      `(:identifier ,identifier)) ))

;;; Patch 2-1-46    1/19/94
;;; Add ":inheritance-link" and ":inheritance-method" to legal keywords for formatting;

(defun help-format-concept-definition (definition)
  ;; Helping function for "format-concept-definition";
  ;; Convert the s-expression "definition" into a string containing 
  ;;    Lisp formatting directives;
  (let ((defsymbol (first definition))
        (name (second definition))
        (docString nil)
        (body (cddr definition)))
    (format-open-parenthesis)
    (when (stringp (third definition))
      (setq docString (third definition))
      (setq body (rest body)))
    (format-expression defsymbol)
    (format-expression name
		       :indent 1 
		       :linefeed-p (cddr definition)
		       :capitalize-p t)
    (when docString
      (format-expression docString :indent 2 :linefeed-p t))
    (loop for tail on body by #'cddr
         do
         (let ((keyword (validate-keyword (first tail) :no-error-p t))	; RMM 6/11/92
	       (clause (second tail)))
	   (case keyword
	     ((:is :is-primitive :implies :defaults :antecedents)
	      (format-clause keyword clause))
	     ((:characteristics :system-characteristics :arity :inheritance-method
               :predicate :function)
	      (format-keyword&values keyword clause))
	     (( :domain :domains :range :inverse
	                :disjoint-covering :partitions :exhaustive-partitions :in-partition
	                :roles :keys :indices :annotations :existing-class-name
                        :mixin-classes :mixin-slots :context :identifier
                        :inheritance-link)
	      (format-keyword&values keyword clause :capitalize-p t))
	     (otherwise 
	      (error "The keyword ~S is undefined" keyword))))
         (when (cddr tail)
	   (format-linefeed)))
    (format-close-parenthesis) ))


;;; Patch 2-1-47   1/20/94
;;; Don't fmakunbound symbols that don't have functions

; seal-predicate-symbol patched below
; clear-loom-predicate-property-list patched below

;;; Patch 2-1-48   1/26/94
;;; Fix problem with parsing relation that has more than 2 antecedents;

(defun parse-top-level-expression (self expression option)
  ;; Situation: "expression" defines a concept or relation, or defines
  ;;     constraints or defaults;
  ;; Parse "expression" so that symbolic references have been
  ;;    replaced by pointers to actual concepts;
  ;; Store the result in the slot "parsed-expressions";
  ;; Also, check for the presence of :or or :not subexpressions, and
  ;;    set expressions;
  ;; Establish dependency links;
  (when (and (eq option :antecedents)
             (consp expression)
             (eq (first expression) :or))
    ;; kludge to avoid breaking on disjunctive antecedent:   RMM 1/25/94
    (loop for antecedent in (rest expression)
          do (parse-top-level-expression self antecedent option))
    (return-from parse-top-level-expression nil))
  (let (algebraicP normalizedExpr)
    ;; transform concept references into objects:
    (multiple-value-setq (expression algebraicP)
      (initiate-parse-expression expression (concept-or-relation self)))
    ;; Detect primitiveness, and eliminate :primitive from expression,
    ;;    so that it will not be manipulated during normalization  BK 3/7/90
    ;; NOTE: THE :is-primitive OPTION MAKES :primitive OBSOLETE -- THIS
    ;;    ELIMINATION LOGIC SHOULD BE REMOVED WHEN :primitive GOES AWAY;
    (cond
      ((eq expression :primitive)
       (mark-primitive-concept self option))
      ((and (consp expression)
            (eq (first expression) :and)
            (member :primitive expression))
       (mark-primitive-concept self option)
       (setq expression (remove :primitive expression))
       (when (null (cddr expression))
         (setq expression (second expression)))))
    (when (and (neq option :definition)
               (or (search-tree-p :predicate expression)
                   (search-tree-p :function expression)))
      (parsing-error "Illegal :predicate or :function expression in ~S clause"
                     option))
    ;; fill parsed-expressions slot of "self" with appropriate values:
    (record-parsed-expression
      self option
      (if algebraicP
         ;; Perform syntactic normalization
         ;; for algebraic expressions containing :OR or :NOT
         (setq normalizedExpr (normalize-algebraic-expression expression))
         expression)
      :old-expression (case option
                        (:definition nil)
                        ((:implies :defaults) :conjoin)
                        (:antecedents :disjoin)
                        (otherwise nil)))
    ;; compute depend-on/dependent links:
    (let (*dependOns*)
      (declare (special *dependOns*))
      (collect-depend-ons-in-expression
        (or normalizedExpr expression))
      (case option
        (:definition
         (loop for dep in *dependOns*
              do (add-link depend-ons self dep)))
        (otherwise
         (loop for dep in *dependOns*
              do (add-link non-tbox-depend-ons self dep))))) ))


;;; Patch 2-1-49   1/26/94
;;; Modify instrumented-role test;

(defun instrumented-role-p (role)
  ;; Helping function for "compute-instrument-p";
  ;; Return t if monitoring the generation of role fillers
  ;;    for the relation "role" requires instrumentation;
  (not (or (and (or (primitive-p role)
                    (eq (defined-as role) :inverse))
                (null (antecedents role)))      ; RMM 1/25/94
           (perfect-p role))) )

(defun plant-concept-generator-bomb (instance type feature satisfiedP)
  ;; No-op, for now;
  (declare (ignore instance type feature satisfiedP))
  nil   )


;;; Patch 2-1-50   1/26/94
;;; Use "equal" test for comparing role fillers;

(defun not-has-filler-p (relation instance nonFiller)
  ;; Called by "form-binary-test-not";
  ;; Return t if the role "relation" on "instance" provably does not
  ;;    contain the filler "nonFiller";
  (flet ((features-imply-non-filler-p (features)
           (loop for ftr in features
                 thereis
                 (and (eq (feature-type ftr) :not-filled-by)
                      (eq (relation ftr) relation)
                      (eq nonFiller (first (non-role-fillers ftr)))))))
    (multiple-value-bind (type assertedFeatures)
                         (find-type&residue-features instance)
      (or (if (consp type)              ; incoherent
            (loop for concept in type
                  thereis (and (not (eql concept (loom-constant INCOHERENT)))
                               (features-imply-non-filler-p (implied-restrictions concept))))
            (features-imply-non-filler-p (implied-restrictions type)))
          (features-imply-non-filler-p assertedFeatures)
          (multiple-value-bind (closedRoleP fillers)
                               (collect-closed-set-of-fillers-p
                                instance relation)
            (and closedRoleP
                 (not (member nonFiller fillers :test #'equal)))))) ))  ; DGB 1/26/94 


;;; Patch 2-1-51   1/26/94
;;; Catch concept definition errors;

(defmethod post-classify-concept ((self TBOX-CONCEPT) selfWasMerged)
  ;; Inherit partitions from superconcepts of "self";
  ;; QUESTION: DO FUNNY THINGS HAPPEN IF MERGING CONCEPT BRINGS
  ;;    IN COVERING KNOWLEDGE???
  (declare (ignore selfWasMerged))
  (loop for c in (negated-concepts self)
        when (subconcept-p self c)
	do (grumble "Concept ~S is incoherent because it is a subconcept of~%~
                       both ~S and its negation." self c)

	(mark-as-incoherent self))
  (catch 'parse-concept-definition-catcher  ; DGB 1/26/94
    (install-partition-memberships self)) )


;;; Patch 2-1-52    1/28/94
;;; Improve error messages.

(defun set-value (instanceOrId roleOrName fillerOrId &key context kb no-error-p)
  "Replace the current value of the single-valued role `roleOrName' on the
instance `instanceOrId' by `fillerOrId'.  If the new value clashes with the
role's type (range), abort the update and signal an error."
  (obsolete-argument set-value kb context #'get-context-from-kb)
  (let (instance role filler)
    (evaluate-tweak-value-inputs set-value)
    (when (null fillerOrId)              ; fast exit if just clearing the role
      (fclear-value instance role)
      (return-from set-value nil))
    (evaluate-tweak-value-filler set-value)
    (if (or (atom filler)
            (role-is-single-valued-p role))
      (progn
        (fclear-value instance role)
        (help-add-value instance role filler))
      (cerror "Skip this assignment operation."
              "Illegal use of `set-value' on the multiple-valued role ~S~%  on instance ~S.
To assign multiple values to this role use `set-values' instead.
To assign a single additional value to this role use `add-value'."
              (generate-external-reference role)
              (or (identifier instance) instance))) ))

(defun set-values (instanceOrId roleOrName fillersOrIds &key context kb no-error-p)
  "Replace the current value of the role `roleOrName' on the instance
`instanceOrId' by the list `fillersOrIds'.  If a new value clashes with the
role's type (range), abort the update and signal an error."
  (obsolete-argument set-values kb context #'get-context-from-kb)
  (let (instance role fillers max-cardinality)
    (evaluate-tweak-value-inputs set-values)
    (when (null fillersOrIds)              ; fast exit if just clearing the role
      (fclear-value instance role)
      (return-from set-values nil))
    (when (atom fillersOrIds)
      (cerror "Skip this assignment operation."
              "Illegal attempt to assign an atomic value ~S to the role ~S on
  instance ~S using the function `set-values'.
Try calling ~:[enclosing ~S in parentheses or calling `add-value'~;~*`set-value'~]."
              fillersOrIds
              (generate-external-reference role)
              (or (identifier instance) instance)
              (role-is-single-valued-p role)
              fillersOrIds)
      (return-from set-values nil))
    (loop for fillerOrId in fillersOrIds
          do 
          (let (filler)
            (evaluate-tweak-value-filler set-values)
            (push filler fillers)))
    (setq max-cardinality
      (compute-maximum-role-cardinality-for-instance instance role))
    (when (and max-cardinality (< max-cardinality (length fillers)))
      (return-from set-values
	(signal-tweak-value-error
	 :too-many-fillers no-error-p 
	 fillers
	 role 'set-values)))
    (fclear-value instance role)
    (loop for f in fillers
          do (help-add-value instance role f))
    fillers ))

;;; Patch 2-1-53    2/3/94
;;; Fix query function (add setq to nreverse)

(defun query (variableList expression)
  "Functional interface for running arbitrary queries.  Supports the
same query language as RETRIEVE.  `variableList' is either a single
variable or a list of query variables.  It may be empty.  `expression'
is a query expression suitable for RETRIEVE."
  ;; First analyze the variable list and expression to determine whether a 
  ;;   simpler query form such as "ask" or "get-matching-instances" can be used.
  ;;   If not, then create and compile a call to retrieve.
  (declare (inline compile-query-function)
	   (special *queryPicture*))
  (let ((conceptList nil)
	(role/fillersPairs nil))
    (labels ((basic-form-p (variable form)
	       (and (consp form)
		    (symbolp (first form))
		    (not (keywordp (first form)))
		    (eql (second form) variable)))
	     (concept-form-p (variable form)
	      (and (basic-form-p variable form)
		   (null (cddr form))))
	     (binary-relation-form-p (variable form)
	      ;; NOTE: This must follow concept-form-p in tests because
	      ;;   it only tests for length <= 3, instead of = 3.
	      (and (basic-form-p variable form)
		   (not (question-mark-variable-p (third form)))
		   (null (cdddr form))))
	     (check-for-simple-query-p ()
	      ;; Determine whether the "variableList" and "expression" are
	      ;;   simple enough to be handled by "get-matching-instances";
	      ;; It is simple enough if all of the following hold:
              ;;   (1)  only a single variable
              ;;   (2)  at least one concept argument
	      ;;   (3)  either the concept alone at top-level or a single
	      ;;        top-level :and construct
	      ;;   (4)  nothing but concept and binary relation forms.
	      ;; If so, generate the arguments;
	     (let (variable)
	       (when (and variableList
			  (or (symbolp (setq variable variableList))
			      (and (consp variableList)
				   (null (cdr variableList))
				   (symbolp (setq variable
						  (car variableList))))))
		 (cond ((not (consp expression)) nil)
		       ((member (first expression) '(:and and))
			(loop for form in (rest expression)
			      do (cond ((concept-form-p variable form)
					(push (first form) conceptList))
				       ((binary-relation-form-p variable form)
					(push `(,(first form) ,(third form))
					      role/fillersPairs))
				       (t (return-from
					    check-for-simple-query-p nil))))
			(setq conceptList (nreverse conceptList)))	; Make sure at least 1 concept
		       ((concept-form-p variable expression)
			(push (first expression) conceptList)
			t)
		       (t nil))) )))
      (if (check-for-simple-query-p)
	  (if (consp variableList)
	      (mapcar #'list (get-matching-instances conceptList role/fillersPairs))
	      (get-matching-instances conceptList role/fillersPairs))
	  (progn (setq *queryPicture* `(query ',variableList ',expression))
		 (catch 'form-query-catcher
		   (funcall (compile-query-function variableList expression))))) )))


;;; Patch 2-1-54    2/4/94
;;; Fix a slew of production rule bugs.


(defun generate-cohorts (production normalizedQuery &key recursive-p)
  ;; Find a simple agent time transition clause within "normalizedQuery";
  ;; Split "normalizedQuery" into partial queries, one for each clause in
  ;;    the agent time transition subquery, and generate a cohort for each one;
  ;; Assumes that "normalizedQuery" contains no nested :and's, no top-level
  ;;    :exists's, etc.;
  ;; If agent time change clauses don't exist at top level, tries convering
  ;;    the normalized query to disjunctive normal form (at top level);
  (flet ((remove-query-clause (clause query previouslyP)
	   ;; Logically delete "clause" from "query"; return
	   ;;    normalized result;
	   (if (eq clause query)		; query = <literal>
	       nil
	       (let* ((otherConjuncts (remove clause (rest query)))
                      (returnForm (if (rest otherConjuncts)
		                    `(:and ,@otherConjuncts)
		                    (first otherConjuncts))))
                 (if previouslyP
                   `(:previously ,returnForm)
                   returnForm)))))
    (let (changeClause changeBody residualQuery)
      (cond
	((and (consp normalizedQuery)
	      (eq (first normalizedQuery) :or))
	 (loop for disjunct in (rest normalizedQuery)
	      do (generate-cohorts production disjunct)))
	((setq changeClause
	       (find-simple-change-clause normalizedQuery
					  :error-p recursive-p))
	 (setq changeBody (second changeClause))
	 (setq residualQuery
	       (remove-query-clause changeClause normalizedQuery nil))
	 (if (keywordp (first changeBody))	; :and clause
	     (loop for changeConjunct in (rest changeBody)
		  do (generate-one-cohort
		       production (first changeClause) changeConjunct
		       (conjoin-normalized-queries
			 residualQuery
			 (remove-query-clause changeConjunct 
                                              changeBody
                                              (eq (first changeClause) :undetects)))))
	     (generate-one-cohort
	       production (first changeClause) changeBody residualQuery)))
	(t ;; could not find a agent time change clause:
	 (unless recursive-p
	   ;; try again after elevating any embedded disjuncts
	   (setq normalizedQuery
		 (convert-to-top-level-dnf-query normalizedQuery))
	   (generate-cohorts production normalizedQuery :recursive-p t)))) )))

(defun expand-agent-time-transition-wff (wff)
  ;; Helping function for "simplify-agent-time-wff";
  ;; Expand :detects, :undetects, etc. into terms using :previously;
  (when (atom wff)                      ;  TAR 2/2/94
    (return-from expand-agent-time-transition-wff wff))
  (let ((argument (second wff)))
    (case (first wff)
;      (:detects      ; tar 8/24/92
;       (simplify-wff `(:and ,argument (:not (:previously ,argument))) nil))
;      (:undetects
;       (simplify-wff `(:and (:not ,argument) (:previously ,argument)) nil))
      (:detects
       (simplify-wff `(:and ,argument (:fail (:previously ,argument))) nil))
      (:undetects
       (simplify-wff `(:and (:fail ,argument) (:previously ,argument)) nil))
      (:changes
       ;; append existentially quantified variable to term expression:
       (let ((variable (form-gensym-variable "?V")))
	 (simplify-wff
	   `(:or (:exists ,variable (:detects ,`(,@argument ,variable)))
		 (:exists ,variable (:undetects ,`(,@argument ,variable))))
	   nil)))
;      (:th-changes  ; tar 8/24/92
;       ;; append existentially quantified variable to term expression:
;       (let ((variable (form-gensym-variable "?V")))
;	 (simplify-wff
;	   `(:or (:exists ,variable (:th-becomes ,`(,@argument ,variable)))
;		 (:exists ,variable (:th-ceases ,`(,@argument ,variable))))
;	   nil)))
      (otherwise                        ;  TAR 2/2/94
       (loop for element in wff
             collect (expand-agent-time-transition-wff element)))
      ) ))

(defun assert-rete-prior-support (instance node priorNode)
  ;; Situation: "node" is a combinator node with new prior support
  ;;    for "instance";
  ;; Check for support of the test concept;
  ;; If it exists, act on the newly recognized full support and
  ;;    install an if-removed monitor on "instance";
  ;; Otherwise, install if-added type and/or feature bombs on "instance"
  ;;    to detect future support for the test concept;
  (integrity-check (rete-prior-input-nodes node))
  (unless (loop for prior in (rete-prior-input-nodes node)
               always (or (eq prior priorNode)
                          (get-rete-node-support instance prior)))
    ;; exit of some prior support is still missing:
    (return-from assert-rete-prior-support nil))
  ;; BUG:??? THIS MAY NOT RESPOND CORRECTLY WHEN ANTECEDENT SUPPORT
  ;;    EXISTS:
  (when (eq (rete-kind-of-test node) :transition)
    (recognize&monitor-transition instance node)
    (return-from assert-rete-prior-support nil))
  ; TAR 2/3/94 (integrity-check (not (eq (get-rete-node-support instance node) :indirect)))
  (when (check-test-concept/feature-support-p instance node)
    (assert-rete-full-support instance node :indirect)) )

(defmethod print-object((self RETE-NODE) stream)
  (if (discarded-p self)
    (format stream "|RETE|:discarded")
    (format stream "|RETE|~S" (if (or (find-rete-node-concept self)     ;  TAR 2/3/94
                                      (rete-test-object self))
                                (generate-rete-pattern self)
                                :???)) ))

(defun assert-directly-supported-instances (node concept)
  ;;  Add direct support for non incoherent instances of "node" that were
  ;;     asserted to be of type "concept";
  (loop for prior in (rete-prior-input-nodes node)
        do (loop for i in (key-list-of-assoc (rete-instance/support-table prior))
                 as type = (find-type&residue-features i)
                 when (and (atom type) 
                           (subconcept-p type concept))
                 do (assert-rete-direct-support i node))) )

;; extend-defined-rete-cascade patche below

;;; Patch 2-1-55    2/11/94
;;; Modify "compute-concept-generator";

;; compute-concept-generator patched below (#219)

;;; Patch 2-1-56    2/11/94
;;; Inhibit redefinition warnings when loom compiles internal functions;

(defmacro without-redefinition-warnings (&body forms)
  ;; Wrap "forms" with variable bindings that suppress compiler
  ;;   redefinition warnings;
  `(let (#+MCL     (CCL::*warn-if-redefine* nil)
         #+:EXCL   (EXCL::*redefinition-warnings* nil)
         #+(and :EXCL (or :Allegro-V4.1 :Allegro-V4.2)) (*compile-print* nil)
         #+:LUCID  (USER::*redefinition-action* nil)
         #+TI      (TICL::inhibit-fdefine-warnings t))
     ,@forms ))

(defun form-lookup-fn (partitionId context)
  ;; Compute the identifier-lookup-function for the partition "partition";
  (flet ((form-local-lookup-code
	   (partitionId context)
	   ;; Return a form "(gethash identifier ,nameSpace)" where "nameSpace"
	   ;;    represents the nameSpace indicated by "partitionId" and
	   ;;    "context";
	   (let ((nameSpace (get-name-space-in-context
			      partitionId context)))
	     (when nameSpace
	       `(gethash identifier ,(form-pointer-to-name-space nameSpace))))))
    (let (listOfLocalLookupForms oneLookupForm)
      ;; "listOfLocalLookupForms" is a list of names spaces found by walking up
      ;;    the context precedence list;
      (setf listOfLocalLookupForms
	    (loop for cxt in (context-precedence-list context)
                 when (setq oneLookupForm
                            (form-local-lookup-code partitionId cxt))
		 collect oneLookupForm))
      ;; Construct and save the lookup function:
      (without-redefinition-warnings
        (compile
	 (form-lookup-fn-name (name context) partitionId) 
	 `(lambda (identifier)
	    ,(if (cdr listOfLocalLookupForms)
               `(or ,@listOfLocalLookupForms)
               (first listOfLocalLookupForms))))) )))

;; find-or-create-key-matches-tuple-fn patched in 108 below:


(defmethod warn-of-bad-predicate ((self BINARY-RELATION))
  ;; Called by "seal-predicate-symbol";
  ;; Warn of a bad predicate, and insert code that warns if the predicate
  ;;    is accessed;
  ;; If "self" is referenced by a role, then do nothing, since the role
  ;;    code is supposed to set things up properly with a generic function;
  (let ((id (generate-external-reference self))
	(parameters (form-input-parameters self :predicate)))
    (unless (referenced-by-role-p self)	; TAR 10/26/93
      (complain "~&Loom can't compute a generator function or filter ~
                 predicate for the~%relation ~S.  " id)
      (when (read-only-p self)
        (complain "Possibly ~S should not be marked as ~%:read-only.~%" id))
      (without-redefinition-warnings
        (compile (predicate-symbol self)
	         `(lambda ,parameters (declare (ignore ,@parameters))
		          (inform "OOPS -- The predicate ~S cannot be evaluated." ',id)
		          nil)))) ))

(defun compile-predicate-code (relation lambdaCode &key predicate-p)
  ;; Called by "seal-predicate-symbol";
  ;; Compile the lambda expression "lambdaCode" and store the result;
  (let ((functionSymbol (predicate-symbol relation))
        arguments)
    (when (symbolp lambdaCode)
      ;; if "lambdaCode" is the NAME of a function, construct a lambda expression
      ;;    that invokes that function by name:
      (setq arguments (form-predicate-lambda-arguments relation predicate-p))
      (setq lambdaCode
            `(lambda ,arguments (,lambdaCode ,@arguments))))
    ;; compile the lambda code, check for compile errors, and point at the
    ;;    compiled code:
    (multiple-value-bind (compiledFunction diagnosticsP seriousDiagnosticsP)
                         (without-redefinition-warnings
	                   (compile (and (not predicate-p) functionSymbol)
                                    lambdaCode))
      (print-message-if-bad-function diagnosticsP seriousDiagnosticsP
                                     relation lambdaCode)
      ;; if "predicate-p", then the compiled code gets stored in
      ;;    a property list, rather than in the "symbol-function" slot:
      (when predicate-p
        (setf (get functionSymbol :loom-compiled-predicate) compiledFunction)))) )

(defun help-destroy-contexts (context)
  ;; Helping function for "destroy-context-sublattice";
  (let ((contextHasBeenDestroyedString
	  (string-append "~%Context "
			 (symbol-name (name context))   
			 " has been destroyed.~%")))
    (loop for partition in (context-partitions context)
	 do
	 (setf (lookup-fn partition)
               (without-redefinition-warnings
	         (compile
		  (form-lookup-fn-name
                   (name context) (partition-identifier partition)) 
		  `(lambda (identifier)
		     (declare (ignore identifier))
		     (inform ,contextHasBeenDestroyedString)))))) )
  (delf *context-table*
	(symbol-name (name context)) :key #'car)
  (loop for parentContext in (parent-contexts context)
       do 
       (delf (child-contexts parentContext) context))
  (loop for childContext in (child-contexts context)
       do (help-destroy-contexts childContext)) )


;;; Patch 2-1-57    2/11/94
;;; Recognize :domains clause;

(defun parse-clause (keyword arguments metaType)
  ;; Validate the arguments to the option "keyword";
  ;; Return an expression in which all concept references have been
  ;;    replaced by pointers to concept objects;
  (declare (special *algebraicP*))
    (case keyword
      ((:and :or)
       (when (eq keyword :or)
         (setq *algebraicP* t)
         (when (eq metaType :relation)    ; RMM 4/5/93
           (parsing-error
            "Disjunction is supported for concepts but not for relations.")))
       (when (null arguments)
           (parsing-error "Keyword ~S must have at least one argument" keyword))
       `(,keyword
          ,@(loop for term in arguments
                 collect (parse-expression term metaType))))
      (:not
       (setq *algebraicP* t)
       (when (eq metaType :relation)	; TAR 3/28/00
           (parsing-error
            "Negation is supported for concepts but not for relations."))
       (when (/= (length arguments) 1)
           (parsing-error "Wrong number of arguments to :not keyword"))
       `(:not ,(parse-expression (first arguments) metaType)))

      ;; (unary) concept-specific clauses:
      ((:at-least :at-most :exactly)
       (parse-restriction keyword arguments t))
      ((:all :the :some)
       (parse-restriction keyword arguments nil))
      ((:filled-by :not-filled-by)
       (parse-filled-by-restriction keyword arguments))
      
      ;; relation-specific clauses:
      ((:domain :range)
       `(,keyword ,(parse-list-with-one-expression arguments :concept)))
      (:domains-kludge
       ;; bogus keyword generated by "parse-source-clauses"
       `(:domains ,@(parse-list-of-expressions arguments :concept)))
      (:domains                         ; RMM 2/11/94
       `(:domains ,@(parse-list-of-expressions arguments :concept))
       )
      (:inverse                                 ; INVERSES MAY BE REDONE 
       `(:inverse ,(parse-list-with-one-expression arguments :relation)))
      (:satisfies
       (parse-satisfies-feature arguments))
      ((:predicate :function)
       (convert-computed-feature-to-auxiliary-lambda-expression 
        keyword arguments))
      (:composition
       `(:composition ,@(parse-list-of-expressions arguments :relation))) 
      
      ;; set-specific clauses:
      ((:one-of :through :the-ordered-set)
       (parse-enumerated-set keyword arguments))
      
      ;; other clauses:
      ((:relates :not-relates)
       (parse-relates keyword (first arguments) (rest arguments)))
      ((:same-as :subset)
       (parse-relates
         :relates
         (case keyword
           (:same-as 'same-as)
           (:subset 'subset))
         arguments))
      ((:exists :not-exists)
       (parse-exists keyword (first arguments) (rest arguments)))
      (QUOTE
       (when (or (cdr arguments)
                 (not (constant-p (car arguments))))
         (parsing-error "Illegal quoted expression"))
       (when (symbolp (car arguments))
         (setq arguments `(',@arguments)))
       (parse-enumerated-set :one-of arguments))
      (otherwise
       ;; must be a comparison
       (integrity-check (not (keywordp keyword)))       ; >,<,=, etc.
       (parse-relates :relates keyword arguments))) )


;;; Patch 2-1-58    2/11/94
;;; Prevent multiple-definition warning;

;; merge-concepts patched below.


;;; Patch 2-1-59    2/15/94
;;; Suppress bad warning;

(defun delete-from-conjuncts-table-p (instance conjunct justification)
  ;; Modify or remove the entry in "(conjuncts-table instance)"
  ;;    reflecting the assertion or inference that "instance" satisfies
  ;;    the concept "conjunct";
  ;; Return t if it is necessary to post "instance" on a retraction
  ;;    queue;
  ;; See "add-to-conjuncts-table-p" for explanation of "justification",
  ;;     except that :assertion indicates retraction of a conjunct;
  (let ((conjunctRecord (cdr (assoc conjunct (conjuncts-table instance)))))
    (when (null conjunctRecord)
      (return-from delete-from-conjuncts-table-p nil))
    (when (eq conjunct (intrinsic-concept instance))
      (when (eq justification :retraction)      ; RMM 2/15/94
	(grumble "Can't retract concept ~S from instance ~S because the concept
   is intrinsic to ~S (because it was asserted during instance creation)."
		 (name conjunct) instance instance))
      (return-from delete-from-conjuncts-table-p nil))
    (ecase justification
      (:retraction
       (when (monotonic-p conjunct)
	 (warn "Retracted instance ~S from the monotonic concept ~S"
	       instance conjunct))
       (setf (assertion-p conjunctRecord) nil))
      (:domain/range (when (plusp (domain/range-count conjunctRecord))
		       (decf (domain/range-count conjunctRecord))))
      (:strict (when (plusp (strict-count conjunctRecord))
		 (decf (strict-count conjunctRecord))))
      (:default
       ;; if the conjunct support indicates default support, then necessarily
       ;;    it has no strict support (see comment in "add-to-conjuncts-table-p");
       ;;    hence, we remove the entry and return t:
       (return-from delete-from-conjuncts-table-p
	 (when (default-p conjunctRecord) 
	   (delete-conjunct-entry instance conjunct conjunctRecord)
	   t))))
    (when (and (null (assertion-p conjunctRecord))
	       (zerop (domain/range-count conjunctRecord)))
      ;; if "conjunct" no longer holds on "instance" -- remove table entry:
      (when (zerop (strict-count conjunctRecord))
	(delete-conjunct-entry instance conjunct conjunctRecord))
      ;; indicate that "instance" should be placed on strict retraction queue
      ;;   (forward inferences omitted from consideration to avoid being
      ;;   fooled by circular support):
      t ) ))


;;; Patch 2-1-60    2/17/94
;;; Add missing role stuff.

(defmethod print-object ((self ROLE) stream)
  #+:CLTL2(when *print-readably* (print-readably-error 'PSEUDO-ROLE self))
  (format stream "|ROLE|(~A ~D ~D ~A)"
	  (name self)
	  (min-cardinality self)
	  (max-cardinality self)
	  (name (first (value-type self)))) )

(defmethod value-type ((self ROLE))
  (get-role-types (concept self) (relation self)) )


;;; Patch 2-1-61    2/18/94
;;; Fix bugs in incoherence detection;

(defun collect-all-role-fillers (instance role &optional qualification)
  ;; Return the set of fillers of "role" and its "subOrSuper" roles
  ;;    in "instance", with duplicates removed;
  ;; TO DO: TRY TO PLACE THE "list-of" CALL INSIDE OF "form-n-ary-generator";
  ;; QUESTION: SHOULD THIS FUNCTION CALL "get-set-in-*world*"???;
  (let ((fillers (if (default-mode-p)
                   (get-temporally-offset-set-of-instances
                    (run-time-call-role role instance t))
                   (execute-query
                    (run-time-call-role role instance t)))))
    (if qualification
      (loop for f in fillers
            when (has-instance-p qualification f)
            collect f)
      fillers) ))

(defmethod detect-feature/fillers-conflict-p ((self MAX-RESTRICTION) instance
                                              &key backward-chaining-p)
  ;; Helping method for "detect-incoherence-p";
  ;; Return t if "self" conflicts with the number of fillers
  ;;    on the corresponding role;
  (declare (ignore backward-chaining-p))
  (> (length (collect-all-role-fillers
              instance (relation self) (qualification self)))
     (upper-bound self)) )

(defmethod detect-feature/fillers-conflict-p ((self VALUE-RESTRICTION) instance
                                              &key backward-chaining-p)
  ;; Helping method for "detect-incoherence-p";
  ;; Return t if "self" conflicts with the fillers of the corresponding role
  ;;    and we're in default or backward-chaining mode, or if the bad
  ;;    filler is a constant (in which case blame for the inconsistency must
  ;;    be assigned to "self");
  ;; Justification: In :strict mode we assume that its the filler(s) rather
  ;;    than "self" that should be marked as incoherent;
  ;; Bind *collectedTriggerInstances* to a list of (the) bad filler;
  (declare (special *collectedTriggerInstances*))
  (let* ((valueRestriction (value-restriction self))
         (badFiller
          (loop for filler in (collect-all-role-fillers
                               instance (relation self) (qualification self))
                when (and (not (has-instance-p valueRestriction filler))
                          (not-has-instance-p valueRestriction filler))
                return filler))
         loomInstanceP)
    (when badFiller
      ;; collect conflicting filler if its a Loom instance:
      (when (setq loomInstanceP (individual-p badFiller))
        (setq *collectedTriggerInstances* (list badFiller)))
      ;; return t if any of these possibilities is in effect:
      (or (default-mode-p)
          backward-chaining-p
          (not loomInstanceP))) ))

(defun propagate-forward-inferences (instance deltaRestrictions)
  ;; Apply any value restrictions found in "deltaRestrictions" to fillers
  ;;    of the corresponding roles of "instance";
  ;; Record the value restrictions propagated in
  ;;    "(cumulative-value-restrictions instance)", and possibly in
  ;;    "(strict-cumulative-value-restrictions instance)";
  ;; Update the max restrictions in "(strict-max-restrictions instance)";
  ;; Called by "recompute-asserted-instance-type-p" and "apply-defaults";
  (let (concept deltaValueRestrictions deltaMaxRestrictions cumulativeRestrictions
		*constantFillerConflictsWithConjunctP*)
    (declare (special *constantFillerConflictsWithConjunctP*))
    (loop for res in deltaRestrictions
	  do
	  (case (feature-type res)
	    (:value-restriction
	     (setq concept (value-restriction res))
	     (when (typep concept 'UNARY-CONCEPT)
	       ;; note: we don't propagate set features
	       (loop for filler 
                     in (collect-all-role-fillers       ; RMM 2/17/94
                         instance (relation res) (qualification res))
		     do
		     (setq *constantFillerConflictsWithConjunctP* nil)
		     (assert-conjunct filler concept :strict)
		     (when *constantFillerConflictsWithConjunctP*
		       (post-incoherent-instance instance))
		     (when (and (default-mode-p)
				(typep filler 'DB-INSTANCE))
		       ;; TO DO: DO WE KNOW IF CONFLICT EXISTS HERE???
		       (plant-conflict-bomb
			instance res :type-propagation t concept nil filler)))
	       ;; accumulate only concept-valued value restrictions:
	       (push res deltaValueRestrictions)))
	    (:max-restriction
	     (unless (default-mode-p)
	       (push res deltaMaxRestrictions)))))
    (setq cumulativeRestrictions
	  (append deltaValueRestrictions
		  (cumulative-value-restrictions instance)))
    (setf (cumulative-value-restrictions instance) cumulativeRestrictions)
    (unless (default-mode-p)
      (setf (strict-cumulative-value-restrictions instance)
	    cumulativeRestrictions)
      (when deltaMaxRestrictions
	(setf (strict-max-restrictions instance)
	      (append deltaMaxRestrictions (strict-max-restrictions instance))))) ))


;;; Patch 2-1-62    2/22/94
;;; Add the "roles" and "characteristics" built-in relations;
;;; Add the :multiple-valued characteristic to the "restriction--concepts",
;;;    "relation--restrictions", and "role-types" built-in relations;
;;; Modified Patch-2-1-30 above;


;;; Patch 2-1-63    2/23/94
;;; Upgrade generation of tuples from defined n-ary relations;

;; generate-tuples-in-query patched below (#137)
;; compile-generate-tuples-code-p patched below (#137)
;; form-primitive-generate-tuples-code patched below (#137)


(defun form-query-for-antecedents-function
    (inputParameters outputParameter impliedBys)
  ;; Helping function for "form-primitive-generate-tuples-code";
  ;; Situation: "impliedBys" contains relations and/or computed features
  ;;    that can be used to generate derived tuples;
  ;; Return a form that generates all such tuples; 
  (let* ((parameters `(,@inputParameters ,outputParameter))
	 (queryClauses
	  (loop for imp in impliedBys
		collect
		(typecase imp
		  (TBOX-RELATION
		   `(,(name imp) ,@parameters))
		  (otherwise
		   (reparameterize-parameters&body
		    (parameters&body imp) parameters))))))
    (when queryClauses
      (form-query
       parameters
       `(:or ,@(generate-dereferenced-expression queryClauses))
       :dont-seal-network-p t :embedded-p t)) ))
		    
;; form-non-primitive-generate-tuples-code patched below (#137)


(defun form-query-for-generate-tuples-function
    (relation inputParameters outputParameter satisfiesFeatures)
  ;; Helping function for "form-non-primitive-generate-tuples-code";
  ;; Return a generator form that finds a generator (either a parent or a 
  ;;    local :satisfies feature), and then applies remaining features 
  ;;    (domain and range restrictions or :satisfies features) as filters 
  ;;    on the result;
  (let* ((parameters `(,@inputParameters ,outputParameter))
	 (supers
	  (loop for sup in (super-concepts relation)
		unless (eq sup (loom-constant N-Ary-Tuple))
		collect sup))
	 (satisfiesClause
	  (loop for feat in satisfiesFeatures
		collect (reparameterize-parameters&body
			 (parameters&body feat) parameters)))
	 (queryBody
	  (if supers
	      `(:and ,@(loop for sup in supers
			     collect `(,(name sup) ,@parameters))
		     ,@satisfiesClause)
	      (let ((domains (implied-domain relation))
		    (range (implied-range relation)))
		`(:and ,@(loop for dom in domains
			       as param in inputParameters
			       unless (eq dom (loom-constant Thing))
			       collect `(,(name dom) ,param))
		       ,@(when range
			   (unless (eq range (loom-constant Thing))
			     `((,(name range) ,outputParameter))))
		       ,@satisfiesClause)))))
    (form-query
     parameters
     (generate-dereferenced-expression queryBody)
     :embedded-p t) ))

(defun collect-directly-asserted-tuples (relation)
  ;; Return a list of tuples for the n-ary relation "relation" that
  ;;    belonged to it at time *query-agent-time*;
  ;; At time *agent-time*, just return the current list;
  ;; Otherwise, run backwards in time adding and removing tuples from the
  ;;    current set to correspond with updates made since *query-agent-time*;
  ;; Note: Code partially copied from "get-local&removed-instances";
  (update-tuple-index-for-merges relation)
  (let ((tuples (list-of (tuple-index relation) :also-coerce-hash-table t))
	(timePoint *query-agent-time*)
	(copiedP nil)
	(historyIndex (previous-index relation))
	tuplesAddedNext)
    (when (and historyIndex
	       (>= (time-point historyIndex) timePoint))
      (loop
	(when (or (null (setq historyIndex (previous-index historyIndex)))
		  (< (time-point historyIndex) timePoint))
	  (return nil))				; exit loop
	(loop for i in (removed-next-time-quantum historyIndex)
	     do (push (update-list-for-merged-instances i) tuples))
	(when (setq tuplesAddedNext (added-next-time-quantum historyIndex))
	  (unless copiedP
	    ;; copy tuples so that we can perform destructive deletion:
	    (setq tuples (copy-list tuples))
	    (setq copiedP t))
	  (loop for j in tuplesAddedNext
	       do 
	       (loop for tail on tuples
		    when (equal (update-list-for-merged-instances j) (car tail))
		    do (setf (car tail) nil))))))
    (if copiedP
	(delete nil tuples)
	tuples) ))

;; form-complete-predicate-code patched below;

(defun seal-predicate-symbol (self)
  ;; Called by "seal-relation" -- "self" is a concept or relation;
  ;; Compile the compute function or access function or predicate
  ;;    function for "self", and assign it to its predicate symbol;
  ;; Note: "intern-concept" allocates the predicate symbol;
  ;; CAUTION: Caller of "seal-predicate-symbol" must insure that the
  ;;    *context* is restored to its original value after
  ;;    predicate access function is computed;
  ;; Tricky: We record whether or not "self" already has a predicate
  ;;    before regenerating access functions to catch the case when another
  ;;    relation has caused "self" to generate a predicate while it was
  ;;    still unsealed;
  (when (neq (context self) *context*)
    (change-context (context self)))
  (when (and (> (arity self) 2) ;; CONSIDER REDOING TEST WHEN WE HAVE 2-ARY TUPLES
	     (primitive-p self)
             (not (total-p self))       ; PROLOG
             (null (auxiliary-lambda-function self))
             (null (auxiliary-lambda-predicate self)))
    ;; THIS IS A KLUDGE:
    ;; don't seal n-ary relations with explicit extensions:
    (clear-loom-predicate-property-list (predicate-symbol self))    ; DGB 2/23/94
    (return-from seal-predicate-symbol self))
  ;; clear out any functions generated by previous sealing (better late than
  ;;    never):
  (let* ((symbol (predicate-symbol self))
	 (*codeObjectBeingSealed* self)
	 (generatorForm (form-predicate-generator-code self))
	 predicateForm hadPredicateP)
    (declare (special *codeObjectBeingSealed*))
    (setq hadPredicateP (get symbol :loom-compiled-predicate))
    (clear-loom-predicate-property-list symbol :leave-fbound-p generatorForm)   ; RMM 5/20/93
    (when generatorForm
      ;; first form equality test, in case the computed definition of "self"
      ;;    is recursive, and needs it (e.g., if it calls "all-role-values"):
      (compile-predicate-code self generatorForm)
      ;; save function form for use in inspecting predicates
      (setf (get symbol :loom-source-function) generatorForm)
      (setf (get symbol :loom-no-duplicates-compiled-function)
	    (form-no-duplicates-compiled-function self)))
    (when (or (null generatorForm)
              (auxiliary-lambda-predicate self)
              (and hadPredicateP
                   (justify-predicate-test-p self)))
      (setq predicateForm (form-predicate-test-code self))
      (when (null predicateForm)
        (when (null generatorForm)
          ;; warn of bad predicate and generate dummy predicate:
          (warn-of-bad-predicate self))
        (return-from seal-predicate-symbol nil))
      (compile-predicate-code self predicateForm :predicate-p t)
      ;; save function form for use in inspecting predicates
      (setf (get symbol :loom-source-predicate) predicateForm)) ))

;;  clear-loom-predicate-property-list patched below
;;  show-predicate patched below
 
(defmethod condition-implied-features ((self N-ARY-RELATION))
  ;; Condition the slots containing constraint knowledge;
  ;; Produce default domains and range if none are specified;
  ;; If "self" is not a function, inherit constraints on domains
  ;;    from parents;
  ;; Note: Currently we are too lazy to code up another version of
  ;;    "propagate-domain-and-range-constraints";
  (let ((*conceptBeingConditioned* self)
	(numberOfDomains (1- (arity self))))
    (declare (special *conceptBeingConditioned*))
    ;; if there are no domains, then make some:
    (when (null (implied-domains self))
      (loop for i from 1 to numberOfDomains
	   do (push *Thing* (implied-domains self))))
    (loop for i from 0 to (1- numberOfDomains)
	 do (condition-nth-domain self i))
    (condition-implied-range self) 
    (condition-antecedents self)  ; DGB 2/23/94
    (setf (completed-p self) t) ))


;;; Patch 2-1-64    3/1/94
;;; Fixes problem with history instances and derived concepts.

(defmethod has-instance-p ((concept UNARY-ENTITY) (instance BASIC-INSTANCE))
  ;; Return t iff "instance" is an instance of the concept "concept";
  (has-bc-instance-p concept instance nil nil) )

(defmethod has-instance-p ((concept UNARY-ENTITY) (instance DB-INSTANCE))
  ;; Return t iff "instance" is an instance of the concept "concept";
  (has-bc-instance-p concept instance (not (backward-chaining-p concept)) nil) )

;;; Patch 2-1-65    3/1/94
;;; Fixes problem with recursive predicates

(defun validate-formula (expression predicate/function)
  ;; Called by "validate-query";
  ;; Apply simple semantic checks to "expression", and substitute
  ;;    concept or relation objects in place of symbolic references;
  ;; Verify that each operator is defined;
  ;; Verify that each operator is a function unless "predicate-p";
  ;; Verify that the number of arguments to each operator matches the
  ;;    number of domains of that operator;
  ;; NOT YET IMPLEMENTED:
  ;; For each operator that has an argument which evaluates to a set,
  ;;    verify that either
  ;;       (1) the corresponding domain specializes SET, or
  ;;       (2) the operator is a binary-relation used as a function, or
  ;;       (3) the operator is a linear formula;
  (when (or (atom expression)
	    (eq (first expression) ':one-of)
	    (quoted-p expression)
	    (function-p expression))
    (return-from validate-formula expression))
  (when (indexed-relation-p (car expression))
    (return-from validate-formula
      (multiple-value-bind (relation index)                                    
	  (parse-indexed-relation (car expression))
	;; BUG: THIS NEEDS CODE TO HANDLE ?VARIABLES IN INDEXED EXPRESSIONS
	`(:index ,(validate-formula `(,relation ,@(cdr expression)) :function)
		 ,index))))
  (when (keywordp (car expression))
    (case (car expression)
      (:previously 
       (when (not (= (length expression) 2))
	 (form-query-error "~S operator expects exactly one argument" (car expression)))
       (return-from validate-formula
	 `(:previously
	    ,(validate-formula (cadr expression) :function))))
      ((:set-of :collect)
       (return-from validate-formula 
	 (validate-collection-clause expression)))
      (otherwise
       (form-query-error "Illegal keyword ~S" (car expression)))))
  (let* ((predicateP (eq predicate/function :predicate))
	 (operatorName (car expression))
	 (parsedOperator (parse-indexed-relation operatorName))
	 (arguments (cdr expression))
	 (operatorIsConceptP (or (null arguments)
				 (and predicateP
				      (null (cdr arguments)))))
	 (operator (validate-predicate 
		     parsedOperator
		     (if operatorIsConceptP :concept :relation))))
    (when (and (not predicateP)
	       (not operatorIsConceptP)
	       (not (question-mark-variable-p operator))
	       (not (generator-predicate-p operator))	; RMM 4/7/92
               ;; KLUDGE: WE CAN'T PREDICT IF :satisfies CAN ACT AS A GENERATOR HERE:
               (null (computed-features operator)))     ; RMM 3/1/94
      (form-query-error "The operator ~S cannot be used as a function" operatorName))
    (when (and (not operatorIsConceptP)
	       (not (question-mark-variable-p operator))
	       (if predicateP 
		   (and (cdr arguments)
			(/= (length arguments) (arity operator)))
		   (/= (length arguments) (1- (arity operator)))))
      (form-query-error "Wrong number of arguments to operator ~S.~%   ~
                Error occurred in the formula ~S."
			operatorName expression))
    `(,operator
      ,@(loop for arg in arguments
	     collect (validate-formula arg :function))) ))

;;; Patch 2-1-66    3/3/94
;;; Fix rete node direct support retraction.

(defun retract-rete-direct-support (instance node)
  ;; Situation: An assertion of direct support that "instance" belongs to the
  ;;    concept (or one of its subconcepts or primitive antecedents) that
  ;;    "node" represents has been withdrawn;
  ;; Look for indirect support, and revise the support
  ;;    indicator for "instance" at "node" accordingly;
  ;; Called by "update-type-modified-rete-instance";
  (case (rete-kind-of-test node)
    (:anchor
     (if (and (not (totally-primitive-p (rete-test-object node)))
              (monitor-non-totally-primitive-concept-p node instance))
       (set-rete-node-support instance node :indirect)
       (retract-rete-full-support instance node)))
    (otherwise                          ;  TAR 3/2/94
     (cond ((and (loop for prior in (rete-prior-input-nodes node)
                       always (get-rete-node-support instance prior))
                 (check-test-concept/feature-support-p instance node))
            (set-rete-node-support instance node :indirect))
           ((and (rete-defined-concept node)
                 (most-general-antecedents (rete-defined-concept node))
                 (monitor-non-totally-primitive-concept-p node instance))
            (set-rete-node-support instance node :indirect))
           (t 
            (retract-rete-full-support instance node))))) )

(defun retract-rete-prior-support (instance node)
  ;; Situation: "node" is a combinator node which has lost prior support
  ;;    for "instance" and has no :direct support;
  ;; Check if antecedent support exists -- if not, retract full support;
  (let ((definedConcept (rete-defined-concept node)))
      ;; tricky: "instance" has lost prior support at "node", and any bombs
      ;;    associated with the test object are now irrelevant.  We can
      ;;    eliminate them without remonitoring:
    (delete-orphaned-bombs instance node)
    ;; tricky: there are no concept bombs needed for antecedents:
    ;; TO DO: FIGURE OUT IF ANTECEDENTS ARE GENERATING BOMBS THAT WE
    ;;    FAIL TO DELETE HERE:
    (unless (and definedConcept
                 (most-general-antecedents definedConcept)
                 (monitor-non-totally-primitive-concept-p node instance))
      (retract-rete-full-support instance node)) ))

(defun retract-rete-full-support (instance node)
  ;; Situation: "instance" is now unsupported at rete node "node";
  ;; Mark it as unsupported, inform concept cohorts, and recursively retract
  ;;    full support from successors;
  ;; Tricky: If a successor of "node" only has :indirect support, then
  ;;    we can retract its support without looking for alternate support;
  (when (null (get-rete-node-support instance node))
    ;; incoherent instances retract support redundantly -- we break here
    ;;    if a non-incoherent instance has no support at "node":
    (integrity-check (incoherent-instance-p instance))
    (return-from retract-rete-full-support nil))
  (set-rete-node-support instance node nil)
  (act-on-rete-monitored-instance instance node t)
  (loop for n in (rete-subsequent-output-nodes node)
       do
       ;; retract support from successors unless they have :direct
       ;;    support or no support:
       (when (eq (get-rete-node-support instance n) :indirect)
         (retract-rete-prior-support instance n)))
;  (loop for n in (rete-consequent-nodes node)   ;  TAR 3/2/94
;       do (retract-rete-antecedent-support instance n))
 )

;;; Patch 2-1-67    3/3/94
;;; Fix problem with stuck incoherence, traced to strict role bombs
;;;    deleted during default recognition processing (while inheriting
;;;    default role fillers).

(defun scan-trigger-role-bombs (instance role assertion/retraction)
  ;; Scan the lists of if-added-bombs and if-removed-bombs and call
  ;;    "post-role-modified-instance" on any role bombs that match
  ;;    "role";
  ;; Delete all entries that are triggered -- these role bombs
  ;;    are reestablished by "analyze-features" or during the match, EXCEPT
  ;;    don't delete strict bombs in default mode;
  (let ((topMostRoleP (eq (first (super-concepts role)) *binary-tuple*))
	(consBeforeTail nil)
	entry triggerRole triggerRecord)
    (loop for tail on (case assertion/retraction
		   (:assertion (if-added-bombs instance))
		   (:retraction (if-removed-bombs instance)))
	 do
	 (setq entry (car tail))
	 (setq triggerRole (car entry))
	 (when (if topMostRoleP
		   (eq role triggerRole)
		   (subconcept-p role triggerRole))
	   (setq triggerRecord (cdr entry))
	   (when (trigger-record-strict-features triggerRecord)
	     (post-modified-instance
	       instance (trigger-record-strict-features triggerRecord)
	       (case assertion/retraction	; "wasSatisfiedP"
		 (:retraction t)
		 (otherwise nil))
	       nil))				; "defaultP"
	   (when (trigger-record-default-hits triggerRecord)
	     (post-modified-instance
	       instance (trigger-record-default-hits triggerRecord)
	       t t)				; "wasSatisfiedP" "defaultP"
             (setf (trigger-record-default-hits triggerRecord) nil))
	   (when (trigger-record-default-misses triggerRecord)
	     (post-modified-instance
	       instance (trigger-record-default-misses triggerRecord)
	       nil t)				; "wasSatisfiedP" "defaultP"
             (setf (trigger-record-default-misses triggerRecord) nil))
	   (loop for bomb in (trigger-record-remote-bombs triggerRecord)
		do (detonate-remote-role-bomb bomb))
           ;; discard default-only bombs, but if we are in default mode,
           ;;    then preserve bombs containing strict triggers:
           (when (or (not (default-mode-p))     ; RMM 3/3/94
                     (and (null (trigger-record-strict-features triggerRecord))
                          (null (trigger-record-remote-bombs triggerRecord))))
	     (discard-trigger-role-record triggerRecord)
	     ;; destructively remove "entry" from the role bombs list:
	     (if consBeforeTail
	       (setf (cdr consBeforeTail) (cdr tail))
	       (case assertion/retraction
		 (:assertion (setf (if-added-bombs instance) (cdr tail)))
		 (:retraction (setf (if-removed-bombs instance) (cdr tail)))))))
	 (setq consBeforeTail tail)) ))


;;; Patch 2-1-68    3/4/94
;;; Return asserted fillers from incoherent instance.
;;; Also, recheck incoherence whenever a role filler is retracted.

(defun append-strict-fillers (instance relation fillers)
  ;; Run-time helping function for "wrap-with-inherited-fillers-query";
  ;; Append strict fillers on the role "relation" inherited by "instance"
  ;;    with "fillers" and return the result;
  (let ((type (find-type&residue-features instance))
	(fillersTable (strict-fillers-table relation)))
    (when (consp type)
      (return-from append-strict-fillers fillers))      ; RMM 3/4/94
    (or (fast-append-fillers fillersTable type fillers)
	(progn
	  (loop for entry in fillersTable
	       when (if (inherit-fillers-assertion-only-test-p entry)
			(subconcept-p type (inherit-fillers-test-concept entry))
			(has-instance-p (inherit-fillers-test-concept entry) instance))
	       do
	       (setq fillers (append-instances-in-world 
			       fillers (inherit-fillers-fillers entry))))
	  fillers)) ))

(defmethod retract-half-role-filler
           ((instance BASIC-INSTANCE) role filler oldValue justification fillerIsModifiableP)
  ;; Assert to the database that "filler" is a filler of "role" of
  ;;    "instance";
  ;; "assert-role-filler" is responsible for asserting the inverse link,
  ;;    if there is one;
  ;; If "role" is single-valued, retract old filler and return it;
  ;; Notify the TMS of changes which it needs to know about;
  (declare (inline update-query-indices))
  (when (null (delete-from-role-fillers-table-p 
               instance role filler oldValue justification))
    ;; quick exit if support for "filler" still exists;
    (return-from retract-half-role-filler nil))
  ;; retract forward constraints implied by value-restrictions
  (when (and fillerIsModifiableP 
	     (role-is-value-restricted-p role)
	     (not (member :abandoned-by-merge (db-attributes instance))))
    (withdraw-forward-inferences-from-filler filler instance role))
  ;; post role-modified instance if a role-bomb needs to be analyzed:
  (when (and (if-removed-bombs instance)
	     (not (and (mergeable-instance-p filler)
		       (member :abandoned-by-merge (db-attributes filler)))))
    (scan-trigger-role-bombs instance role :retraction))
  ;; update query indices attached to "role":
  (update-query-indices instance role filler :retraction)
  ;; record value of old fillers:
  (when (eq justification :retraction)
    (save-now-role-fillers instance role
                           (slot-values-to-value oldValue role))       ;  TAR 1/5/94
    (when (incoherent-instance-p instance)      ; RMM 3/4/94
      (post-non-analyzable-modified-instance instance :retraction nil))
    ;; react within cohort queues and rete network:
    (react-to-role-modification-on-rete-instance 
     instance role filler :retraction)) )


;;; Patch 2-1-69    3/10/94
;;; Use qualification when collecting subsuming fillers;

(defun collect-subsuming-set-of-fillers-p (instance role qualification)
  ;; Helping function for "probe-all-p";
  ;; Compute a set of fillers of the role "role" on "instance" that
  ;;    equals or includes the set of all fillers that satisfy
  ;;    "qualification";
  ;; Return two values:
  ;;   (1) Whether or not a closed set of fillers was found;
  ;;   (2) The closed set of fillers -- these must be tested against
  ;;       the value restriction;
  ;; Assumption: If "role" and its inverse are not primitive, then assume that
  ;;    it is a persistent computed role.  Seal-one-relation marks such roles
  ;;    as closed iff their defining roles are closed;
  ;;    Hence, if "role" is closed, it suffices to collect fillers AT AND BELOW
  ;;       "role", and if its open, we can safely assume that it really IS open.
  ;; Comment: Checks the restrictions of concepts in the type of "instance"
  ;;    for a maximum that equals the number of fillers of "role";
  (let ((subsumingSetOfFillers (collect-all-role-fillers instance role)))
    (if (or (and (role-is-single-valued-p role)
		 subsumingSetOfFillers)
	    (prove-at-most-k-p instance role (length subsumingSetOfFillers)
			       subsumingSetOfFillers qualification))
	(if qualification
	    (values t (loop for f in subsumingSetOfFillers
			    unless (not-has-instance-p qualification f)
			    collect f))
	    (values t subsumingSetOfFillers))
	(values nil nil)) ))


;;; Patch 2-1-70    3/17/94
;;; Allow closed-world classification to precede inheritance of default features;

;;  process-default-assertion-queue patched below (142)

;;; Patch 2-1-71    3/30/94
;;; Fix negation handling & incoherence for classified instances.

;; Tricky:  We change a slot in this structure to avoid having to recompile
;;   the rest of the universe.

(defstruct (MODIFICATION-SUMMARY (:conc-name nil) #-ti (:type VECTOR))
           queue-level
	   original-type
	   original-residue-features
	   never-before-matched-p
	   to-be-probed-feature-hits
	   to-be-probed-feature-misses
	   to-be-probed-default-hits
	   to-be-probed-default-misses
	   features-analyzed-p
	   starting-queue-level
	   ;; SEE IF HAVING HISTORIES MAKES THESE TWO SLOTS OBSOLETE:
	   newly-asserted-conjuncts
           newly-asserted-features
	   rock-bottom-p
	   retraction-message
	   strict-feature-hits
	   strict-feature-misses
	   default-feature-hits
	   default-feature-misses
	   active-default-features
	   active-default-concepts
	   inactive-defaults
	   newly-negated-conjuncts  ; Replaces world-for-updating ; TAR 3/30/94
	   retry-search-for-disjuncts
	   )

(defun create-modification-summary (instance)
  ;; Produce a new or recycled modification summary;
  ;; FUTURE: WHEN WE HAVE VIEWS, THE META-CONCEPT CODE MUST BE REDESIGNED:
  (let ((newModificationSummary
	  (or (pop *recycled-modification-summaries*)
	      (make-MODIFICATION-SUMMARY))))
    (setf (original-type newModificationSummary) (db-type instance))
    (setf (original-residue-features newModificationSummary)
	  (residue-features instance))
;    (setf (world-for-updating newModificationSummary) *world*)
    (setf (modification-summary instance) newModificationSummary)
;    (when (meta-concept-p instance)
;      (setf (world-for-updating newModificationSummary) nil)
;      (when (null (conjuncts-table instance))
;	(initialize-meta-instance instance))
;      )
    newModificationSummary) )


(defun change-to-world-of-instance (instance)
  ;; Insure that the current world matches the world that "instance"
  ;;    belongs to
  (declare (ignore instance)) 
 ; Make a NO-OP
 ;  (let ((worldOfInstance (world-for-updating (modification-summary instance))))
 ;    (when (neq *world* worldOfInstance)
 ;      (change-world worldOfInstance)) )
  )


(defmethod assert-not-in ((self DB-INSTANCE) concept)
  ;; Assert that the instance "self" does not satisfy the concept "concept";
  (unless (member concept (asserted-negations self))
    (when (member :clip-types *loom-match-features*)    ;  TAR 3/30/94
      (retract-conjunct self concept :retraction))
    (pushnew concept (newly-negated-conjuncts
                      (find-or-create-modification-summary self)))
    (call-next-method)
    ;; TO DO: FIGURE OUT IF CHECK FOR CONFLICT BOMBS GOES HERE:
    (post-non-analyzable-modified-instance self :assertion (default-mode-p))) )

(defmethod assert-not-in ((self INSTANCE-WITH-NEGATION) concept)
  ;; Assert that the instance "self" does not satisfy the concept "concept";
  (unless (member concept (asserted-negations self))
    (when (member concept (dynamically-asserted-conjuncts self))  ;  TAR 3/30/94
      (if (member :clip-types *loom-match-features*)
        (retract-conjunct self concept :retraction)
        (grumble "Asserting (NOT ~A) about ~A is incoherent. -- NOT YET HANDLED BY LOOM!"
                 (name concept) self)))
    (push concept (asserted-negations self))) )

(defmethod assert-conjunct ((instance DB-INSTANCE) conjunct justification)
  ;; The assertion of a unary predicate translates into the entry 
  ;;    of the concept "conjunct" into "(conjuncts-table instance)";
  ;; Record the assertion, and test for posting on the queue of
  ;;    modified db-instances;
  ;; TO DO: ADD INCOHERENCE DETECTION CODE;
  (let ((originalInstance instance))
    (setq instance (womp&coerce-to-*world* instance :mergeable-instance-p-test t))
    (when (and (neq originalInstance instance)
	       (not (mergeable-instance-p instance)))
      (assert-conjunct instance conjunct justification)
      (return-from assert-conjunct nil))
    (ensure-sealed-concept conjunct)
    (when (add-to-conjuncts-table-p instance conjunct justification)
      (when (member :clip-types *loom-match-features*)
        (retract-not-in instance conjunct))    ;  TAR 3/29/94
      (post-non-analyzable-modified-instance
       instance :assertion (default-mode-p))
      ;; SEE IF WE CAN ELIMINATE THIS NOW THAT WE HAVE HISTORY INSTANCES:
      (push conjunct
            (newly-asserted-conjuncts (modification-summary instance)))) ))



;; types.lisp

(defun recompute-asserted-instance-type-p (instance)
  ;; Recompute the TYPE of "instance";
  ;; Mode may be strict or default;
  ;; Note: The new type is guaranteed to be the same or more specific
  ;;    than the old type;
  ;; Note: "withdraw-defaults" guarantees that the old type is strict
  ;;    if we are not in default mode;
  (let* ((oldType (db-type instance)) 
	 (modificationSummary (modification-summary instance))
	 newType newlyAssertedFeatures)
    ;; clear misses cache before its gets filled by "test&mark-feature":
    (if (default-mode-p)
	(setf (default-feature-misses modificationSummary) nil)
	(setf (strict-feature-misses modificationSummary) nil))
    ;; compute new type:
    (setq newType (compute-more-specific-type instance))
    ;; detect any newly-asserted features:
    (when (setq newlyAssertedFeatures
		(newly-asserted-features modificationSummary))
      (setf (newly-asserted-features modificationSummary) nil))
    (when (and (eq  oldType  newType)
	       (not newlyAssertedFeatures)
               (not (newly-negated-conjuncts modificationSummary)))
      ;; return, with repostToSameQueueP = nil, except in the (rare) case that
      ;;    the type doesn't change, but there are new restrictions:
      (return-from recompute-asserted-instance-type-p nil))
    (setf (newly-negated-conjuncts modificationSummary) nil)
    (setf (rock-bottom-p modificationSummary) nil)
    (setf (db-type instance) newType)
    (unless (default-mode-p)
      (setf (strict-db-type instance) newType))
    (multiple-value-bind (incoherentP deltaRestrictions)
	(detect-incoherence-p instance oldType)
      (when newlyAssertedFeatures
	;; "deltaRestrictions" misses any newly asserted features:
	(loop for f in newlyAssertedFeatures
	     do (pushnew f deltaRestrictions)))
      (if incoherentP
        (progn
          ;; compute strict max restrictions:
          (propagate-max-restrictions instance deltaRestrictions)
          nil					; repostToSameQueueP = nil
          )
	  (progn
	    (propagate-forward-inferences instance deltaRestrictions)
	    t)))				; repostToSameQueueP = t
    ))

; Function detect-incoherence-p patched below (# 74)

(defmethod assert-conjunct ((instance NEGATION-MIXIN) conjunct justification)
  ;; Clip any negated concepts and call next method;
  ;; TO DO: ADD INCOHERENCE DETECTION CODE;
  #+(or :MCL :EXCL) (declare (ignore justification))
  (when (member :clip-types *loom-match-features*)
    (retract-not-in instance conjunct))
  (call-next-method) )

(defun clip-not-filled-by-features (instance role filler)
  ;; Called by "assert-half-role-filler" and 
  ;;    "BASIC-INSTANCE.assert-half-role-filler";
  ;; Clip any not-filled-by features that clash with the new filler "filler"
  ;;     and return a list of not-filled-by features that clash;
  ;; Note, clashes will only occur if clipping is NOT done!
  (let ((notFilledByFtrs nil)
        (clippingEnabledP (clipping-enabled-p role)))
    (loop for ftr in (asserted-features instance)
          when (and (eq (feature-type ftr) :not-filled-by)
                    (eq (relation ftr) role)
                    (member filler (non-role-fillers ftr) :test #'equal))
          do (if clippingEnabledP
               (retract-feature instance ftr)
               (push ftr notFilledByFtrs)))
    notFilledByFtrs) )


;;; Patch 2-1-72    3/30/94
;;; Fix role hierarchy generation for lite instances.



(defun form-query-for-predicate (self inputParameters outputParameter satisfiesFeatures
                                      &key predicate-p starting-tuples)
  ;; Helping function for "form-non-primitive-generator-code" and
  ;;    "form-predicate-test-code";
  ;; If not "predicate-p" return a generator form that finds a generator
  ;;    (either a parent or a local :satisfies feature), and then applies
  ;;    remaining features (domain and range restrictions or satisfies
  ;;    features) as filters on the result;
  ;; Otherwise, return a predicate form that returns true iff the
  ;;    parameters satify domain, range, and satisfies tests;
  ;; A nil return value indicates that no generator or predicate was found;
  ;; TO DO: GENERATE NEW COMPUTED FEATURE FOR USE AS A PERSISTENT QUERY;
  ;; PERFORMANCE BUG: REMOVES DUPLICATES FROM CODE GENERATED BY "form-query";
  (flet ((top-most-relation-p (relation)
	   ;; Return t if "relation" is one of Binary-Tuple or N-Ary-Tuple;
	   (null (super-concepts relation))))
    (let ((parents (remove-if #'top-most-relation-p (super-concepts self)))
          domain range queryBody) 
      ;; note: query includes references to parents (implicitly inheriting the
      ;;    satisfiesFeatures attached to the parents):
      (when (typep self 'BINARY-RELATION)
	(setq domain (more-restrictive-defined-domain self))
	(setq range (more-restrictive-defined-range self)))
      (when (or (null (or parents domain range 
                          satisfiesFeatures (negated-concepts self)))
                ;; reduce possibility of generator predicates that are
                ;;    unreasonably inefficient (e.g., that use a concept
                ;;    generator derived from a domain or range):
                (and (not predicate-p)
                     (loop for super in (all-super-concepts self)
                           never (or (generator-predicate-p super)
                                     (computed-features super)))
                     (null (computed-features self))))
	(return-from form-query-for-predicate nil))
      (setq queryBody
	    `(:and
	       ,@(when domain
		   `((,(name domain) ,@inputParameters)))
	       ,@(loop for p in parents
		      collect `(,(name p) ,@inputParameters ,outputParameter))
	       ,@(when range
		   `((,(name range) ,outputParameter)))
               ,@(loop for nr in (negated-concepts self)
                       collect
                       `(not ,(name nr) ,@inputParameters ,outputParameter))
	       ,@(loop for f in satisfiesFeatures
		      collect
		      (reparameterize-parameters&body
			(parameters&body f)
			`(,@inputParameters ,outputParameter)))))
      (form-query
	(unless predicate-p outputParameter)
	(generate-dereferenced-expression queryBody)
	:embedded-p t :starting-tuples starting-tuples) )))

(defun form-non-primitive-generator-code (relation)
  ;; "relation" is non-primitive, not a :composition, and
  ;;    not the inverse of a computed relation;
  ;; Return a lambda expression that collects fillers from either a parent
  ;;    role of "relation" or a local :satisfies generator, intersects the
  ;;    fillers with other parent roles, applies domain and range restrictions
  ;;    to those fillers, and applies :satisfies tests to those fillers;
  ;; Return nil if no generator is found;
  ;; "form-query-for-predicate" performs the search for a generator;
  (let* ((inputParameters (form-input-parameters relation :function))
         (role&subRoles (collect-subroles&antecedents relation))
         (temporaryVariable (gensym "TEMP"))
         (startingTuples nil)
	 localSatisfiesFeatures
	 queryBody directAssertionQueryBody)
    (when (binary-p relation)
      (setq startingTuples
            (wrap-with-inherited-fillers-query          ;  TAR 3/29/94
                            role&subRoles
                            '?instance
                            (form-role&subrole-fillers-query role&subRoles
                                                             '?instance
                                                             relation)
                            relation))
      (when (relation-is-single-valued-p relation)
        (setq startingTuples
              `(let ((,temporaryVariable ,startingTuples))
                 (when ,temporaryVariable        ; Make list only if non-nil
                   (list ,temporaryVariable))))))
    (setq localSatisfiesFeatures
          (compute-local-satisfies-features relation))
    ;; INSERT CODE THAT STIMULATED GENERATION OF SINGLE-VALUED "OR"
    ;;    HERE:
    (flet ((make-single-valued-relations-single-valued (queryCode) ; RMM 12/7/93
             (if (relation-is-single-valued-p relation)
		 `(first ,queryCode)
		 queryCode)))
      (setq queryBody
            (make-single-valued-relations-single-valued	; RMM 12/7/93
	     (form-query-for-predicate
              relation inputParameters '?filler localSatisfiesFeatures
              :starting-tuples startingTuples)))
      (when (null queryBody)
	(return-from form-non-primitive-generator-code nil))
      (when (and localSatisfiesFeatures
		 (not (read-only-p relation)))
	(setq directAssertionQueryBody 
	      (make-single-valued-relations-single-valued      ; RMM 12/7/93
	      (form-collect-directly-asserted-role-fillers 
	       relation inputParameters))))
      (when (member :cache-computation (attributes relation))
	;; combine into a single query before wrapping caching code:
	(when directAssertionQueryBody
	  (setq queryBody              ; RMM 12/7/93
		(combine-query-code relation directAssertionQueryBody queryBody))
	  (setq directAssertionQueryBody nil))
	(setq queryBody (form-cache-computation-function
			 relation queryBody inputParameters)))
      (form-completed-predicate-code 
       directAssertionQueryBody queryBody inputParameters relation)) ))


;; form-retrieve-conjunctive-query patched below (#132)
;; form-retrieve-query patched below (#132)
;; form-query-code patched below (#132)
(defun form-query-code (outputVariables normalizedQuery inputVariables
		    &key generators query-picture embedded-p starting-tuples)
  (declare (ignore outputVariables normalizedQuery inputVariables
		    generators query-picture embedded-p starting-tuples))
  nil)

(defun form-query (outputVariables query 
		   &key context generators dont-seal-network-p 
		   embedded-p starting-tuples)
  ;; Return three values:
  ;;    (1) Either a Lisp form which evaluates the semantics of "query", or
  ;;        the normalized form of "query"; and
  ;;    (2) If normalize-only-p, a list of top-level existential variables; and
  ;;    (3) A list of concepts and relations referenced within "query";
  ;; Normalize the relational query "query"; 
  ;; Find optimal generator sequence, and generate query code;
  ;; Note: "form-query" code generates either a list of objects or a list of
  ;;    tuples depending on whether or not "outputVariables" is an atom or a list;
  ;; Caution: "form-query" interprets all unbound variables in "query" not
  ;;    belonging to "outputVariables" to be constants (input variables);
  (let ((queryPicture (if outputVariables
			  `(retrieve ,outputVariables ,query)
			  `(ask ,query)))
	(*dontSealNetworkP* dont-seal-network-p)
	*predicateReferences*
	savedContext freeVariables inputVariables normalizedQuery codeForm
        unusedVars)
    (declare (special *queryPicture* *dontSealNetworkP* *predicateReferences*))
    (when (and (setq context (coerce-to-context context))
	       (neq context *context*))
      (setq savedContext *context*)
      (change-context context))
    (setq freeVariables (collect-free-variables query :validate-keyword-p t))
    ;; compute "inputVariables" BEFORE normalization generates additional
    ;;    unbound existential variables:
    (setq inputVariables
	  (set-difference freeVariables (list-of outputVariables)))
    (when (setq unusedVars              ;  TAR 6/13/95
                (loop for var in (set-difference (list-of outputVariables) freeVariables)
	              when (symbolp var) collect var))
      (warn "The output variable~P ~{~S~^, ~} not referenced within this ~
             query:~%   ~S" (length unusedVars) unusedVars queryPicture)
      (return-from form-query nil))
    (setq normalizedQuery (normalize-query query :query-picture queryPicture))
    (when normalizedQuery
      (setq codeForm 
	    (form-query-code outputVariables normalizedQuery inputVariables
			     :generators generators :query-picture queryPicture
			     :embedded-p embedded-p :starting-tuples starting-tuples)))
    ;; CONSIDER ADDING unwind-protect HERE:
    (when savedContext
      (change-context savedContext))
    codeForm ))


 ; BASIC-INSTANCE.assert-half-role-filler patches above (# 40)

;;; Patch 2-1-73    3/31/94
;;; Patch to not-has-filler-p  (Added Above see Patch #50.)

;;; Patch 2-1-73    4/1/94
;;; Fixed "reset-current-knowledge-base" so that a kb with multiple
;;;    parents generates a context with multiple parents:

(defun reset-current-knowledge-base (knowledgeBase)
  ;; Retrofit of now obsolete functionality;
  ;; Call to "change-kb" is interpreted as call to "change-context", where
  ;;    the new context is interpreted to be the unique context belonging
  ;;    to the kb "knowledgeBase";
  (flet ((find-or-create-parent-contexts ()
           (if (null (parent-kbs knowledgeBase))
             (list (find-context 'BUILT-IN-THEORY))
             (progn                     ; RMM 4/1/94
               (loop for parentKB in (parent-kbs knowledgeBase)
                     collect
                     (progn
                       (reset-current-knowledge-base parentKB)
                       (first (contexts parentKB))))))))
    (when (rest (contexts knowledgeBase))
      (grumble "Can't reset the current context using `in-kb' or `change-kb' 
because the knowledge base ~S has two or more contexts." (name knowledgeBase))
      (return-from reset-current-knowledge-base nil))
    (when (null (contexts knowledgeBase))
      (let* ((kbName (name knowledgeBase))
             (suffixIndex (search "-KB" kbName))
             (cxtName kbName))
        (when (and suffixIndex
                   (= (+ suffixIndex 3) (length kbName)))
          (setq cxtName (subseq kbName 0 suffixIndex))    ; strip "-KB"
          (setq cxtName (string-append cxtName "-THEORY")))     ; add "-THEORY"
        (setq cxtName (intern cxtName (or (kb-package-name knowledgeBase)
                                          *package*)))
        (push
         (or (find-context cxtName)
             (define-context 
                 cxtName :theory
                 (find-or-create-parent-contexts)
                 :creation-policy (or (kb-creation-policy knowledgeBase)
                                      :lite-instance)))
         (contexts knowledgeBase))))
    (change-context (first (contexts knowledgeBase))) ))

;;; Patch 2-1-74    4/1/94
;;; Make CWA take precedence over :defaults inheritance.

;; NEW FUNCTION:
(defun mark-instance-incoherent (instance)
  (let ((Incoherent (loom-constant INCOHERENT))
        (dbType (db-type instance)))
    (when (and (incoherent-instance-p instance)
               (member Incoherent dbType))
      (return-from mark-instance-incoherent nil))
    (pushnew :incoherent (db-attributes instance))
    (assert-conjunct instance Incoherent :assertion)
    (setq dbType (cond ((eq dbType *thing*) nil)
                       ((atom dbType) (list dbType))
                       (t dbType)))
    (setf (db-type instance) (adjoin Incoherent dbType))
    (grumble "Instance ~S is incoherent" instance) ))

(defun detect-incoherence-p (instance oldType)
  ;; Issue a warning if concepts in the db-type of "instance" are found
  ;;    to be disjoint;
  ;; Return two values:
  ;;    (1) t if "instance" is found to be incoherent, and
  ;;    (2) "deltaRestrictions" -- a list of newly inherited restrictions;
  ;; Side-effect: Recompute the slot "residue-features";
  ;; Note: Retraction of incoherence takes place inside of
  ;;   "recompute-retracted-instance-type-p" and "recompute-asserted-instance-type-p";
  ;; TO DO: CONSIDER ADDING EXTRA SLOT TO COMPUTED-FEATURE TO HOLD NEGATION OF
  ;;    :satisfies, SO THAT WE CAN LOOK FOR A DISPROOF OF A :satisfies CONSTRAINT;
  ;; TO DO: EXAMINE INITIAL DETECTION OF INCOHERENCE TO SEE WHAT RESTRICTIONS WERE
  ;;    INHERITED AND WHICH (IF ANY) WERE NOT;
  (let ((newType (db-type instance))
	(modificationSummary (modification-summary instance))
	incoherentP residueFeatures oldResidue
	deltaRestrictions)
    (setq incoherentP (or (consp newType)
			  (incoherent-p newType)))
    (if incoherentP
	(progn
	  (throw-if-incoherent-world instance)
	  (when (and (not (default-mode-p))
		     (newly-asserted-conjuncts modificationSummary)
		     (member :clip-types *loom-match-features*)
		     (clip-previously-asserted-conjuncts-p instance))
	    ;; tell "process-strict-assertion-queue" to exit back to the
	    ;;    retraction queue:
	    (setf (retraction-message modificationSummary) :conjunct-clipped)
	    (setf (starting-queue-level modificationSummary) $STRICT-RETRACTION-Q$)
	    (return-from detect-incoherence-p (values t nil)))
	  ;; skip residue features computation, but propagate role fillers, etc.
	  )
	(progn
	  (setq oldResidue (residue-features instance))
	  (multiple-value-setq (residueFeatures incoherentP)
	    (compute-residue-features-p instance))
	  (setf (residue-features instance) residueFeatures)
	  ;; check for unsatisfied computed features, unless instance is a
	  ;;    skolem (for skolems, a test like "integerp" might be valid,
	  ;;    but would return the wrong answer):
	  (when (and (not (skolem-instance-p instance :mergeable-instance-p-test t))
		     (loop for f in (implied-computed-features newType)
			  thereis (and (not (eq (feature-type f) :satisfies))
				       (not (feature-is-satisfied-p f instance)))))
	    (setq incoherentP t))
	  (when incoherentP
	    (throw-if-incoherent-world instance))))
    ;; apply strict features even if "instance" is incoherent
    (apply-strict-role-fillers instance newType residueFeatures)
    (when *monotonic-mode-p*
      (apply-strict-comparisons instance))
    (unless incoherentP
      (setq deltaRestrictions
	    (set-difference (implied-restrictions newType)
			    (if (consp oldType)
				(loop for c in oldType append (implied-restrictions c))
				(implied-restrictions oldType))))
      (loop for f in residueFeatures
	   when (and (not (member f oldResidue))
		     (typep f 'RESTRICTION-FEATURE))
	   do (push f deltaRestrictions))
      #L:trace-types (trace-values "detect-incoherence-p" deltaRestrictions (default-mode-p))
      (setq incoherentP
	    (loop for f in deltaRestrictions
		 thereis (monitor-feature/fillers-conflict-p f instance))))
    (when (and (not incoherentP)
	       (violated-features instance))
      ;; check for continued violation of specific features:
      (if (loop for f in (violated-features instance)
	       thereis 
               (and (monitor-feature/fillers-conflict-p f instance)
                    (feature-is-really-violated-p f instance)))
	  (setq incoherentP t)
	  ;; clear violated features (except in strict mode, when we leave them):
	  (when (default-mode-p)
	    (setf (violated-features instance) nil))))
    (unless incoherentP
      (loop for c in (asserted-negations instance)
            when (subconcept-p newType c)
            do (setq incoherentP t)
               (return)))
    (when incoherentP
      (throw-if-incoherent-world instance)
      (progn
        (setf (db-type instance) newType)
        (mark-instance-incoherent instance)))
    (values incoherentP deltaRestrictions) ))

(defun post-incoherent-instance (instance)
  ;; Situation:  A constraint violation was detected on "instance" during
  ;;    the assertion of a role filler BUT we don't know where we are
  ;;    in the recognition process;
  ;; If "instance" is on an advanced queue, unpost it;
  ;; Otherwise, post "instance" on the retraction queue, and mark it so that
  ;;    the matcher is forced to check for incoherence;
  (throw-if-incoherent-world instance)
  (if (not-yet-recognized-p instance)
    (progn
      (post-non-analyzable-modified-instance instance :retraction nil)
      (setf (retraction-message (modification-summary instance))
            :detect-incoherence) )
    (progn
      (mark-instance-incoherent instance)
      (abandon-recognizing-incoherent-instance instance))) )

;; NEW FUNCTION:
(defun not-yet-recognized-p (instance)
  ;; Return t if "instance" is not yet posted to a recognition queue,
  ;;    or if its posted hasn't yet been processed;
  (let ((modificationSummary (modification-summary instance)))
    (or (null modificationSummary)
        (null (queue-level modificationSummary))
        (and (= (queue-level modificationSummary) $STRICT-RETRACTION-Q$)
             (not (rock-bottom-p modificationSummary)))) ))

(defun post-non-analyzable-modified-instance 
       (instance assertion/retraction defaultModeP)
  ;; Called by "assert-conjunct", "retract-conjunct", "assert-feature",
  ;;    "retract-feature", "propagate-forward-inferences-to-filler", and
  ;;    others;
  ;; Post "instance" to assertion or retraction queue, or if "defaultModeP"
  ;;    to the default retraction queue;
  ;; Set "recompute-retracted-type-p" or "recompute-asserted-type-p" in the
  ;;    modification summary of "instance", which forces a recomputation of
  ;;    the type of "instance";
  #L:trace-queues (trace-values "post-non-ana-mod-inst" instance assertion/retraction defaultModeP)
  (macrolet ((set-starting-level
	         (queueIndicator)
	       `(when (or (null (starting-queue-level modificationSummary))
			  (< ,queueIndicator (starting-queue-level modificationSummary)))
		  (setf (starting-queue-level modificationSummary) ,queueIndicator))))
    (let* ((modificationSummary
            (find-or-create-modification-summary instance))
	   (queueLevel
            (if defaultModeP
              (progn
                ;; THIS INTEGRITY CHECK IS NOW INVALID, BUT MAY BECOME SO AGAIN IF
                ;;    WE DECIDE WE CAN'T ANALYZE DEFAULT MISSES:
                ;		   (integrity-check (eq assertion/retraction :retraction))
                (case assertion/retraction
                  (:assertion
                   (set-starting-level $DEFAULT-ASSERTION-Q$)
                   $DEFAULT-ASSERTION-Q$)
                  (:retraction
                   (set-starting-level $DEFAULT-RETRACTION-Q$)
                   $DEFAULT-RETRACTION-Q$)))
              (case assertion/retraction
                (:assertion
                 (cond
                  ((default-mode-p)
                   ;; TO DO: FIGURE OUT WHAT WE SHOULD REALLY DO HERE:
                   (set-starting-level $DEFAULT-RETRACTION-Q$)
                   $DEFAULT-ASSERTION-Q$)
                  ((incoherent-instance-p instance)
                   ;; exit if "instance" has undergone at least some recognition:
                   (when (not (not-yet-recognized-p instance))
                     (return-from post-non-analyzable-modified-instance nil))
                   (setf (rock-bottom-p modificationSummary) nil)
                   (set-starting-level $STRICT-RETRACTION-Q$)
                   $STRICT-RETRACTION-Q$)
                  (t
                   (set-starting-level $STRICT-ASSERTION-Q$)
                   $STRICT-ASSERTION-Q$)))
                (:retraction
                 ;; don't post again if "instance" was already retracted:
                 (when (rock-bottom-p modificationSummary)
                   (return-from post-non-analyzable-modified-instance nil))
                 (set-starting-level $STRICT-RETRACTION-Q$)
                 $STRICT-RETRACTION-Q$)))))
      (post-instance instance queueLevel) )))

(defun compute-rock-bottom-type (instance &key side-effect-free-p)
  ;; Called by "recompute-retracted-instance-type-p",
  ;;    "compute-never-before-matched-instance-type", and
  ;;    "find-type&residue-features";
  ;; Return the rock-bottom TYPE of "instance";
  ;; If the rock-bottom TYPE is equivalent to "(db-type instance)",
  ;;    return the latter, so an "eq" test can determine equivalence;
  ;; Cache the result in the modification summary for "instance";
  ;; Also, withdraw ALL implied role fillers (survivors get recomputed
  ;;    later on in "recompute-individual-type");
  ;; CONSIDER DOING EVEN MORE COMPUTING HERE, CLASSIFYING USING FEATURES
  ;;    AS WELL AS CONJUNCTS (NOTE: WE ALREADY USE ASSERTED FEATURES -- DO
  ;;    THE OTHERS CONTRIBUTE INITIALLY??);
  (let ((modificationSummary (modification-summary instance))
        rockBottomTypeList)
    ;; compute conjuncts contributing to "rockBottomTypeList":
    (loop for entry in (conjuncts-table instance)
	 do
	 (let ((supportRecord (cdr entry)))
	   (when (or (assertion-p supportRecord)
		     (plusp (domain/range-count supportRecord)))
	     (push (consequent-concept (car entry)) rockBottomTypeList)))) 
    (when (member :incoherent (db-attributes instance))
;;; WE NO LONGER POST TO THE RETRACTION QUEUE A SECOND TIME:  RMM 3/4/94
;      (when (and modificationSummary		; null if recognizer is disabled
;		 (eq (retraction-message modificationSummary) :detect-incoherence))
;	;; if incoherent for the second time, make quick exit
;	(return-from compute-rock-bottom-type rockBottomTypeList))
      (setq rockBottomTypeList
	    (delete (loom-constant INCOHERENT) rockBottomTypeList))
      (unless side-effect-free-p
	(delf (db-attributes instance) :incoherent)
	(retract-conjunct instance (loom-constant INCOHERENT) :retraction)
	;; force call to "detect-incoherence" even if type doesn't change:
	(setf (retraction-message modificationSummary) :detect-incoherence)))
    (when (null rockBottomTypeList)
      (setq rockBottomTypeList (list *Thing*)))
    (setq rockBottomTypeList 
	  (most-specific-conjuncts 
	    (most-specific-concepts rockBottomTypeList :destructive-p t)
	    :destructive-p t))
    (loop for tail on rockBottomTypeList
	 do (setf (car tail) (consequent-concept (car tail))))
    (unless side-effect-free-p
      (setf (rock-bottom-p modificationSummary) t))
    (compute-unified-type rockBottomTypeList) ))

;;; These functions process closed world classifications before allowing
;;;    default rules to apply:

(defun process-closed-world-queue (queue)
  ;; Called by "process-default-assertion-queue";
  ;; Process instances in "queue" with closed world semantics enabled
  ;;    BEFORE applying default rules;
  (let (modificationSummary)
    (loop for instance in queue
          when
          (and (setq modificationSummary (modification-summary instance))
               (eql (queue-level modificationSummary) $DEFAULT-ASSERTION-Q$))
          do
          (change-to-world-of-instance instance)
          (cond
	   ((incoherent-instance-p instance)
	    (abandon-recognizing-incoherent-instance instance))
	   ((not (or (features-analyzed-p modificationSummary)
		     (analyze-features-p instance $DEFAULT-ASSERTION-Q$)))
	    ;; "instance" is skipping rematch at all queue levels:
	    (unpost-instance instance))
           (t
            (recompute-asserted-instance-type-p instance)
            (when (incoherent-instance-p instance)
              (abandon-recognizing-incoherent-instance instance))))) ))
         
;; rerecognize-instance patched below (#143)

(defun post-modified-instance (instance features wasSatisfiedP defaultP)
  ;; Called by the macro "scan-role-bombs" inside of "assert-half-role-filler"
  ;;    and "retract-half-role-filler";  Also called by
  ;;    "propagate-forward-inferences-to-filler";
  ;; If "defaultP" or in default mode, post "instance" to the default
  ;;    retraction or default assertion queue; Otherwise, post to :retraction 
  ;;    queue if "wasSatisfiedP", and otherwise post to :assertion queue;
  ;; Post "features" (which might be null or a single feature) to the
  ;;    appropriate queue of to-be-probed features;
 #L:trace-queues (trace-values "post-modified-instance" instance features wasSatisfiedP)
  (macrolet ((push-features
	         (queue)
	       `(if (atom features)
                  (push features (,queue modificationSummary))
                  (setf (,queue modificationSummary)
                        (bag-append features
                                    (,queue modificationSummary))))))
    
    (let ((modificationSummary
           (find-or-create-modification-summary instance)))
      (cond
       ((or defaultP (default-mode-p))
        (when features 
          (if wasSatisfiedP
            (progn
              (push-features to-be-probed-default-hits)
              (post-instance instance $DEFAULT-RETRACTION-Q$))
            (let ((queueLevel (queue-level modificationSummary)))
              (push-features to-be-probed-default-misses)
              ;; if "instance" is already at or beyond the default assertion
              ;;    queue, post to that queue.  Otherwise, be sure to withdraw
              ;;    defaults before posting to default assertion queue (because
              ;;    closed world processing could contradict existing defaults):
              (if (or (null queueLevel)         ; RMM 3/18/94
                      (< queueLevel $DEFAULT-ASSERTION-Q$))
                (post-instance instance $DEFAULT-RETRACTION-Q$)
                (post-instance instance $DEFAULT-ASSERTION-Q$))))))
       (wasSatisfiedP				; :retraction
        (unless (rock-bottom-p modificationSummary)
          (push-features to-be-probed-feature-hits)
          (post-instance instance $STRICT-RETRACTION-Q$)))
       (t					; :assertion
        (push-features to-be-probed-feature-misses)
        (post-instance instance $STRICT-ASSERTION-Q$)
        (when (and (incoherent-instance-p instance)
                   (not (rock-bottom-p modificationSummary)))
          ;; if incoherent, compute rock bottom before analyzing assertion:
          (post-instance instance $STRICT-RETRACTION-Q$)))) )))

(defun analyze-features-p (instance queueLevel)
  ;; Analyze features:
  ;;    If retraction queue -- "to-be-probed-feature-hits"
  ;;       assertion queue -- "to-be-probed-feature-misses"
  ;;       default retraction -- "to-be-probed-default-hits"
  ;;       default assertion -- "to-be-probed-default-misses"
  ;; Return t if analysis indicates rematch needed at the current level;
  ;; Before returning t, withdraw any derived propositions for "instance"
  ;;    that pertain to levels above "queueLevel", e.g., if the queue level
  ;;    is at or below $DEFAULT-RETRACTION-Q$, withdraw defaults attached
  ;;    to "instance";
  ;; The value of "starting-queue-level" (set by
  ;;    "post-non-analyzable-modified-instance") overrides the analysis if
  ;;    it is not higher than "queueLevel";
  ;; Nullify "(starting-queue-level modificationSummary)" (it may be reset
  ;;    later in the match cycle if incoherence is detected);
  ;; Note: Binding the special variable *analysisModeP* can cause
  ;;    "find-type&residue-features" to return a rock bottom or strict
  ;;    type rather than the full type;
  ;; TO DO: CACHE CALLS TO "compute-rock-bottom-type" MADE DURING ANALYSIS;
  ;; TO DO: SLOT READS TO OTHER THAN "instance" CAN RETURN DERIVED FILLERS,
  ;;    POSSIBLY YIELDING AN UNSOUND ANALYSIS -- FIX THIS!!!
  (let* ((modificationSummary (modification-summary instance))
	 (startingQueueLevel (starting-queue-level modificationSummary))
	 (*analysisModeP* queueLevel)
	 (resultP nil))
    (declare (special *analysisModeP*)
	     (inline prepare-for-recompute-retracted-type
		     prepare-for-recompute-asserted-type
		     prepare-for-recompute-default-type))
    (integrity-check (null (features-analyzed-p modificationSummary)))
    (setf (starting-queue-level modificationSummary) nil)
    (setf (parent-instance *the-unelaborated-instance*) instance)
    (case queueLevel
      (0 (let ((hits (to-be-probed-feature-hits modificationSummary)))
	   (setq resultP
		 (or (eql startingQueueLevel queueLevel)
		     (loop for feature in hits
			  thereis (not (feature-is-satisfied-p 
					 feature *the-unelaborated-instance*)))))
	   (when (incoherent-instance-p instance)
	     (setq resultP t))
	   (if resultP
	       (prepare-for-recompute-retracted-type instance) 
	       ;; not retracting, reestablish bombs that monitor the feature hits:
	       (loop for feature in hits
		     do (monitor-feature instance feature nil)))))
      (1 (let ((misses (to-be-probed-feature-misses modificationSummary)))
	   (setq resultP
		 (or (eql startingQueueLevel queueLevel)
		     (loop for feature in misses
			  thereis (feature-is-satisfied-p 
				    feature *the-unelaborated-instance*))))
	   (if resultP
	       (prepare-for-recompute-asserted-type instance) 
	       ;; not asserting, reestablish bombs that monitor the feature misses:
	       (loop for feature in misses
		     do (monitor-feature instance feature nil)))))
      (2 (let ((hits (to-be-probed-default-hits modificationSummary)))
	   (integrity-check (default-mode-p))
;; CLOSED-WORLD PROCESSING INVALIDATES THIS TEST:
	   (setq resultP
;		 (or (eql startingQueueLevel queueLevel)
;		     (loop for feature in hits
;			  thereis (not (feature-is-satisfied-p 
;					 feature *the-unelaborated-instance*))))
                 t) ;; RMM 3/18/93
	   (if resultP
	       (prepare-for-recompute-default-type instance) 
	       ;; not retracting, reestablish bombs that monitor the default hits:
	       (loop for feature in hits
		     do (monitor-feature instance feature t)))))
      (3 (let ((misses (to-be-probed-default-misses modificationSummary)))
	   (integrity-check (default-mode-p))
	   (setq resultP
		 (or (eql startingQueueLevel queueLevel)
		     (loop for feature in misses
			  thereis (feature-is-satisfied-p 
					 feature *the-unelaborated-instance*))))
	   (if resultP
	       nil				; no-op
	       ;; not asserting, reestablish bombs that monitor the default misses:
	       (loop for feature in misses
		     do (monitor-feature instance feature t))))))
    (when resultP
      (setf (features-analyzed-p modificationSummary) t)
      t) ))


;;; These functions fix an apparent oversight in assertions of default role
;;;    fillers (they were marked as :strict when they shouldn't have been):

(defun add-to-role-fillers-table (instance role filler oldValue justification)
  ;; Add the filler "filler" to the role "role" for instance "instance";
  ;; If "justification" is :assertion and an entry for "role" exists in
  ;;    the role fillers table for "instance", then add "filler" to the
  ;;    table entry and update the computed role fillers;
  ;; Otherwise, if "justification" is not :assertion, find or create a
  ;;    table entry, record the filler, and update the computed role fillers;
  ;; Values for "justification" are :assertion, :strict, and :default;
  (let ((roleFillersRecord (cdr (assoc role (role-fillers-table instance)))))
    (set-slot-values instance role (cons filler oldValue))
    (when (and (eq justification :assertion)
	       (null roleFillersRecord))
      (return-from add-to-role-fillers-table nil))
    ;; create a fillers record if none exists:
    (when (null roleFillersRecord)
      (setq roleFillersRecord (make-ROLE-FILLERS-SUPPORT-RECORD))
      (setf (asserted-fillers roleFillersRecord) oldValue)
      (push (cons role roleFillersRecord)
	    (role-fillers-table instance)))
    (when (default-mode-p)              ; RMM 3/18/94
      (setq justification :default))
    (ecase justification
      (:assertion
       (push filler (asserted-fillers roleFillersRecord)))
      (:default
        (push filler (default-fillers roleFillersRecord)))
      (:strict
       (push filler (strict-fillers roleFillersRecord)))) ))

(defun delete-from-role-fillers-table-p (instance role filler oldFillers justification)
  ;; Delete the filler "filler" from the role "role" for instance "instance";
  ;; Return t if no other support for that filler exists;
  ;; If an entry for "role" exists in the role fillers table for "instance",
  ;;    then remove "filler" from the appropriate slot in the table entry and
  ;;    update the computed role fillers;
  ;; Values for "justification" are :retraction, :strict, and :default
  ;;    (and :assertion, which means :retraction here);
  ;; Note: We do NOT remove a role fillers table entry when the last filler
  ;;    is deleted;
  ;; Note: "assert-half-role-filler" sets "justification" to :all during clipping;
  ;; Note: We use non-destructive deletion to avoid messing up copies in world-instances;
  ;; TO DO: CONSIDER ELIMINATING EMPTY ROLE FILLERS RECORDS IF ASSERTION CLIPS DERIVED
  ;;    FILLER (BUT ONLY IF WE ARE ABLE TO RELIABLY DETECT THIS CASE);
  ;; TO DO: UPGRADE TO HANDLE COMPUTED ROLE FILLERS;
;; UNUSED WORLDS CODE:
;  (setq oldValue (coerce-role-set oldValue filler))
  (let ((roleFillersRecord (cdr (assoc role (role-fillers-table instance))))
	assertedFillers strictFillers defaultFillers)
    (when roleFillersRecord
;; MORE UNUSED WORLDS CODE:
;      (setq assertedFillers (coerce-role-set (asserted-fillers roleFillersRecord) filler))
;      (setq strictFillers (coerce-role-set (strict-fillers roleFillersRecord) filler))
;      (setq defaultFillers (coerce-rle-set (default-fillers roleFillersRecord) filler))
      (setq assertedFillers (asserted-fillers roleFillersRecord))
      (setq strictFillers (strict-fillers roleFillersRecord))
      (setq defaultFillers (default-fillers roleFillersRecord))
      (when (default-mode-p)              ; RMM 3/18/94
        (setq justification :default))
      (ecase justification
	((:retraction :assertion)
	 (setq assertedFillers (remove filler assertedFillers :test #'equal))
	 (setf (asserted-fillers roleFillersRecord) assertedFillers))
	(:strict
	 (setq strictFillers (remove filler strictFillers :test #'equal)) 
	 (setf (strict-fillers roleFillersRecord) strictFillers))
	(:default 
	  (setq defaultFillers (remove filler defaultFillers :test #'equal) )
	  (setf (default-fillers roleFillersRecord) defaultFillers))
	(:all 
	 (setq assertedFillers (remove filler assertedFillers :test #'equal))
	 (setf (asserted-fillers roleFillersRecord) assertedFillers) 
	 (setq strictFillers (remove filler strictFillers :test #'equal)) 
	 (setf (strict-fillers roleFillersRecord) strictFillers) 
	 (setq defaultFillers (remove filler defaultFillers :test #'equal) ) 
	 (setf (default-fillers roleFillersRecord) defaultFillers)))
      ;; if "filler" had multiple support, then leave "filler" in the
      ;;    computed role cache;
      (when (or (member filler assertedFillers :test #'equal)
		(member filler strictFillers :test #'equal)
		(member filler defaultFillers :test #'equal))
	(return-from delete-from-role-fillers-table-p nil)))	; return yes other support
    (set-slot-values
     instance role
     (cond
      ((cdr oldFillers)
       (remove filler oldFillers :test #'equal))
      ;; Tricky: At this point, either the role is single-valued, or it is
      ;;    multiple-valued with no derived fillers.
      (roleFillersRecord                ; RMM 6/21/93
       ;; continuing the trickiness: role is single-valued, so an "or" rather
       ;;    than an "append" suffices:
       (or assertedFillers
           defaultFillers))
      (t nil)))
    t						; return no other support
    ))

(defmethod propagate-forward-inferences-to-filler (filler instance role)
  ;; Don't propagate inferences, since "filler" is not a DB-INSTANCE;
  ;; However, we test that "filler" satisfies forward constraints attached to
  ;;    "instance";
  ;; If not, post "instance", so that it will be flagged as incoherent;
  ;; Clumsy:  "cumulative-value-restrictions" eliminates restrictions on
  ;;    set features to simplify forward propogation, but this means that
  ;;    we need an extra loop here to test for incoherence;
  (let* ((cumulativeValueRestrictions (cumulative-value-restrictions instance))
         (violatedRes
          (or (loop for res in cumulativeValueRestrictions
                    when (and (subconcept-p role (relation res))
                              (not-has-instance-p (value-restriction res)
                                                  filler))
                    return res)
              (and (not (incoherent-instance-p instance))
                   (loop for res in (implied-restrictions
                                     (find-type&residue-features instance))
                         when (and (subconcept-p role (relation res))
                                   (eq (feature-type res) :value-restriction)
                                   (not (member res cumulativeValueRestrictions))
                                   (not-has-instance-p (value-restriction res)
                                                       filler))
                         return res)))))
    (when violatedRes
      (pushnew violatedRes (violated-features instance))
      (post-incoherent-instance instance)) ))


;;; Patch 2-1-75    4/5/94
;;; Change method parameter list parsing and keyword defaults

;;; Patch 2-1-76    4/7/94
;;; Clean up some loose ends in patch #75

(defun get-actual-keyword (keywordSpecifier)
  ;; Does CL parsing of "keywordSpecifier" to extract actual keyword;
  (if (consp keywordSpecifier)          ; Parse keyword syntax
    (if (consp (car keywordSpecifier))
      (caar keywordSpecifier)
      (car keywordSpecifier))
    keywordSpecifier) )

(defun redefine-action (name parameters
			  &key filters missing-method (metaclass 'ACTION))
  ;; Redefine or create an action named "name" in the current context;
  ;; Fill in its slot values; Mark as uncompiled;
  ;; TO DO: ADD CODE TO RECORD "goal";
  (let ((newAction (eval-behavior-id name))
        (fixParamListP nil)
	*behaviorBeingParsed*)
    (declare (special *behaviorBeingParsed*))
    (catch 'parse-behavior-catcher
      (setq *behaviorBeingParsed* `(:type ACTION :name ,name))
      (cond
	((null newAction)
	 (setq newAction (make-loom-instance metaclass :name name))
	 (intern-behavior name newAction))
	((not (typep newAction 'ACTION))
	 (behavior-parsing-error
	   "Another object of type ~S already has the name ~S"
	   (name (class-of newAction)) name)))
      (loop for param in parameters
            when (consp param)
            do (complain 
		"~&~:[Keywords to actions cannot have default values or ~
                      other options.~%~5TProblem occurred in action ~A,~%~5T~
                      p~;~*P~]arameter specified as ~S.~%" 
                      fixParamListP name param)
               (setq fixParamListP t))
      (setf (parameters newAction) 
            (if fixParamListP
              (loop for param in parameters
		    collect (get-actual-keyword param))
              parameters))
      (setf (filters newAction)
	    (validate-action-option :filters (list-of filters)))
      (setf (missing-method-option newAction)
	    (validate-action-option :missing-method missing-method))
      (return-from redefine-action newAction))	; successful parse 
    nil						; bad parse
    ))

(defun find-or-create-action (name parameters &key keywords)
  ;; Return an action named "name";
  ;; If none exists, create one with suitable defaults;
  ;; If the actions parameters haven't been filled in, then
  ;;    fill them in from "parameters" and "keywords";
  ;; TO DO: ADD SLOT TO HOLD KEYWORDS, AND ADD VALIDATION THAT FORCES
  ;;    ALL METHODS TO HAVE THE SAME SET OF KEYWORDS;
  (flet ((fixup-parameters ()
	      ;; Changes the keywords of the parameter list for defaction;
	    (if keywords   
	      (append parameters
		      (cons '&key
			    (loop for key in keywords
				  collect (get-actual-keyword key))))
	      parameters)))
    (let ((action (eval-behavior-id name)))
      (if action
	(progn
	  (when (null (parameters action))
	    (setf (parameters action) (fixup-parameters)))
	  action)
	(redefine-action name (fixup-parameters))) )))

(defun validate-method-parameters (method action)
  ;; Look for badly matched parameters between "method" and "action";
  (let (methodParameters methodKeywords actionParameters actionKeywords)
    (multiple-value-setq (methodParameters methodKeywords)
      (separate-parameters&keywords (second (lambda-expression method))))
    (multiple-value-setq (actionParameters actionKeywords)
      (separate-parameters&keywords (parameters action)))
    (when (not (= (length methodParameters) (length actionParameters)))
      (behavior-parsing-error "Method and action have different number of parameters"))
    (loop for keyword in methodKeywords
          as realKeyword = (get-actual-keyword keyword)
	  unless (member realKeyword actionKeywords)
	  do
	  (behavior-parsing-error "Method keyword ~S is not declared in action"
				  realKeyword)) ))
;;; Patch 2-1-76    4/8/93
;;; Fix problem in patch #15 with 2nd cerror call

;;; Patch 2-1-77    4/8/93
;;; Fix pattern classification bug.

(defun condition&classify-pattern (pattern &key query-picture)
  ;; Return a classified pattern;
  ;; Generate a normalized query from the source query in "pattern";
  ;; Classify "pattern" based on the normalized query;
  ;; Note: Code generation occurs during sealing;
  ;; TO DO: CONSIDER ADDING CODE THAT FORCES CREATION OF CONCEPTS, OR
  ;;    DEFERS THE COMPILATION OF THE PATTERN;
  (condition-pattern pattern :query-picture query-picture)
  (let ((copyOfOldParents (compute-starting-points pattern)))
    (incf *concept-is-below-pass-counter*)      ;  TAR 4/8/94
    (classify-below pattern copyOfOldParents copyOfOldParents) ))

;;; Patch 2-1-78    4/15/94
;;

;; compute-maximum-role-cardinality-for-concept,
;; compute-maximum-role-cardinality-for-instance patched below


;;; Patch 2-1-79    4/20/94
;;; Fix relation cohort query for :detects/:undetects, improve warning message

(defmethod install-cohort-trigger-code ((self PRODUCTION) cohort transitionClause)
  ;; Helping method for "generate-one-cohort";
  ;; Insert code at appropriate places that monitors the transition
  ;;    predicate for "cohort", and activates the cohort whenever
  ;;    the transition is satisfied;
  ;; Return an insurance clause for cases when the activation
  ;;    of a cohort occurs before the end of a time quantum;
  (let ((transitionIndicator (transition-indicator cohort))
	(relation (cohort-predicate cohort))
	(insuranceClause nil))
    (if (= (length transitionClause) 2)		; "relation" is a concept
	;; create rete cascade to recognize changes to the instantiation
	;;    relationship for the concept "relation":
	(let ((reteNode (find-or-create-rete-cascade relation nil)))
	  ;; install trigger link from rete node to "cohort";
	  (ecase transitionIndicator
	    (:detects
	     (push cohort (rete-if-added-cohorts reteNode)))
	    (:undetects
	     (push cohort (rete-if-removed-cohorts reteNode)))))
	;; form predicate to test whether intermediary changes instantiation
	;;    relationship for relation resulted in changes at the end
	;;    of the time quantum:
	;;    also install trigger link from "relation" to "cohort":
	(ecase transitionIndicator
	  (:detects (setq insuranceClause `(:detects ,transitionClause))
		    (push cohort (if-added-cohorts relation)))
	  (:undetects (setq insuranceClause `(:undetects ,transitionClause))
		      (push cohort (if-removed-cohorts relation)))))
    insuranceClause ))

(defmethod install-cohort-trigger-code ((self MONITOR) cohort transitionClause)
  ;; Helping method for "generate-one-cohort";
  ;; Insert code at appropriate places that monitors the transition
  ;;    predicate for "cohort", and activates the cohort whenever
  ;;    the transition is satisfied;
  ;; Return an insurance clause for cases when the activation
  ;;    of a cohort occurs before the end of an agent time quantum;
  ;; Comment: "self" is a monitor rather than a production -- rather
  ;;    than employing a global indexing strategy (i.e., attaching
  ;;    "cohort" to a concept or relation) we employ a localized
  ;;    index that attaches "cohort" directly to each monitored instance;
  ;; TO DO: WE DON'T HANDLE TRANSITIONS ON N-ARY RELATIONS YET;
  (let ((transitionIndicator (transition-indicator cohort))
	(relation (cohort-predicate cohort))
	(insuranceClause nil))
    (when (typep relation 'N-ARY-RELATION)
      (behavior-parsing-error "Monitoring of n-ary relations is not yet implemented"))
    (if (and (eq (length transitionClause) 2)
	     (neq transitionIndicator :changes))
	;; create rete cascade to recognize changes to the instantiation
	;;    relationship for the concept "relation":
	(find-or-create-rete-cascade relation cohort)
	(progn ;; create monitor cascade and insurance clause:
	  (create-monitor-cascade-for-role cohort)
	  ;; form predicate to test whether intermediary changes instantiation
	  ;;    relationship for relation resulted in changes at the end
	  ;;    of the agent time quantum:
	  (setq insuranceClause
		(case transitionIndicator
		  (:detects `(:detects ,transitionClause)) 
		  (:undetects `(:undetects ,transitionClause))
		  (:changes
		   `(:not (:same-as ,transitionClause
				     (:previously ,transitionClause))))))))
    insuranceClause ))

(defun generate-one-cohort 
       (production transitionIndicator transitionClause residualQuery)
  ;; Helping function for "generate-cohorts";
  ;; Create a production cohort, install agent time triggers based on
  ;;    "transitionIndicator" and "transitionClause", and compile
  ;;    "residualQuery" into a generator of binding sets for "production";
  ;; If we are monitoring a relation, conjoin "transitionClause" with
  ;;    "residualQuery" to insure that the bindings are valid across
  ;;    multiple updates (concept triggers make this check inside of
  ;;    "distribute-instance-to-concept-cohorts", "assert-rete-total-support"
  ;;    and "retract-rete-total-support");
  ;; BUG: ROLE TRIGGERS DON'T INSURE THAT THE VALUE THEY TRIGGER ON
  ;;    DOES NOT EQUAL THE PREVIOUS VALUE OF A PRODUCTION;
  (let ((cohort (make-instance 'PRODUCTION-COHORT))
	(relation (first transitionClause))
	inputVariables dummyVariables unusedVariables warnAboutVariables
        insurancePredicate queryBody)
    ;; link the new cohort to its primary production:
    (setf (primary-production cohort) production)
    (push cohort (production-cohorts production))
    ;; fill in cohort specification:
    (setf (transition-indicator cohort) transitionIndicator)
    (setf (cohort-predicate cohort) relation)
    (setq insurancePredicate 
	  (install-cohort-trigger-code production cohort transitionClause))
    (when insurancePredicate
      (setq residualQuery
	      (if residualQuery
		  `(:and ,insurancePredicate,residualQuery)
		  insurancePredicate)))
    (loop for arg in (reverse (rest transitionClause))          ; RMM 6/15/93
          do
          (if (question-mark-variable-p arg)
            (push arg inputVariables)
            (let ((dummy (form-gensym-variable "?V")))
              (push dummy inputVariables)
              (push dummy dummyVariables))))
    (setq queryBody
	  (if residualQuery 
            (if (action-parameters production)     ; RMM 1/25/93
	      (form-query-code 
               (action-parameters production) residualQuery inputVariables
               :query-picture production)
              `(when ,(form-query-code nil residualQuery inputVariables
                                       :query-picture production)
                 (list nil)))
	      `(list (list ,@(action-parameters production)))))
    (when (null queryBody)
      ;; exit if bad query syntax encountered:
      (return-from generate-one-cohort nil))
    (setf unusedVariables           ; tar 6/9/93
	  (collect-unused-variables inputVariables queryBody))
    (when (setq warnAboutVariables (set-difference unusedVariables
                                                   dummyVariables))
      (complain "~%~A's action clause doesn't reference ~
                              variable~P~%~{ ~A~^,~} from the :when clause"
		production (length warnAboutVariables) warnAboutVariables))
    (setf (cohort-query cohort)
	  (case (length inputVariables)
	    (1 `(lambda ,inputVariables
                  ,@(when unusedVariables           ; tar 6/9/93
                        `((declare (ignore ,@unusedVariables))))
		  ,queryBody))
	    (2 `(lambda (pair)
		  (let ((,(first inputVariables) (car pair))
			(,(second inputVariables) (cdr pair)))
                    ,@(when unusedVariables           ; tar 6/9/93
                        `((declare (ignore ,@unusedVariables))))
		    ,queryBody)))
	    (otherwise
	     `(lambda (tuple)
		(let ((,(first inputVariables) (first tuple))
		      (,(second inputVariables) (second tuple))
		      (,(third inputVariables) (third tuple))
		      ,@(loop for var in (cdddr inputVariables)
			     as i from 3
			     collect `(,var (nth ,i inputVariables))))
                  ,@(when unusedVariables           ; tar 6/9/93
		     `((declare (ignore ,@unusedVariables))))
		  ,queryBody)))))		
    (setf (compiled-cohort-query cohort)
	  (compile nil (cohort-query cohort))) ))

;;; Patch 2-1-79    4/20/94
;;; Fix multiple create problem when :create and :about appear separately in tell

(defun search-for-subject (proposition)
  ;; Look inside of "proposition" for a recent binding to the *subject* of the
  ;;    current propositions;
  (declare (special *subject*))
  (cond 
    ((symbolp proposition)
     ;; REWRITE TO DO A RETRIEVE OF THE INSTANCE IDENTIFIED
     ;;    BY THE SYMBOL:
     (if (or (question-mark-variable-p proposition)
             (dollar-variable-p proposition))
	 (setq *subject* proposition)
	 (grumble "Deleting illegal proposition in tell or forget: ~S."
	       proposition))
     nil)
    ((member (first proposition) '(:create create))       ;  TAR 4/20/94
     ;; Need to do this before :about or else we get in trouble with
     ;;   multiple creation of instances, since about processing forces
     ;;   a find-or-create-instance.
     (when (second proposition)
       (form-query-let-variable (second proposition) :create-instance)))
    ((member (first proposition) '(:about about))
     (setq *subject*
	   (form-conditioned-instance (second proposition)
		   :create-p (and (consp (third proposition)) ; tar 6/10/93
				  (member (car (third proposition))
					  '(:create create))))))) )


;;; Patch 2-1-80     4/21/94
;;; Fix breaking in find-subsumers&subsumees

(defun compute-msg (self &key dont-copy-concept)
  ;; Compute the "most-specific-generalization" of "self", i.e., return
  ;;    a list of the most-specific among all concepts which subsume "self";
  ;; Return a second value -- a flag indicating t iff "self" would merge
  ;;    if classified;
  ;; Condition "self"; pre-classify "self"; find subsumers of "self";
  ;; CAUTION: We assume that all depend-ons of "self" have been classified;
  (when (classified-p self)
    (return-from compute-msg (values (list self) t)))
  (let ((copyOfSelf (if dont-copy-concept
			self
			(generate-copy-of-tbox-components self))))
    (let ((status (condition-one-concept copyOfSelf)))
      (cond
       ((eq status :already-classified)
	(integrity-check (member :discarded-by-merge (system-attributes copyOfSelf)))
	(return-from compute-msg
	  (values (list (follow-merge-concept-pointers copyOfSelf)) t)))
       ((classified-p copyOfSelf)       ; RMM 4/20/94
        (return-from compute-msg
	  (values (list copyOfSelf) t)))))
    (pre-classify-concept copyOfSelf)
    (set-up-classification-flags copyOfSelf nil)
    (multiple-value-prog1
      (classify-below copyOfSelf (copy-list (super-concepts copyOfSelf))
		      (compute-starting-points copyOfSelf) :compute-msg-only-p t)
      (unless dont-copy-concept
	(reclaim-classifiable-object copyOfSelf))) ))

(defun find-subsumers&subsumees (expression &optional context)
  ;; Return three values
  ;;   (1) a list of concepts that subsume "expression";
  ;;   (2) a list of concepts subsumed by "expression";
  ;;   (3) a concept equivalent to "expression", or nil if none exists;
  (let* ((testConcept
	  (define-concept
            :is expression :system-characteristics '(:temporary)
            :classify-immediately 'no))
	 (unclassifiedDependOn
	  (loop for dep in (depend-ons testConcept)
                when (not (classified-p dep))
	        return dep))
	 currentContext equivalentConcept)
    (when unclassifiedDependOn
      (warn "The expression ~S refers to the unclassified concept ~S"
	    expression unclassifiedDependOn)
      (return-from find-subsumers&subsumees (values nil nil nil)))
    (when (and context
	       (neq context *context*))
      (setq currentContext *context*)
      (setq *context* context))
    (multiple-value-bind (msg mergeP)
	                 (compute-msg testConcept :dont-copy-concept t)
      (cond
       (mergeP
        (setq equivalentConcept (car msg))
        (multiple-value-prog1
          (values
           (find-named-superconcepts-of-supers
            (super-concepts equivalentConcept))
           (find-named-subconcepts-of-subs
            (sub-concepts equivalentConcept))
           equivalentConcept)
          (delete-concept testConcept)
          (when currentContext
            (setq *context* currentContext))))
       (t
        ;; temporarily link "testConcept" to its super concepts
        (loop for super in msg
	      do (addf (sub-concepts super) testConcept))
        (setf (super-concepts testConcept) msg)
        (multiple-value-prog1
          (values
           (find-named-superconcepts-of-supers msg)
           (find-named-subconcepts-of-subs
            (find-subsumees testConcept))
           nil)
          (loop for super in msg
		do (delf (sub-concepts super) testConcept))
          (loop for dep in (depend-ons testConcept)
		do (delf (dependents dep) testConcept :test #'eq))
          ;; borrowed from "delete-concept":
          (delf *top-level-unclassified-concepts* testConcept :test #'eq) 
          (delf *list-of-uninterned-concepts* testConcept :test #'eq)
          (when currentContext
            (setq *context* currentContext)))))) ))

;;; Patch 2-1-81    4/22/94  (Earth Day)
;;; Patched patch 31 to fix conflict bombs.  Patch is above.

;;; Patch 2-1-82    4/22/94
;;; Harlequin Lispworks requires the new, MOP compliant version of add-unary-method
;;; Needs to be in source file.

;;; Patch 2-1-83    4/25/94
;;; Move this into patch file from sources:

(defun act-on-modified-types ()
  ;; For each instance on the modified-type queue:
  ;;   (1) retract indices on concepts exiting the type, while asserting
  ;;       indices on concepts entering the type;
  ;;   (2) transfer features stored on "default-if-added-bombs" and
  ;;       "default-if-removed-bombs" in the modification summary onto the slots
  ;;       "if-added-bombs" and "if-removed-bombs";
  ;; BUG???: INSTANCES WITH TYPE THING AND NOTHING ELSE DON'T GET PLACED
  ;;    ONTO THIS QUEUE;
  (let (oldType newType)
    ;; first we copy instances whose types have changed onto "typeChangeQueue",
    ;;    and unpost each instance (this allows instances to migrate back on
    ;;    to the assertion and retraction queues while productions are firing);
    ;; entries on the execution queue are CONSes whose CAR is the instance and
    ;;    whose CDR is a CONS containing the old and new type values;
    (loop for instance in (aref *match-queues* $ACT-ON-Q$)
	  do 
	  (let ((modificationSummary (modification-summary instance))
		(previousInstance (previous-instance instance)))
	    (when (and modificationSummary
                       (eql (queue-level modificationSummary) $ACT-ON-Q$)) ;RMM
	      (emit-classify-string  "*" :emit-match-stars)
	      (setq oldType (original-type modificationSummary))
	      (when (or (null previousInstance)
			(not (eql (time-point previousInstance) *agent-time*)))
		;; insure that "oldType" is recorded in a history instance:
		(create-before-recognition-history-instance instance))
	      (setq newType (db-type instance))
	      (integrity-check (neq oldType newType)) 
	      ;; modify indices, and place on execution queue:
	      (modify-class-indices instance oldType newType)
	      (when (display-match-changes-p instance)
		(display-classifier-match-changes instance oldType newType))
	      (post-modified-rete-instance instance)))
	  (unpost-instance instance))
    (setf (aref *match-queues* $ACT-ON-Q$) nil) ))

;;; Patch 2-1-84    4/26/94
;;; Fix bug in default filler inheritance on CLOS instances.

(defun compute-class-slots (concept)
  ;;  Return a set of relations that correspond to locally defined roles for
  ;;     the concept "concept";
  ;; Rules 1,2,4 above define the semantics of this computation;
  (let ((localRelations (compute-locally-inferrable-slot-relations concept))
        (aboveRelations
         (loop for super in (clos-shadowed-super-concepts concept)
               append (compute-locally-inferrable-slot-relations super)))
        (belowRelations nil)
        (alreadyVisitedSubs nil))
    (labels ((visit-subconcepts (sub)
               (when (or (shadowed-by-clos-class-p sub)
                         (member sub alreadyVisitedSubs))
                 (return-from visit-subconcepts nil))
               (when (user-defined-p sub)
                 (loop for r in (compute-locally-inferrable-slot-relations sub)
                       unless (or (member r localRelations)
                                  (member r aboveRelations))
                       do (pushnew r belowRelations)))
               (push sub alreadyVisitedSubs)
               (loop for subOfSub in (sub-concepts sub)
                     do (visit-subconcepts subOfSub)))
	     (dont-use-relation-p (relation)		; Disqualifiers TAR 2/8/93
		  ;; Reasons not to use this particular slot:
		 (or (read-only-p relation)
		     (temporal-p relation))))
      (when (virtual-p concept)         ; apply Rule 0:
        (return-from compute-class-slots nil))
      ;; first compute local and inherited relations, and apply Rule 1:
      (setq localRelations 
            (loop for r in localRelations
                  when (or (not (member r aboveRelations))
                           (loop for ftr in (default-features concept) ;RMM 4/26/94
                                 thereis (eq (relation ftr) r)))
                  collect r))
      ;; next compute descendant relations that are not also inherited and
      ;;    meet Rule 4:
      (loop for sub in (sub-concepts concept) do (visit-subconcepts sub))
      ;; apply the other part of Rule 1:
      (setq localRelations
            (remove-if #'dont-use-relation-p
                       (append belowRelations localRelations)))
      localRelations )))

;;; Patch 2-1-85    5/3/94
;;; Fix recovery from guesses about super relation generators in predicates


(defmethod detach-classify-links ((self BINARY-RELATION))
  ;; Unclassify references at the other end of inverse links,
  ;;    and then remove inverse, transitive-closure,
  ;;    and null-feature links;
  ;; Note: Infinite recursion is avoided because "self"
  ;;    has already been marked unclassified; 
  (loop for dep in (list-of (inverse self))
       do 
       (when (classified-p dep)
	 (initiate-revise-subgraph dep)
         (unseal-predicate-symbol dep)          ;  TAR 4/28/94
         ))
  (remove-relation-links self) )

(defun clear-loom-predicate-property-list (symbol &key leave-fbound-p)
  ;; Eliminate properties on the property list for "symbol" entered
  ;;    by LOOM;
  (unless leave-fbound-p
    (when (fboundp symbol)
      (fmakunbound symbol)))
  (when (symbol-plist symbol)
    (remprop symbol :loom-source-function)
    (remprop symbol :loom-source-tuples-function)    ; DGB 2/23/94
    (remprop symbol :loom-source-predicate)
    (remprop symbol :loom-compiled-tuples-function)  ; DGB 2/23/94 
    (remprop symbol :loom-compiled-predicate)
    (remprop symbol :loom-no-duplicates-compiled-function)) )   ;  TAR 4/28/94

(defmethod show-predicate (relationOrName)
  ;; Print out useful information thats hard to find to help debug "relation"; 
  (let* ((relation (or (get-sealed-relation relationOrName)
                       (get-sealed-concept relationOrName)))                  
	 (symbol (and relation (predicate-symbol relation))))
    (when symbol
      (loop for function-type in '(:loom-source-function 
                                   :loom-source-tuples-function
                                   :loom-source-predicate)
            do (format t "~2&~S =~%" function-type)
               (pprint (get symbol function-type))) )))

(defun unseal-predicate-symbol (relation)
  ;; Called by "destroy-concept" and "clear-one-context";
  ;; Remove LOOM properties from "relation"'s predicate symbol;
  ;; CAUTION: Not called by "uncomplete-sublattice" because we currently do
  ;;    an imperfect job of detecting which instances should be rematched;
  (unless (or (eql relation *binary-tuple*)           ; exclude "Binary-tuple"
              (eql relation (get-relation 'n-ary-tuple :no-error-p t)))  ; and "N-ARY-TUPLE"
    (clear-loom-predicate-property-list (predicate-symbol relation))) )

(defun unbind-predicate-symbol (self)
  ;; Delink pointer from "self" to its predicate symbol, and pointer from that
  ;;    symbol to "self"
  ;; We check to make sure it is bound, just in case of an interrupt or crash
  ;;    in the middle of doing this the first time;
  ;; We do this carefully in case the predicate symbol attached to "self"
  ;     has already been rebound to another concept;
  (let ((symbol (predicate-symbol self)))
    (when (and (boundp symbol) (eq (symbol-value symbol) self))
      (makunbound symbol))
    (clear-loom-predicate-property-list symbol)         ;  TAR 4/28/94
    (setf (predicate-symbol self) nil) ))

(eval-when (load eval compile)
(defun dont-call-function (&rest args)
  (declare (ignore args))
  (print "Don't call me"))

(defparameter *dont-call-function* (symbol-function 'dont-call-function)
  "Holds a dummy function to make recursive generator compilation happy")
)


;;;; From Query

;; This function is inlined!!
(eval-when (load eval compile)
(defun compiled-generator-p (relation)
  ;; Return t if a compiled procedure exists for generating tuples
  ;;    or instances in "relation";
  ;; Note: Typically, concepts and n-ary relations generate their tuples
  ;;    by calling an interpreter, whereas most binary relations access
  ;;    compiled procedures;
  (and (fboundp (predicate-symbol relation))
       (neq (symbol-function (predicate-symbol relation))
	    *dont-call-function*)) )
)

;;; Seal.lisp

(defun reoptimize-invalid-query-code (undecidedRoleTable)
  ;; Situation: "undecidedRoleTable" pairs relations that were not sealed
  ;;    before being referenced with referencing relations or features that assumed
  ;;    the referenced relation was capable of generating role fillers;
  ;; Reoptimize any query code that made an invalid assumption;
  (let ((newlyUndecidedRoleTable nil)
	reoptimizedObjects )
    (labels ((reseal-relation (relation)
	       (let ((wasGeneratorRoleP (compiled-generator-p relation)))
		 (seal-predicate-symbol relation)
		 (push relation reoptimizedObjects)
		 (when (and wasGeneratorRoleP
			    (not (compiled-generator-p relation))
			    (assoc relation undecidedRoleTable))
		   (push (cons relation
			       (cdr (assoc relation undecidedRoleTable)))
			 newlyUndecidedRoleTable))))
	     (reseal-computed-feature (feature)
	       (setf (source-predicate feature) nil) ; signal recompilation
	       (seal-computed-feature feature))
	     (help-reoptimize-invalid-relations ()
               (loop for (key . codeObjects) in undecidedRoleTable
                     when (not (compiled-generator-p key))
                     do (loop for codeBearingObject in codeObjects
                              unless (member codeBearingObject reoptimizedObjects)
                              do (etypecase codeBearingObject
                                   (TBOX-RELATION
                                    (reseal-relation codeBearingObject))
                                   (COMPUTED-FEATURE 
                                    (reseal-computed-feature codeBearingObject)))))))
      (loop
	(setq reoptimizedObjects nil)
	(help-reoptimize-invalid-relations)
	(when (null newlyUndecidedRoleTable)
	  (return nil))				; exit loop
	(setq undecidedRoleTable newlyUndecidedRoleTable 
              newlyUndecidedRoleTable nil)) )))

;;; Users of compile-generator-p

;;; Query.lisp

;; Form-n-ary-test patched below (p107)

(defun form-compile-time-apply-function
       (relationForm argumentForms relation removeDuplicatesP dontListifyP)
  ;; Helping function for "form-n-ary-generator";
  (let* ((predicateSymbol (predicate-symbol relation))
         (temporaryVariable (gensym "TEMP"))
         (shortCircuitGenerator
          (and predicateSymbol
               (get predicateSymbol :loom-source-function)
               (symbolp (get predicateSymbol :loom-source-function))
               (get predicateSymbol :loom-source-function)))
         generatorForm)
    (flet ((form-apply-function ()
	     (setq generatorForm
                   (if removeDuplicatesP
                     `(funcall (get ',predicateSymbol
                                    :loom-no-duplicates-compiled-function)
                               ,@argumentForms)
                     `(,(or shortCircuitGenerator 
                            predicateSymbol)
                       ,@argumentForms)))
	     (if (and (relation-is-single-valued-p relation)
		      (not dontListifyP))
               `(let ((,temporaryVariable ,generatorForm))      ; TAR 8/18/93
                  (when ,temporaryVariable        ; Make list only if non-nil
                     (list ,temporaryVariable)))
               generatorForm))
           (form-project-from-tuples ()
             (cond
              ((compiled-generator-p relation)
               (let ((form
                      `(,(or shortCircuitGenerator 
                             predicateSymbol)
                        ,@argumentForms)))
              ;; TO DO: INSURE THAT SINGLE-VALUED N-ARY RELATION RETURNS AN ATOM:
                 (if (and (relation-is-single-valued-p relation)
                          (not dontListifyP))
                   `(let ((,temporaryVariable ,form))      ; TAR 8/18/93
                      (when ,temporaryVariable        ; Make list only if non-nil
                          (list ,temporaryVariable)))
                   form)))
              ((single-valued-p relation)
               `(last (find-matching-tuple ,relationForm (list ,@argumentForms))))
              (t
               `(project-range-of-n-ary-relation ,relationForm (list ,@argumentForms))))))
      
      ;; generate code for compile-time evaluation of relation:
      (if (primitive-n-ary-relation-p relation)
        (form-project-from-tuples)
        (wrap-with-run-time-open-role-throw
         (form-apply-function)
         relation (first argumentForms))) )))

(defun run-time-apply-function (relation arguments
			                 &key dont-listify-atomic-result-p
				         remove-duplicates-p)
  ;; Referenced by "form-n-ary-generator";
  ;; Apply the function for "relation" to "arguments";
  ;; Designed to evaluate everything at run-time;
  (let ((symbol (predicate-symbol relation)))
    (cond
     ((primitive-n-ary-relation-p relation)
      ;; scan for tuples in "relation" that match "key", and return
      ;;    a list of the last place values;
      (cond
       ((compiled-generator-p relation)
        (list-of (apply symbol arguments)))
       ((single-valued-p relation)
        (last (find-matching-tuple relation arguments)))
       (t
        (project-range-of-n-ary-relation relation arguments))))
     ((not (compiled-generator-p relation))
      (warn-of-missing-access-function relation))
     (remove-duplicates-p
      (if (get symbol :loom-no-duplicates-compiled-function)
        (list-of 
         (wrap-with-conditional-recursion
          (apply (get symbol :loom-no-duplicates-compiled-function)
                 arguments)))
        (remove-duplicates
         (list-of 
          (wrap-with-conditional-recursion
           (apply symbol arguments))))))
     (t
      (if dont-listify-atomic-result-p
        (wrap-with-conditional-recursion
         (apply symbol arguments))
        (list-of
         (wrap-with-conditional-recursion
          (apply symbol arguments)))))) ))

(defun run-time-call-role (relation argument removeDuplicatesP)
  ;; Streamlined version of "run-time-apply-function" that applies a role
  ;;    relation to its argument;
  ;; Designed to evaluate everything at run-time;
  ;; CAUTION: Assumes that "execute-query" or its equivalent is wrapped
  ;;    around this call, to insure that query environment variables get bound;
  (let ((symbol (predicate-symbol relation)))
    (if (compiled-generator-p relation)
      (if removeDuplicatesP
        (if (get symbol :loom-no-duplicates-compiled-function)
	  (slot-value-to-values
           (wrap-with-conditional-recursion
            (funcall (get symbol :loom-no-duplicates-compiled-function)
                     argument))
           relation)
	  (remove-duplicates
           (slot-value-to-values 
	    (wrap-with-conditional-recursion
             (funcall symbol argument))
            relation)))
        (slot-value-to-values
         (wrap-with-conditional-recursion
          (funcall symbol argument))
         relation))
      (warn-of-missing-access-function relation)) ))


;; Backchain.lisp

(defun generate-instances-in-query
       (concept &key asserted-p dont-remove-duplicates-p)
  ;; Return a list containing all instances that match "concept";
  ;; Note: The keyword :asserted-p is set by rete routines and unsealing
  ;;    routines that scan for asserted instances and want to see derived
  ;;    instances;
  (cond
   ((and (compiled-generator-p concept)
         (not asserted-p))
    (funcall (predicate-symbol concept)))
   ((eq (defined-as concept) :set)
    (if (primitive-p concept)
      (list-local-instances concept)
      (let ((setFtr (defined-set-feature concept)))
        (and setFtr
             (compute-set-cardinality setFtr)
             (generate-decoded-set-members setFtr)))))
   (t
    (let ((instances
           (help-generate-instances-in-query concept :asserted-p asserted-p)))
      (unless dont-remove-duplicates-p
        (setq instances (fast-remove-duplicates instances)))
      instances))) )


;; help-generate-instances-in-query patched below #213


;; Optimize.lisp

;; compute-binary-relation-generator patched below (#137)

(defun compute-n-ary-relation-generator (generatorEntry)
  ;; Called by "help-collect-generators-for-variable";
  ;; Situation: The generator is an n-ary relation;
  ;; Computed values for the slots "(generator-type generatorEntry)" and
  ;;    "(generator-cardinality generatorEntry)";
  (declare (special *variable* *undecidedRolePTable* *codeObjectBeingSealed*))
  (let* ((generatorTerm (generator-term generatorEntry))
	 (relation (first generatorTerm))
	 (generatesLastArgumentP (eq (car (last generatorTerm)) *variable*)))
    (flet ((generates-single-value-p ()
	     (and generatesLastArgumentP
		  (relation-is-single-valued-p relation)
		  (loop for arg in (butlast (cdr generatorTerm))
		       always (functional-role-chain-p arg)))))
      (cond
	((and (fboundp (predicate-symbol relation)) ; was (compiled-generator-p relation)
	      generatesLastArgumentP)
	    ;; Need to split the code in "compiled-generator-p" into two parts;
	 (setf (generator-type generatorEntry) :computed-relation)
	 (when (eq (symbol-function (predicate-symbol relation))
		   *dont-call-function*)
	    (integrity-check (and (boundp '*undecidedRolePTable*)
				  (boundp '*codeObjectBeingSealed*)))
            (let ((oldCons (assoc relation *undecidedRolePTable*)))
              (if oldCons
                (pushnew *codeObjectBeingSealed* (cdr oldCons))
                (push (list relation *codeObjectBeingSealed*)
                      *undecidedRolePTable*)) ))
	 (setf (generator-cardinality generatorEntry)
	       (if (generates-single-value-p)
		   $CARDINALITY-ONE$
		   $CARDINALITY-SMALL$)))
        ;; REPLACE (null (tuple-index relation)) BY CHECK FOR :hashed ATTRIBUTE:
	((and (null (tuple-index relation))    ; not a :hashed-tuple-relation
              (read-only-p relation))
	 (setf (generator-type generatorEntry) :non-existent)
	 (return-from compute-n-ary-relation-generator nil)   ; TAR 5/9/96
	 )
	(t
	 (setf (generator-type generatorEntry)
	       (if (and generatesLastArgumentP
			(hashed-relation-p relation))
		   :hashed-tuple-relation
		   :scanned-tuple-relation))
	 (setf (generator-cardinality generatorEntry)
	       (if (generates-single-value-p)
		   $CARDINALITY-ONE$
		   $CARDINALITY-MEDIUM$)))) )))

;;; Patch 2-1-86    5/11/94
;;; Add :asserted-p option to "get-value";

(defun get-value (instanceOrId roleOrName &key context kb asserted-p direct-p no-error-p)
  "Return a filler for the single-valued role `roleOrName' on the instance
`instanceOrId'.  Signal an error if the role has multiple values, unless
`no-error-p' is set, in which case return a randomly-chosen value.  If either
the instance or role references are symbols, look for the corresponding objects
in the knowledge base `context', or in the current knowledge base."
  ;; TO DO: FIGURE OUT WHERE/HOW DUPLICATES GET REMOVED;
  (obsolete-argument get-value kb context #'get-context-from-kb)
  (obsolete-argument get-values direct-p asserted-p)
  (let (instance role fillers)
    (evaluate-tweak-value-inputs get-value)
    (ensure-visibility-of-updates)
    (setq fillers (if asserted-p
		      (get-asserted-role-fillers instance role)
		      (help-get-value instance role)))
    (cond
     ((or (null (rest fillers))
          no-error-p)
      (first fillers))
     ((role-is-single-valued-p role)
      (cerror "Return the first value."
              "The single-valued role ~S on instance ~S has multiple values."
              (generate-external-reference role)
              (or (identifier instance) instance))
      (first fillers))
     (t
      (cerror "Return the first value."
              "Illegal application of `get-value' to the multiple-valued
role ~S on instance ~S."
              (generate-external-reference role)
              (or (identifier instance) instance))
      (first fillers))) ))

(defun get-values (instanceOrId roleOrName &key context kb asserted-p direct-p no-error-p)
  "Return list of fillers for the role `roleOrName' on the instance
`instanceOrId'.  If either the instance or role references are symbols,
look for the corresponding objects in the knowledge base `context', or in the
current knowledge base."
  ;; TO DO: FIGURE OUT WHERE/HOW DUPLICATES GET REMOVED;
  (obsolete-argument get-values kb context #'get-context-from-kb)
  (obsolete-argument get-values direct-p asserted-p)
  (let (instance role)
    (evaluate-tweak-value-inputs get-values)
    (ensure-visibility-of-updates)
    (if asserted-p
	(get-asserted-role-fillers instance role)
	(help-get-value instance role)) ))

(defmethod get-asserted-role-fillers ((self DB-INSTANCE) role)
  ;; Return the directly-asserted fillers of role "role" on instance "self";
  (let ((roleFillersRecord
	 (cdr (assq role (role-fillers-table self)))))
    (if roleFillersRecord
	(asserted-fillers roleFillersRecord)
	(get-slot-values self role)) ))

(defmethod get-asserted-role-fillers ((self CLOS-INSTANCE) role)
  ;; Return the directly-asserted fillers of role "role" on instance "self";
  (get-slot-values self role) )


;;; Patch 2-1-87    6/1/94
;;; Allow assertion of (:the R C) forms in :about clauses;

(defun validate&expand-about-clause (clause)
  ;; Called by "validate-query";
  ;; "clause" is an expression beginning with the keyword :about;
  ;; Return a list of predicates representing the expansion of all the 
  ;;    :about clauses in "clause";
  ;; Expansion of an :about clause entails removal of the :about keyword
  ;;    and insertion of the subject into each predicate in the clause;
  ;; Non-lists (representing unary predicates) are converted into 
  ;;    singleton lists;
  ;; TO DO: UPGRADE TO PERMIT ARBITRARY CONCEPT EXPRESSIONS INSIDE OF
  ;;    :about INSTEAD OF JUST PREDICATE NAMES;
  (declare (special *validatingAssertionP*))
  (let ((subject (second clause))
	(subClauses (cddr clause)))
    (labels
      ((expand-about-description (description)
	 (let ((operator (validate-keyword (first description) :query-p t :no-error-p t)))
	   (if (keywordp operator)
	       (case operator
		 (:filled-by
		  (expand-filled-by-clause description))
		 (:not-filled-by
		  ;; TO DO: WE DON'T VALIDATE NON-FILLERS YET:
		  `(:not-filled-by
		     ,(second description)
		     ,@(cddr description)))
		 ((:at-least :at-most :exactly)
		  `(,operator ,subject
		    ,(second description)
		    ,(validate-predicate (third description) :relation)
		    ,@(when (fourth description)
			`(,(validate-predicate (fourth description) :concept)))))
		 ((:all :some)
		  `(,operator ,subject
		    ,(validate-predicate (second description) :relation)
		    ,(validate-predicate (third description) :concept)))
		 ((:same-as :not-same-as)
		  (if (boundp '*validatingAssertionP*)
		      `(:equivalent-roles
			,subject
			,(validate-predicate (second description) :relation)
			,(validate-predicate (third description) :relation))
		      `(,operator
			(,(validate-predicate (second description) :relation) ,subject)
			(,(validate-predicate (third description) :relation) ,subject))))
		 ((:and :or)
		  (form-query-error
		    "Use of ~S inside :bout clause is not supported"
		    operator))
		 (:filled-by-list
		  (validate-filled-by-list description subject))
		 (:create
		  `(,operator ,subject
                              ,(validate-predicate (second description) :concept)
                              ,@(cddr description)))
		 ((:at-world-time :at-world-time+ :at-world-time- :at-agent-time)
		  ;; TO DO: WE DON'T VALIDATE (OR SUBSTITUTE) FOR TEMPORAL ARGUMENT YET:
		  `(,operator ,(second description)
		    ,@(loop for desc in (cddr description)
			    when (world-time-transition-p (car desc))
			      collect `(,(car desc)
					,(expand-about-description (list-of (cadr desc))))
			    else 
			      collect (expand-about-description (list-of desc)))))
		 (otherwise
		  (form-query-error
		    "Illegal description inside of :about clause: ~S"
		    description)))
               ;; not a keyword, so it must be a predicate:
	       (validate-formula
                `(,operator ,subject ,@(rest description)) :predicate))))
       (expand-filled-by-clause
	 (clause)
	 ;; Return a list of predicates representing the expansion of "clause";
	 ;; Expansion entails removal of the :filled-by keyword and creation of a new
	 ;;    predicate for each role appearing in "clause";
	 (let ((role (second clause)))
	   `(:and ,@(loop for value in (cddr clause)
			 collect 
			 (validate-formula 
			   `(,role ,subject ,value) :predicate))))))
      (when (and (not (atom subject))
		 (cdr subClauses))
	;; warn if code replicates compound subject:
	(warn "Generating non-optimal code for :about clause because
                        query optimizer is not yet completed"))
      (when subClauses				; DGB 3/6/92
	`(:and ,@(loop for desc = (list-of (pop subClauses))
                       while desc
                       when (eql (car desc) :the)
                         do (push `(:some ,@(cdr desc)) subClauses)
                            (push `(:all ,@(cdr desc)) subClauses)
                            (push `(:at-most 1 ,(second desc)) subClauses)
                       else collect (expand-about-description desc)))) )))


;;; Patch 2-1-88    6/10/94
;;; Don't redefine concepts having the :only-if-no-preexisting-definition-p option;

(defun redefine-concept (newDefinition conceptOrRelation &key restoring-previous-defn)
  ;; Create a new concept, or redefine an old one;
  ;; If the classifier is enabled, classify it as well.
  ;; If the parse was bad and an old definition of the concept
  ;;    exists, restore that definition.
  ;; Note: We push the symbol "CHOKE-ON-THIS" onto the list of unclassified
  ;;    concepts to disable completion;
  (setq newDefinition
	(extract-documentation-string newDefinition conceptOrRelation))
  (let (oldConcept)
    (when (and (get&remf (rest newDefinition) :only-if-no-preexisting-definition-p)
	       (setq oldConcept
		     (case conceptOrRelation
		       (:concept
			(find-concept (first newDefinition) :no-warning-p t
				      :context (getf (rest newDefinition) :context)))
		       (:relation
			(find-relation (first newDefinition) :no-warning-p t
				       :context (getf (rest newDefinition) :context))))))
      (return-from redefine-concept oldConcept)))
  (unless (validate-options-list-p (rest newDefinition))
    (complain "~&Skipping definition of the ~A ~S."
             (case conceptOrRelation
               (:concept "concept") (:relation "relation"))
             (first newDefinition))
    (return-from redefine-concept nil))
  (let* ((context
	   (compute-context-from-source-options (rest newDefinition)))
	 (concept (find-concept-or-relation-in-context-sublattice
		    (validate-concept-name (car newDefinition))
		    conceptOrRelation
		    context)))
    (push 'CHOKE-ON-THIS *top-level-unclassified-concepts*)
    (cond
      ((null concept)				; new concept 
       (setq concept
	     (create&parse-concept newDefinition conceptOrRelation context))
       (when (member :bad-concept-definition (system-attributes concept))
	 (return-from redefine-concept nil)))
      ((cdr (source-definitions concept))	; concept with multiple definitions
       (let* ((wasClassified (classified-p concept))
	      (unmergedConcepts (unmerge-concepts concept)))
	 (when (null unmergedConcepts)
	   (return-from redefine-concept nil))
	 ;; recursively apply "redefine-concept" to unmerged version of concept
	 (setq concept (redefine-concept newDefinition conceptOrRelation))
	 (when wasClassified
	   ;; reclassify other unmerged concepts AFTER
	   ;;    concept has been redefined 
	   (loop for c in unmergedConcepts
		unless (or (eq (name c) (car newDefinition))
			   (member :discarded-by-merge (system-attributes c))
			   (member :garbage-concept (system-attributes c)))
		do 
		(condition&classify-subgraph c)
		(complete-all-concepts)))
	 (return-from redefine-concept concept)))
      (t					; old definition already exists 
       (setq context
	     (or context *context*))
       (when (neq (context concept) context)
	 (redefining-in-different-context-error
	   concept (context concept) context newDefinition)
         (delf *top-level-unclassified-concepts* 'CHOKE-ON-THIS)
	 (return-from redefine-concept nil))
       (if (and (undefined-p concept)
		(not (classified-p concept)))
	   (progn
	     (setf (source-definitions concept) (list newDefinition))
	     (empty-concept concept :conjuncts :primitive :characteristics :system-characteristics)
	     (setf (parsed-expressions concept) nil)
	     (parse-source-definitions concept)) 
	   (setq concept
		 (redefine-concept-with-old-definition
		   concept newDefinition conceptOrRelation restoring-previous-defn)))))
       ;; record source file:                   ; moved from above DGB 11/9/92
       (let ((name (name concept)))
	 (when name
	   #+:TI 
	   (SI:record-source-file-name name 'concept t)
	   #+:Lucid 
	   (when LCL:*record-source-files*		; tar 7/29/92
	     (LCL:record-source-file name (if (eq conceptOrRelation :concept)
					      'concept 'relation)))
           #+:MCL
           (when CCL:*record-source-file*      ; tar 9/28/93
             (CCL:record-source-file name (if (eq conceptOrRelation :concept)
                                            'concept 'relation)))
	   #+:EXCL
	   (when EXCL:*record-source-file-info*
	     (EXCL::record-source-file 
	       name :type (if (eq conceptOrRelation :concept)
			      :concept :relation)))))
    (delf *top-level-unclassified-concepts* 'CHOKE-ON-THIS)
    (when concept
      (post-unclassified-concept concept)
      (when (and (not (undefined-p concept))
                 (not (member :disable-classifier *loom-features*)))
        (let ((*conceptBeingDefined* concept))
          ;; prevent "discard-instance" from wiping out merge-into-concept
          ;;    pointer:
          (declare (special *conceptBeingDefined*))
	  (classify&complete-all-concepts))))
    ;; cause "new-time-stamp" to call "seal-network" when its called:
    (setq *match-is-pending-p* t)
    (if (and concept
	     (member :discarded-by-merge (system-attributes concept)))
	(prog1 
	  (follow-merge-concept-pointers concept)
	  (discard-instance concept))	; RMM 3/1/91
	concept)) )


;;; Patch 2-1-89    6/13/94
;;; Fix stuff for Ontolingua discovered bugs;

(defun merge-concepts (mergingConcept intoConcept)
  ;; Merge "mergingConcept" into (the already-classified) concept
  ;;    "intoConcept";
  ;; This is accomplished by a laborious merging of all of the
  ;;    non-TBox knowledge into "intoConcept";
  ;; If "mergingConcept" has no name, but has constraint data:
  ;;    If "intoConcept" has only one definition, then fuse
  ;;    the definitions;  Otherwise, signal an error;
  ;; If "intoConcept" has no name, then fuse the definitions;
  ;; Garbage-collect "mergingConcept";
  ;; Note: merging is very fast if "mergingConcept" is marked :definition-only;
;;; RMM 2/11/94
;  (when (and (null (name mergingConcept)) 
;            (cdr (source-definitions intoConcept))
;            (non-tbox-depend-ons mergingConcept))
;    (complain "Warning:  Can't merge the following concept with concept ~S~%~
;             because concept ~S has multiple definitions, while the merging~%~
;             concept has no name:~%   ~S~%"
;          intoConcept intoConcept (generate-source-definition mergingConcept))
;    (throw 'classify-concept-catcher nil))
  (cond
    ((and (member :definition-only (system-attributes mergingConcept))
          (null (dependents mergingConcept))
          (null (non-tbox-dependents mergingConcept)))          ;  TAR 6/10/94
     ;; note :definition-only concepts with (system-defined) names CAN
     ;;    have dependents (and hence can't use this shortcut);
     ;; take care of uninternment that would otherwise happen inside of
     ;;    "merge-merging-components-into-into-concept":
     (unintern-concept mergingConcept :being-discarded-p t))
    (t
     (when (and (or (eq intoConcept (loom-constant THING))
                    (eq intoConcept (loom-constant BINARY-TUPLE)))
                (name mergingConcept))
       (unless (yes-or-no-p "Concept ~S is about to merge with the concept ~
                             ~S.~%     This operation is NOT undoable.  ~
                             Do you wish to proceed?  (Yes/No) "
                             mergingConcept intoConcept)
         (throw 'classify-concept-catcher nil)))
     (emit-classify-string "M") 
     (incf *number-of-merges*)
     (merge-merging-components-into-into-concept mergingConcept intoConcept)))
  ;; some system-defined attributes/slots should be propagated to "intoConcept"
  ;;    in all cases:
  (merge-system-defined-components mergingConcept intoConcept)
  (eliminate-merging-concept mergingConcept intoConcept)
  intoConcept )

(defun justify-predicate-test-p (relation)
  ;; Return t if it makes sense to generate test code for the predicate "relation";
  ;; This is true if
  ;;    (1) no generator code exists, or
  ;;    (2) the predicate test code is more efficient than just generating all
  ;;        fillers and doing a membership test;
  (or (not (generator-predicate-p relation))
      (auxiliary-lambda-predicate  relation)
      ;; test for existence of :satisfies feature:
      (and (not (primitive-p relation))
           (computed-features relation))) )

; define-context patched below (#96)

;;; Patch 2-1-90    6/14/94
;;; Fix warning message formatting.

(defun warn-of-missing-access-function (relation)
  ;; Warn of run-time call to a relation that hasn't been sealed;
  (grumble "Loom attempted to use the relation ~A as a generator of variable~%~
            bindings, but there is no generator code for this relation.~%~
           ~:[This is because it has been defined as a predicate that can be~%~
              applied only when all of its arguments are bound.~
             ~;Possibly the relation not been sealed.~]~%"
           (generate-external-reference relation)
           (generator-predicate-p relation)) )


;;; Patch 2-1-91    6/14/94
;;; Fix problem with restrictions containing real numbers;

(defmethod compute-set-cardinality ((self INTERVAL-FEATURE))
  ;; Return the number of members of the set "self";
  ;; If infinite, return nil;
  ;; Comment: The code below assumes that segments of type integer
  ;;    are necessarily either integers or conses;
  ;; Note: For sets of type NUMBER we return NIL;
  (let ((sum 0))
    (cond
     ((eq (defining-concept (base-set self)) (loom-constant INTEGER))
      (loop for segment in (members self)
	    do
	    (if (consp segment)
              (progn
                (unless (and (numberp (car segment))
                             (numberp (cdr segment)))
                  ;; found +/- INFINITY:
                  (return-from compute-set-cardinality nil))
                (incf sum (1+ (- (upper-bnd segment)
                                 (lower-bnd segment)))))
              (incf sum)))
      sum)
     ((eq (defining-concept (base-set self)) (loom-constant NUMBER))
      ;; return cardinality only if all segments are numbers (not ranges):
      (loop for segment in (members self)
	    do
	    (if (consp segment)
              (return-from compute-set-cardinality nil)
              (incf sum)))
      sum)) ))

;;; Patch 2-1-92    6/14/94
;;; Makes "clear-context" more robust.

(defun revise-subgraph (self &key dont-post-concept-p)
  ;; Called by "initiate-revise-subgraph" (and no one else);
  ;; Revise "self", and recursively revise dependents and sub-concepts;
  ;; Revision for concepts consists of uncompleting, unclassifying,
  ;;    reinitialization, and reparsing;
  ;; Note: If "self" contains multiple source definitions, we return
  ;;    a LIST of concepts;
 #L:trace-build (trace-values "revise-subgraph:" self)
  (when (member :garbage-concept (system-attributes self))        ; RMM 6/14/94
    (return-from revise-subgraph nil))
  (when (rest (source-definitions self))
      (let ((multipleConcepts (unmerge-concepts self)))
	(loop for concept in multipleConcepts
	     do
	     (revise-subgraph concept)
	     (unless dont-post-concept-p
	       (post-unclassified-concept concept)))
	(return-from revise-subgraph multipleConcepts)))
  ;; else, revise "self" and its dependents -- first eliminate
  ;;    possibility of looping by unclassifying right away:
  (when (classified-p self)
    (when (completed-p self)
      (uncomplete-one-concept self :about-to-unclassify-p t))
    (unclassify-one-concept self))
  (loop for dep in (dependents self)
       do (unclassify-feature dep))
  ;; note: all features have now been removed from "(dependents self)"
  (loop for dep in (dependents self)
       when (or (classified-p dep) 
		(member :being-classified (system-attributes dep)))
       do 
       (revise-subgraph dep)
       (when (not (member self (depend-ons dep)))
	 (post-unclassified-concept dep)))
  (loop for sub in (sub-concepts self)
       when (classified-p sub)
       do 
       (revise-subgraph sub)
       (post-unclassified-concept sub))
  (revise-one-concept self) 
  self )


;;; Patch 2-1-93    6/15/94
;;; Add code for open intervals;

(defparameter *approximate-open-intervals-p* nil)

;; convert-comparisons-to-restrictions patched below (#178)

(defun not-a-real-interval-p (baseInterval)
  ;; Helping function for "compute-xxx-in-interval";
  ;; Return t if "baseInterval" is either not below Number, or is
  ;;    below Integer;
  (let ((baseConcept (defining-concept baseInterval)))
    (or (subconcept-p baseConcept (loom-constant Integer))
        (not (subconcept-p baseConcept (loom-constant Number)))) ))


;;; Patch 2-1-94    6/20/94
;;; Fix existential and antecedent queries for single-valued & equivalence generators;

(defun form-layer-of-query (iterationVariable generatorCode singleValueGeneratorP
                            bodyCode queryType)
  ;; Forms a layer of query, adjusting for generator Type
  ;; Called by "form-existential-query" and "form-antecedent-query";
  (if singleValueGeneratorP
    `(let ((,iterationVariable ,generatorCode))
       ,bodyCode)
    `(loop for ,iterationVariable in ,generatorCode
           ,queryType ,bodyCode)) )

;; form-existential-query patched below (#137)


(defun form-antecedent-query (antecedent universalVariables)
  ;; Helping function for "form-universal-query";
  ;; Return three values:
  ;;    (1) Query code that evaluates that portion of "antecedent"
  ;;        based on closed or run-time closable predicates;
  ;;    (2) An indicator of whether or not a run-time closed role test
  ;;        is used within the antecedent code;
  ;;    (3) A list of non-closable terms that must be folded into
  ;;        the consequent of the universal query;
  (let ((inputVariables
	  (set-difference (collect-free-variables antecedent)
			  universalVariables))
	freeVariables generatorSequence runTimeClosedRoleTestP nonClosableResidue
	remainingGeneratorVars)
    (labels ((help-form-antecedent-query
	       (subQuery)
	       (let* ((iterationVariable (pop remainingGeneratorVars))
		      filterCode bodyCode)
                 (multiple-value-bind (generatorCode duplicateFreeP singleValueP)
                                      (form-generator-code
                                       iterationVariable 
                                       (cdr (pop generatorSequence))
                                       :closed-role-test-p t)
                   (declare (ignore duplicateFreeP))
		   (multiple-value-bind (filterQuery residueQuery)
		                        (extract-filter-query
                                         subQuery remainingGeneratorVars nil
                                         :closed-predicates-p t)
		     (setq filterCode (form-boolean-query filterQuery))
		     (setq bodyCode
			   (if remainingGeneratorVars
                             (help-form-antecedent-query residueQuery)
                             (progn
                               (setq nonClosableResidue residueQuery)
                               'DUMMY-CONSEQUENT-CODE)))
                     (form-layer-of-query iterationVariable
                                          generatorCode
                                          singleValueP
                                          (if filterCode      ; tar 9/22/92
                                            `(or (not ,filterCode)
                                                 ,bodyCode)
                                            bodyCode)
                                          'always) )))) )
      (setq antecedent
	    (eliminate-top-level-existentials antecedent))
      (setq freeVariables (set-difference (collect-free-variables antecedent)
					  inputVariables))
      (setq generatorSequence
	    (compute-optimal-generator-sequence 
	      antecedent freeVariables universalVariables
	      :closed-generators-p t))
      (when (null generatorSequence)
	(setq generatorSequence
	      (compute-optimal-generator-sequence 
		antecedent freeVariables universalVariables
		:closed-generators-p :permit-open-roles))
	(setq runTimeClosedRoleTestP t))
      (when (null generatorSequence)
	(form-query-error
	 "Can't find a generator for the universally quantified variable~P~{ ~A~^,~}."
	 (length universalVariables)  universalVariables))
      (setq remainingGeneratorVars
	    (loop for pair in generatorSequence collect (car pair)))
; NO ONE KNOWS WHY THIS IS HERE:
;      (setq remainingNonGenExistentials
;	    (set-difference freeVariables remainingGeneratorVars))
      (values
	(help-form-antecedent-query antecedent)
	runTimeClosedRoleTestP 
	nonClosableResidue) )))

;;; Patch 2-1-95    6/20/94
;;; Fix mysterious instance creation.

(defun evaluate-instance-references (instanceReferences)
  ;; Helping function for "evaluate-instance-references-in-set-expression";
  ;; Return a list for which symbolic references to instances have
  ;;    been replaced by instance objects;
  ;; If *domainOfInstances* specializes CONSTANT, don't coerce symbols to instances,
  ;;    but generate a warning message;
  ;; Note: *domainOfInstances* is bound inside of "evaluate-restriction-subexpressions";
  (declare (special *domainOfInstances*))
  (let ((constantP (and (boundp '*domainOfInstances*)
			(subconcept-p *domainOfInstances* (loom-constant CONSTANT))))
	instance)
    (loop for ref in instanceReferences
	 collect
	 (cond
	   ((quoted-p ref) (second ref))
	   ((keywordp ref) ref)
	   ((symbolp ref)
	    ;; TRANSPOSED FIRST TWO CLAUSES TO PREVENT WARNING ABOUT "+INFINITY"
            ;;    WHEN PARSING SYSTEM-GENERATED SET EXPRESSIONS  ; DGB 3/25/92
	    (cond
	      ((member ref '(+INFINITY -INFINITY))
	       ref)
	      (constantP
	       (conditioning-warning "Coercing unquoted symbol ~S to a quoted symbol" ref)
	       ref)
	      (t
	       (setq instance
		     (or (get-instance ref)
			 (get-concept ref :no-error-p t)
			 (get-relation ref :no-error-p t)
			 (if (extended-identifier-p ref)
			     (parsing-error "Can't find set member named ~S" ref)
			     (create-instance ref nil *context* nil))))      ;  TAR 6/16/94
	       ;; insure that the reference instance can't be deleted:
               ;; NOW THAT CONSTANTS CAN BE LITE-INSTANCES, WE NEED AN
               ;;    ALTERNATIVE MEANS FOR MARKING THIS:
;	       (pushnew :tbox-constant (db-attributes instance))
	       instance)))
	   (t ref))) ))

;;; Patch 2-1-96    6/21/94
;;; Fix bad instantiation type inference in newly-defined contexts.

;; define-context patched below #222

;;; Patch 2-1-97    6/27/94
;;; Add obsolete relation "role-members" to Patch 2-1-30;

;;; Patch 2-1-98    7/7/94
;;; Make (:undetects (Incoherent ?x)) work:

(defun update-rete-match-network ()
  ;; *list-of-modified-rete-instances* lists instances that need to be
  ;;    rematched within the rete network, because their types
  ;;    have changed, and/or because the a slot update triggered
  ;;    a rete role bomb;
  ;; Note: When displaying changes to the rete match network, we defer
  ;;    printing a header until we are sure that at least one match has changed;
  ;; Kludge: We punt in the case that instances are incoherent -- they
  ;;    become unmatched everywhere in the net;
  (let ((*displayReteChangesP*
         (and (member :display-match-changes *loom-match-features*)
              (not (member :suppress-diehard-output *loom-dialogue-features*))
              :needs-header)))
    (declare (special *displayReteChangesP*))
    (loop for i in *list-of-modified-rete-instances*
	  do 
          (if (discarded-instance-with-histories-p i)
            (retract-discard-from-rete-network i t)
	    (let ((previousInstance (previous-instance i)))
              (when previousInstance    ; Handle pathological case via change-class
                (let ((oldType (db-type previousInstance))
		      ;; DOES THIS ALREADY FIND THE CONSEQUENT CONCEPT:???
		      (newType 
                       (values (find-type&residue-features i))))
	          (when (neq oldType newType)
	            (when (consp oldType)             ; incoherent or nil
	              ;; THIS SHOULD WORK BECAUSE RETE MEMORY ALREADY KNOWS THE OLD
	              ;;    TYPES.  IF SOMETHING BREAKS BECAUSE OF ATTEMPT TO REMATCH
	              ;;    PUT IN A CONDITIONAL LIKE WE DO FOR "newType":
;	              (setq oldType *thing*)    ;; RMM 7/7/94
                      (setq oldType (loom-constant INCOHERENT)))
	            (if (consp newType)               ; incoherent or nil
		      (loop for c in newType		; instance is incoherent
		            do (update-type-modified-rete-instance i oldType c t))
		      (update-type-modified-rete-instance i oldType newType t)))
	          (when (rete-role-bombs i)
	            (detonate-rete-role-bombs i previousInstance)) )) )))
    (setq *list-of-modified-rete-instances* nil) ))

(defmethod find-type&residue-features ((self INSTANCE-WITH-CONCEPTS))
  ;; Return two values for "self":
  ;;    (1) the unification of the asserted list of conjuncts;
  ;;    (2) nil (CLOS instances don't have attached features);
  (values
   (or (cached-type self)
       (let ((type (compute-unified-type
                    (most-specific-conjuncts
                     (most-specific-concepts
                      (dynamically-asserted-conjuncts self))))))
         (when (consp type)
           (pushnew (loom-constant INCOHERENT) type))
         (setf (cached-type self) type)))
   nil) )

;;; Patch 2-1-99    7/8/94
;;; Fix negated query for inverses of computed relations;


(defun form-n-ary-predicate-query (term &key inverted-p force-query-p)
  ;; Return a form which computes the value of the n-ary (binary or greater)
  ;;    predicate "term";
  ;; If the term is inverted, i.e., it appears within a :NOT clause, use
  ;;    open-or-closed-role information to generate the query;
  ;; If "force-query-p" is non-NIL, then always generate the query.  In particular
  ;;    do not do the following optimization:
  ;; Return NIL if the effect of the predicate has already been achieved by
  ;;    a generator term;  this generator may be the predicate itself or the
  ;;    the inverse of the predicate;
  ;; Generators used in the query are stored in the list *finalGenerators*,
  ;;    where each entry has the form (<variable> <generator-entry>);
  (declare (special *finalGenerators*))
  (let ((relation (first term)))
    (flet 
      ((generator-subsumes-term-p
	 (generatorEntry)
	 (when (null generatorEntry)
	   (return-from generator-subsumes-term-p nil))
	 (when (question-mark-variable-p relation)
	   (return-from generator-subsumes-term-p
	     (and (equal (generator-agent-time-expression generatorEntry)
			 (current-agent-time-expression))
		  (eq term (generator-term generatorEntry)))))
	 (let ((generatorTerm (generator-term generatorEntry))
	       (inverseRelation 
		 (when (binary-p relation) (inverse relation))))
	   (and (not inverted-p)
		(equal (generator-agent-time-expression generatorEntry)
		       (current-agent-time-expression))
		(or (eq term (generator-term generatorEntry))
		    (and (binary-p relation)
			 (or (and (equal (rest term) generatorTerm)
				  (subconcept-p (first generatorTerm) relation))
			     (and inverseRelation
				  (subconcept-p (first generatorTerm) inverseRelation)
				  (eq (second term) (third generatorTerm))
				  (eq (third term) (second generatorTerm))))))))))
      (unless (and (not force-query-p)	; TAR 2/23/93
		   (boundp '*finalGenerators*)	; unbound if there are no generators
		   (loop for var in (rest term)
			thereis (generator-subsumes-term-p
                                 (cdr (assoc var *finalGenerators*)))))
	(if inverted-p
          (cond
           ((computed-p relation)
            `(not ,(translate-relational-formula term :predicate)))
           ((and (binary-p relation)    ; RMM 7/8/94
                 (inverse relation)
                 (computed-p (inverse relation)))
            `(not ,(translate-relational-formula
                    `(,(inverse relation)
                      ,(third term)
                      ,(second term))
                    :predicate)))
           ((binary-p relation)
            (translate-relational-formula term :predicate :inverted-p t))
           ((concept-is-closed-p relation)
            ;; "generatorRelation" is a closed n-ary relation:
            `(not ,(translate-relational-formula term :predicate)))
           (t
            (form-query-error "Can't generate test for negation of term:~%   ~
                               ~S~%   ~
                               A possible fix is to make a closed world assumption for relation ~S"
                              term (name relation))))
          (translate-relational-formula term :predicate))) )))

;;; Patch 2-1-100    7/11/94
;;; Create conjunction concepts less often, thereby reducing the incidence of
;;; warnings about incoherence due to value restrictions.

(defun condition-value-restrictions (localRestriction tbox/cbox/dbox)
  ;; "(local-value-restrictions localRestriction)" contains a list of concepts
  ;;    whose conjunction represents its proper value.  Generate
  ;;    the conjoined concept, and place it into that slot;
  ;; If were are conditioning an implied (CBOX) restriction,
  ;;    add-in implication-induced value restrictions;
  ;; If the value restriction is incoherent, set the upper-bound
  ;;    of the restriction to zero;
  ;; If the restriction has max zero, set the value restriction to nil;
  ;; Note: "combine-restrictions-on-same-relation" folds the implied
  ;;    range into the vr, so we don't need to do it here;
  ;; TO DO: SPEED THIS UP BY AVOIDING CLASSIFICATION WHENEVER CONDITIONING
  ;;    OF VALUE RESTRICTIONS RESULTS IN INCOHERENCE:
  (let ((concepts (local-value-restrictions localRestriction))
	setExpressionP unevaluatedExpressionP newValueRestriction)
    (when (or (null concepts)
	      (and 
		(classified-value-restriction localRestriction)
		(neq (classified-value-restriction localRestriction) :redundant)))
      ;; do nothing if null value restriction, or if it is already
      ;;    classified, except convert list to object, and possibly
      ;;    delete role fillers features from list of TBox restrictions,
      ;;    or create CBox role fillers feature:
      (setf (local-value-restrictions localRestriction)
	    (first concepts))
      (when (eql (local-upper-bound localRestriction) 0)
        (setf (local-value-restrictions localRestriction) (loom-constant INCOHERENT)))
      (return-from condition-value-restrictions nil))
    ;; determine if an unevaluated expression exists, and if all concepts
    ;;    are pure set definitions:
    (loop for c in concepts
	 do
	 (typecase c
	   (CONS
	    (setq unevaluatedExpressionP t)
	    (when (set-expression-p c)
	      (setq setExpressionP t)))
	   (SET-FEATURE
	    (setq setExpressionP t))))
    (setq newValueRestriction
	  (cond
	    (setExpressionP			; conjunction of set definitions
	     (condition-set-value-restriction concepts localRestriction))
	    (unevaluatedExpressionP
	     (condition-unevaluated-value-restriction
              (cons (implied-range (local-relation localRestriction))
                    concepts)
              :complete-immediately-p (eq tbox/cbox/dbox :dbox)))
	    ((cdr concepts)
             ;; try to avoid creating conjunction concept:
	     (cond ((and (local-lower-bound localRestriction) ; RMM 7/11/94
			 (local-upper-bound localRestriction)
			 (> (local-lower-bound localRestriction)
			    (local-upper-bound localRestriction)))
		    (setf (local-value-restrictions localRestriction) 
		      (loom-constant INCOHERENT))
		    (return-from condition-value-restrictions nil))
		   ((disjoint-concepts-p (first concepts) (second concepts))
		    (setf (local-value-restrictions localRestriction) 
		      (loom-constant INCOHERENT))
		    (setf (local-upper-bound localRestriction) 0)    ; TAR 3/6/98
		    (return-from condition-value-restrictions nil))
		   (t ;; conjunction of unary concepts
		    (touch-conjunction-concept concepts)))
	     ;; conjunction of unary concepts
	     (touch-conjunction-concept concepts))
	    (t
	     ;; singleton unary concept
	     (car concepts))))
    ;; add in implication-induced value-restrictions
    (when (and (eq  tbox/cbox/dbox :cbox)
	       (not setExpressionP))
      (setf newValueRestriction (consequent-concept newValueRestriction)))
    ;; test for incoherence:
    (when (or (eq newValueRestriction :incoherent)
	      (incoherent-p newValueRestriction))
      (setf (local-upper-bound localRestriction) 0))
    (when (eql (local-upper-bound localRestriction) 0)
      (setf newValueRestriction (loom-constant INCOHERENT)))
    (setf (local-value-restrictions localRestriction) newValueRestriction) ))


;;; Patch 2-1-101    7/11/94
;;; Fix generators or single-valued :composed relations to return single values!
;;;   (Was patched in 3.0, needed to be copied down to here!)

(defun form-primitive-generator-code (relation &key alternate-generator-code)
  ;; Helping function for "form-predicate-generator-code";
  ;; Return a lambda expression which evaluates the fillers of the
  ;;    role "relation" by collecting fillers of roles at and below
  ;;    "relation";
  ;; If antecedent functions exist, add code which appends their
  ;;    computations to the fundamental computation;
  ;; "alternate-generator", if non-null, contains Lisp code that should be
  ;;    folded in to the code for primitive generator relations;
  ;; Note: "relation" is binary;
  ;; Bug in default fillers: Ideally, default inheritance code should wrap
  ;;    around all other types of inheritance, instead of just around
  ;;    asserted filler and inherited strict filler code;
  ;; TO DO: INSTRUMENT ONLY PREDICATES FOUND IN SUFFICIENTLY COMPLEX
  ;;    DEFINITIONS OR PRODUCTIONS, RATHER THAN INSTRUMENTING ALL OF THE
  ;;    TIME;
  (let (directAssertionQueryBody recursiveQueryBody)
    (multiple-value-bind (role&subRoles impliedBys inverseImpliedBys)
	(collect-subroles&antecedents relation)
      (setq directAssertionQueryBody
	    (form-role&subrole-fillers-query role&subRoles '?instance relation))
      ;; see bug comment above:
      (setq directAssertionQueryBody
	    (wrap-with-inherited-fillers-query
	      role&subRoles '?instance directAssertionQueryBody relation))
      (setq recursiveQueryBody
	    (form-antecedents-query-code
	      '(?instance) '?filler impliedBys inverseImpliedBys))
      (when alternate-generator-code
	(setq recursiveQueryBody
	      `(bag-append
		 ,recursiveQueryBody ,alternate-generator-code)))
      (when (and recursiveQueryBody
                 (relation-is-single-valued-p relation))      ;  TAR 12/8/93
        (setq recursiveQueryBody `(first ,recursiveQueryBody)))
      (form-completed-predicate-code 
	directAssertionQueryBody recursiveQueryBody '(?instance) relation
	:instrument-query-p t) )))

;;; Patch 2-1-102    7/12/94
;;; Eliminate possible (:all nil nil) features;

(defun empty-feature-sublattice (self)
  ;; Called at top-level by "unclassify-feature";
  ;; Unclassify and empty self and all sub-features of "self",
  ;;    and reclaim "self";
  ;; All pointers to depend-ons and dependents are removed;
 #L:trace-build (trace-values "empty-feature-sublattice:" self (dependents self))
  (setf (classified-p self) nil)
  (loop for sub in (sub-concepts self)
       when (classified-p sub)
       do (empty-feature-sublattice sub))
  (when (typep self 'SET-FEATURE)
    ;; recursively call "empty-feature-sublattice" on any features
    ;;    that depend on "self":
    (loop for dep in (dependents self)
	 when (typep dep 'FEATURE)
	 do (empty-feature-sublattice dep)))
  (when (and (typep self 'VALUE-RESTRICTION)
             (eq (value-restriction self) (loom-constant INCOHERENT)))
    (loop for dep in (dependents self)
          do
          (revise-subgraph dep)
          (post-unclassified-concept dep))
    (loop for dep in (non-tbox-dependents self)
          do
          (uncomplete-sublattice dep)))
  (remove-parent-links self)
  (reclaim-classifiable-object self)
  self )

;;; Patch 2-1-103    7/13/94
;;; Fix bugs with :forall and n-ary closed-world

(defmethod compute-concept-is-closed-p ((self N-ARY-RELATION))
  ;; N-ary relations are either explicitly closed or not;
  ;; Set "(concept-is-closed-p self)" and return the result;
  (when (eq (completed-p self) :sealed)
    ;; quick exit if another concept or role is being sealed:
    (return-from compute-concept-is-closed-p (concept-is-closed-p self)))
  (setf (concept-is-closed-p self)
        (or (member :closed-world (attributes self))
            (and (not (member :open-world (attributes self)))
                 (or (computed-p self)
                     *global-closed-world-p*)))) )

(defun form-universal-query (universalVariables universalClause)
  ;; Return a form corresponding to "universalClause", which is a
  ;;    clause headed by a :forall operator;
  ;; This function builds nested generators and restrictions in the same
  ;;    manner as "form-collection-query";
  (when (and (consp universalClause)    ; RMM 7/13/94
             (eq (first universalClause) :and))
    (return-from form-universal-query
      (form-multiple-universal-queries universalVariables universalClause)))
  (let ((normalizedUniversalClause
         (normalize-universally-quantified-subquery universalClause))
	antecedent consequents consequentCode)
    (when (null normalizedUniversalClause)
      (form-query-error "To successfully evaluate a universally quantified clause, the clause ~%   ~
                         must contain at least one negated term.  In this case, the clause~%   ~S~%   ~
                         does not.  Universally quantified queries usually take the form~%      ~
                         `(for-all (?x) (implies (P ?x) (Q ?x)))' which is equivalent to~%      ~
                         `(for-all (?x) (or (not (P ?x)) (Q ?x)))'"
			universalClause))
    ;; "normalizedUniversalClause" has been normalized to have the form
    ;;    (:or (:not <antecedent>) <consequent1> ... <consequent k>), where 
    ;;    k may be zero;
    (setq antecedent (second (second normalizedUniversalClause)))
    (setq consequents (cddr normalizedUniversalClause))
    (multiple-value-bind (antecedentCode runTimeClosedRoleTestP antecedentResidue)
	                 (form-antecedent-query antecedent universalVariables)
      ;; generate query for consequent(s), and substitute it for the symbol
      ;;    'DUMMY-CONSEQUENT-CODE in "antecedentCode";
      (when antecedentResidue		; tar 6/9/93
	  (setq antecedentResidue (simplify-wff antecedentResidue t))
	  (if (eql (car antecedentResidue) :or)
	      (loop for residue in (cdr antecedentResidue)
		    do (push residue consequents))
	      (push antecedentResidue consequents)))
      (setq consequentCode
            (form-boolean-query
             (if (rest consequents) `(:or ,@consequents) (first consequents))))
      (wrap-with-run-time-open-role-catcher
	;; If "consequentCode" is NIL, then the implication is a tautology:
	(if consequentCode			; tar 6/7/93
	    (subst consequentCode 'DUMMY-CONSEQUENT-CODE antecedentCode)
	    t)
       runTimeClosedRoleTestP)) ))

(defun form-multiple-universal-queries (universalVariables universalClause)
  ;; Helping function for "form-universal-query";
  ;; "universalClause" begins with an :and;
  ;; Return an and'ed list of universal queries.
  `(and
    ,@(loop for clause in (rest universalClause)
            collect
            (or (form-universal-query universalVariables clause)
                (return-from form-multiple-universal-queries nil)))) )


;;; Patch 2-1-104    7/13/94
;;; Make "extract-filter-query" preserve order in filterTerms;

(defun extract-filter-query (clause nonBindableVariables existentialVariables 
			     &key closed-predicates-p)
  ;; Return three values:
  ;;    (1) a conjunction of terms in "clause" which contain only externally bound
  ;;        variables, (non-generative) existential variables, and constants;
  ;;    (2) a conjunction of terms in "clause" which contain non-bindable variables;
  ;;        (these terms are called the "residue");
  ;;    (3) a list of existential variables that remain unquantified;
  ;; Extract out terms in "clause" that do not contain members of
  ;;    "nonBindableVariables", and combine them into a query that will
  ;;    be used as a filter;
  ;; The residue (made of the remaining terms) will be converted into an inner
  ;;    query layer, to be executed whenever the filter returns :true;
  ;; For each variable in "existentialVariables" that appears in a generative term,
  ;;    we migrate any filter terms containing that variable over to the generative 
  ;;    side, and remove the variable from "existentialVariables";
  ;; If members of "existentialVariables" remain in the filter query after the migration,
  ;;    we wrap a :exists around the filter query, quantifying over those variables;
  ;; If :closed-predicates-p is set, then "extract out" only terms for which the
  ;;    closed world assumption applies (i.e., open world terms go into the residue);
  ;; Note: "existentialVariables" that get bound by a tuple scan may appear no
  ;;    where else, in ... zzz
  (let ((filterTerms nil)
        generativeTerms openWorldTerms unquantifiedExistentials noMigrationsP fTerm)
    (labels ((generative-term-p (term nonBindableVars)
	       ;; Return t iff "term" contains one or more nonBindable variables;
	       (when (member (car term) '(:exists :forall))
		 (setq nonBindableVars 
		       (set-difference nonBindableVars (list-of (second term)))))
	       (loop for expr in term
		    thereis
		    (if (atom expr)
			(member expr nonBindableVars) 
			(generative-term-p expr nonBindableVars))))
	     (open-world-term-p (term)
	       ;; Return t iff "term" contains an open world atomic predication;
	       (let (operator)
		 (and (consp term) 
		      (if (keywordp (setq operator (first term)))
			  (loop for arg in (rest term) thereis (open-world-term-p arg))
			  (and (not (question-mark-variable-p operator))
			       (not (concept-is-closed-p operator)))))))
	     (existentially-quantify-non-constant-terms 
                 (filterTerms existentialVariables) 
	       (conjoin-multiple-terms
		 (if (null existentialVariables)
		     filterTerms
		     (let (constantTerms quantifiedTerms)
		       (loop for term in filterTerms
			    do (if (loop for v in existentialVariables
					thereis (search-tree-p v term))
				   (push term quantifiedTerms)
				   (push term constantTerms)))
		       (integrity-check quantifiedTerms)
		       (cons
			 `(:exists ,existentialVariables
				     ,(conjoin-multiple-terms quantifiedTerms))
			 constantTerms)))))
	     (conjoin-multiple-terms (terms)
	       (if (cdr terms) 
		   `(:and ,@terms)
		   (car terms))))
      (loop for term in (if (eq (car clause) :and) (cdr clause) (list clause))
	   do
	   (cond
	     ((generative-term-p term nonBindableVariables)
	      (push term generativeTerms) )
	     ((and closed-predicates-p
		   (open-world-term-p term))
	      (push term openWorldTerms))
	     (t	      
	       (push term filterTerms))))
      ;; Preserve original order:
      (setq filterTerms (nreverse filterTerms))
      ;; possibly migrate filter terms into generative terms list; Also,
      ;;    collect existentials that remain unquantified:
      (when generativeTerms 
	(loop
	  (setq noMigrationsP t)
	  (loop for v in existentialVariables
	       when (search-tree-p v generativeTerms)
	       do
	       (setq existentialVariables (remove v existentialVariables))
	       (push v unquantifiedExistentials)
	       (loop for tail on filterTerms
		    when (and (setq fTerm (car tail))
			      (search-tree-p v fTerm))
		    do
		    (push fTerm generativeTerms)
		    (setf (car tail) nil)
		    (setq noMigrationsP nil)))
	  (when noMigrationsP
	    (return)))) ;; exit loop
      (values
	(existentially-quantify-non-constant-terms filterTerms existentialVariables)
	(conjoin-multiple-terms (bag-append generativeTerms openWorldTerms))
	unquantifiedExistentials) )))

;;; Patch 2-1-105    7/15/94
;;; Make rete nodes work with negated concepts in concept definitions.

(defun extend-defined-rete-cascade (concept priorNodes)
  ;; Called by "extend-rete-cascade";
  ;; Expand "concept" and build up a cascade based on "priorNodes";
  ;; Return the node assigned to "concept";
  (let ((expansion (compute-concept-expansion concept))
        (expansionConcepts nil)
        (nextPriorNodes nil)
        node)
    (loop for obj in expansion
         when (typep obj 'UNARY-CONCEPT)
         do
         (delf expansion obj)
         (push obj expansionConcepts))
    ;; create independent rete nodes for each of the concepts in the
    ;;    expansion of "concept":
    (loop for c in expansionConcepts
         do (pushnew (extend-rete-cascade c priorNodes) nextPriorNodes))
    (cond
     ((eq (defined-as concept) :disjunction)
      (integrity-check (null expansion))
      (setq node (create-rete-combinator-node concept nextPriorNodes)))
     (expansion ;; generate rete nodes for features in the definition of "concept":
      (loop for ftr in expansion
            do
            (setq nextPriorNodes
                  (list (extend-rete-cascade ftr nextPriorNodes))))
      (setq node (first nextPriorNodes)))
     ((negated-concepts concept)
      (setq node (create-rete-combinator-node concept nextPriorNodes)))
     (t ;; "concept" is a pure conjunction
      ;; create rete node representing the conjunction of the prior nodes
      (integrity-check (rest nextPriorNodes))
      (setq node (create-rete-combinator-node nil nextPriorNodes)))) 
    ;; link "concept" to "node" unless its rooted at a monitor node:
    (unless (find-prior-monitor-node node)
      (setf (rete-defined-concept node) concept)
      (setf (rete-node concept) node))
    (assert-directly-supported-instances node concept)          ;  TAR 2/4/94
    ;; if concept has defined antecedents, link them to "node":
    (link-from-antecedent-nodes node)
;; PUT THIS BACK ONLY WHEN WE HAVE BOMBS TRIGGERING OFF OF DEFINED NODES:
;    (when (eq (rete-kind-of-test node) :disjunction)
;      ;; if "node" monitors a disjunctive concept, create a cascade
;      ;;    for each disjunct:
;      (loop for disjunct in (rete-test-object node)
;           do (extend-rete-cascade disjunct priorNodes)))
    node ))

(defun create-rete-combinator-node (concept priorNodes)
  ;; Create and return a combinator node for the feature or concept
  ;;    "concept"; link "concept" to "priorNodes";
  (let ((newNode (make-RETE-COMBINATOR-NODE)))
    (setf (rete-instance/support-table newNode) (make-hash-table :size 5))
    (setf (rete-test-object newNode) concept)
    (setf (rete-kind-of-test newNode)
	  (typecase concept
	    (UNARY-CONCEPT
             (cond
              ((or (primitive-p concept)
                   (negated-concepts concept))          ;  TAR 7/15/94
               :primitive)
              ((eq (defined-as concept) :disjunction)
               (setf (rete-test-object newNode) (disjuncts concept))
               :disjunction)
              (t nil)))                  ; defined as conjunction of prior nodes
	    (FEATURE :feature)
	    (PRODUCTION-COHORT
             (setf (rete-defined-concept newNode) concept)
             :transition)
            (otherwise nil)))
    (setf (rete-prior-input-nodes newNode) priorNodes)
    ;; fill local memory:
    (loop for prior in priorNodes
          do 
          (push newNode (rete-subsequent-output-nodes prior))
          (loop for i in (key-list-of-assoc (rete-instance/support-table prior))
                unless (get-rete-node-support i newNode)
	        do (assert-rete-prior-support i newNode prior)))
    newNode ))

(defun generate-rete-pattern (node)
  ;; Return a list of concept names and feature sources that
  ;;    identifies the pattern tested by "node";
  (let ((concept (find-rete-node-concept node))
        (*forceNamingOfUnnamedConcepts* nil)
        (*dontSubstituteNamesP* nil))
    (declare (special *forceNamingOfUnnamedConcepts* *dontSubstituteNamesP*))
    (flet ((generate-expression (outputObject)
             (etypecase outputObject
               (TBOX-CONCEPT
                (if (eq (defined-as outputObject) :disjunction)
                  `(:or ,@(loop for d in (disjuncts outputObject)
                               collect
                               ;; WE DON'T YET GENERATE RETE NODES FOR DISJUNCTS:
                               ;(generate-rete-pattern (rete-node d))
                               (name d)
                               ))
                  (name outputObject)))
               (RESTRICTION-FEATURE 
                (first (generate-list-of-restrictions (list outputObject))))
               (COMPARISON-FEATURE 
                (generate-comparison-clause outputObject))
               (COMPUTED-FEATURE
                (generate-computed-feature-clause outputObject))
               (MONITOR
                (format nil "MONITOR-~A" (name outputObject)))
               (PRODUCTION-COHORT
                (format nil "COHORT-~A~A"
	                (name (primary-production outputObject))
	                `(,(transition-indicator outputObject)
                          ,(cohort-predicate outputObject)))))))
      (if concept
        (if (eq (defined-as concept) :disjunction)
          (generate-expression concept)
          (sparse-append (loop for object in (negated-concepts concept)
                               collect `(:not ,(name object)))
                         (loop for object in (compute-concept-expansion concept)      ; concept or monitor
                               collect (generate-expression object))))
        (cons (generate-expression (rete-test-object node))
              (loop for prior in (rete-prior-input-nodes node) 
                   append (generate-rete-pattern prior)))) )))

;;; Patch 2-1-106    7/15/94
;;; Safety fix.

;; reset-global-variables patched below #151


;;; Patch 2-1-107    7/19/94
;;; Handle bad relation definitions more gracefully

;; form-n-ary-test patched below (#126)



(defun form-query-error (message &rest arguments)
  ;; Send an error message, and pop out of "form-query";
  (declare (special *queryPicture* *codeObjectBeingSealed*
                    *predicatesBeingCompiled*))
  (labels ((mark-bad-definition (conceptOrFeature)
             (typecase conceptOrFeature
               (TBOX-CONCEPT (mark-as-bad-definition conceptOrFeature))
               (FEATURE (loop for dep in (dependents conceptOrFeature)
                              do (mark-bad-definition dep))))))
    ;; Early exit to avoid pprint statements;
    (when (member :suppress-diehard-output LOOM::*loom-dialogue-features*)
      (throw 'form-query-catcher nil))
    (let ((queryOrProposition
	   (if (and (consp *queryPicture*)
		    (member (first *queryPicture*) '(tell forget)))
             "proposition"
             "query"))
          (inRelation (or (and (boundp '*codeObjectBeingSealed*)  ; TAR 7/18/94
                               *codeObjectBeingSealed*)
                          (and (boundp '*predicatesBeingCompiled*) 
                               (car *predicatesBeingCompiled*))))) ; reliable?
      (complain "~%~:(~A~) formation error:~%   ~?" queryOrProposition
	        message arguments)
      (if (consp *queryPicture*) 
        (progn (complain "~%Error occurred in the ~A:" queryOrProposition)
               (pprint *queryPicture* *error-output*))
        (progn (complain "~%Error occurred inside of the object:")
               (pprint (generate-object-definition *queryPicture*)
                       *error-output*)))
      (when (and inRelation
                 (neq inRelation *queryPicture*))
        (complain "~%while ~:[compiling a function for~;sealing~] ~S.~%"
                  (boundp '*codeObjectBeingSealed*)
                  inRelation)
        (mark-bad-definition inRelation))
      (throw 'form-query-catcher nil) )))

(defun mark-as-bad-definition (metaConcept)
  (pushnew :bad-definition (system-attributes metaConcept)))

(defun clear-bad-definition (metaConcept)
  (setf (system-attributes metaConcept)
        (delete :bad-definition (system-attributes metaConcept))))

(defun bad-definition-p (metaConcept)
  (member :bad-definition (system-attributes metaConcept)))

(defun seal-computed-feature (feature)
  ;; Situation: The network has been sealed, and its now safe to compile
  ;;    the query embedded in "feature";
  ;; For :satisfies feature:
  ;;    Generate source for both a predicate and a function, but compile
  ;;       only the predicate, and only if its attached to a concept;
  ;; For :predicate feature:
  ;;    Compile the predicate if its attached to a concept;
  ;; For :function feature: Do nothing;
  ;; CAUTION: Caller of "seal-computed-feature" must insure that the
  ;;    *context* is restored to its original value after
  ;;    computed features are sealed;
  ;; TO DO: MAKE SURE "form-query" CAN RECOVER FROM BAD QUERY BY
  ;;    RETURNING NIL;
  (let ((savedContext *context*))
    (when (neq (context-of-feature feature) savedContext)
      (change-context (context-of-feature feature)))
    (case (feature-type feature)
      (:satisfies
       (when (source-predicate feature)		; exit if feature is already sealed
	 (return-from seal-computed-feature nil))
       (let* ((parameters&body (parameters&body feature))
	      (parameters (car parameters&body))
	      (body (generate-dereferenced-expression (cadr parameters&body)))
	      (*codeObjectBeingSealed* feature)
	      query)
	 (declare (special *codeObjectBeingSealed*))
	 (integrity-check (null (cdr parameters)))
	 ;; generate source predicate, and possibly compile:
	 (setq query (form-query nil body))
         (unless query              ; Check for successful code generation
           (setq query
                 `(complain "Feature ~A~%  cannot be computed. ~
                             Consider revising the definition of concept~P~%  ~
                             ~{~A~^, ~}.~%" ',feature
                            ,(length (dependents feature))
                            ',(dependents feature))))
         (setq query `(lambda ,parameters
                        (declare (optimize (speed 3)))
                        ,query)) 
	 (setf (source-predicate feature) query)
	 (setf (compiled-predicate feature) 
	       (compile nil query))
;;; OBSOLETE UNLESS WE DECIDE TO SEAL FEATURES ATTACHED TO RELATIONS:
;       ;; generate source function:
;       (setq query
;	     `(lambda ,(butlast parameters)
;		,(form-query (last parameters) body)))
;       (when query
;	 (setf (source-function feature) query))
	 ))
      (:predicate
       (let ((sourceQuery (source-predicate feature)))
	 (integrity-check (null (cdr (second sourceQuery))))
	 (when (null (compiled-predicate feature))	; not already sealed
	   (multiple-value-bind (compiledQuery diagnosticP seriousDiagnosticP) 
	       (compile nil sourceQuery)
	     (print-message-if-bad-function diagnosticP seriousDiagnosticP
					    feature sourceQuery)
	     (setf (compiled-predicate feature) compiledQuery))))))
    (when (neq (context-of-feature feature) savedContext)
      (change-context savedContext)) ))

;; Added bad-definition to patch 30 above
;; Added a method needed before bad-definition in patch 30 above


;;; Patch 2-1-108    7/19/94
;;;


(defun find-or-create-key-matches-tuple-fn (keyLength)
  ;; Return the name of a function that tests for matches on the first
  ;;    "keyLength" places of a pair of tuples;
  ;; If a new function is created, store it in the table 
  ;;    *key-matches-tuple-fn-table*;
  (flet ((form-equal-for-first-k-places-p-fn (k)
	   (integrity-check (> k 3))
	   `(lambda (tuple1 tuple2)
	      (declare (optimize (speed 3)))
	      (and (equal-places-1&2&3-p tuple1 tuple2)
		   (loop for i from 4 to ,k
			as v1 in (cdddr tuple1)
			as v2 in (cdddr tuple2)
			always (equal v1 v2))))))	 
    (let ((positions (loop for i from 1 to keyLength collect i))
	  functionName)
      (or (gethash positions *key-matches-tuple-fn-table*)
          (setf (gethash positions *key-matches-tuple-fn-table*)
                (without-redefinition-warnings
	          (compile functionName
		           (form-equal-for-first-k-places-p-fn keyLength))))) )))



;;; Patch 2-1-109    7/27/94
;;; Factor in qualification when computing role cardinalities:

(defun smallest-asserted-max (role restrictions)
  ;; Return the smallest maximum asserted in the restrictions
  ;;    on "role" and its superroles;
  (let ((max (when (relation-is-single-valued-p role) 1))
        qualification)
    (multiple-value-setq (role qualification)
      (compute-local-relation&qualification role nil))
    (loop for res in restrictions
	 when (and (eq (feature-type res) :max-restriction)
		   (subconcept-p role (relation res))
                   (or (null (qualification res))
                       (and qualification
                            (subconcept-p qualification (qualification res)))))
	 do
	 (setq max
	       (if max
		   (min max (upper-bound res))
		   (upper-bound res))))
    max ))

(defun compute-maximum-role-cardinality-for-concept (concept relation)
  ;; Return the maximum cardinality of the role on "concept" and "relation";
  (smallest-asserted-max relation (implied-restrictions concept)) )

(defun compute-maximum-role-cardinality-for-instance (instance relation &key super-concepts)
  ;; Return the maximum number restriction that applies to "instance" 
  ;;    for the relation "relation";
  ;; If "super-concepts", then use them rather than "(db-type instance)" to
  ;;    locate inherited restrictions;
  ;; Note: In the absence of "super-concepts", assumes that the type of
  ;;    "instance" has been computed;
  (let ((conjuncts (or super-concepts       ; vv TAR 10/20/93
                       (list-of (find-type&residue-features instance))))
        (lowestMaximum
         (smallest-asserted-max relation (asserted-features instance))))
    (loop for c in conjuncts
          do
          (setq lowestMaximum
                (compute-minimum-upper-bound
                 lowestMaximum
                 (smallest-asserted-max relation (implied-restrictions c)))))
    lowestMaximum ))

(defun compute-minimum-role-cardinality-for-concept (concept relation)
  ;; Return the minimum cardinality of the role on "concept" and "relation";
  (largest-asserted-min relation (implied-restrictions concept)) )

(defun compute-minimum-role-cardinality-for-instance 
       (instance relation &key super-concepts)
  ;; Return the minimum number restriction that applies to "instance" 
  ;;    for the relation "relation";
  ;; If "super-concepts", then use them rather than "(db-type instance)" to
  ;;    locate inherited restrictions;
  ;; Note: In the absence of "super-concepts", assumes that the type of
  ;;    "instance" has been computed;
  (max (largest-asserted-min relation (asserted-features instance))
       (loop for c in (or super-concepts      ; vv TAR 10/20/93
                          (list-of (find-type&residue-features instance)))
             maximize (largest-asserted-min relation (implied-restrictions c)))) )

(defun specializing-restrictions (relation restrictions resType)
  ;; Return the restrictions of type "resType" among "restrictions" that
  ;;    specialize "relation";
  (let (qualification)
    (multiple-value-setq (relation qualification)
      (compute-local-relation&qualification relation nil))
    (loop for res in restrictions
	  when (and (eq (feature-type res) resType)
		    (subconcept-p (relation res) relation)
		    (or (null qualification)
		        (subconcept-p (qualification res) qualification)))
	  collect res) ))

(defun largest-asserted-min (relation restrictions)
  ;; Return the largest minimum asserted in the restrictions 
  ;;    on "role" and its subroles;
  (let ((min 0))
    (loop for res 
          in (specializing-restrictions relation restrictions :min-restriction)
	  do (setq min (max min (lower-bound res))))
    min ))

(defun compute-role-members-for-concept (concept relation)
  ;; Return the fillers of the role on "concept" and "relation";
  (let ((fillers nil))    
    (loop for res in (specializing-restrictions
                      relation (implied-restrictions concept) :filled-by)
          do (setq fillers (union fillers (role-fillers res) :test #'equal)))
    fillers ))

(defun compute-default-role-members-for-concept (concept relation)
  ;; Return the fillers of the role on "concept" and "relation";
  (let ((fillers nil))    
    (loop for res in (specializing-restrictions
                      relation (default-features concept) :filled-by)
	  do (setq fillers (union fillers (role-fillers res) :test #'equal)))
    fillers ))

;;; Patch 2-1-110    7/29/94
;;; Add function SAVE-CONTEXT & make it correctly save lists of Loom objects!

; map-onto-cons patched below (#127)

(defun generate-filler (filler)
  ;; Called by "generate-asserted-clos-role-names&values", 
  ;;   "generate-asserted-role-names&values" and
  ;;   "generate-asserted-temporal-information";
  ;; Generates the appropriate form for "filler" base on its type;
  (declare (special *saving-to-a-file*))
  (if (boundp '*saving-to-a-file*)  
    (typecase filler
      (UNARY-ENTITY `(the-relation ',(generate-reference-name filler) 1))
      (TBOX-RELATION `(the-relation ',(generate-reference-name filler) ,(arity filler)))
      ((or CLOS-INSTANCE DB-INSTANCE) 
       (if (consp (identifier filler))
         (generate-instance-identifier filler t)
         `(get-instance ',(generate-instance-identifier filler t))))
       ((or NUMBER STRING) filler)
       (CONS (map-onto-cons #'generate-filler filler))     ;  TAR 7/29/94
       (otherwise `',filler))
    (typecase filler
      (UNARY-ENTITY `(the-relation ,(generate-reference-name filler) 1))
      (TBOX-RELATION `(the-relation ,(generate-reference-name filler) ,(arity filler)))
      ((or CLOS-INSTANCE DB-INSTANCE) (generate-instance-identifier filler t))
      ((or NUMBER STRING) filler)
      (otherwise `',filler))) )

;; generate-role-filler-forms patched below (#120)

(export 'save-context)
;; save-context patched below

(defun help-save-one-context (context outputStream listOfRelations listOfConcepts
                                      listOfBehaviors listOfInstances)
  ;; Write out the specified objects in "context" to "outputStream";
  (let ((conceptCount 0))               ; Limit size of eval-when to 100 items
    (labels ((write-source-definition (concept)
               #+:CLTL2(let ((*print-readably* nil))
                         (inform "~%~S" concept))
               #-:CLTL2(inform "~%~S" concept)
               (loop for def in (generate-source-definition
                                 concept :list-p t :source-context *context*)
                     do (print-concept-definition 
                         def :outputStream outputStream :newline t))
               (incf conceptCount)
               (when (zerop (mod conceptCount 100))     ;  TAR 12/20/93
                 #+:ISI (inform " \\")
                 (write-eval-when-ending (floor conceptCount 100))
                 (write-eval-when-beginning (1+ (floor conceptCount 100)))))
             (write-eval-when-beginning (n)     ;  TAR 12/20/93
               (format outputStream "~&(~(~S~) #+:CLTL2 ~S  ; EVAL-WHEN ~D~%~10T#-:CLTL2~S~%"
                       'eval-when
                       '(:execute :load-toplevel :compile-toplevel)
                       n
                       '(load eval compile)))
             (write-eval-when-ending (n)        ;  TAR 12/20/93
               (format outputStream "~%)    ; END EVAL-WHEN ~D~2%" n)))
      (change-context context) ;TAR 3/10/93  Original value preserved by caller
      (format outputStream "(~(~S~) '~S)~%" 'change-context (name context))
      (format outputStream "(~(~S~) savedCreationPolicy ~(~S~))~%"
              'setf '(creation-policy))
      (format outputStream "(~(~S~) ~S)~2%" 'creation-policy (creation-policy))
      (setq listOfConcepts (append listOfRelations listOfConcepts))
      (when listOfConcepts
        (write-eval-when-beginning 1)
        (loop for concept in listOfConcepts
              when (eq (defined-as concept) :set)
              do (write-source-definition concept))
        (loop for concept in listOfConcepts
              unless (eq (defined-as concept) :set)
              do (write-source-definition concept))
        (format outputStream "~2%(~(~S~))"
                'finalize-definitions)
        (write-eval-when-ending (1+ (floor conceptCount 100))))
      (loop for behavior in listOfBehaviors
            do #+:CLTL2(let ((*print-readably* nil))
                         (inform "~%~S" behavior))
            #-:CLTL2(inform "~%~S" behavior)
            (pprint (generate-object-definition behavior) outputStream))
      (when listOfBehaviors
        (format outputStream "~2%"))
      (let ((*anonymousClosIdentifierAlist* nil)
            (*namedClosInstances* nil))
        (declare (special *anonymousClosIdentifierAlist*
                          *namedClosInstances*))
        (let ((tellForms (loop for instance in listOfInstances
                               unless (discarded-p instance)
                               do #+:CLTL2(let ((*print-readably* nil))
                                            (inform "~%~S" instance))
                               #-:CLTL2(inform "~%~S" instance)
                               and collect (generate-instance-definition
                                            instance nil)
                               and append (generate-role-filler-forms instance))))
          (loop for form in (generate-named-clos-instances)
                do (pprint form outputStream))
          (format outputStream "~2&")
          (if *anonymousClosIdentifierAlist*
            (pprint `(let ,(generate-anonymous-clos-instances)
                       ,@(delete-if-not #'cdr tellForms)) ; Suppress empty TELLs
                    outputStream)
            (loop for form in tellForms
                  when (cdr form)       ; Suppress empty TELLs
                  do (pprint form outputStream))) )
        (when listOfInstances
          (format outputStream "~2%"))
        (loop for concept in listOfConcepts
              as attributes = (generate-instance-attributes
                               concept
                               (generate-instance-identifier concept nil)
                               nil)
              when attributes
              do #+:CLTL2(let ((*print-readably* nil))
                           (inform "~%~S" concept))
              #-:CLTL2(inform "~%~S" concept)
              (pprint `(tell ,@attributes) outputStream)) )
      (format outputStream "~%(~(~S~) savedCreationPolicy)~%" 'creation-policy) )))


;;; Patch 2-1-111    8/2/94
;;; Fix bad patch

(defun generate-instance-attributes (self identifier createP)
  ;; Return a form that defines (within a "tell" statement) a list of attributes
  ;;    of "self" other than its intrinsic concept;
  ;; If "createP" then include a :create statement;
  (let ((*forceNamingOfUnnamedConcepts* nil)
	(*dontSubstituteNamesP* nil))
    (declare (special *forceNamingOfUnnamedConcepts* *dontSubstituteNamesP* *saving-to-a-file*))
    (let ((conjuncts (generate-asserted-conjuncts self))
	  (descriptions (generate-asserted-descriptions self))
	  (roleNames&Values (unless (boundp '*saving-to-a-file*)
                              (generate-asserted-role-names&values self)))
	  (temporalInformation (generate-asserted-temporal-information
				(time-map self))))
      (if (or conjuncts roleNames&Values descriptions temporalInformation)
	  `((:about ,identifier
	     ,@(when createP `((:create ,@(generate-create-body self))))
	     ,@conjuncts
             ,@roleNames&Values
	     ,@descriptions
	     ,@temporalInformation)
	    ,@(generate-asserted-negations self identifier))
	  `(,@(when createP
		(list (generate-create-instance self identifier)))
	    ,@(generate-asserted-negations self identifier))) )))

;;; Patch 2-1-112    8/2/94
;;; Make save-kb & save-context work with partitions:

(defun save-one-context (context outputStream &optional (partitions
                                                         `(:relations :concepts
                                                           :behaviors :instances)))
  ;; Helping function for "save-kb";
  ;; Save all of the objects in "context" in the specified "partitions" to
  ;;   the file designated by "outputStream";
  (setq partitions (list-of partitions))
  (let* ((listOfRelations
          (when (member :relations partitions)
            (loop for relation in (list-context context :partitions :relations
						        :sort-p t)
		  unless (or (system-defined-p relation) 
			     (member :reified (attributes relation)))
		  collect relation)))
         (listOfConcepts
          (when (member :concepts partitions)
            (loop for concept in (list-context context :partitions :concepts
					               :sort-p t)
		  unless (system-defined-p concept)
		  collect concept)))
         (listOfBehaviors
          (when (member :behaviors partitions)
            (list-context context :partitions :behaviors)))
         (listOfInstances
          (when (member :instances partitions)
            (list-context context :partitions :instances))))
    (help-save-one-context context outputStream listOfRelations listOfConcepts
                           listOfBehaviors listOfInstances) ))


(defun save-context (&rest arguments)
  "(SAVE-CONTEXT [Context] :pathname aPathName :stream aStream :partitions aPartition).
Write the definitions, rules, facts, etc. in `Context' to the specified
`pathname'."
  ;; Tricky:  The ~(~S~) format directive with a constant argument is used
  ;;    to make the output robust in the face of weird package situations,
  ;;    specifically for packages that doesn't use the LOOM package.
  (when (plusp *count-of-unclassified-concepts*)
    (grumble "Can't save context when unclassified concepts exist.")
    (return-from save-context nil))
  (let ((context nil))
    (multiple-value-bind (contextList options)
                         (KBCLASSES::separate-optional&key-arguments 
	                  arguments '(:partitions :pathname :stream)
                          "save-context")
      (setq context (if (first contextList)
                      (find-context (first contextList) :error-p nil)
                      *context*))
      (when (null context)
        (complain "~%Can't save context ~A because I can't find it." )
        (return-from save-context nil))
      (let ((contextName (name context))
	    (currentContext *context*)
	    (pathName (getf options :pathname))
            (partitions (getf options :partitions))
	    (*print-level* nil)
	    (*print-length* nil)
	    #+:CLTL2(*print-readably* t)
	    (*print-array* t)
	    (*saving-to-a-file* t))
        (declare (special *saving-to-a-file*))
        (flet ((save-context-to-stream (toStream)
	         (format toStream ";;; -*- Mode: LISP; Syntax: Common-Lisp; ~
                                   Package: ~A; Base: 10. -*-~%~%" (package-name *package*))
	         (format toStream "(~(~S~) ~S)~%~%"
		         'in-package (package-name *package*))
	         (format toStream ";;; Context:   ~S~%" contextName)
	         (format toStream ";;; Last Saved On:    ~A~%~%"
		         (current-time-string))
	         (format toStream "(~(~S~) savedContext ~(~S~))~%"
		         'defparameter '(current-context))	; was '*context*  -TAR 4/6/93
	         (format toStream "(~(~S~) savedCreationPolicy ~(~S~))~2%"
		         'defparameter nil)
	         (format toStream "(~(~S~) ~S ~S ~S)~%" 
                         'defcontext contextname (type-of-context context)
                         (mapcar #'name (parent-contexts context)))
                 (if partitions
                   (save-one-context context toStream partitions)
                   (save-one-context context toStream))
                 (format toStream "~%(~(~S~) savedContext)~%" 'change-context)))	; KLUDGE was change-context -TAR 4/6/93
          
	  (unless (or pathName (getf options :stream))
	    (grumble "No output file specified for saving knowledge base.")
	    (return-from save-context nil))
	  ;; write concept, behavior, and instance definitions out to a file
	  (unwind-protect			; To protect current Context setting!
            (if pathName
              (with-open-file (outputStream pathName
                                            :direction :output
                                            :if-exists :new-version
                                            :if-does-not-exist :create)
                (save-context-to-stream outputStream)
                (truename pathName))
              (progn (save-context-to-stream (getf options :stream))
                     (getf options :stream)))
	    (change-context currentContext)) )))))


(defun save-kb (&rest arguments)
  "(SAVE-KB [KnowledgeBase] :pathname aPathName :stream aStream :partitions aPartition).
Write the definitions, rules, facts, etc. in `knowledgeBase' to the 
file associated with that knowledge base."
  ;; Tricky:  The ~(~S~) format directive with a constant argument is used
  ;;    to make the output robust in the face of weird package situations,
  ;;    specifically for packages that doesn't use the LOOM package.
  (when (plusp *count-of-unclassified-concepts*)
    (grumble "Can't save knowledge base when unclassified concepts exist.")
    (return-from save-kb nil))
  (multiple-value-bind (knowledgeBase options)
      (KBCLASSES::separate-optional&key-arguments 
	arguments '(:partitions :path-name :pathname :stream) "save-kb")
    (setq knowledgeBase (coerce-to-knowledge-base (first knowledgeBase)))
    (when (null knowledgeBase)
      (if (eql *context* (find-context 'BUILT-IN-THEORY))
        (complain "~%BUILT-IN-THEORY cannot be saved by save-kb.  Perhaps you need to call~%~
           change-kb or change-context to select a valid knowledge base first?")
        (complain "~%Can't save a knowledge base because I can't find one."))
      (return-from save-kb nil))
      (let ((knowledgeBaseName (name knowledgeBase))
	  (currentContext *context*)
	  (pathName (or (getf options :pathname)
			(getf options :path-name) 
			(and (not (getf options :stream))
			     (path-name knowledgeBase))))
          (partitions (getf options :partitions))       ;  TAR 8/2/94
	  (*print-level* nil)
	  (*print-length* nil)
	  #+:CLTL2(*print-readably* t)
	  (*print-array* t)
	  (*package* (find-package (kb-package-name knowledgeBase)))	; Print in proper package!
	  (*saving-to-a-file* t))
      (declare (special *saving-to-a-file*))
      (flet ((save-kb-to-stream (toStream)
	       (format toStream ";;; -*- Mode: LISP; Syntax: Common-Lisp; ~
               Package: ~A; Base: 10. -*-~%~%" (kb-package-name knowledgeBase))
	       (format toStream "(~(~S~) ~S)~%~%"
		       'in-package (kb-package-name knowledgeBase))
	       (format toStream ";;; Knowledge Base:   ~S~%"
		       knowledgeBaseName)
	       (format toStream ";;; Last Saved On:    ~A~%~%"
		       (current-time-string))
	       (format toStream "(~(~S~) savedContext ~(~S~))~%"
		       'defparameter '(current-context))	; was '*context*  -TAR 4/6/93
	       (format toStream "(~(~S~) savedCreationPolicy ~(~S~))~2%"
		       'defparameter nil)
	       (format toStream "(~(~S~) ~S)~%" 'change-kb knowledgeBaseName)	; KLUDGE to create context -TAR 4/6/93
	       
	       (loop for cxt in (contexts knowledgeBase)
                     when partitions do (save-one-context cxt toStream partitions)
		     else do (save-one-context cxt toStream))

	       (format toStream "~%(~(~S~) savedContext)~%" 'change-context)))	; KLUDGE was change-context -TAR 4/6/93

	(unless (or pathName (getf options :stream))
	  (grumble "No output file specified for saving knowledge base.")
	  (return-from save-kb nil))
	;; write concept, behavior, and instance definitions out to a file
	(unwind-protect			; To protect current Context setting!
	    (if pathName
		(with-open-file (outputStream pathName
					      :direction :output
					      :if-exists :new-version
					      :if-does-not-exist :create)
		  (save-kb-to-stream outputStream)
                  (truename pathName))
		(progn (save-kb-to-stream (getf options :stream))
                       (getf options :stream)))
	  (change-context currentContext)) ))))

;;; Patch 2-1-113    8/8/94
;;; Make externally scheduled tasks run when (new-time-point) is called;

(defun schedule-task (task)
  ;; Place "task" on the appropriate queue, and return it;
  (enqueue-task task (priority task))
  (when (or (null *current-task*)
	    nil ; (higher-priority-p task *current-task*) <= IMPLEMENT OR REMOVE
	    )
    (setq *higher-priority-task-is-pending-p* t
          *match-is-pending-p* t))      ;  TAR 8/8/94 ; Make sure we advance time & run task
  task )

;;; Patch 2-1-114    8/9/94
;;; Patch 2-1-115    8/9/94
;;; Patch 2-1-116    8/22/94
;;; Improve detection of domain generators, ie for FOO in (> (foo ?x) (foo ?y));
;;; Add domain generators for relations and concepts in (?r x y) or (?c x);

(defun help-collect-generators-for-variable
           (subQuery agentTimeExpression worldTimeExpression &optional functionP)
  ;; Helping function for "collect-generators-for-variable";
  ;; Recursively scan the terms in "subQuery", and collect into
  ;;    *generatorEntries* a list of generator entries for the variable
  ;;    *variable*;
  ;; Also, collect into *domainGenerators* a list of concepts that *variable*
  ;;    necessarily belongs to;
  ;; If *closedGeneratorsOnlyP*, only consider generator predicates for which
  ;;    the closed world assumption applies, unless "closed-generators-p"
  ;;    equals :permit-open-roles, in which case we also permit role generators
  ;;    (but not concept or n-ary relation generators);
  ;; TO DO: FIGURE OUT HOW TO COLLECT DISJUNCTIVE GENERATOR;
  (declare (special *variable* *generatorEntries* *closedGeneratorsOnlyP*
		    *worldTimeSuffix*))
  (when (atom subQuery)
    (return-from help-collect-generators-for-variable nil))
  (let (generatorEntry)
    (flet ((create-new-generator-entry ()
	     (setq generatorEntry
		   (create-generator-entry
		     :generator-term subQuery
		     :generator-agent-time-expression
		     (or agentTimeExpression '*agent-time*)
		     :generator-world-time-expression
		     (when worldTimeExpression
		       (list *worldTimeSuffix* worldTimeExpression))))
	     (push generatorEntry *generatorEntries*)))
      (if (keywordp (car subQuery))
	  (case (first subQuery)
	    (:and
	     (loop for term in (cdr subQuery)
		   do (help-collect-generators-for-variable
		       term agentTimeExpression worldTimeExpression)))
	    (:exists
	     ;; FIGURE OUT WHY THIS TERM WASN'T EXPANDED AWAY!!!
	     (help-collect-generators-for-variable
	      (third subQuery) agentTimeExpression worldTimeExpression))
	    (:now
	     (help-collect-generators-for-variable
	      (second subQuery) '*agent-time* worldTimeExpression))
	    (:previously
	     (help-collect-generators-for-variable
	      (second subQuery) '*previously* worldTimeExpression))
	    (:at-agent-time
	     (if (eq (second subQuery) *variable*)
		 (collect-temporal-generators-for-variable
		  (third subQuery) nil worldTimeExpression)
		 (help-collect-generators-for-variable
		  (third subQuery) (second subQuery) worldTimeExpression)))
	    ((:at-world-time :at-world-time- :at-world-time+)	; Need to set world temporal context?
	     (if (eq (second subQuery) *variable*)
		 (collect-temporal-generators-for-variable
		  (third subQuery) agentTimeExpression nil)
		 (let ((*worldTimeSuffix* (case (first subQuery)
					    (:at-world-time 'none)
					    (:at-world-time- '-)
					    (:at-world-time+ '+))))
		   (declare (special *worldTimeSuffix*))	; 12/29/92 TAR
		   (help-collect-generators-for-variable
		    (third subQuery) agentTimeExpression (second subQuery)) )))
	    (:becomes
	     (unless worldTimeExpression
	       (grumble ":BECOMES in a generator that is not in the scope of an :AT-WORLD-TIME"))
	     (let ((*worldTimeSuffix* '+))	; Fix up for generating values at a particular time.  Filtered later.
	       (declare (special *worldTimeSuffix*))
	       (help-collect-generators-for-variable (second subQuery) agentTimeExpression worldTimeExpression) ))
	    (:ceases
	     (unless worldTimeExpression
	       (grumble ":CEASES in a generator that is not in the scope of an :AT-WORLD-TIME"))
	     (let ((*worldTimeSuffix* '-))	; Fix up for generating values at a particular time.  Filtered later.
	       (declare (special *worldTimeSuffix*))
	       (help-collect-generators-for-variable (second subQuery) agentTimeExpression worldTimeExpression) ))
	    ((:the :some)
	     (when (eq (second subQuery) *variable*)
	       (collect-domain-generator
		 (implied-domain (third subQuery)) agentTimeExpression)))
	    ((:at-least :exactly)
             (when (and (eq (second subQuery) *variable*)
                        (not (or (question-mark-variable-p (third subQuery))
                                 (zerop (third subQuery))))    ; TAR 8/11/93
			(not (question-mark-variable-p (fourth subQuery)))) ; TAR 3//20/97
               (collect-domain-generator
                (implied-domain (fourth subQuery)) agentTimeExpression)))
            (:same-as
	     (when (or (eq (second subQuery) *variable*)
		       (eq (third subQuery) *variable*))
	       (create-new-generator-entry)
	       (compute-equivalence-generator generatorEntry))
             (when (search-tree-p *variable* (rest subQuery))
               (loop for subSubQuery in (rest subQuery)
                     when (and (consp subSubQuery)
			       (neq (car subSubQuery) 'quote))
                     do (help-collect-generators-for-variable
                         subSubQuery agentTimeExpression worldTimeExpression t))))
	    (otherwise
	     ;;don't collect generators or domains inside of :or, :forall, :fail,
	     ;;   :all, :at-most, or :not:
	     ;; TO DO: FIGURE OUT HOW TO COLLECT DISJUNCTIVE GENERATOR FOR :or:
	     nil))
	  ;; atomic predicate:
	  (let ((predicate (first subQuery)))
            (when (eq predicate *variable*)     ;  TAR 8/9/94
              (collect-domain-generator (case (if functionP
                                                (1+ (length subQuery))
                                                (length subQuery))
                                          (2 (loom-constant CONCEPT))
                                          (3 (loom-constant BINARY-RELATION))
                                          (t (loom-constant RELATION)))
                                        agentTimeExpression))
	    (cond
              ((property-p predicate)      ; TAR 8/12/93
               (when (and (eq *variable* (second subQuery))
                          (implied-domain predicate)) ;  TAR 3/11/96
                 (collect-domain-generator (implied-domain predicate) 
                                           agentTimeExpression)))
	      ((and (member *variable* (rest subQuery))
;; THIS TEST WITH THE CALL TO "generator-predicate-p" BUT WITHOUT THE GARBAGE BELOW
;;    IT IS TOO CONSERVATIVE.  I HAVE COMMENTED IT OUT UNTIL SUCH TIME AS WE 
;;    (RE)DISCOVER WHAT FUNCTION THE TEST ACTUALLY PROVIDES:  RMM 5/21/93
;		    (or (question-mark-variable-p predicate)
;			(generator-predicate-p predicate)
;                        ;; KLUDGE: "compute-binary-relation-generator" KNOWS
;                        ;;    HOW TO DEAL WITH PARTIALLY SEALED RELATIONS:  RMM 5/20/93
;                        (and (binary-p predicate)
;                             (loop for ftr in (computed-features predicate)
;                                   thereis (eq (feature-type ftr) :satisfies))
;                             (boundp '*unsealedRelationPredicates*)
;	                     (not (get (predicate-symbol predicate)
;                                       :loom-compiled-predicate))))
		    (or (not *closedGeneratorsOnlyP*)
			(and (not (question-mark-variable-p predicate))
			     (concept-is-closed-p predicate))
			(and (eq *closedGeneratorsOnlyP* :permit-open-roles)
			     (= (length subQuery) 3))))
	       (create-new-generator-entry)
	       (cond
		 ((question-mark-variable-p predicate)
		  (compute-run-time-generator generatorEntry)
		  (collect-domain-generator *thing* agentTimeExpression))
		 ((concept-p predicate)
		  (compute-concept-generator generatorEntry)
                  ;; Last resort generator for temporal concepts -- 3/22/93 tar
                  ;;    This allows generation in the absence of a bound world
                  ;;    time variable;
		  (if (temporal-p predicate)
                    (collect-domain-generator *thing* '*agent-time*)
                    (setf (generator-world-time-expression generatorEntry) nil)))
		 ((binary-p predicate)
		  (compute-binary-relation-generator generatorEntry)
		  (unless (temporal-p predicate)
		    (setf (generator-world-time-expression generatorEntry) nil)))
		 (t
		  (compute-n-ary-relation-generator generatorEntry)))
               (when functionP 
                 (setf (generator-type generatorEntry) :non-existent)))
	      ;; "predicate" is not a generator, but we can acquire domain and
	      ;;     range information:
              ((search-tree-p *variable* (rest subQuery))       ;  TAR 8/9/94
               (loop for subSubQuery in (rest subQuery)
                     unless (or (not (consp subSubQuery))
				(eq (car subSubQuery) 'quote))
                     do (help-collect-generators-for-variable
                         subSubQuery agentTimeExpression worldTimeExpression t)))
	      (t nil)))) )))

;;; Patch 2-1-117    8/23/94
;;; Modified Patch 30 to have predicates for < and <=
;;;   Done to make (retrieve ?r (?r 2 Foo)) not break!

;;; Patch 2-1-118    8/26/94
;;; Make sure relation predicates are sealed in the proper order!

;; seal-unsealed-concepts patched below (#126)


;;; Patch 2-1-119    8/26/94
;;; Add option to load-loom-patches to let it compile the patch file.

(defun load-loom-patches (&key (compile-if-needed-p nil) (source-if-newer-p t))
  "Loads the current set of patches for this Loom.
If `:source-if-newer-p' is T (default), then source patches will be loaded if
they are newer than the binary.  If NIL, then only compiled patches will be
loaded.  If `:compile-if-needed-p' is T (default NIL) then newer source patches
will be compiled before loading."
  (let* ((patchModule (find "patch" (make::component-components
				     (make::find-system 'loom))
			    :key #'make::component-name :test #'string-equal))
	 (patchFile (find "loom-patches" (make::component-components
					  patchModule)
			    :key #'make::component-name :test #'string-equal))
	 (binaryFileName    (make::component-full-pathname patchFile :binary))
	 (sourceFileName    (make::component-full-pathname patchFile :source))
         (sourceExistsP (probe-file sourceFileName))
         (binaryExistsP (probe-file binaryFileName)))

    (cond ((and sourceExistsP binaryExistsP)
           (if (< (file-write-date binaryFileName)
                  (file-write-date sourceFileName))
             (cond (compile-if-needed-p
                    (load (compile-file sourceFileName 
                                        :output-file binaryFileName)))
                   (source-if-newer-p
                    (load sourceFileName))
                   (t (load binaryFileName)))
	     (load binaryFileName)))
          (binaryExistsP
           (load binaryFileName))
          (sourceExistsP
           (if compile-if-needed-p
             (load (compile-file sourceFileName :output-file binaryFileName))
             (load sourceFileName)))
          (t (warn "Couldn't find a binary or a source file for Loom patches~%~
                    Binary Filename = ~A~%Source Filename = ~A" 
                   binaryFileName sourceFileName))) ))

;;; Patch 2-1-120    9/13/94
;;; Generate safer assertions for role fillers

;; patched below # 124

;;; Patch 2-1-121    9/13/94
;;; Take advantage of restriction hierarchy

(defun instance-satisfies-concept-features-p (concept instance currentType)
  ;; Return t if all features in the definition of "concept" are
  ;;    satisfied by "instance", either because they are implied by
  ;;    "currentType" or because they survived a feature probe;
  (let ((nonInheritedFeatures nil)
         assertedFeatures)
    (loop for ftr in (restrictions concept)
          unless (member ftr (restrictions currentType))
          do (push ftr nonInheritedFeatures))
    (loop for ftr in (comparisons concept)
          unless (member ftr (comparisons currentType))
          do (push ftr nonInheritedFeatures))
    (loop for ftr in (computed-features concept)
          unless (member ftr (computed-features currentType))
          do (push ftr nonInheritedFeatures))
    (or (null nonInheritedFeatures)
        (progn
          (multiple-value-setq (currentType assertedFeatures)
            (find-type&residue-features instance))
          ;; Tricky: The test function uses a lambda expression because
          ;;   SUBCONCEPT-P is a Macro.  Also, the order of the arguments
          ;;   is reversed!
          (loop for f in nonInheritedFeatures
                always
                (or (member f assertedFeatures 
                            :test #'(lambda (x y) (subconcept-p y x))) ;  TAR 9/12/94
                    (feature-is-satisfied-p f instance))))) ))

;;; Patch 2-1-122    9/13/94
;;; Fix get-asserted-role-fillers in patch #86.


;;; Patch 2-1-123    9/26/94
;;; Fix enumerated lists of real numbers.

(defun compute-quantum (list)
  ;; Situation: We are trying to combine interval values and need a quantum;
  ;;    If "list" contains only integers, then the quantum is 1 otherwise 0;
  (if (loop for item in list always (integerp item))
    1
    0))

(defmethod compute-union-of-lists
	   ((baseInterval INTERVAL-FEATURE) interval1 interval2)
  ;; Helping method for "compute-set-union";
  ;; This version computes the union of INTEGER intervals (for real 
  ;;    numbers, "quantum" should be "zero" instead of "one");
  ;; Note: "baseInterval" appears only because we need a discriminator;
  (union--interval interval1 interval2 (* (compute-quantum interval1)
                                          (compute-quantum interval2))) )

(defmethod specializes-classified-concept-p
	   ((interval1 INTERVAL-FEATURE) interval2 checkForEqualityFlag dontCheckPrimsFlag)
  ;; Return 't' if "interval1" specializes "interval2", or :equal if
  ;;    they are equivalent;
 #L:trace-spec (trace-values "specializes-classified-concept-p:" interval1 interval2)
  (when (or dontCheckPrimsFlag 
	    (eq (concept-is-below-counter (base-set interval2))
		*concept-is-below-pass-counter*))
    (typecase interval2
      (INTERVAL-FEATURE
       (when (subinterval-p (members interval1) (members interval2))
	 (return-t-or-equal
	   (= (length (members interval1))
	      (length (members interval2)))
	   (eq (base-set interval1) (base-set interval2))
	   (equal-intervals-p (members interval1) (members interval2)))))
      (otherwise
       ;; see if "interval1" specializes a numeric subset of "interval2":
       ;; note: numeric intervals dont specialize "allStrings" or "allSymbols" --
       ;;    they DO specialize "allConstants", but that is marked as already
       ;;    visited???;
       (let (collectedNumbers2)
	 (and (neq (members interval2) :infinite-set)
	      (setq collectedNumbers2
		    (loop for i in (members interval2)
			 when (numberp i)
			 collect i))
	      (subinterval-p
		(members interval1)
		(normalize-interval collectedNumbers2 
                                    (compute-quantum collectedNumbers2)))))))) )


(defmethod normalize-members-of-list ((baseInterval INTERVAL-FEATURE) members)
  ;; Generate normalized form for the segment members of "self";
  ;; Note: This works properly only for integers, not reals;
  (flet ((numeric-non-point-segment-p
	   (segment)
	   ;; Return t if the lower and upper bounds of "segment" are
	   ;;    numbers, and if "segment" is not an integer;
	   (and
	     (not (numberp segment))
	     (numberp (lower-bnd segment))
	     (numberp (upper-bnd segment)))))
    (let ((backwardSegment (loop for segment in members
				 when (and (numeric-non-point-segment-p segment)
                                           (> (car segment) (cdr segment)))
                                 return segment))
	  firstMember LastMember)
      (when backwardSegment
	(setq firstMember (lower-bnd (car (members baseInterval)))) 
	(setq lastMember (upper-bnd (car (last (members baseInterval)))))
	(cond
	  ((circular-p baseInterval)
	   ;; convert a backwards segment into two normal segments
	   (setq members
		 (loop for segment in members
		      append
		      (cond
			((or (not (numeric-non-point-segment-p segment))
			     (<= (car segment) (cdr segment)))
			 (list segment))
			(t
			 (list (cons firstMember (cdr segment))
			       (cons (car segment) lastMember)))))))
	  (t
	   (conditioning-error "Lower bound exceeds upper bound in the interval '~S'"
			       backwardSegment)))) 
      (normalize-interval members (compute-quantum members)) )))

;;; Patch 2-1-124    9/26/94
;;; Skip type checking, which can break on incomplete classified instances.
;;; Patch 2-1-125    9/28/94
;;; Don't save fillers of system defined roles.

(defun generate-role-filler-forms (instance)
  ;; Return a list pairing role names and values for non-empty
  ;;    roles asserted to "instance";
  ;; Roles are processed to be used by an add-value function;
  ;; KLUDGE: "censoredRoleNameList" contains a list of role names that we do
  ;;     not want to generate, ever!
  (let ((result nil)
        (instanceReference (if (consp (identifier instance))
                             (generate-instance-identifier instance t)
                             `',(generate-instance-identifier instance t)))
	(censoredRoleNameList '(name arity restrictions)))
    (loop for (name . nil) in (list-role-names&values instance )
          as role = (find-relation name)
	  unless (or (system-defined-p role)   ;  TAR 9/28/94
                     (member name censoredRoleNameList))
          do (if (relation-is-single-valued-p role)
               (push `(fset-value (get-instance ,instanceReference)
		                  ',name 
                                  ,(generate-filler 
                                    (car (get-asserted-role-fillers
					  instance role))))
                     result)
               (loop for v in (get-asserted-role-fillers instance role)
                     do (push `(fadd-value (get-instance ,instanceReference)
				           ',name
                                           ,(generate-filler v))
                              result))))
    result ))

;;; Patch 2-1-126    9/28/94
;;; Numerous Predicate generation related changes.

(defun form-n-ary-test (relationForm tupleForm &key relation)
  ;; Generate a query that returns t if "tupleForm" satisfies the
  ;;    relation "relationForm";
  (let* ((predicateSymbol
          (when relation
            (predicate-symbol relation)))
	 (useCompiledPredicateP
          (and predicateSymbol
               (or (get predicateSymbol :loom-compiled-predicate)
                   (and (justify-predicate-test-p relation)
                        (compile-predicate-test-code-p relation)))))
         (shortCircuitGenerator
          (and predicateSymbol
               (get predicateSymbol :loom-source-function)
               (symbolp (get predicateSymbol :loom-source-function))
               (get predicateSymbol :loom-source-function)))
         (shortCircuitTest
          (and predicateSymbol
               (get predicateSymbol :loom-source-predicate)
               (symbolp (get predicateSymbol :loom-source-predicate))
               (get predicateSymbol :loom-source-predicate))))
    (when (null relationForm)
      (setq relationForm (form-query-relation relation)))
    (flet ((form-apply-predicate ()
	     (let (applyPredicateForm)
	       (if useCompiledPredicateP
                 ;; apply compiled predicate to arguments:
                 (if shortCircuitTest
                   `(,shortCircuitTest ,@tupleForm)
                   `(funcall (or (get ',predicateSymbol :loom-compiled-predicate)
				 (compile-predicate-test-code-p ,predicateSymbol))
                             ,@tupleForm))
                 (progn
                   ;; generate value(s) of compiled function and test for equality:
                   (setq applyPredicateForm
                         `(,(or shortCircuitGenerator                                
                                predicateSymbol)
                           ,@(butlast tupleForm)))
                   ;; It is possible that "applyPredicateForm" does not have
                   ;;   a valid function call (if "relation" has a bad 
                   ;;   definition).
                   (unless (fboundp (car applyPredicateForm))   ; TAR 7/18/94
                     (grumble "Relation ~A doesn't have a usable definition!~%  ~
                               ~:*~A needs to be redefined to have a definition ~%  ~
                               that is computationally useful to Loom.  (Some ~
                               possible~%  problems are universal quantification ~
                               over open-world~%  relations or infinite sets)~%" 
                              relation)
                     (return-from form-apply-predicate nil))
                   (setq applyPredicateForm
                         (wrap-with-run-time-open-role-throw
                          applyPredicateForm
                          relation (first tupleForm)))
                   (if (relation-is-single-valued-p (symbol-value predicateSymbol))
                     `(equal
                       ,(first (last tupleForm)) 
                       ,applyPredicateForm)
                     `(member ,(first (last tupleForm))
                              ,applyPredicateForm :test #'equal))))))
	   (form-search-for-matching-tuple ()
	     ;; QUESTION: IS IT WORTH COMPILING OUT THE :single-valued TEST HERE???:
	     `(tuple-satisfies-relation-p
               (list ,@tupleForm) ,relationForm)))
      (if (and relation
	       (eq (completed-p relation) :sealed))
        ;; ELIMINATE THIS LET WHEN INTEGRITY CHECK IS ELIMINATED
        (let ((predicateSymbol (predicate-symbol relation)))
          (declare (special *undecidedRolePTable* *predicatesBeingCompiled*
                            *unsealedRelationPredicates* *codeObjectBeingSealed*))
          (unless (or (not (binary-p relation))
                      (compiled-generator-p relation)
                      (get predicateSymbol :loom-compiled-predicate)
                      (and (boundp '*predicatesBeingCompiled*)
                           (member relation *predicatesBeingCompiled*))
                      (and (boundp '*undecidedRolePTable*)
                           (assoc relation *undecidedRolePTable*)))
            (emit-classify-string "x")
            (throw :too-early :too-early))
          (if (primitive-n-ary-relation-p relation)
            (form-search-for-matching-tuple)
            (form-apply-predicate)))
        `(run-time-apply-predicate ,relationForm (list ,@tupleForm))) )))

;; seal-unsealed-concepts patched below #151
;; alert-relation-of-strict-or-default-fillers patched below #151
;; recompute-inherit-fillers-tables patched below #151

(defmethod help-seal-one-concept ((self TBOX-RELATION) resealSupersP)
  ;; Called by "seal-one-concept";
  ;; Situation: "self" is a relation which has been defined or redefined;
  ;; Recompute its role slots;
  ;; Note: Computed features of relations don't get sealed;
  (declare (special *unsealedRelationPredicates*))
  ;; call method which does different things for binary relations than
  ;;    for n-ary relations:
  (seal-relation self) 
  ;; Insure that slot-lookup computations are still valid:
  (when resealSupersP
    (loop for super in (all-super-concepts self)
	 do (pushnew :unsealed-predicate (system-attributes super))
            (pushnew super *unsealedRelationPredicates*))) )

;; N-ARY-RELATION.seal-relation  patched above
;; BINARY-RELATION.seal-relation patched below

(defmethod generator-predicate-p ((self BINARY-RELATION))
  ;; Return t is "self" is capable of acting as a generator of
  ;;    role fillers or function values;
  ;; CAUTION: "generator-predicate-p" cannot account for the generative
  ;;    abilities of a :satisfies feature (when "self" is not sealed, it
  ;;    may return nil even though a :satisfies exists that can generate
  ;;    instances);
  (flet ((relation-sealed-p (relation)
	   (declare (special *unsealedRelationPredicates*))
;	   (or (not (boundp '*unsealedRelationPredicates*))
;	       (not (member relation *unsealedRelationPredicates*)))
           (or (not (boundp '*unsealedRelationPredicates*))
               (not (member :unsealed-predicate (system-attributes relation))))
           ))
    
    (if (relation-sealed-p self) 
      (get (predicate-symbol self) :loom-source-function)
      (or (auxiliary-lambda-function self)
          (and (primitive-p self)
               (not (auxiliary-lambda-predicate self))
               (not (read-only-p self)))
          (case (defined-as self)
            (:inverse
             (and (primitive-p (inverse self))
                  (generator-predicate-p (inverse self))))
            (:composition
             (loop for c in (components self)
                   always (generator-predicate-p c)))
            (otherwise
             (loop for super
                   in (most-specific-concepts (all-super-concepts self))
                   thereis (generator-predicate-p super)))))) ))

(defun collect-bc-nonrecursive-logical-dependents (self)
  ;; Specialized helping function for "compute-closure-of-recursive-concepts";
  ;; Return a list of non-maintainable, non-recursive concepts selected
  ;;    from the union of non-primitive dependents of
  ;;    "self", non-primitive concepts that reference "self" within
  ;;    a :satisfies feature included in their definition, and
  ;;    concepts at or above consequents of "self";
  ;; Explanation: "self" has just been marked as recursive, and
  ;;    this search looks for dependents or consequents of "self" that
  ;;    might now be computed as recursive as well;
  (let (dependents)
    (flet ((push-dependent (dep)
	     (when (not (recursive-p dep))
	       (pushnew dep dependents))))
      (loop for dep in (dependents self)
	   do
	   (typecase dep
	     (TBOX-CONCEPT
	      (when (not (primitive-or-inverse-primitive-p dep))
		(push-dependent dep)))
	     (COMPUTED-FEATURE
	      (loop for c in (dependents dep)
		   unless (primitive-or-inverse-primitive-p c)
		   do (push-dependent c)))))
      (loop for dep in (conjuncts self)         ;  TAR 9/21/94
            when (super-concepts dep)  ; Don't collect BINARY-TUPLE or THING!
            do (push-dependent dep))
      (loop for con in (consequents self)
	   do
	   (push-dependent con)
	   (loop for superOfCon in (super-concepts con)
		unless (subconcept-p self superOfCon)
		do (push-dependent superOfCon)))
      dependents )))

;;; Patch 2-1-127    9/29/94
;;; Don't reverse the list!

(defun map-onto-cons (function cons)    ;  TAR 7/29/94
  (let ((trueListP t)
        (results nil))
    (labels ((map-onto-one-cons (function cons)
               (push (funcall function (car cons)) results)
               (cond ((null (cdr cons))
                      nil)
                     ((atom (cdr cons))
                      (setq trueListP nil)
                      (push (funcall function (car cons)) results))
                     (t (map-onto-one-cons function (cdr cons))))))
      (map-onto-one-cons function cons)
      (if trueListP
        `(list ,@(nreverse results))
        `(list* ,@(nreverse results))) )))

;;; Patch 2-1-128    10/20/94
;;; Make :collect and :set-of work with existential quantifiers

;; help-translate-collection-formula patched below (#132)

;;; Patch 2-1-129   11/4/94
;;; Handle non-integer 0 delimited intervals as a special case

(defun compute-successor-in-interval (baseInterval member)
  ;; Return a symbol representing the successor of "member" within
  ;;    the interval "baseInterval";
  ;; If "member" has no successor, return nil.
  (let* ((position (encode-set-member baseInterval member))
         (maximum (compute-interval-maximum baseInterval t))
         (successor
          (if (not-a-real-interval-p baseInterval)
	      (1+ position)		; integer or symbolic range
	      (if (zerop position)        ; floating point
		  LEAST-POSITIVE-DOUBLE-FLOAT
		  (* position #.(+ 1 DOUBLE-FLOAT-EPSILON))))))
    (when (or (not (integerp maximum))	; no upper bound
              (< position maximum))
      (decode-set-member baseInterval successor)) ))

(defun compute-predecessor-in-interval (baseInterval member)
  ;; Return a symbol representing the predecessor of "member" within
  ;;    the interval "baseInterval";
  ;; If "member" has no predecessor, return nil;
  (let* ((position (encode-set-member baseInterval member))
         (minimum (compute-interval-minimum baseInterval t))
         (successor
          (if (not-a-real-interval-p baseInterval)
	      (1- position)		; integer or symbolic range
	      (if (zerop position)        ; floating point
		  LEAST-NEGATIVE-DOUBLE-FLOAT
		  (* position #.(- 1 DOUBLE-FLOAT-EPSILON))))))
    (when (or (not (integerp minimum))	; no lower bound
              (> position minimum))
      (decode-set-member baseInterval successor)) ))


;;; Patch 2-1-130    11/9/94
;;; Fix get-instances for :asserted-p 

(defmethod asserted-instance-of-concept-p ((self T) concept)
  ;; Constants are asserted instances if they are in the local instances list;
  (member self (list-local-instances concept)))

(defmethod asserted-instance-of-concept-p ((self DB-INSTANCE) concept)
  ;; DB-INSTANCES are asserted instances if the justification in the
  ;;   conjuncts table indicates that they are;
  (let ((justification (cdr (assoc concept (conjuncts-table self)))))
    (and justification (assertion-p justification))))

(defmethod asserted-instance-of-concept-p ((self CLOS-INSTANCE) concept)
  ;; CLOS-INSTANCES are asserted instances if they were created as direct
  ;;   members of the concept;
  (eq concept (loom-concept self)))

(defmethod asserted-instance-of-concept-p ((self INSTANCE-WITH-CONCEPTS) concept)
  ;; INSTANCE-WITH-CONCEPTS are asserted instances if the concept appears
  ;;    in the list of dynamically asserted conjuncts;
  (member concept (dynamically-asserted-conjuncts self)) )

(defun get-instances (conceptOrName &key direct-p asserted-p)
  "Return a list of all instances that satisfy the concept indicated
by `conceptOrName'.  If `direct-p', return only those instances
that belong to the concept, but not to any of its subconcepts.  If
`asserted-p', then only return those instances directly asserted to
belong to the concept."
  (let* ((concept (get-concept conceptOrName))
         instances subConcepts)
    (when concept
      (ensure-visibility-of-updates)    ;  TAR 5/22/95
      (setq instances (generate-instances concept))
      (when asserted-p
        (setq instances
              (delete-if-not #'(lambda (i)
                                 (asserted-instance-of-concept-p i concept))
                             instances)))
      (when direct-p
        (setq subConcepts (get-subrelations concept :direct-p t))
        (when subConcepts
          (setq instances
                (loop for i in instances
                      unless (loop for sub in subConcepts
                                   thereis (has-instance-p sub i))
                      collect i)))))
    instances ))

;;; Patch 2-1-131    11/9/94
;;; Make Roles with restrictions of set-features print properly

(defmethod system-attributes ((self SET-FEATURE)) nil)

(defun generate-set-feature-description (setFeature)
  (if (eq (members setFeature) :infinite-set)
    (ecase (name (defining-concept setFeature))
      (THING "AllThings")
      (CONSTANT "AllConstants")
      (NUMBER "AllNumbers")
      (INTEGER "AllIntegers")
      (SYMBOL "AllSymbols")
      (STRING "AllStrings"))
    (generate-set-definition-string setFeature)) )

(defmethod print-object ((self ROLE) stream)
  #+:CLTL2(when *print-readably* (print-readably-error 'ROLE self))
  (let ((valueType (first (value-type self))))
    (format stream "|ROLE|(~A ~D ~D ~A)"
	    (name self)
	    (min-cardinality self)
	    (max-cardinality self)
            (cond ((typep valueType 'SET-FEATURE)
                   (generate-set-feature-description valueType))
                  ((name valueType))
                  (t valueType))) ))

(defmethod print-object ((self SET-FEATURE) stream)
  #+:CLTL2(when *print-readably* (print-readably-error 'SET-FEATURE self))
  (format stream "|FTR|~A" (generate-set-feature-description self)) )


;;; Patch 2-1-132    11/9/94
;;; Fix :collect to not remove duplicates in its subquery

;; patched form-retrieve-conjunctive-query in #205 below.
;; patched form-retrieve-query in #205 below
;; patched form-query-code in #205 below
;; patched help-translate-collection-formula in #205 below


;;; Patch 2-1-133    11/14/94
;;; Fix interpretation of unquoted set features in restrictions

(defun evaluate-restriction-subexpressions (expression definingConcept context)
  ;; Return a source restriction for which references to the relation
  ;;    and to instances have been evaluated;
  ;; If a new relation is generated, link it in as a depend-on of
  ;;    "definingConcept";
  ;; Caution: We DON'T evaluate any concept references, since the
  ;;    proper context for such evaluations occurs as late as possible
  ;;    during restriction conditioning;
  (let ((first (first expression))
	(second (second expression))
	(third (third expression))
	(tail (cdddr expression))
	evaluatedRelation)
    (ecase first
      ((:at-least :at-most :exactly)
       (when (consp third)
	 (setq evaluatedRelation (evaluate-expression third :relation))
	 (setq third evaluatedRelation)))
      ((:all :the :some)
       (when (consp second)
	 (setq evaluatedRelation (evaluate-expression second :relation))
	 (setq second evaluatedRelation))
       ;; evaluate instances in :one-of expressions:
       (when (consp third)
         (if (or (search-tree-p :one-of third)
                 (search-tree-p :through third))
           ;; Overly tricky: avoid generating concept for nested :one-of
           ;;    or :through:
	   (let ((*domainOfInstances*
                  (or (non-forcing-compute-range-of-relation second) ; RMM 2/8/93
                      (loom-constant THING))))
	     (declare (special *domainOfInstances*))
	     (setq third (evaluate-instance-references-in-set-expression third)))
           (progn             ; RMM 11/14/94
             (setq evaluatedRelation (evaluate-expression third :concept))
             (setq third evaluatedRelation)))))
      ((:filled-by :not-filled-by)
       (when (consp second)
	 (setq evaluatedRelation (evaluate-expression second :relation))
	 (setq second evaluatedRelation))
       ;; evaluate instance fillers:
       (let ((*domainOfInstances*
	      (or (non-forcing-compute-range-of-relation second) ; DGB 9/2/93
                    (loom-constant THING)))
	     fillers)
	 (declare (special *domainOfInstances*))
	 (when third				; avoid null list of fillers
	   (setq fillers (evaluate-instance-references (cons third tail)))
	   (setq third (first fillers))
	   (setq tail (rest fillers))))))
    (when evaluatedRelation
      (case context
	(:definition
	 (add-link depend-ons definingConcept evaluatedRelation))
	(otherwise
	 (add-link non-tbox-depend-ons definingConcept evaluatedRelation))))
    (cond
     ((null third)
      `(,first ,second))
     (tail
      `(,first ,second ,third ,@tail))
     (t
      `(,first ,second ,third))) ))


;;; Patch 2-1-134    11/30/94
;;; Fix :SET definitions for built-in types;

(defun define-constant-number&integer ()
  ;; Helping function for "initialize-set-features"
  ;; Introduce the concepts "Non-LOOM-Thing", "Constant", "Number",
  ;;    and "Integer" and intern them as instances;
  ;; Classify them immediately, to avoid trying to condition the already
  ;;    conditioned "defined-set-feature" installed by
  ;;    "initialize-set-features";
  (let ((fourConcepts
	  (list
	    (defconcept Non-LOOM-Thing
	      :characteristics (:perfect :backward-chaining)
              :predicate ((self) (not (or (typep self 'BASIC-INSTANCE)
					   (typep self 'CLOS-INSTANCE))))
	      :identifier Non-LOOM-Thing)
	    (defconcept Constant
	      :is-primitive Non-LOOM-Thing
              :partitions $CONSTANT-PARTITION$
	      :characteristics (:perfect :backward-chaining)
	      :predicate constant-p
	      :identifier Constant)
	    (defconcept Number
	      :is-primitive Constant
              :in-partition $CONSTANT-PARTITION$
	      :characteristics (:perfect)
	      :predicate numberp
              :existing-class-name Number
	      :identifier Number)
	    (defconcept Integer
	      :is-primitive Number
	      :characteristics (:perfect)
	      :predicate integerp
              :existing-class-name Integer
	      :identifier Integer))))
    (loop for c in fourConcepts
	 do (bind-identifier&predicate-symbol c :identifier (name c)))
    (loop for c in fourConcepts
	 do
         (setf (defined-as c) :set)     ; RMM 11/30/94
	 (condition&classify-subgraph c)
	 (post-uncompleted-concept c)
	 ;; because "c" was classified immediately, eliminate it
	 ;;    from *top-level-unclassified-concepts*:
	 (delf *top-level-unclassified-concepts* c)) ))

(defun define-symbol-string&character ()
  ;; Helping function for "initialize-set-features"
  ;; Define the built-in set concepts "Symbol", "String", and "Character";
  (let ((threeConcepts
         (list (defconcept Symbol
                 :is-primitive Constant
                 :in-partition $CONSTANT-PARTITION$
                 :characteristics (:monotonic :read-only)
                 :predicate symbolp
                 :existing-class-name Symbol
                 :identifier Symbol)
               (defconcept String
                 :is-primitive Constant
                 :in-partition $CONSTANT-PARTITION$
                 :characteristics (:monotonic :read-only)
                 :predicate stringp
                 :existing-class-name String
                 :identifier String)
               (defconcept Character
                 :is-primitive Constant
                 :in-partition $CONSTANT-PARTITION$
                 :characteristics (:monotonic :read-only)
                 :predicate characterp
                 :existing-class-name Character
                 :identifier Character))))
    ;; WHY "STRING" AND NOT THE OTHERS???:
    (loop for identifier in '(STRING)
          do (bind-identifier&predicate-symbol
	      (get-concept identifier)
	      :identifier identifier))
    (enable-classifier)				; classify and seal 
    (seal-network)				; built-in constant concepts
    (loop for c in threeConcepts      ; RMM 11/30/94
	  do (setf (defined-as c) :set))
    )
  (disable-classifier) )

(defun add-set-members-to-concept-index (self)
  ;; Helping function for "help-seal-one-concept";
  ;; Push set members for "self" onto its local instances slot unless
  ;;    the members are numeric;
  ;; QUESTION: DOES THIS FILL TOO MANY CONCEPTS (I.E., NOT JUST BASE SETS)?
  (let ((setFeature (defined-set-feature self))
	(constantP (subconcept-p self (loom-constant CONSTANT))))
    (when (and (eq (defined-as self) :set)
               (neq (members setFeature) :INFINITE-SET)       ; RMM 11/30/94
	       (not (subconcept-p self (loom-constant NUMBER))))
      (loop for m in (typecase setFeature
		       (SYMBOLIC-INTERVAL (symbols setFeature))
		       (otherwise (members setFeature)))
	    do
	    (cond
             (constantP
              (add-to-local-instances-index self m))
             ((classified-instance-p m)     ; RMM 3/12/93
              (when (null (conjuncts-table  m))	; RMM 4/27/92
                (post-non-analyzable-modified-instance m :retraction nil))
              (assert-conjunct m self :assertion))
             ((typep m 'INSTANCE-WITH-CONCEPTS)
              (assert-conjunct m self :assertion))))) )) 

;;; Patch 2-1-135    11/30/94
;;; Fix non-integers in interval feature!

(defmethod not-has-instance-p ((self INTERVAL-FEATURE) instance)
  ;; Return t iff "instance" does not belong to the interval "self";
  (or (not (numberp instance))          ; RMM 11/21/94
      (loop for segment in (members self)
            never (subsegment-p instance segment))
      (and (not (integerp instance))          ; RMM 11/21/94
           (subconcept-p (compute-defining-concept self)
			 (loom-constant INTEGER)))) )


(defun propagate-within&between-restrictions ()
  ;; Perform propagation within individual restrictions and
  ;;    between them, and then
  ;;    propagate restrictions to supers and subs;
  (declare (special *listOfLocalRestrictions*))
  (loop for res in *listOfLocalRestrictions*
       do
       (when (local-role-fillers res)
	 (let ((fillers (local-role-fillers res)))
	   ;; propagate filler count to lower bound:
	   (augment-local-lower-bound
	     res (length (local-role-fillers res)))	 
	   ;; infer enumerated set if filler count matches upper bound:
	   (when (eql (local-upper-bound res) 
		      (length fillers))
	     (unless (loop for vr in (local-value-restrictions res)
			  thereis
			  (typecase vr
			    (CONS
			     (and (eq (first vr) :one-of)
				  (set-equal-p (rest vr) fillers)))
			    (SET-FEATURE
			     (and (eql (compute-set-cardinality vr)
				       (length fillers))
				  (set-equal-p (generate-decoded-set-members vr)
					       fillers
					       :test #'equal)))  ; RMM 11/21/94
			    (UNARY-ENTITY
			     (let ((setFeature (defined-set-feature vr)))
			       (and setFeature
				    (eql (compute-set-cardinality setFeature)
					 (length fillers))
				    (set-equal-p (generate-decoded-set-members
						   setFeature)
						 fillers
                                                 :test #'equal))))))
	       (augment-local-value-restriction 
		 res `(:one-of ,@fillers))))))
       ;; for each min restriction on a composed relation, induce a min
       ;;    restriction on its first component:
       (let ((relation (local-relation res))
             resOnFirstComponent)
	 (when (and (eq (defined-as relation) :composition)
		    (null (local-qualification res))
		    (plusp (local-lower-bound res)))
           (multiple-value-bind (unqualifiedRelation qualification)          ; RMM 8/27/93
                                (compute-local-relation&qualification
                                 (first (components relation)) nil)
             (setq resOnFirstComponent
                   (loop for otherRes in *listOfLocalRestrictions*
                         when (and (eq (local-relation otherRes) unqualifiedRelation)
                                   (eq (local-qualification otherRes) qualification))
                         return otherRes))
             (when resOnFirstComponent
               (augment-local-lower-bound
                resOnFirstComponent
                1 nil)))))
       ;; propagate mins and fillers up, maxs, vrs, and non-fillers down:
       (loop for subRes in (local-subrestrictions res)
	    do (propagate-between-sub&super-restrictions subRes res))) )

;;; Patch 2-1-136    12/5/94
;;; Make equivalence generators for :collect and :set-of work!

(defun duplicate-free-generator-p (generatorTerm)
  ;; Return t if "generatorTerm" generates lists that are guaranteed to
  ;;    be free of duplicate values;
  ;; Note: The logic assumes that "generatorTerm" is a legal generator (otherwise,
  ;;    it will break if atoms appear in the wrong places);
  ;; TO DO: DETECTING CHAINS OF SINGLE-VALUED, DUPLICATE-FREE PREDICATES
  ;;    WOULD MAKE THIS EVEN SMARTER;
  (case (first generatorTerm)
    ((:previously :detects :undetects  )
     (setq generatorTerm (second generatorTerm)))
    (:same-as
     (setq generatorTerm
	   (if (question-mark-variable-p (second generatorTerm))
             (third generatorTerm)
             (second generatorTerm)))
     ;     (when (question-mark-variable-p generatorTerm)	; RMM 10/29/92
     ;       (return-from duplicate-free-generator-p t))
     (when (or (atom generatorTerm)	; equivalence between two variables, or
               (quoted-p generatorTerm))   ;    between a variable and a constant
       (return-from duplicate-free-generator-p t))))
  (let ((relation (first generatorTerm)))
    (cond
     ((question-mark-variable-p relation) nil)
     ((member relation '(:collect :set-of)) nil)        ;  TAR 12/5/94
     ((atom (second generatorTerm))
      (duplicate-free-predicate-p relation))
     (t
      (and (binary-p relation)
           (subconcept-p (implied-domain relation) (loom-constant COLLECTION))
           (role-is-single-valued-p relation)))) ))

;;; Patch 2-1-137    12/13/94
;;; Fix multiple value generation to work properly even with recursion.

(defun form-tuple-generator (relation tupleVars remainingGeneratorVars)
  ;; Return a form that generates a list of tuples belonging
  ;;    to "relation";
  (let ((predicateSymbol (predicate-symbol relation)))
    `(generate-tuples-in-query ,predicateSymbol
                               ,@(loop for tVar in tupleVars
		                       as i from 0
		                       collect
		                       (if (member tVar remainingGeneratorVars)
                                         nil    ; No value for generators
                                         tVar))) ))

(defun help-form-tuple-scan-layer 
     (generatorEntry candidateGeneratorVars filterQuery iterationType bodyOfIteration)
  ;; Called by "form-collection-query";
  ;; Return Lisp code that iterates over the tuple relation indicated
  ;;    in "generatorEntry", generating a filter that combines
  ;;    the bindings to domains in each tuple with the constraints
  ;;    in "filterQuery".  If "iterationType" is 'collect collect the
  ;;    "bodyOfIteration".  If "iterationType" is 'do inputs the results
  ;;    of the binding into the inner query form "bodyOfIteration";
  ;; Note: This logic mimics that in "form-layer-of-iteration";
  ;; Slightly tricky: "fillerQuery" may yield empty "filterCode";
  ;; Very tricky: The "dummyValue" is used to allow recursive generators to generate one
  ;;    level of unconstrained tuples in the body of the predicate code.  That requires
  ;;    the first call to the predicate code to have arguments that are not possible
  ;;    legal tuple members.
  (let* ((filterCode (when filterQuery (form-boolean-query filterQuery)))
	 (generatorTerm (generator-term generatorEntry))
	 (relation (first generatorTerm)) 
	 (tupleVars (rest generatorTerm))
	 (dummyValue '#.(gensym))
	 (generatorVars (intersection (remove-duplicates tupleVars)    ;  TAR 12/6/94
                                      candidateGeneratorVars))
	 (remainingGeneratorVars (copy-list generatorVars))
	 simpleDomainArgs simpleRangeArg tupleBindingCode tupleGeneratorCode)
    (flet ((form-ith-tuple-argument (i)
	     (if (< i (length simpleDomainArgs))
		 (nth i simpleDomainArgs)
		 simpleRangeArg)))
      ;; compute lisp code for each tuple argument:
      (multiple-value-setq (simpleDomainArgs simpleRangeArg)
	(translate-formula-arguments generatorTerm t))
      (setq tupleGeneratorCode
	(form-tuple-generator relation 
			      (and (member :directly-recursive
					   (system-attributes relation))
				   (append simpleDomainArgs 
					   (list simpleRangeArg)))
			       remainingGeneratorVars))
      (setq tupleBindingCode
	    (reorder-tuple-bindings
	      (loop for tVar in tupleVars
		   as i from 0
		   collect
		   (if (member tVar remainingGeneratorVars)
		       (prog1
			 `(setq ,tVar (,@(form-nth-operator i) tuple)) 
			 (delf remainingGeneratorVars tVar))
		       `(equal ,(form-ith-tuple-argument i)
			       (,@(form-nth-operator i) tuple))))))
      `(let ,(loop for gVar in generatorVars collect `(,gVar ',dummyValue))
	 (loop for tuple in ,tupleGeneratorCode
	      when (and
		     ,@tupleBindingCode
		     ,@(when filterCode `(,filterCode)))
	      ,iterationType ,bodyOfIteration)) )))

;; retrieve.lisp

(defun form-generator-code (variable generatorEntry &key closed-role-test-p)
  ;; Return three values:
  ;;    (1) Lisp code which computes the value of the generator term;
  ;;    (2) t iff values generated are necessarily free of duplicates;
  ;;    (3) t iff only a single value is generated (not in a list!);
  ;; Note: The return form generally contains LOOM-generated global variables;
  ;; Note: Binding the special variable *runTimeClosedRoleGeneratorP*
  ;;    signals "wrap-with-run-time-open-role-throw" inside of "form-n-ary-generator"
  ;;    that a run-time conditional throw must be inserted into the code;
  ;; TO DO: THE IMPLEMENTATION FOR :scanned-tuple-relation :hashed-tuple-relation
  ;;    MUST BE REWORKED TO HANDLE MV TUPLE SCANS;
  ;; TO DO: FIGURE OUT MORE PRECISELY WHEN THE WORLDTIME WRAPPER IS NEEDED!
  (let* ((generatorTerm (generator-term generatorEntry))
	 (agentTimeExpression (generator-agent-time-expression generatorEntry))
	 (worldTimeExpression (generator-world-time-expression generatorEntry))
	 (singleValueGeneratorP nil)
	 (query 
	   (case (generator-type generatorEntry)
	     (:role
	      (if closed-role-test-p
		  (let ((*runTimeClosedRoleGeneratorP* t))
		    (declare (special *runTimeClosedRoleGeneratorP*))
		    (form-role-generator-function variable generatorTerm))
		  (form-role-generator-function variable generatorTerm)))
	     ((:concept :computed-relation)
	      (translate-relational-formula 
		(butlast generatorTerm) :function))
	     (:equivalence
	      (setq singleValueGeneratorP t)
	      (translate-relational-formula
		(if (eq variable (first (rest generatorTerm)))
			  (second (cdr generatorTerm))
			  (first (cdr generatorTerm)))
		:function :dont-listify-p t))         ; TAR 9/1/93
	     ((:scanned-tuple-relation :hashed-tuple-relation)
	      (if (eq variable (first (last generatorTerm)))
		  (translate-relational-formula (butlast generatorTerm) :function)
                  ;(form-query-error "MV TUPLE SCAN NOT YET IMPLEMENTED")
                  (help-form-tuple-scan-layer 
                   generatorEntry (list variable) nil 'collect variable)))
	     ((:world-transition :becomes :ceases :detects :undetects)
	      ;; :WORLD-TRANSITION is TEMPORARY UNTIL MULTIPLE GENERATORS WORK!
	      (form-temporal-generator-function variable
                                                generatorTerm
						(generator-type generatorEntry)
                                                t)))))          ; TAR 9/2/93
    (when worldTimeExpression
      (setq query (wrap-with-worldTime-offset query worldTimeExpression)))
    (values
      (case agentTimeExpression
	(*agent-time* query)
	(otherwise (wrap-with-agent-time-offset query agentTimeExpression)))
      (or (member (generator-type generatorEntry)	
		  '(:world-transition :becomes :ceases))	; Always duplicate free!
	  (duplicate-free-generator-p generatorTerm))
      singleValueGeneratorP) ))

;; form-existential-query patched below;


;; query.lisp


;; tuples.lisp

(defun generate-tuples-in-query (relation &rest args)
  ;; Return a list of tuples that satisfy the n-ary relation "relation";
  ;; Compute the tuples from the compiled generation function attached to
  ;;    "relation"s predicate symbol;
  ;; If no such function can be found, create and attach a new generation function;
  (declare (dynamic-extent args))
  (apply (or (get (predicate-symbol relation) :loom-compiled-tuples-function)
             (compile-generate-tuples-code-p relation))
         args) )

(defun form-primitive-generate-tuples-code (relation)
  ;; Return a lambda expression of "args" which collects tuples that have been asserted
  ;;    for roles at and below the primitive n-ary role "relation";
  ;; If antecedent functions exist, add code which appends their computations
  ;;    to the fundamental computation;
  (let ((inputParameters (form-input-parameters relation :function))
	(outputParameter '?instanceN)
	directAssertionQueryBody queryBody *ignoredParameters*)
    (declare (special *ignoredParameters*))
    (multiple-value-bind (role&subRoles impliedBys inverseImpliedBys)
	(collect-subroles&antecedents relation)
      (declare (ignore inverseImpliedBys))
      (setq directAssertionQueryBody
	    `(append
	      ,@(loop for rel in role&subRoles
		      collect `(collect-directly-asserted-tuples
				,(predicate-symbol rel)))))
      (setq queryBody
	    (form-query-for-antecedents-function
	     inputParameters outputParameter impliedBys))
      (form-completed-predicate-code
       directAssertionQueryBody 
       queryBody
       (and (member :directly-recursive (system-attributes relation))
	    (append inputParameters '(?instanceN)))
       relation)) ))

;; compile-generate-tuples-code-p patched below:

(defun form-non-primitive-generate-tuples-code (relation)
  ;; The role "relation" is a non-primitive, n-ary relation;
  ;; Return a lambda expression of "args" that collects tuples from either a parent role
  ;;    of "relation" or a local :satisfies generator, intersects the tuples
  ;;    with those from other parent roles, and applies domain and range 
  ;;    restrictions and :satisfies tests to the tuples;
  (let ((inputParameters (form-input-parameters relation :function))
	(outputParameter '?instanceN)
	(satisfiesFeatures (compute-local-satisfies-features relation))
	directAssertionQueryBody queryBody *ignoredParameters*)
    (declare (special *ignoredParameters*))
    (setq queryBody
	  (form-query-for-generate-tuples-function
	   relation inputParameters outputParameter satisfiesFeatures))
    (when (null queryBody)
      (return-from form-non-primitive-generate-tuples-code nil))
    (unless (read-only-p relation)
      (setq directAssertionQueryBody
	    `(collect-directly-asserted-tuples
	      ,(predicate-symbol relation))))
    (form-completed-predicate-code
     directAssertionQueryBody 
     queryBody
     (and (member :directly-recursive (system-attributes relation))
	  (append inputParameters '(?instanceN)))
     relation) ))

(defun form-tuple-scan-layer 
       (generatorEntry candidateGeneratorVars filterQuery bodyOfIteration)
  ;; Called by "form-collection-query";
  ;; Return Lisp code that iterates over a tuple relation;
  ;; The main body of code is generated by "help-form-tuple-scan-layer";
  ;; This function borrows logic from "translate-relational-formula"
  ;;    to handle code that wraps layers around the inner code;
  (let (*outerCodeLayers* innerCode)
    (declare (special *outerCodeLayers*))
    (setq innerCode
	  (help-form-tuple-scan-layer 
	    generatorEntry candidateGeneratorVars filterQuery 'do bodyOfIteration))
    (if (null *outerCodeLayers*)
        innerCode
	(subst innerCode 'DUMMYBODY *outerCodeLayers*)) ))

(defun reorder-tuple-bindings (forms)
  ;; Very specific helping function for "form-tuple-scan-layer";
  ;; Reorder forms in "forms", placing "equal" forms middle or
  ;;    last, depending on whether or not they equate simple
  ;;    variables or formuli to the tuple arguments;
  ;; Tricky: This looks like a performance optimization, but it also insures
  ;;    that formuli aren't evaluated before their arguments are bound by
  ;;    placing all setq operations up front;
  (let (front middle back)
    (loop for f in forms
	 do (if (eq (first f) 'equal)
		(if (consp (second f))
		    (push f back)
		    (push f middle))                  ;  TAR 12/6/94
		(push f front)))                      ;  TAR 12/6/94
    (append front middle back) ))

;; optimize.lisp

(defun compute-optimal-generator-sequence 
       (query freeVariables outputVariables &key closed-generators-p)
  ;; Return a list of variable/generator records that specifies an
  ;;    optimal sequence for generating variable bindings for
  ;;    variables in "outputVariables";
  ;; Variables in "freeVariables" but not in "outputVariables" are
  ;;    existentially quantified variables whose use is optional (they
  ;;    may be needed to "bridge" from one output variable to another);
  ;; Generate query error if no ordering of generators exists that
  ;;    causes all variables to be bound;
  ;; If "closed-generators-p" is set, then only allow closed-world
  ;;    predicates to be generators, except when "closed-generators-p"
  ;;    equals :permit-open-roles, in which case we also permit roles
  ;;    to be generators;
  ;; Note: "compute-optimal-generator-sequence" must be applied to
  ;;	subqueries of "query" to optimize internally-quantified
  ;;	variables, i.e., those quantified by :forall, or embedded
  ;;	within :fail, :or etc.
  ;; Strategy:
  ;;    For each variable, compute a set of generator terms for it;
  ;;    Search for an optimal ordering of generator terms that causes all
  ;;       free variables to be bound;
  ;;    Truncate the final generator sequence to the shortest
  ;;       sequence that binds all output variables (thus permitting
  ;;       the code generator to generate filter code rather than
  ;;       nested loops to process the remaining free variables);
  (declare (special *finalGenerators* *queryPicture* *codeObjectBeingSealed*))
  (let ((agentTimeExpression (current-agent-time-expression))
	vGR badVariables
	(*freeVariables* freeVariables)
	(*closedGeneratorsOnlyP* closed-generators-p)
	*variable/generatorsTable* *bestGeneratorSequence* *bestCost*)
    (declare (special *freeVariables* *closedGeneratorsOnlyP* 
		*variable/generatorsTable* *bestGeneratorSequence* *bestCost*))
    (loop for var in freeVariables
	  do
	  (setq vGR (collect-generators-for-variable
		     var query agentTimeExpression))
	 (when (and (null (generator-entries vGR))
		    (null (domain-generator vGR)))
	   ;; return failure:
	   (discard-VGRs&unused-generator-entries
	    *variable/generatorsTable* nil)
	   (if (and closed-generators-p
		    (neq closed-generators-p :permit-open-roles))
	       ;; avoid error, because we may retry with after
	       ;; relaxing the closure restriction:
	       (return-from compute-optimal-generator-sequence nil)
;; CONSTANT DOMAINS ARE THE MOST LIKELY SOURCE OF MISSING GENERATOR:
;	       (form-query-error "Can't generate bindings for the variable ~S ~
;                                 because~%   ~S is universally quantified ~
;                                 and all generator expressions ~
;                                 for ~S are open world" var var var)
	     (form-query-error "Can't generate bindings for the variable ~S.~%~
                                  Possible causes are~% ~
                o  ~S is universally quantified and all generator expressions~%    ~
                   for ~S are open world~% ~
                o  All generators found for ~S are constant concepts like~%    ~
                   NUMBER or STRING, which cannot be used."
				 var var var var)))
	 (push vGR *variable/generatorsTable*))
    (search-for-best-generator-sequence nil nil 0 1)
    ;; truncate by eliminating trailing (leading before reversal)
    ;; non-output variables.
    ;; TRICKY:  SCANNED-TUPLE-GENERATORS CAN BIND OUTPUT VARIABLES IN
    ;;    ADDITION TO A NON-OUTPUT VARIABLE THAT THEY ARE INDEXED UNDER
    ;;    IN *bestGeneratorSequence*:
    (loop for tail on *bestGeneratorSequence*
	  when (or (member (caar tail) outputVariables)
                   (and (eq (generator-type (cdar tail)) :scanned-tuple-relation)       ;  TAR 12/8/94
                        (loop for var in (cdr (generator-term (cdar tail)))
                              thereis (member var outputVariables)))) 
	  do (setq *bestGeneratorSequence* tail)
	     (return nil))
    ;; reverse so first generators appear at the head of the list:
    (setq *bestGeneratorSequence*
	  (nreverse *bestGeneratorSequence*))
    (when (setq badVariables
		(loop for pair in *bestGeneratorSequence*
		      when (eq (car (generator-term (cdr pair))) *thing*)
		      collect (car pair)))
      (complain "~&Performance Warning: Query scans the entire context to ~
                 generate~%   bindings for the variable~P~{ ~S~^,~} found ~
                 in the query~%~3@T~S~%"
		(length badVariables) badVariables *queryPicture*)
      (when (boundp '*codeObjectBeingSealed*)
	(complain "Warning occurred while sealing the relation ~S~%."
		  *codeObjectBeingSealed*)))
    ;; record best generator sequence so that it can be used to eliminate:
    ;;    terms from filter code: 
    (setq *finalGenerators* *bestGeneratorSequence*)
    (discard-VGRs&unused-generator-entries
      *variable/generatorsTable* *bestGeneratorSequence*)
    ;; return best generator sequence:
    (when (null *bestGeneratorSequence*)
      (form-query-error
	"Can't find a way to generate bindings for all query variables."))
    *bestGeneratorSequence*))

;;; Patch 2-1-138    12/19/94
;;; Fix delete-concept to work properly with mutual dependence;


(defun delete-concept (conceptOrName &key type delete-merged-concepts-p)
  ;; Look for a concept with type "type";
  ;; If multiple concepts were found, they are all deleted iff
  ;;    "delete-merged-concepts-p" is set;
  ;; If dependent concepts exist, ask the user whether each one should be deleted;
  ;; Remove the concept's name from the symbol table and return the deleted concept;
  ;; CAUTION: SUBCONCEPTS OF "concept" DON'T GET RECLASSIFIED;
  (let ((concept
	  (coerce-to-concept conceptOrName
			     :concept-or-relation type
			     :unmerge-concept-p (not delete-merged-concepts-p)
			     :revise-concept-p t))
        (alreadyVisited nil))
    (labels ((help-delete-concept (c)
             (when (member c alreadyVisited)
               (return-from help-delete-concept nil))
             (push c alreadyVisited)
             (loop for dep in (append (dependents c) 
				      (non-tbox-dependents c))
	           when (and (typep dep 'TBOX-CONCEPT)
			     (not (member :garbage-concept (system-attributes dep)))
                             (neq dep c)
			     (not (member dep alreadyVisited)))
                   do (if (y-or-n-p "Delete dependent ~S? " dep)
	                (help-delete-concept dep)
			(progn (inform "Aborting destruction of ~A.~%" concept)
			       (delf *top-level-unclassified-concepts* concept)
			       (condition&classify-subgraph concept)
			       (return-from delete-concept nil))))
             ;; eliminate "depend-ons" links in one direction:
             (loop for dep in (depend-ons c)
	           do (delf (dependents dep) c))
             (loop for dep in (non-tbox-depend-ons c)
	           do (delf (non-tbox-dependents dep) c))
             (when (typep c 'BINARY-RELATION)
               (loop for i in (dependent-instances c)
	             do (forget-all-about i)))
             ;; since we've already reinitialized "c", we call "unlink..."
             ;;    to finish reclaiming it:
             (when (classified-p c)
               (initiate-revise-subgraph c :dont-post-concept-p t))
             (unlink-classifiable-object c)
             (delf *top-level-unclassified-concepts* c)
             (delf *top-level-unsealed-concepts* c)
	     ))

      (cond ((null concept)
             nil)
            ((consp concept) 
             (loop for c in concept
                   collect (delete-concept c :type type)))
            (t
             (help-delete-concept concept)
             (setq *top-level-uncompleted-concepts*
                   (delete-if #'discarded-p *top-level-uncompleted-concepts*))
             ;; possibly we have eliminated undefined concept, and can now classify:
             (classify&complete-all-concepts)
	     (list concept) )) )))


;;; Patch 2-1-139    12/30/94
;;; Improve warning message for sealing!

(defun compile-generate-tuples-code-p (relation)
  ;; Ensure that the generation function for "relation" has been formed, compiled,
  ;;    and stored on the property list of "relation";
  ;; Return t if that attempt was successful;
  (let ((*codeObjectBeingSealed* relation))     ;  TAR 12/30/94
    (declare (special *codeObjectBeingSealed*))
    (let ((symbol (predicate-symbol relation))
          (generateCode
	   (if (primitive-p relation)
	     (form-primitive-generate-tuples-code relation)
	     (form-non-primitive-generate-tuples-code relation))))
      (when generateCode
        (setf (get symbol :loom-source-tuples-function) generateCode)
        (setf (get symbol :loom-compiled-tuples-function)
	      (compile nil generateCode))) )))

;;; Patch 2-1-140    12/30/94
;;; Fix unmerging problems;

(defun bottom-theory-p (contextOrName)
  ;; Situation: "contextOrName" is either a symbol or a context object;
  ;; Return T if "contextOrName" refers to the bottom theory;
  (if (symbolp contextOrName)
    (eq contextOrName 'BOTTOM-THEORY)
    (eq (name contextOrName) 'BOTTOM-THEORY)))

(defmacro within-context (contextOrName &body body)
  "Execute `body' with context temporarily set to `contextOrName'."
  (let ((contextVar (gensym "CONTEXT-"))
	(savedContext (gensym "SAVED-")))
    `(let ((,contextVar ,contextOrName)
	   (,savedContext (cc)))
       (unless (bottom-theory-p ,contextVar)
         (change-context ,contextVar)
         (unwind-protect
           (progn ,@body)
           (change-context ,savedContext))) ) ))

(defun unmerge-concepts (concept &key reclassify-except)
  ;; Unmerge the multiple concept definitions for the concept "concept";
  ;; All of the resulting concepts are revised;
  ;; If "reclassify-except" is non-nil, all of them are reclassified
  ;;    (only if they were classified before) except the one whose name
  ;;    is "reclassify-except"
  ;; Note: In the case that "concept" has only a single source
  ;;    definition (which must match "reclassify-except"), "unmerge-concepts"
  ;;    just revises "concept";
  ;; TO DO: ADD CODE TO UNMERGE MULTIPLY-INTERNED CONCEPTS!!!
  ;;    (TEST: IF "predicate-symbols" IS A LIST)
  (when (member concept (list *Thing* (loom-constant BINARY-TUPLE)
			    (loom-constant N-ARY-TUPLE)))
    (warn "You may not unmerge concepts which have merged with ~S~%"
	  concept)
    (return-from unmerge-concepts nil))
  (let* ((wasClassified (classified-p concept))
	 (*normalForm* (when (member :dnf (system-attributes concept))
			 :dnf))
	 otherConcepts
	 unmergedConcepts)
    (declare (special *normalForm*))
    (setq otherConcepts
	  (loop for defn in (cdr (source-definitions concept))
		as context = (if (getf (cdr defn) :context)
			         (coerce-to-context (getf (cdr defn) :context))
			         *context*)                  ;  TAR 12/30/94
		and id = (or (getf (cdr defn) :identifier) (car defn))
	        collect
		(let (c)
		  (within-context context
		    (setq c (create&parse-concept
			     defn (concept-or-relation concept)
			     context))
;                    (setf (context c) context)          ;  TAR 12/30/94
		     ;; TRICKY: The following test MUST use "concept", not "c";
		    (when (eq (find-instance id :no-warning-p t) concept)  ; tar 6/28/93
		      (unintern-object id :instances context)))
		  ;; force other concepts to use :dnf normal form
		  (when (eq *normalForm* :dnf)
		    (addf (system-attributes c) :dnf))
		  c)))
    (setq *normalForm* nil)
    ;; eliminate all but the first definition from "concept"
    (setf (cdr (source-definitions concept)) nil)
    (setq unmergedConcepts
	  (cons (initiate-revise-subgraph concept) otherConcepts))
    ;; force revision of any stragglers not caught by "initiate-revise-subgraph"
    ;;    (only happens if they were previously unclassified);
    (loop for dep in (dependents concept)
	 do (revise-one-concept dep))
    ;; force revision of any stragglers not caught by "initiate-uncomplete-subgraph"
    ;;    (happens if they were previously uncompleted):
    (loop for dep in (non-tbox-dependents concept)
	 do (uncomplete-sublattice dep))
    (when (and reclassify-except
	       wasClassified)
      ;; reclassify unmerged concepts except the one with
      ;; name = "reclassify-except"
      (loop for c in unmergedConcepts
	   when (neq (name c) reclassify-except)
	   do (condition&classify-subgraph c)))
    (emit-classify-string "U") 
    unmergedConcepts ))

;;; Patch 2-1-141    2/2/95
;;; Make :collect and :set-of work inside concept definitions

(defun collect-concepts-referenced-in-query (query context &key predicate-p)
  ;; Helping function for "condition-one-computed-feature";
  ;; Find or create a concept or relation for each symbolic reference
  ;;    within "query";
  ;; Return list of concepts and relations referenced in "query";
  ;; TO DO: FIX :all, :some, :the, :at-least, ... SO THAT THEY ALLOW ARBITRARY
  ;;    EXPRESSIONS AS ARGUMENTS INSTEAD OF JUST SYMBOLIC REFS;
  (let ((savedContext *context*)		; DGB 4/26/91
	result)
    (labels 
      ((collect-concepts-in-subqueries (subQueries predicateP)
	 (loop for subQ in subQueries
	       do (help-collect-concepts-in-query subQ predicateP)))
       (collect-concepts-in-about-clause (subQueries predicateP)
	 (loop for subQ in subQueries
	       do
	       (setq subQ (list-of subQ))
	       (if (keywordp (first subQ))
                 (help-collect-concepts-in-query subQ predicateP)
                 (pushnew 
                  (evaluate-symbolic-reference
                   (first subQ)
                   (if (rest subQ) :relation :concept))
                  result))))		 
       (help-collect-concepts-in-query (expression predicateP)
	 (when (or (atom expression)
		   (quoted-p expression))
	   (return-from help-collect-concepts-in-query nil))
	 (let* ((operator (first expression))
	        (operands (rest expression))
                (keywordOperator (validate-keyword operator :no-error-p t)))    ; RMM 5/21/93
	   (cond
            ((keywordp keywordOperator)
             (setq operands
                   (case keywordOperator
                     ((:and :or :not :fail :implies)
                      (collect-concepts-in-subqueries operands t))
                     ((:exists :forall :collect :set-of)
                      (help-collect-concepts-in-query (second operands) t))
                     (:about
                      (let (*insideAboutP*)
                        (declare (special *insideAboutP*))
                        (collect-concepts-in-about-clause (cdr operands) t)))
                     ;; FIX HERE:
                     ((:at-least :at-most :exactly)
                      (pushnew
                       (evaluate-symbolic-reference (second operands) :relation)
                       result))
                     ;; FIX HERE ALSO:
                     ((:all :some :the)
                      (pushnew
                       (evaluate-symbolic-reference (first operands) :relation)
                       result)
                      (pushnew
                       (evaluate-symbolic-reference (second operands) :concept)
                       result))
                     (:one-of operands)
                     ((:filled-by :not-filled-by)
                      (pushnew
                       (evaluate-symbolic-reference (first operands) :relation)
                       result))
                     ;; FIX HERE ALSO
                     (:same-as
                      (if (boundp '*insideAboutP*)
                        (progn
                          (pushnew
                           (evaluate-symbolic-reference (first operands) :relation)
                           result)
                          (pushnew
                           (evaluate-symbolic-reference (second operands) :relation)
                           result))
                        ;; top-level :same-as
                        (collect-concepts-in-subqueries operands nil)))
                     ((:at-world-time :at-world-time+ :at-world-time-	; TAR 4/16/93
		       :holds-at :holds-after :holds-before :begins-at :ends-at) ; TAR 5/26/93
                      (collect-concepts-in-subqueries (cdr operands) t)) ; Skip time argument
                     ((:becomes :ceases :persists-forward :persists-backward)	; TAR 5/5/93
                      (collect-concepts-in-subqueries operands t))
                     (otherwise
                      (conditioning-error "Illegal keyword ~S in query" keywordOperator)))))
            ((symbolp operator)
             (pushnew
              (evaluate-symbolic-reference
               operator
               (if (and predicateP (null (cdr operands)))
                 :concept
                 :relation))
              result)
             (collect-concepts-in-subqueries operands nil))
            (t
             (conditioning-error "Illegal symbol ~S in query" operator))))))
      (when (neq context savedContext)
	(change-context context))
      (help-collect-concepts-in-query query predicate-p)
      (when (neq context savedContext)
	(change-context savedContext))
      result )))

;;; Patch 2-1-142    2/7/95
;;; Fix problem with incoherence popping up in the middle of this function

(defun process-default-assertion-queue (queue)
  ;; Situation: "queue" contains a list of all instances which
  ;;    MAY have defaults that can be activated;
  ;; Activate defaults attached to instances in "queue" which
  ;;    don't conflict with existing truth values;
  ;; Note: The slots "active-default-concepts" and "inactive-defaults"
  ;;    are used only within this function;  The slot "active-default-features"
  ;;    is also used by "compute-residue-features-p";
  (let (modificationSummary repostToSameQueueP defaults)
    (flet ((collect-default-rules (instance)
             (let ((type (db-type instance))
                   newDefaults)
               (loop for default in (default-features type)
                    unless
                    (or (member default (active-default-features modificationSummary))
                        (member default (inactive-defaults modificationSummary)))
                    do
                    (if (detect-default-conflict-p default instance)
                        (push default (inactive-defaults modificationSummary))
                        (progn
                          (push default (active-default-features modificationSummary))
                          (push default newDefaults))))
               (loop for default in (default-concepts type)
                    unless
                    (or (member default (active-default-concepts modificationSummary))
                        (member default (inactive-defaults modificationSummary)))
                    do
                    (if (detect-default-conflict-p default instance)
                        (push default (inactive-defaults modificationSummary))
                        (progn
                          (push default (active-default-concepts modificationSummary))
                          (push default newDefaults))))
               newDefaults)))
    (loop for instance in queue
         when
         (and (setq modificationSummary (modification-summary instance))
              (eql (queue-level modificationSummary) $DEFAULT-ASSERTION-Q$))
         do
         (change-to-world-of-instance instance)
         (cond
           ((incoherent-instance-p instance)
            (abandon-recognizing-incoherent-instance instance))
           ((not (or (features-analyzed-p modificationSummary)
                     (analyze-features-p instance $DEFAULT-ASSERTION-Q$)))
            ;; "instance" is skipping rematch at all queue levels:
            (unpost-instance instance))
           (t ;; first, reclassify everything in default mode, allowing
              ;;    closed-world classification to *precede* inheritance of
              ;;    default features:
              (recompute-asserted-instance-type-p instance)     ; RMM 3/17/94
	       ;; Could have become incoherent during recomputation of type.
	      (when (incoherent-instance-p instance)             ; TAR 2/7/95
		(abandon-recognizing-incoherent-instance instance)
		(return-from process-default-assertion-queue nil))
              (when (setq defaults (collect-default-rules instance))
                (loop for default in defaults
                     do (apply-default default instance)))
	      ;; Could have become incoherent during application of defaults.
	      (when (incoherent-instance-p instance) ; TAR 3/28/00
		(abandon-recognizing-incoherent-instance instance)
		(return-from process-default-assertion-queue nil))
              (when (null repostToSameQueueP)
                ;; we are leaving the default assertion queue -- replant
                ;;    bombs on default hits and misses;
                (loop for f in (default-feature-hits modificationSummary)
                     do (monitor-feature instance f t))
                (loop for f in (default-feature-misses modificationSummary)
                     do (monitor-feature instance f t))
                (setf (default-feature-hits modificationSummary) nil)
                (setf (default-feature-misses modificationSummary) nil))
              (setq repostToSameQueueP
                    (recompute-asserted-instance-type-p instance))
	       ;; Could have become incoherent during recomputation of type after defaults.
	      (when (incoherent-instance-p instance) ; TAR 3/28/00
		(abandon-recognizing-incoherent-instance instance)
		(return-from process-default-assertion-queue nil))
              (when (null repostToSameQueueP)
                ;; we are leaving the default assertion queue -- replant
                ;;    bombs on default hits and misses;
                (loop for f in (default-feature-hits modificationSummary)
                     do (monitor-feature instance f t))
                (loop for f in (default-feature-misses modificationSummary)
                     do (monitor-feature instance f t))
                (setf (default-feature-hits modificationSummary) nil)
                (setf (default-feature-misses modificationSummary) nil))                 
              (cond
                (repostToSameQueueP
                 (repost-instance
                   instance $DEFAULT-ASSERTION-Q$ modificationSummary))
                ((incoherent-instance-p instance)
                 (abandon-recognizing-incoherent-instance instance))
                ((neq (original-type modificationSummary) (db-type instance))
                 (detonate-type-bombs-on-new-conjuncts
                   instance (db-type instance) (strict-db-type instance))
                 (repost-instance instance $ACT-ON-Q$ modificationSummary))
                (t
                 ;; for checking detonation, catch possibility that type of "instance" has
                 ;;    not changed, but probe made by another instance failed, and hence
                 ;;    bomb was attached to "instance" in the middle of the match cycle:
                 (detonate-type-bombs-on-new-conjuncts
                   instance (db-type instance) (strict-db-type instance))
                 (unpost-instance instance)))))) )))


;;; Patch 2-1-143    2/8/95
;;; Make this work properly to recognize instances that get demoted on default queues.

(defun rerecognize-instances ()
  ;; Recompute the TYPEs of all db-instances whose TYPEs have become
  ;;    invalid, and generate any appropriate side-effects;
  ;; Nothing happens if *retraction-queue* is empty;
  ;; First, down-grade (make-more-general) the TYPEs of instances for
  ;;    which propositions have been retracted, and withdraw support from
  ;;    adjacent instances;
  ;; Next, upgrade the TYPEs of instances which have been downgraded, or
  ;;    for which propositions have been asserted -- upgrading calls
  ;;    the pattern matcher;
  ;; Note: The initial entries onto the queues spring only from the functions
  ;;    "post-modified-instance" and "post-non-analyzable-modified-instance";
  ;; Comment: A goto :restart at the end of a cycle can happen for lots of
  ;;    different reasons: During matching
  ;;    - a skolem instance was generated;
  ;;    - a new tbox concept was generated;
  ;;    - something got marked incoherent, either because of an asserted conjunct,
  ;;         or because of propagating a strict conjunct, and we want to recompute
  ;;         its type (to make the type computation more deterministic);
  ;;    - a new concept was generated, and instances of its parent
  ;;         concepts were reinitialized;
  (let (;(savedWorld *world*)
        )
    (prog ()
	  :restart
	  (repeatedly-process-queue
	    $STRICT-RETRACTION-Q$ #'process-strict-retraction-queue)
	  (repeatedly-process-queue
	    $STRICT-ASSERTION-Q$ #'process-strict-assertion-queue)
	  (when (aref *match-queues* $STRICT-RETRACTION-Q$) (go :restart))
	  (let ((*defaultModeP* t))
	    (repeatedly-process-queue
	      $DEFAULT-RETRACTION-Q$ #'process-default-retraction-queue)
            (process-closed-world-queue         ; RMM 3/18/94
             (aref *match-queues* $DEFAULT-ASSERTION-Q$))
	    (repeatedly-process-queue
	      $DEFAULT-ASSERTION-Q$ #'process-default-assertion-queue) )
	    (when (or (aref *match-queues* $STRICT-RETRACTION-Q$)
		      (aref *match-queues* $DEFAULT-RETRACTION-Q$))
	      (go :restart))
	  )
;; PHASING OUT WORLDS CODE:
;    (change-world savedWorld)
    ))

;;; Patch 2-1-144    2/14/95
;;; Make CLOS class print out respond to :trace-clos feature.

(defun define-clos-class (concept)
  ;; Define or redefine a CLOS class corresponding to "concept" and return
  ;;    the class;
  ;; The class's direct supers are those computed for "concept"
  ;;    along with other specified non-shadowing classes;
  ;; The class's slots are those computed for "concept" along
  ;;    with a slot that points back to "concept";
  ;; Certain slots may have initforms which evaluate to the
  ;;    fillers of corresponding roles of "concept";
  (when (member :existing-class (system-attributes concept))
    ;; warn if the CLOS class "(clos-class-name concept)" does not exist;
    (let ((className (clos-class-name concept)))
      (when (not (find-class className nil))
        (complain "The concept ~S specifies that a CLOS class with name~%
~S must already exist, but it doesn't."
                  (name concept) className))
      (return-from define-clos-class nil)))
  (let (classDefinition class)
    (loop for c in (clos-shadowed-super-concepts concept)
         when (null (find-class (name c) nil))
         do (define-clos-class c))
    (setq classDefinition (form-class-definition concept))
    #L:trace-clos (pprint classDefinition *trace-output*)
    (emit-classify-string "C")
    ;; define or redefine a CLOS class:
        ;; MAF 9/12/93: In CMU CL, evaluation the class definition returns an object in the CMU CL
        ;; type system, not a CLOS class, we have to get that one in a second step. Isn't that
        ;; a grind?
    #+:CMU (setq class (CLOS::FIND-CLASS (CL:CLASS-NAME (eval classDefinition))))
    #-:CMU (setq class (eval classDefinition))
      ;; MAF 7/12/93. CLOS:MAKE-INSTANCE can only be called with
      ;; names of classes, not with class objects.
    #+:CMU (setf (loom-concept (make-instance (CLOS::CLASS-NAME class))) concept)
    #-:CMU (setf (loom-concept (make-instance class)) concept) ; was CLOS::class-prototype TAR 12/15/92
    class ))

;;; Patch 2-1-146    3/8/95
;;; Make this work more reliably when not called from save-context!

(defun generate-instance-identifier (instance referenceP)
  ;; Returns an identifier to use when referencing "instance";
  ;; "referenceP" indicates that "instance" is being referred to when
  ;;     generating a description of some other instance; Otherwise,
  ;;     we are generating a description of "instance";
  ;; If "instance" has a user-supplied identifier, then return it,
  ;; When "instance" is anonymous, we:
  ;;    - return a synthetic identifier if we are saving to a file, otherwise
  ;;    - return nil if "referenceP" is nil, otherwise
  ;;    - return "instance" so that users see something unique to "instance";
  ;; When saving an anonymous instance:
  ;;    Check to see if this instance has already been referenced
  ;;    (it will then be on the "*anonymousClosIdentifierAlist*").  If so,
  ;;    then return the appropriate identifier.
  ;;    If it is not on this list, then create a new identifier to use.
  (declare (special *anonymousClosIdentifierAlist* *namedClosInstances*))
  (let ((id (identifier instance)))
    (cond
     ((boundp '*namedClosInstances*)	; Saving to a file.
      (if (consp id)				; its anonymous
        (let ((bindingId (assoc instance *anonymousClosIdentifierAlist*)))
          (if bindingId
            (cdr bindingId)
            (let ((newId (gentemp "?CLOS-")))
              (push (cons instance newId) *anonymousClosIdentifierAlist*)
              newId)))
        (if (eq instance (evaluate-identifier-locally id :INSTANCES *context*)) ; Local
          (progn
            (pushnew (cons instance id) *namedClosInstances* :key #'car)
            id)
          (generate-reference-name instance))))
     ((listp id)                        ; its anonymous
      ;; "(identifier instance)" is nil or a list of anonymous instances
      (if referenceP instance (gentemp "?CLOS-")))  ; TAR 3/24/93
     ((eq instance (evaluate-identifier-locally id :INSTANCES *context*))   ; Local
      id)
     (t (generate-reference-name instance))) ))

;;; Patch 2-1-147    3/8/95
;;; Add fset-values and fget-values

(export '(fset-values fget-values))

(defun fset-values (instance roleOrName fillers)
  "Replace the current value of the role `roleOrName' on the instance `instance' by
`fillers'.  Faster than `set-value' because there is NO error checking."
  (let ((role (get-relation roleOrName))
	*dontDetectTypeClashP*)
    (declare (special *dontDetectTypeClashP*))	; disable interior range check 
    (fclear-value instance role)
    (cond
     ((null fillers)				; fast exit if just clearing the fillers
      nil)
     (t ;; logic is borrowed from "assert-list-of-role-fillers":
      (loop for f in fillers
	    do (assert-role-filler instance role f :assertion))
      ;; insure that the order of fillers is preserved by clobbering
      ;;    the newly-asserted (but reversed) list of fillers:
      (set-slot-value instance role fillers))) ))



;;; Patch 2-1-148    3/17/95
;;; Make concept redefinitions work properly when they affect strict fillers;

(defmethod initialize-one-instance ((instance DB-INSTANCE) &key monotonic-p)
  ;; Helping method for "initialize-db-types-in-context" -- do everything
  ;;    described in "reinitialize-all-db-types" to "instance";
  (when (discarded-instance-with-histories-p instance)
    (return-from initialize-one-instance nil))
  (let ((modificationSummary (find-or-create-modification-summary instance)))
    ;; don't reinitialize if "instance" is already on a match queue;
    (when (queue-level modificationSummary)
      (return-from initialize-one-instance nil))
    (if monotonic-p
	;; note: if default matching is in progress, this posts to the
	;;    DEFAULT assertion queue:
	(post-non-analyzable-modified-instance instance :assertion (default-mode-p))
	(unless (never-before-matched-p modificationSummary)
	  (remove-all-role-bombs instance)
	  (deactivate-all-bombs-at-originator instance)
	  (post-non-analyzable-modified-instance instance :retraction (default-mode-p))
	  ;; withdraw explicitly because we mark it "never-before-matched-p":
          (withdraw-all-strict-role-fillers instance)
	  (withdraw-defaults instance)
	  ;; eliminate features that might reference redefined concepts:
	  (setf (residue-features instance) nil)
	  (withdraw-unsupported-forward-inferences instance :all-p t)
	  (setf (never-before-matched-p modificationSummary) t))) ))

;;; Patch 2-1-149   3/23/95
;;; Fix subconcept test direction.

(defun compute-role-types-for-concept (concept relation)
  ;; Return the type (value-restriction) of the role on "concept" and 
  ;;    "relation";
  (let ((restrictions (implied-restrictions concept))
        (types nil))    
    (loop for res in restrictions
         when (and (eq (feature-type res) :value-restriction)
                   (subconcept-p relation (relation res)))      ;  TAR 3/23/95
         do (pushnew (value-restriction res) types))
    (find-most-specific-named-super-concepts types) ))

;;; Patch 2-1-150    3/29/95
;;; Fix set members and another random bug.

;; add-set-members-to-concept-index patched above (#134)

(defun collect-implication-dependents (self)
  ;; Helping function for "uncomplete-sublattice" and
  ;;   "post-dependents-for-recompletion";
  ;; Return a list of concepts and relations who must be recompleted
  ;;    because they have an implication, implied-range (of relation),
  ;;    or implied value restriction that depends on a deductive
  ;;    closure that referenced "(more-specific-consequent self)";
  (let (dependents)
    (loop for dep in (non-tbox-dependents self)
	 when (and (typep dep 'TBOX-CONCEPT)
		   (completed-p dep))
	 do
	 (typecase dep
	   (UNARY-ENTITY
	    (when (or (loop for res in (implied-restrictions dep)
			   thereis (and (eq (feature-type res) :value-restriction)
					(eq (value-restriction res) self)))
		      (and (more-specific-consequent dep)
			   (subconcept-p
			     (more-specific-consequent dep)
			     self)))
	      (pushnew dep dependents)))
	   (TBOX-RELATION
	    (when (eq (implied-range dep) self)
	      (pushnew dep dependents)))))
    dependents))

(defun post-dependents-for-recompletion (self)
  ;; "self" is a concept whose "more-specific-consequent" slot has
  ;;     become more specific;
  ;; Find all concepts or relations affected by this change, and place
  ;;    them on appropriate recompletion queues;
  (loop for dep in (collect-implication-dependents self)
       when (completed-p dep)
      do (etypecase dep
	   (UNARY-ENTITY
	    (setq *list-of-recomplete-value-restrictions-concepts* 
	      (enqueue-for-recompletion
	       dep
	       *list-of-recomplete-value-restrictions-concepts*)))
	   (TBOX-RELATION
	    (setq *list-of-recomplete-range-relations* 
	      (enqueue-for-recompletion
	       dep
	       *list-of-recomplete-range-relations*))))) )

;;; Patch 2-1-151    3/31/95
;;; Fix redefinition of :filled-by restrictions; defaults conditioning bug;
;;;   and reified relation redefinition bug;

(defparameter *modified-inherit-fillers-relations* nil)
(defvar *partition-name-counter* 0)

(defun reset-global-variables ()
  ;; Reinitialize LOOM global variables
  (setq *thing* nil)
  (setq *binary-tuple* nil)
  (setq *list-of-thing* nil)
  (setq *top-level-unclassified-concepts* nil)
  (setq *top-level-uncompleted-concepts* nil)
  (setq *top-level-unsealed-concepts* nil)
  (setq *modified-inherit-fillers-relations* nil)       ; ALERT-PATCH
  (setq *list-of-discarded-by-merge-concepts* nil)
  (setq *network-is-sealed-p* nil)
  (setq *list-of-uninterned-concepts* nil)
  (setq *list-of-reclassify-concepts* nil)
  (setq *concept-name-counter* 0)
  (setq *partition-name-counter* 0)
  (setq *count-of-unclassified-concepts* 0)
  (setq *classify-concept-pass-counter* 0)
  (setq *concept-is-below-pass-counter* 0)
  (setq *revise-subgraph-pass-counter* 0)
  (setq *number-of-classifications* 0)
  (setq *number-of-unclassifications* 0)
  (setq *number-of-revisions* 0)
  (setq *number-of-revision-discards* 0)
  (setq *number-of-cancel-disjuncts-cutoff* 0)
  (setq *number-of-disjunctions-checked* 0)
  (setq *number-of-disjunctions-eliminated* 0)
  (setq *number-of-disjuncts-specialized* 0)
  (setq *number-of-merges* 0)
  (setq *recycled-local-restrictions* nil)
  ;; Context variables:
  (setq *context* (find-context 'BUILT-IN-THEORY))
  (setq *context-stack* (list *context*))
  ;; ABox variables:
  (setq *agent-time* 0)
  (setq *query-agent-time* 0)
  (setq *previously* -1)
  (setq *history-limit* nil)
  (setq *match-is-pending-p* nil)
  ;; rete variables:
  (setq *list-of-modified-rete-instances* nil)
  ;; production rule variables:
  (setq *activated-production-queue* nil)
  (setq *activated-cohort-queue* nil)
  (setq *list-of-uncompiled-productions* nil)
  (setq *suspended-by-transaction-queue* nil)
  ;; unbind the predicate symbols for all concepts & relations
  (let ((metaConcept (get-concept 'meta-concept :no-error-p t)))
    (when metaConcept
      (loop for concept in (generate-instances metaConcept :asserted-p t)
	    do (if (typep concept 'TBOX-CONCEPT)
                 (when (predicate-symbol concept)
		   (makunbound (predicate-symbol concept))
		   (unseal-predicate-symbol concept))
                 (grumble "Bad Meta-Concept ~A found." concept)))) )
  )

(defun uncomplete-one-concept (self &key about-to-unclassify-p)
  ;; Undo completion for "self";
  ;; Note: We are careful to re-parse AFTER we have traversed the
  ;;    "more-specific-consequent" links
  ;;    (which get clobbered by reinitialization);
 #L:trace-build (trace-values "uncomplete-one-concept:" self)
  (when about-to-unclassify-p
    ;; skip most of the uncompletion if unclassification will redo it anyway:
    (setf (completed-p self) nil)
    (return-from uncomplete-one-concept nil))
  (when (concept-p self)       ; RMM 3/30/95   ALERT-PATCH
    (alert-relation-of-strict-or-default-fillers self))
  (let ((DNFDependOns
	  (loop for dep in (non-tbox-depend-ons self)
	       when (and (typep dep 'TBOX-CONCEPT)
			 (member :dnf (system-attributes dep)))
	       collect (follow-merge-concept-pointers dep))))
    ;; install source-definitions, if necessary, before emptying
    ;;    non-tbox knowledge (otherwise constraints may get lost):
    (when (and (null (source-definitions self))
	       (getf (parsed-expressions self) :implies))
      (change-source-definition self))
    (empty-non-tbox-knowledge self)
    (setf (completed-p self) nil)
    (parse-non-tbox-knowledge self)
    ;; restore non-tbox-depend-ons that are expanded to DNF
    (loop for dep in DNFDependOns
	 do (add-link non-tbox-depend-ons self dep))
    ;; patch in implied-domain and implied-range, which were first filled in by
    ;;    "BINARY-RELATION.pre-classify-concept":
    (when (typep self 'BINARY-RELATION)
     (when (null (implied-domain self))
      (setf (implied-domain self)
	    (or (defined-domain self) *Thing*)))
     (when (null (implied-range self))
      (setf (implied-range self)
	    (or (defined-range self) *Thing*))))
    (uncompile-predicate-cohorts self) ))

(defun alert-relation-of-strict-or-default-fillers  (self)      ; ALERT-PATCH
  ;; Helping function for "help-seal-one-concept";
  ;; For each relation for which "self" has strict or default fillers,
  ;;    save the relation in *modified-inherit-fillers-relations* and 
  ;;    post the relation for resealing;
  (declare (special *unsealedRelationPredicates*)) 
  (flet ((discard-inherit-fillers-records (fillersTable)
	   (loop for record in fillersTable
		 do (discard-inherit-fillers-record record))))
    (loop for ftr in (implied-restrictions self)
	  when (eq (feature-type ftr) :filled-by)
	  do
	  (let ((relation (relation ftr)))
	    (discard-inherit-fillers-records (strict-fillers-table relation))
	    (setf (strict-fillers-table relation) nil)
	    (pushnew (relation ftr) *modified-inherit-fillers-relations*)
	    (when (sealed-p relation)
              (if (boundp '*unsealedRelationPredicates*)
                (progn  ;; we are somewhere inside of "seal-network"
	          (pushnew relation *unsealedRelationPredicates*)
                  (pushnew :unsealed-predicate (system-attributes relation)))
                (progn  ;; we are outside of "seal-network"
                  (unseal-one-concept relation))))))
    (loop for ftr in (default-features self)
	  when (eq (feature-type ftr) :filled-by)
	  do
	  (let ((relation (relation ftr)))
	    (discard-inherit-fillers-records (default-fillers-table relation))
	    (setf (default-fillers-table relation) nil)
	    (pushnew relation *modified-inherit-fillers-relations*)
	    (when (sealed-p relation)
              (if (boundp '*unsealedRelationPredicates*)
                (progn  ;; we are somewhere inside of "seal-network"
	          (pushnew relation *unsealedRelationPredicates*)
                  (pushnew :unsealed-predicate (system-attributes relation)))
                (progn  ;; we are outside of "seal-network"
                  (unseal-one-concept relation)))))) ))

(defun recompute-inherit-fillers-tables ()      ; RMM 3/30/95  ALERT-PATCH
  ;; Called by "seal-unsealed-concepts";
  ;; Recompute the strict and default fillers indices for the relations
  ;;    in "relations", and post the relations for resealing;
  (declare (special *unsealedRelationPredicates*))
  (loop for rel in *modified-inherit-fillers-relations*
       do
       (compute-strict&default-fillers-tables rel)
       (pushnew rel *unsealedRelationPredicates*)
       (pushnew :unsealed-predicate (system-attributes rel)))
  (setq *modified-inherit-fillers-relations* nil) )

(defun seal-unsealed-concepts ()
  ;; Seal all concepts in *top-level-unsealed-concepts*, together with their
  ;;    subconcepts;
  ;; Reseal predicates for all relations ABOVE relations in
  ;;    *top-level-unsealed-concepts*;
  ;; Called by "seal-network";
  (when (boundp '*unsealedRelationPredicates*)	; prevent-recursive sealing
    (return-from seal-unsealed-concepts nil))
  (let ((savedContext *context*)
	resealSupersP
	*uncompiledComputedFeatures* *unsealedRelationPredicates* 
	*unannotatedMetaObjects* *undecidedNonMaintainablePConcepts* 
	*undecidedRecursivePConcepts* *undecidedRolePTable*
        (*conceptsWithClosClasses* nil)        ; TAR 9/23/93
        unsealedRelations
        (computedPredicateP t))
    (declare (special
	       *uncompiledComputedFeatures* *unsealedRelationPredicates*
	       *unannotatedMetaObjects* *undecidedNonMaintainablePConcepts* 
	       *undecidedRecursivePConcepts* *undecidedRolePTable*
	       *conceptsWithClosClasses*))
    (labels ((seal-sublattice (self)
	       ;; Situation: "self" has been completed and default conditioned,
	       ;;    but it has not been sealed;
	       ;; Seal "self" and all of its subconcepts;
	       (unless (member :temporary (system-attributes self))
		 (seal-one-concept self resealSupersP))
	       (setf (completed-p self) :sealed)
	       (setq resealSupersP t)
	       ;; seal sub-concepts of "self":
	       (loop for sub in (sub-concepts self)
		     do 
		     (let ((supers (super-concepts sub)))
		       (when (or (null (cdr supers))
				 (loop for s in supers always (sealed-p s)))
			 (seal-sublattice sub))))))
      (when (and (plusp *count-of-unclassified-concepts*)
		 (list-unclassified-concepts))
	(warn-of-unclassified-concepts-during-sealing))
      (intern-uninterned-concepts)
      (loop for concept in *top-level-unsealed-concepts*
	    when (and (not (member :garbage-concept (system-attributes concept)))
		      (not (sealed-p concept))
		      (loop for s in (super-concepts concept) always (sealed-p s)))
	    do 
	    (setq resealSupersP t)
	    (seal-sublattice concept))
      (setq *top-level-unsealed-concepts* nil)
      (reoptimize-invalid-query-code *undecidedRolePTable*)
      (setq *undecidedRolePTable* nil)          ;  TAR 4/28/94
      ;; note: "*undecidedRecursivePConcepts*" filled by "compute&set-backward-chaining-p":
      (when *undecidedRecursivePConcepts*          ; DGB 3/30/93
	(compute-closure-of-recursive-concepts))   ; RMM 3/1/93
      ;; recompute non-current inherited role fillers tables:
      (recompute-inherit-fillers-tables)
      (setq *network-is-sealed-p* t)
      (unwind-protect
	  (progn
	    ;; bind all unsealed predicate symbols to avoid unbound function
	    ;;    warnings during compilation of recursively dependent predicates:
	    (loop for relation in *unsealedRelationPredicates*
                  when (super-concepts relation)	; exclude "Binary-tuple" and "N-ARY-TUPLE"
		  do 
 ;     (trace-values "Setting Bogus" relation)
                  (setf (symbol-function (predicate-symbol relation))
			*dont-call-function*))
	    ;; AFTER network is sealed, compile relation predicates:
  ;(trace-values *unsealedRelationPredicates*)
            (loop while computedPredicateP
                  do (setq computedPredicateP nil
                           unsealedRelations *unsealedRelationPredicates*
                           *unsealedRelationPredicates* nil)
	          (loop for relation in unsealedRelations
		        do 
                      ;  (trace-values relation)
		        (if (super-concepts relation)	; exclude "Binary-tuple" and "N-ARY-TUPLE"
                          (if (eq (catch :too-early
                                    (seal-predicate-symbol relation))
                                  :too-early)
                            (push relation *unsealedRelationPredicates*)
                            (progn (setq computedPredicateP t)
                                   (delf (system-attributes relation)
                                         :unsealed-predicate)))
                          (delf (system-attributes relation) 
                                :unsealed-predicate))))
            (when *unsealedRelationPredicates*
              (cerror "Continue" "Unable to compute predicates for relations ~A"
                      *unsealedRelationPredicates*))
	    ;; AFTER the network is sealed, compile query features:
	    (loop for feature in *uncompiledComputedFeatures*
		  do (seal-computed-feature feature))
	    ;; compile any uncompiled productions:
	    (compile-productions-after-sealing)
	    ;; assert any unasserted meta concepts
	    (loop for c in *unannotatedMetaObjects*
		  do (assert-annotations c))
            (reoptimize-invalid-query-code *undecidedRolePTable*)          ;  TAR 4/28/94
            ;; Concepts with pre-existing CLOS classes which may need redefinition:
            (loop for (concept . computedRoles) in (nreverse *conceptsWithClosClasses*)    ; TAR 9/24/93
                  do (redefine&relink-clos-class concept)
                  (loop for role in computedRoles
                        do (define-role-accessor-function role)))
            )
	(change-context savedContext))         ; Unwind protected.
      )))


(defun unseal-one-concept (self)
  ;; Undo effects of sealing the concept or relation "self";
  ;; Called by "post-supers-of-consequent-for-resealing" and
  ;;    "help-uncomplete-indirect-dependents", which itself is called by
  ;;    "uncomplete-sublattice";
  ;; Called only on concepts that must be unsealed but don't need to be
  ;;    uncompleted, since the latter operation sumbsumes
  ;;    this one (wipes out these slots plus more);
  ;; Tricky: We DON'T unseal predicate symbols, because the OLD compiled access
  ;;    functions are used when revising dependent instances;
  (when (not (sealed-p self))
    (return-from unseal-one-concept nil))
  (when (concept-p self)
    (when (not (backward-chaining-p self))
      (loop for i in (generate-instances self :asserted-p t)
	  do (revise-one-instance i))
      (setf (backward-chaining-p self) nil))
    (setf (backward-chaining-complexity self) nil))
  (delf (system-attributes self) :posted-on-recursive-p-queue)
  (when (recursive-p self)
    (setf (recursive-p self) nil)
    (delf (system-attributes self) :directly-recursive))
  (setf (completed-p self) :conditioned-defaults)       ; RMM 3/29/95
  (setf (concept-is-closed-p self) nil)
  (post-unsealed-concept self) )

(defun distribute-reified-relation (concept)
  ;; Extract relation and concept definitions from the definition of concept
  ;; Create the resulting relation
  ;; Return the definition to be used for concept.
  (let ((name (caar (source-definitions concept)))
        conceptDef relationDef)
    ;; extract concept and relation definitions
    (multiple-value-setq (conceptDef relationDef)
      (filter-reified-source-clauses concept (cdar (source-definitions concept))))
    ;; Define relation, then return concept definition
    (let ((relation (eval-relation-id name))
          (classifierEnabledP (not (member :disable-classifier *loom-features*))))
      ;; only redefine "relation" if "concept" is being redefined
      ;; i.e. if we are not parsing as a result of revision
      (when (not (member :being-revised (system-attributes concept)))
        (unwind-protect                         ; RMM 5/18/92
            (progn
              (pushnew :disable-classifier *loom-features*)
              (setq relation (redefine-concept `(,name ,@relationDef) :relation)))
          (when classifierEnabledP
            (delf *loom-features* :disable-classifier))))
      (when relation                    ; RMM 3/29/95
        ;; during revision, the relation may disappear:
        (add-link depend-ons concept relation)
        (change-class concept 'REIFIED-RELATION)
        (setf (relation-of concept) relation))
      conceptDef) ))


(defun clear-context-sublattice
       (context partitionNames &key dont-reset-matcher-p fast-p)
  ;; Clear the name-spaces belonging to "context"; if
  ;;    "context" is nil, use *context*;
  ;; Recursively clear all children of "context";
  ;; Clear all partitions if "partitionNames" is NIL;
  ;;    otherwise, clear the indicated partitions;
  ;; The objects belonging to "context" are not destroyed,
  ;;    but they may be lost if nothing else points to them;
  (let ((savedContext *context*)
	alreadyClearedContexts)
    (labels ((help-clear-contexts (context)
	       ;; Clear "context" and its children, recursively;
	       (push context alreadyClearedContexts)	      
	       (loop for childContext in (child-contexts context)
		     unless (or (eq partitionNames :instances)
				(member childContext alreadyClearedContexts))
		     do (help-clear-contexts childContext))
	       (change-context context)
	       (clear-one-context context partitionNames fast-p) )
	     (garbage-concept-p (listElement)
	       (or (member :garbage-concept (system-attributes listElement))
		   ;; WE AREN'T SURE WHAT THIS WAS ORIGINALLY INTENDED TO DO;
		   ;; WE ARE REMOVING IT BECAUSE IT CAUSES LOOM-GENERATED 
		   ;;    INVERSES (WHICH DON'T HAVE SOURCE-DEFINITIONS) TO
		   ;;    BE REMOVED FROM THE QUEUES;
;		   (null (source-definitions listElement))
		   )))
      (unless dont-reset-matcher-p
	(reset-matchers))
      (setq context (coerce-to-context context))
      (delf *top-level-unclassified-concepts* 'CHOKE-ON-THIS)
      (help-clear-contexts context) 
      (change-context savedContext)
;      (setq *list-of-uninterned-concepts*
;	    (delete-if #'garbage-concept-p *list-of-uninterned-concepts*))
      (when (intersection '(:concepts :relations) (list-of partitionNames))
	(setq *list-of-uninterned-concepts* nil))
      (when (or *top-level-unclassified-concepts* 
		(not (zerop *count-of-unclassified-concepts*)))
	(setq *top-level-unclassified-concepts* 
	      (delete-if #'garbage-concept-p *top-level-unclassified-concepts*))
	(setq *count-of-unclassified-concepts*
	      (length (list-unclassified-concepts))))
      (setq *top-level-uncompleted-concepts*
	(delete-if #'garbage-concept-p *top-level-uncompleted-concepts*))
      (setq *top-level-unsealed-concepts*
	(delete-if #'garbage-concept-p *top-level-unsealed-concepts*)) 
      (setq *modified-inherit-fillers-relations*    ; TAR 4/4/95
	(delete-if #'garbage-concept-p *modified-inherit-fillers-relations*))
      ;; clear out any dangling pointers to deleted instances
      (unless fast-p			; unless called by "initialize-network"
	(clear-errant-deleted-instances))
;; NEW DISCARD TESTING SHOULD MAKE THIS UNNECESSARY:
;      (clear-discards-from-recognition-queues)
;      (clear-discards-in-rete&production-memory)
;      (clear-deleted-instances-from-rete-queue )
      (clear-discards-from-history-queues)
      (clear-get-instance-cache)
      context )))


;;; Patch 2-1-152    4/5/95
;;; Deal with more sequelae of the fix to collect-implication-dependents;

(defmethod help-uncomplete-indirect-dependents
	   ((self UNARY-ENTITY) causedByDefinitionOnlyP)
  ;; Helping method for "uncomplete-sublattice";
  ;; Unseal, revise, or whatever, various sorts of dependents of "self"
  ;;    to eliminate computations that depended on the completion of "self";
  (when (more-specific-consequent self)
    ;; uncomplete concepts affected by the value of
    ;;    "(more-specific-consequent self)",
    ;;    i.e., uncomplete antecedents of "self", relations with ranges
    ;;    pointing to "self", and values-restrictions referencing "self":
    (loop for dep in (collect-implication-dependents self)
	 do (uncomplete-sublattice 
	      dep
	      :caused-by-definition-only-p causedByDefinitionOnlyP)))
  (when (more-specific-consequent self)         ;  TAR  4/5/95
    ;; Tricky:  We need to test this condition again, because the call to
    ;;   "uncomplete-sublattice" may have called (via an indirect route)
    ;;   "help-uncomplete-indirect-dependents" on the same argument as this
    ;;   call.  If that is so, "most-specific-consequent" is NIL and the
    ;;   following code would break:
    (post-supers-of-consequent-for-resealing
      (more-specific-consequent self) self)
    (empty-concept self :consequents)) )

;;; Patch 2-1-153    4/6/95
;;; Add some type testing functions & export other names;

(export '(classified-instance-p lite-instance-p clos-instance-p))

(defun lite-instance-p (instance)
  "Returns T if `instance' is a lite instance."
  (typep instance 'LITE-INSTANCE) )

(defun clos-instance-p (instance)
  "Returns T if `instance' is a CLOS instance.  Note that all lite instances
are also CLOS instances!"
 (typep instance 'CLOS-INSTANCE) )

;;; Patch 2-1-154    4/20/95
;;; Fix some collect stuff.  

;; collect-free-variables patched below (#196)
;; help-collect-generators-for-variable patched above (#116)

;;; Patch 2-1-155    5/9/95
;;; Fix incompleteness in disproofs (patch added to research Loom, but
;;;     not to the alpha release, because we are being lazy).

(defun not-has-filler-p (relation instance nonFiller)
  ;; Called by "form-binary-test-not";
  ;; Return t if the role "relation" on "instance" provably does not
  ;;    contain the filler "nonFiller";
  (flet ((features-imply-non-filler-p (features)
           (loop for ftr in features
                 thereis
                 (and (subconcept-p relation (relation ftr))
                      (or
                       (and (eq (feature-type ftr) :not-filled-by)
                            (eq nonFiller (first (non-role-fillers ftr))))
                       ;RMM 5/9/95:
                       (and (eq (feature-type ftr) :value-restriction)
                            (not-has-instance-p 
                             (value-restriction ftr) nonFiller)))))))
    (multiple-value-bind (type assertedFeatures)
                         (find-type&residue-features instance)
      (or (if (consp type)              ; incoherent
            (loop for concept in type
                  thereis (and (not (eql concept (loom-constant INCOHERENT)))
                               (features-imply-non-filler-p (implied-restrictions concept))))
            (features-imply-non-filler-p (implied-restrictions type)))
          (features-imply-non-filler-p assertedFeatures)
          (multiple-value-bind (closedRoleP fillers)
                               (collect-closed-set-of-fillers-p
                                instance relation)
            (and closedRoleP
                 (not (member nonFiller fillers :test #'equal)))))) ))

;;; Patch 2-1-156    5/10/95
;;; Fix problem with mixed classified and lite instances with inverses;

(defun instance-supports-role-assertions-p (instance)   ;  TAR 5/10/95
  ;; Returns NIL if "instance" cannot have role assertions made about it,
  ;;    :phantom if phantom inverse assertions are allowed and T if normal
  ;;    role assertions are allowed.
  (typecase instance
    (DB-INSTANCE :phantom)
    (CLOS-INSTANCE t)
    (t nil)) )

(defun instance-supports-domain/range-assertions-p (instance)   ;  TAR 5/10/95
  ;; Returns T if "instance" can have role domain or range type assertions
  ;;     made about it;
  (typep instance 'DB-INSTANCE) )

(defmethod assert-role-filler ((instance DB-INSTANCE) role filler justification)
  ;; Assert to the database that "filler" is a filler of "role" of
  ;;    "instance";
  ;; If "role" has an inverse, assert the inverse role relation as well;
  ;; Notify the TMS of changes that it needs to know about;
  (let ((fillerIsMergeableP (mergeable-instance-p filler))
	fillerIsModifiableP
        oldValue inverseRole oldInverseFillers)
    ;; coerce instance and filler to *world*
    (setq instance (womp&coerce-to-*world* instance :mergeable-instance-p-test t))
    (when fillerIsMergeableP
      (setq filler (womp&coerce-to-*world* filler :mergeable-instance-p-test t)))
    (ensure-sealed-relation role)
    (setq inverseRole (inverse role))
    (setq oldValue (get-slot-values instance role))
    ;; if filler is already present, insure that assertion is recorded,
    ;;    and exit
    (when (member filler oldValue :test #'EQUAL)
      (when (eq justification :assertion)
	(insure-asserted-role-filler instance role filler)
	(when (and inverseRole (typep filler 'DB-INSTANCE))         ;  TAR 5/10/95
	  (insure-asserted-role-filler filler inverseRole instance)))
      (return-from assert-role-filler t))
    ;; assert links for "role" and "inverseRole":
    (setq filler
	  (assert-half-role-filler instance role filler oldValue justification))
    ;; filler could have merged with a constant:
    (setq fillerIsModifiableP (instance-supports-role-assertions-p filler))     ;  TAR 5/10/95
    (when fillerIsModifiableP
      (if inverseRole
	  (progn
            (setq oldInverseFillers
		  (get-slot-values filler inverseRole)) ;; AVOIDED WORLDS COERSION
	    (setq instance
		  (assert-half-role-filler
		    filler inverseRole instance oldInverseFillers justification)))
          (when (eq fillerIsModifiableP :phantom)       ;  TAR 5/10/95
	    (assert-phantom-inverse-role-filler role filler instance))))
    ;; infer skolem fillers along the role-chain of compositions:
    (when (and *monotonic-mode-p*
	       (eq (defined-as role) :composition)
	       (role-is-single-valued-p role))
      (infer-component-fillers instance role filler justification))
    ;; assert support for implied domain to be a conjunct of "instance",
    ;;    and implied range to be a conjunct of "filler".
    ;; Very tricky: If value got clipped, we avoided retracting domain-
    ;;    induced conjunct, and the now invalid "oldValue" blocks
    ;;    an attempt to reassert the same domain-induced conjunct;
    (when (and (null oldValue)
	       (neq (implied-domain role) *Thing*))
      (assert-conjunct instance (implied-domain role) :domain/range))
    ;; same trickiness here:
    (when (and (instance-supports-domain/range-assertions-p filler)     ;  TAR 5/10/95
	       (null oldInverseFillers)
	       (neq (implied-range role) *Thing*))
      (assert-conjunct filler (implied-range role) :domain/range))
    t						; return success  ; DGB 6/13/91 
    ))

(defmethod retract-role-filler ((instance DB-INSTANCE) role filler justification
				&key dont-retract-domain-conjunct-p dont-modify-filler-p)
  ;; Retract from the database that "filler" is a filler of "role" of
  ;;    "instance";
  ;; If "role" has an inverse, retract the inverse role relation as well;
  ;; Return t if after retraction "filler" is no longer a filler;
  ;; Notify the TMS of changes which it needs to know about;
  ;; Nothing happens if "filler" was not a filler after all;
  ;; If "dont-retract-domain-conjunct-p", we are in the middle of a clip of a slot
  ;;    value, so avoid retracting a conjunct that would just get put back;
  ;; TO DO: retract fillers along role chains for compositions.
  (let ((fillerIsMergeableP (mergeable-instance-p filler))
	(fillerIsModifiableP (not dont-modify-filler-p))
	(originalFiller filler)
	oldValue inverseRole oldInverseFillers bomb)
    (setq instance (womp&coerce-to-*world* instance :mergeable-instance-p-test t))
    (when fillerIsMergeableP
      (setq filler (womp&coerce-to-*world* filler :mergeable-instance-p-test t))
      (when (null filler)			; quick exit if filler becomes null
	(return-from retract-role-filler nil))
      (when (neq filler originalFiller)
	(setq fillerIsMergeableP (mergeable-instance-p filler)))) ;; could have merged with constant
    (setq fillerIsModifiableP (and fillerIsModifiableP
                                  (instance-supports-role-assertions-p filler)))        ;  TAR 5/10/95
    (ensure-sealed-relation role)
    (setq oldValue (get-slot-values instance role)) ;; AVOIDED WORLDS COERSION
    ;; quick exit if "filler" is not in "role" of "instance":
    (unless (member filler oldvalue :test #'equal)
      (return-from retract-role-filler t))
    #L:trace-modify (trace-values "retract-role-filler" instance role filler justification)
    ;; check if this is a retraction for a role equivalence class
    (when (setq bomb (find-equivalence-bomb instance role))
      (assert/retract-fillers-of-equivalent-roles
	:retraction instance role filler justification bomb))
    (retract-half-role-filler 
      instance role filler oldValue justification fillerIsModifiableP)
    (when fillerIsModifiableP
      ;; retract links for "role" and "inverseRole"
      (if (setq inverseRole (inverse role))
	  (progn
	    (setq oldInverseFillers
		  (get-slot-values filler inverseRole)) ;; AVOIDED WORLDS COERSION
	    (retract-half-role-filler
	      filler inverseRole instance oldInverseFillers justification t))
          (when (eq fillerIsModifiableP :phantom)       ;  TAR 5/10/95
	    (retract-phantom-inverse-role-filler role filler instance))))
    ;; retract support for implied domain as a conjunct of "instance", and
    ;;    implied range as a conjunct of "filler"
    (when (and (not dont-retract-domain-conjunct-p)
	       (neq (implied-domain role) *Thing*)
               (null (rest oldValue)))
      (retract-conjunct instance (implied-domain role) :domain/range))
    (when (and fillerIsModifiableP
               (null (rest oldInverseFillers))
	       (instance-supports-domain/range-assertions-p filler)    ;  TAR 5/10/95
	       (neq (implied-range role) *Thing*)
	       (implied-range role))		; can be null within revision operation
      (retract-conjunct filler (implied-range role) :domain/range))
    ))

(defmethod assert-role-filler ((instance CLOS-INSTANCE) role filler justification)
  ;; Assert to the database that "filler" is a filler of "role" of "instance";
  (declare (ignore justification))
  (let ((oldValue (get-slot-value instance role)))
    (unless (filler-matches-old-filler-p role filler oldValue)
      (assert-half-role-filler instance role filler oldValue :assertion)
      (when (and (instance-supports-domain/range-assertions-p filler)   ;  TAR 5/10/95
                 (neq (implied-range role) *Thing*))
        (assert-conjunct filler (implied-range role) :domain/range)))
    t))

(defmethod retract-role-filler ((instance CLOS-INSTANCE) role filler justification
				&key dont-retract-domain-conjunct-p dont-modify-filler-p)
  ;; Retract from the database that "filler" is a filler of "role" of
  ;;    "instance";
  (declare (ignore justification dont-retract-domain-conjunct-p dont-modify-filler-p))
  (let ((oldValue (get-slot-value instance role)))
    (when (filler-matches-old-filler-p role filler oldValue)
      (retract-half-role-filler instance role filler oldValue :retraction t)
      (when (and (instance-supports-domain/range-assertions-p filler)   ;  TAR 5/10/95
                 (neq (implied-range role) *Thing*))
        (retract-conjunct filler (implied-range role) :domain/range))) ))


(defmethod assert-role-filler ((instance INSTANCE-WITH-INVERSES) role filler justification)
  ;; Assert to the database that "filler" is a filler of "role" of
  ;;    "instance";  Also assert the inverse relationship, if one exists;
  ;; CAUTION: Asserting to a CLOS-INSTANCE is not symmetric with asserting
  ;;    to its inverse if "filler" is a LOOM instance!!!
  (declare (ignore justification))
  (let ((oldValue (get-slot-value instance role))
        (inverseRole (inverse role))
        (oldInverseValues nil))
    (unless (filler-matches-old-filler-p role filler oldValue)
      (assert-half-role-filler instance role filler oldValue :assertion)
      (when inverseRole
        (setq oldInverseValues (get-slot-values filler inverseRole))
        (assert-half-role-filler filler inverseRole instance 
			         oldInverseValues :assertion))
      (when (and (instance-supports-domain/range-assertions-p filler)   ;  TAR 5/10/95
                 (null oldInverseValues)
                 (neq (implied-range role) *Thing*))
        (assert-conjunct filler (implied-range role) :domain/range)))
    t))


(defmethod retract-role-filler ((instance INSTANCE-WITH-INVERSES) role filler justification
				&key dont-retract-domain-conjunct-p dont-modify-filler-p)
  ;; Called by "retract-role-filler";
  ;; Retract from the database that "filler" is a filler of "role" of
  ;;    "instance";
  (declare (ignore justification dont-retract-domain-conjunct-p dont-modify-filler-p))
  (let ((oldValue (get-slot-value instance role))
        (inverseRole (inverse role))
        (oldInverseValues nil))
    (when (filler-matches-old-filler-p role filler oldValue)
      (retract-half-role-filler instance role filler oldValue :retraction t)
      (when inverseRole
        (setq oldInverseValues (get-slot-values filler inverseRole))
        (retract-half-role-filler filler inverseRole instance 
				  oldInverseValues :retraction t))
      (when (and (null (rest oldInverseValues))   ;  TAR 5/10/95
                 (instance-supports-domain/range-assertions-p filler)
                 (neq (implied-range role) *Thing*))
        (retract-conjunct filler (implied-range role) :domain/range))) ))


(defmethod assert-half-role-filler ((instance CLOS-INSTANCE) role filler oldValue justification)
  ;; Assert that "filler" is a filler of "role" of "instance";
  (declare (ignore oldValue justification))
  #+:TI (declare (notinline assert-clos-half-role-filler))
  #-:TI (declare (inline assert-clos-half-role-filler))
  (declare (inline update-query-indices))
  (assert-clos-half-role-filler  instance role filler)
  (update-query-indices instance role filler :assertion)
  filler )

(defmethod assert-half-role-filler 
	   ((instance INSTANCE-WITH-HISTORIES) role filler oldValue justification)
  ;; Add a new role filler, and insure that the value "oldValue" has been
  ;;    saved in a history instance;
  ;; Signal success to INSTANCE-IN-MATCH-NETWORK method by returning "t";
  #+(or :mcl :excl)(declare (ignore filler justification))
  (prog1
      (call-next-method)		; Need to return this value!
    (save-now-role-fillers instance role oldValue)) )

(defmethod assert-half-role-filler 
	   ((instance INSTANCE-IN-MATCH-NETWORK) role filler oldValue justification)
  ;; Possibly add a role filler, possibly record a history entry, and possibly
  ;;    generate role cohorts and/or update rete net;
  #+(or :mcl :excl)(declare (ignore oldValue justification))
  (prog1
      (call-next-method)		; Need to return this value!
    (react-to-role-modification-on-rete-instance instance role filler :assertion)) )


(defmethod assert-half-role-filler ((instance NEGATION-MIXIN) role filler oldValue justification)
  ;; Possibly clip a not-filled-by feature asserted to "instance" after
  ;;    asserting the role filler "filler";
  #+(or :mcl :excl)(declare (ignore oldValue justification))
  (prog1
      (call-next-method)		; Need to return this value!
    (clip-not-filled-by-features instance role filler)) )


;;; Patch 2-1-157    5/15/95
;;; Fix brain-dead code.

(defun recondition-implied-value-restrictions (concept)
  ;; RE-Condition the implied restrictions belonging to concept; This
  ;;    replaces the value-restrictions in "(implied-restrictions concept)"
  ;;    with possibly more-restricted value restrictions;
  ;; Note: "recondition-implied-value-restrictions" is called when the
  ;;    "more-specific-consequent" slot
  ;;    changes for a concept used as a value restriction;
  ;; Note: We don't attempt to infer additional equivalences here;
  (let (newLocalValueRestrictions)
    (loop for res in (implied-restrictions concept)
	 when (eq (feature-type res) :value-restriction)
	 do
	 (let ((value (value-restriction res)))
	   (when (and (typep value 'UNARY-ENTITY)
		      (more-specific-consequent value)
		      (completed-p value))
	     (push
;              (create-LOCAL-RESTRICTION (relation res) (qualification res)
;		 :local-lower-bound 0 
;		 :local-value-restrictions
;		 (more-specific-consequent value))	       
              `(:all ,(relation res)    ;  TAR 5/15/95
                     ,(more-specific-consequent value)
		     ,(qualification res))
	       newLocalValueRestrictions))))
    (when newLocalValueRestrictions
      (let ((savedRestrictions (implied-restrictions concept)))         ;  TAR 5/15/95
        ;; Careful:  We need to save the old "implied-restrictions" and set
        ;;    the "implied-restrictions" slot to hold the new value 
        ;;    restrictions, since that is where the "condition-restrictions"
        ;;    function looks;
        (setf (implied-restrictions concept) newLocalValueRestrictions)
        (setf (implied-restrictions concept)
	      (most-specific-concepts
	       (nconc
		(condition-restrictions
                 concept (implied-comparisons concept) :cbox)
		savedRestrictions))) )) ))

;;; Patch 2-1-158    5/16/95
;;; Fix missed computation of "role-is-single-valued-p"

(defmethod seal-relation ((self BINARY-RELATION))
  ;; Called by "help-seal-one-concept";
  ;; Define slot accessors for the binary relation "self", compute
  ;;    whether "self" is single- or set-valued, compute
  ;;    whether or not "self" is referenced within the TBox;
  ;; Comment: The slot "role-is-value-restricted-p" is set inside of
  ;;    "classify-local-restriction" instead of here;
  (declare (special *unsealedRelationPredicates*))
  (compute-role-is-single-valued-p self)
  (when (loop for super in (super-concepts self)     ; RMM 5/16/95
             thereis (role-is-value-restricted-p super))
    (setf (role-is-value-restricted-p self) t))

;; THIS IS SPECULATIVE CODE STILL:
;  ;; TO DO: UPGRADE TO wrap BLOCKING FUNCTION AROUND PRE-EXISTING add-fillers-fn:
;  (when (read-only-p self)
;    (setf (add-fillers-fn self) #'block-writes-to-read-only-role))

  (if (and (or (primitive-p self)
	       (and (eq (defined-as self) :inverse)
		    (primitive-p (inverse self))))
	   (multiple-value-bind (dummy antecedents inverseAntecedents)
	       (collect-subroles&antecedents self)
	     (declare (ignore dummy))
	     (and (null antecedents)
		  (null inverseAntecedents))))
      (seal-predicate-symbol self)
      ;; defer compilation of predicates that might generate
      ;;    calls to "form-query":
      (progn (pushnew :unsealed-predicate (system-attributes self))
             (push self *unsealedRelationPredicates*))) )

(defun propagate-role-is-value-restricted-p (relation)
  ;; Helping function for "classify-local-restriction".
  ;; Set the "role-is-value-restricted-p" attribute on "relation" and
  ;;    all of its subrelations.
  (setf (role-is-value-restricted-p relation) t)
  (loop for sub in (sub-concepts relation)
        do (propagate-role-is-value-restricted-p sub)) )

(defun classify-local-restriction 
       (localRestriction featureType dependentConcept tbox/cbox/dbox)
  ;; Helping function for "classify-restrictions";
  ;; Return a classified restriction representing a min, max, or
  ;;    value restriction indicated within "localRestriction";
  ;; Add dependency links from newly-classified restrictions
  ;;    to their relations and value restrictions;
  ;; Note: We eliminate qualfication from :filled-by and :not-filled-by;
;; THIS HAS BEEN ELIMINATED:
  ;; Tricky: Value restriction on a min-restriction or filled-by gets
  ;;    and'ed into the qualification to make classified restriction
  ;;    as specific as possible;
  ;; TO DO: QUALIFICATIONS ARE ALWAYS CONCEPTS -- CONSIDER DOING THE SAME
  ;;    FOR VALUE RESTRICTIONS;
  (let (newFtr classifiedFtr valueRestrictionConcept)
    (ecase featureType
      (:value-restriction
       (setq newFtr (make-instance 'VALUE-RESTRICTION))
       (setf (value-restriction newFtr)
	     (local-value-restrictions localRestriction))
       (setq valueRestrictionConcept
	     (compute-defining-concept (local-value-restrictions localRestriction)))
       ;; update sealing attribute on relation:
       ;; RMM 5/16/95:
       (propagate-role-is-value-restricted-p
        (local-relation localRestriction)))
      (:min-restriction
       (setq newFtr (make-instance 'MIN-RESTRICTION))
       (setf (lower-bound newFtr)
	     (local-lower-bound localRestriction)))
      (:max-restriction
       (setq newFtr (make-instance 'MAX-RESTRICTION))
       (setf (upper-bound newFtr)
	     (local-upper-bound localRestriction)))
      (:filled-by 
       (setq newFtr (make-instance 'FILLED-BY-FEATURE))
       (setf (role-fillers newFtr) (local-role-fillers localRestriction)))
      (:not-filled-by 
       (setq newFtr (make-instance 'NOT-FILLED-BY-FEATURE))
       (setf (non-role-fillers newFtr) (local-non-role-fillers localRestriction))))
    (setf (feature-type newFtr) featureType)
    (setf (relation newFtr) (local-relation localRestriction))
    (setf (qualification newFtr) 
	  (case featureType
	    ((:filled-by :not-filled-by) nil)
	    (otherwise (local-qualification localRestriction))))
    (setq classifiedFtr (classify-one-restriction newFtr featureType))
    (when (eq newFtr classifiedFtr)		; no merge occurred:
      ;; add dependency pointer from relation to new feature:
      (addf (dependents (relation newFtr)) newFtr)
      ;; add dependency pointer from value restriction to new feature:
      (when valueRestrictionConcept
	(addf (dependents valueRestrictionConcept) newFtr))
      ;; compute value for "instrument-p"
      (setf (instrument-p newFtr) (compute-instrument-p newFtr)))
    (when dependentConcept			;(eq (feature-type newFtr) :value-restriction)
      ;; UNCONDITIONALLY place dependency link between "dependentConcept" and computed
      ;;    value restriction (link may be redundant):
      (case tbox/cbox/dbox
	(:tbox (add-link depend-ons dependentConcept valueRestrictionConcept))
	(otherwise (add-link non-tbox-depend-ons dependentConcept valueRestrictionConcept))))
    classifiedFtr ))

;;; Patch 2-1-159    5/22/95
;;; Make get-instances update the network (patched in #130 above);

;;; Patch 2-1-160    6/1/95
;;; Make :about clauses which create ?variables work correctly;

(defun form-conditioned-instance (instance &key create-p)
  ;; If "instance" is a formula, translate it;
  ;; If it is an instance-creating variable of the form $<var>, return a 
  ;;    system-generated variable which will evaluate to a new instance;
  ;; If it is a reference to a (non-constant) instance,
  ;;    return a system-generated variable that will evaluate to that object;
  ;; If it is an external variable, return it directly;
  (cond
   (create-p
    ;; "instance" is an identifier whose gensym variable will be bound by
    ;;     a subsequent :create statement.  Add a gensym variables to the top-level
    ;;     let variables, but bind it initially to nil;
    (if (question-mark-variable-p instance)     ;  TAR 6/1/95
      instance
      (form-query-let-variable instance :create-instance)))
   ((consp instance)
    (if (quoted-p instance)
      instance
      (validate&translate-term instance)))
   ((dollar-variable-p instance)
    (form-query-let-variable instance :dollar-instance))
   ((identifier-reference-p instance)
    (form-query-let-variable instance :instance))
   (t instance)) )

;;; Patch 2-1-161    6/2/95
;;; Fix minor sorting bug;  (Other sorting enhancements are pending);

(defmacro list-context (&rest arguments)
  "Return a list of objects in the specified `partitions' of the context
      named `context'.
   The :partitions keyword indicates what partitions are to be
       retrieved, while the optional parameter `context' indicates
       what context to use.
   Setting the keyword :sort-p to t causes the result to be sorted.  Setting
       :sort-p to :sort-each-partition causes individual partitions to be sorted."
  #+(or :lcl3.0 (and (not :lucid) (not :xerox)))
  (declare (arglist &optional context &key :partitions :sort-p))
  (multiple-value-bind (context options)
      (separate-optional&key-arguments arguments '(:partitions :sort-p) "list-context")
    (setq context (car context))
    `(list-context-objects
       (coerce-to-context ,context)
       ,(getf options :partitions)
       ,(when (getf options :sort-p)
	    '':sort-each-partition)) ))

;;; Patch 2-1-162    6/7/95
;;; Add enhanced load-loom-patches.

(defun load-loom-patches (&key (compile-if-needed-p nil) (source-if-newer-p t))
    "Loads the current set of patches for this Loom.
If `:source-if-newer-p' is T (default), then source patches will be loaded if
they are newer than the binary.  If NIL, then only compiled patches will be
loaded.  If `:compile-if-needed-p' is T (default NIL) then newer source patches
will be compiled before loading."
  (let* ((patchModule (find "patch" (make::component-components
				     (make::find-system 'loom))
			    :key #'make::component-name :test #'string-equal))
	 (patchFile (find "loom-patches" (make::component-components
					  patchModule)
			    :key #'make::component-name :test #'string-equal))
	 (binaryFileName    (make::component-full-pathname patchFile :binary))
	 (sourceFileName    (make::component-full-pathname patchFile :source))
         (sourceExistsP (probe-file sourceFileName))
         (binaryExistsP (probe-file binaryFileName)))

    (cond ((and sourceExistsP binaryExistsP)
           (if (< (file-write-date binaryFileName)
                  (file-write-date sourceFileName))
             (cond (compile-if-needed-p
                    (load (compile-file sourceFileName 
                                        :output-file binaryFileName)))
                   (source-if-newer-p
                    (load sourceFileName))
                   (t (load binaryFileName)))
	     (load binaryFileName)))
          (binaryExistsP
           (load binaryFileName))
          (sourceExistsP
           (if compile-if-needed-p
             (load (compile-file sourceFileName :output-file binaryFileName))
             (load sourceFileName)))
          (t (warn "Couldn't find a binary or a source file for Loom patches~%~
                    Binary Filename = ~A~%Source Filename = ~A" 
                   binaryFileName sourceFileName))) ))


;;; Patch 2-1-163    6/12/95
;;; Fix overzealous optimization of tautologies.

(defun form-universal-query (universalVariables universalClause)
  ;; Return a form corresponding to "universalClause", which is a
  ;;    clause headed by a :forall operator;
  ;; This function builds nested generators and restrictions in the same
  ;;    manner as "form-collection-query";
  (when (and (consp universalClause)    ; RMM 7/13/94
             (eq (first universalClause) :and))
    (return-from form-universal-query
      (form-multiple-universal-queries universalVariables universalClause)))
  (let ((normalizedUniversalClause
         (normalize-universally-quantified-subquery universalClause))
	antecedent consequents consequentCode)
    (when (null normalizedUniversalClause)
      (form-query-error "To successfully evaluate a universally quantified clause, the clause ~%   ~
                         must contain at least one negated term.  In this case, the clause~%   ~S~%   ~
                         does not.  Universally quantified queries usually take the form~%      ~
                         `(for-all (?x) (implies (P ?x) (Q ?x)))' which is equivalent to~%      ~
                         `(for-all (?x) (or (not (P ?x)) (Q ?x)))'"
			universalClause))
    ;; "normalizedUniversalClause" has been normalized to have the form
    ;;    (:or (:not <antecedent>) <consequent1> ... <consequent k>), where 
    ;;    k may be zero;
    (setq antecedent (second (second normalizedUniversalClause)))
    (setq consequents (cddr normalizedUniversalClause))
    (multiple-value-bind (antecedentCode runTimeClosedRoleTestP antecedentResidue)
	                 (form-antecedent-query antecedent universalVariables)
      ;; generate query for consequent(s), and substitute it for the symbol
      ;;    'DUMMY-CONSEQUENT-CODE in "antecedentCode";
      (when antecedentResidue		; tar 6/9/93
	  (setq antecedentResidue (simplify-wff antecedentResidue t))
	  (if (eql (car antecedentResidue) :or)
	      (loop for residue in (cdr antecedentResidue)
		    do (push residue consequents))
	      (push antecedentResidue consequents)))
      (setq consequentCode
            (form-boolean-query
             (if (rest consequents) `(:or ,@consequents) (first consequents))))
      (wrap-with-run-time-open-role-catcher
	;; If "consequentCode" is NIL, then the implication is a tautology
        ;; unless the normalization step rolled the consequent into the
        ;; antecedent code.
	(if (or consequentCode (null consequents))   ;  TAR 6/12/95 tar 6/7/93
	    (subst consequentCode 'DUMMY-CONSEQUENT-CODE antecedentCode)
	    t)
       runTimeClosedRoleTestP)) ))
 
;;; Patch 2-1-164    6/13/95
;;; Fix compile-predicate-test-code-p above (P# 8).  Must be fixed inside 
;;;    eval-when before the call to (finalize-definitions).
;;; Also add disjunctive query warning when output variables are not referenced
;;;    in each branch of the disjunct!

;;; Patch 2-1-165    6/15/95
;;; Missing method for CLOS instances

(defmethod instance< ((object1 CLOS-INSTANCE) object2)
  ;; Return non-nil iff "object1"'s name is lexicographically
  ;;    less than "object2"'s
  (string< (identifier object1) (identifier object2)) )


;;; Patch 2-1-166    6/20/95
;;; Suppress redundant annotations clauses

(defmethod help-generate-concept-definition ((self BINARY-RELATION))
  ;; Return an s-expression which defines the binary relation "self";
  ;; Note:  If "self" is classified, we generate the :specializes elements
  ;;    from the slot "super-concepts" rather than "conjuncts";
  (declare (special *dontSuppressNonLegalClausesP*))
  `(,(if (primitive-p self) :is-primitive :is)
     ,(generate-defining-expression self)
     ,@(generate-domain&range-constraints self)
     ,@(generate-expression-clause self :implies)
     ,@(generate-common-clauses self)
     ,@(generate-expression-clause self :antecedents)
     ,@(when *dontSuppressNonLegalClausesP* 
         (when (and (inverse self) (neq (defined-as self) :inverse))
           `(:inverse ,(generate-reference-definition (inverse self))))
         )) )

;;; Patch 2-1-167    6/22/95
;;; Various performance optimizations


;; compute-concept-generator patched below (#219)

(defun compute-n-ary-relation-generator (generatorEntry)
  ;; Called by "help-collect-generators-for-variable";
  ;; Situation: The generator is an n-ary relation;
  ;; Computed values for the slots "(generator-type generatorEntry)" and
  ;;    "(generator-cardinality generatorEntry)";
  (declare (special *variable* *undecidedRolePTable* *codeObjectBeingSealed*))
  (let* ((generatorTerm (generator-term generatorEntry))
	 (relation (first generatorTerm))
	 (generatesLastArgumentP (eq (car (last generatorTerm)) *variable*)))
    (flet ((generates-single-value-p ()
	     (and generatesLastArgumentP
		  (relation-is-single-valued-p relation)
		  (loop for arg in (butlast (cdr generatorTerm))
		       always (functional-role-chain-p arg)))))
      (cond
	((and (fboundp (predicate-symbol relation)) ; was (compiled-generator-p relation)
	      generatesLastArgumentP)
	    ;; Need to split the code in "compiled-generator-p" into two parts;
	 (setf (generator-type generatorEntry) :computed-relation)
	 (when (eq (symbol-function (predicate-symbol relation))
		   *dont-call-function*)
	    (integrity-check (and (boundp '*undecidedRolePTable*)
				  (boundp '*codeObjectBeingSealed*)))
            (let ((oldCons (assoc relation *undecidedRolePTable*)))
              (if oldCons
                (pushnew *codeObjectBeingSealed* (cdr oldCons))
                (push (list relation *codeObjectBeingSealed*)
                      *undecidedRolePTable*)) ))
	 (setf (generator-cardinality generatorEntry)
	       (cond ((generates-single-value-p) $CARDINALITY-ONE$)
 ;                    ((computed-features relation) (+ $CARDINALITY-X-LARGE$ 4)) ; Prefer concept to :satisifies relation ;TAR 6/13/95
                     (t $CARDINALITY-SMALL$))))
        ;; REPLACE (null (tuple-index relation)) BY CHECK FOR :hashed ATTRIBUTE:
	((and (null (tuple-index relation))    ; not a :hashed-tuple-relation
              (read-only-p relation))
	 (setf (generator-type generatorEntry) :non-existent)
	 (return-from compute-n-ary-relation-generator nil))
	(t
	 (setf (generator-type generatorEntry)
	       (if (and generatesLastArgumentP
			(hashed-relation-p relation))
		   :hashed-tuple-relation
		   :scanned-tuple-relation))
	 (setf (generator-cardinality generatorEntry)
	       (cond ((generates-single-value-p) $CARDINALITY-ONE$)
;                     ((computed-features relation) (+ $CARDINALITY-X-LARGE$ 4)) ; Prefer concept to :satisifies relation ;TAR 6/13/95
                     (t $CARDINALITY-MEDIUM$))))) )))

(defun form-existential-query (existentialVariables existentialClause)
  ;; Return a form corresponding to "existentialClause", which is a
  ;;    clause headed by an :exists operator;
  ;; This function builds nested generators and filters in the same
  ;;    manner as "form-collection-query";
  (let* ((generatorSequence
          (compute-optimal-generator-sequence 
           existentialClause existentialVariables existentialVariables))
	 (remainingGeneratorVars 
          (loop for pair in generatorSequence collect (car pair)))
         (remainingNonGenExistentials
          (set-difference existentialVariables remainingGeneratorVars)))
    (labels ((form-tuple-scan-query-body (iterationVariable generatorEntry subQuery)
	       (let ((candidateGeneratorVars 
		       (cons iterationVariable remainingNonGenExistentials))
		     (tupleVars (rest (generator-term generatorEntry)))
		     filterQuery residueQuery)
		 (setq remainingNonGenExistentials
		       (set-difference remainingNonGenExistentials tupleVars))
		 (multiple-value-setq (filterQuery residueQuery remainingNonGenExistentials)
		   (extract-filter-query 
		     subQuery remainingGeneratorVars remainingNonGenExistentials))
                 (if residueQuery
		   (form-tuple-scan-layer 
		    generatorEntry candidateGeneratorVars filterQuery
                    (help-form-existential-query residueQuery))
                   (help-form-tuple-scan-layer generatorEntry candidateGeneratorVars
                                               filterQuery 'collect iterationVariable))))
             (help-form-existential-query (subQuery)
	       (let* ((iterationVariable (pop remainingGeneratorVars))
                      (generatorEntry (cdr (pop generatorSequence)))
		      filterCode) 
                 (when (eq (generator-type generatorEntry) :scanned-tuple-relation)
                   (return-from help-form-existential-query
                     (form-tuple-scan-query-body
                      iterationVariable generatorEntry subQuery)))
                 (multiple-value-bind (generatorCode duplicateFreeP singleValueP)
		     (form-generator-code iterationVariable generatorEntry)
		   (declare (ignore duplicateFreeP))
		   (multiple-value-bind (filterQuery residueQuery)
		       (extract-filter-query subQuery remainingGeneratorVars nil)
		     (when filterQuery 
		       (setq filterCode (form-boolean-query filterQuery)))
		     (cond 
		      (residueQuery
		       (form-layer-of-query
                        iterationVariable
                        generatorCode
                        singleValueP
                        (if filterCode          ; tar 9/22/92
                          `(and ,filterCode
                                ,(help-form-existential-query residueQuery))
                          (help-form-existential-query residueQuery))
                        'thereis))
                    (filterCode
		     (form-layer-of-query iterationVariable generatorCode
                                          singleValueP filterCode 'thereis))
                    (t 
                     generatorCode)))))))
      (multiple-value-bind (filterQuery residueQuery)   ;  TAR 6/20/95
                       (extract-filter-query existentialClause remainingGeneratorVars 
                                             remainingNonGenExistentials)       ;  TAR 2/13/96
        (if filterQuery 
          (let ((filterCode (form-boolean-query filterQuery)))
            (if filterCode          ; tar 9/22/92
              `(and ,filterCode
                    ,(help-form-existential-query residueQuery))
              (help-form-existential-query residueQuery)) )
          (help-form-existential-query existentialClause)) ))))

(defun sort-clauses (clauseList)
  (let ((keywordPrecedenceList '(:same-as :not-same-as :predcall :at-least :some
                                 :the :at-most :subset :and :fail :not :or :exists
                                 :forall)))
    (flet ((map-to-number (clause-item)
             ;; TO DO:  CONSIDER ADDING TESTS TO DOWNGRADE :satisifies RELATIONS AND
             ;;         PREFER COMPUTED RELATIONS?
             (cond ((atom clause-item)      ; Shouldn't happen??
                    -10)
                   ((keywordp (first clause-item))
                    (or (position (first clause-item) keywordPrecedenceList)
                        20))             ; Must be > length(keywordPrecedenceList)
                   ((null (cddr clause-item))  ; Concept
                    -1)
                   ((cdddr clause-item)         ; N-Ary relation
                    -2)
                   (t -3)))              ; Binary relation
           )
      (if (cdr clauseList)
        (stable-sort (copy-list clauseList) #'< :key #'map-to-number)
        clauseList) )))

(defun form-logical-query (logicalClause &key force-query-p)
  ;; Return a form corresponding to "logicalClause", which is a
  ;;    clause headed by an :AND, :OR, or :NOT operator;
  (let ((operator (car logicalClause))
	listOfTerms resultForm)
    (case operator
      (:not
       (form-predicate-query (second logicalClause) :inverted-p t
			     :force-query-p force-query-p))
      (otherwise				; :and or :or
       (setq listOfTerms
	     (loop for term in (sort-clauses (cdr logicalClause))
		  when (setq term (form-boolean-query term
						      :force-query-p force-query-p))
		  collect term))
       (when (null (cdr listOfTerms))
	 (return-from form-logical-query (car listOfTerms)))
       (setq resultForm
	     `(,(ecase operator (:and 'and) (:or 'or))
	       ,@listOfTerms))
       resultForm)) ))

;;; Patch 2-1-168    7/7/95
;;; Add warning message when we can't find an instance with a particular name;

;; get-matching-instances patched below (#180)

;;; Patch 2-1-169    7/11/95
;;; Change CMUCL conditionalization to CMU; Other CMUCL changes;

(defun most-specific-conjuncts (listOfConjuncts &key destructive-p)
  ;; Return a list of concepts such that any subset of "listOfConcepts"
  ;;    for which there is a concept equal to the conjunction of that subset
  ;;    has been replaced by that concept, recursively;
  ;; The original list is  not destroyed;
  ;; Note: This function assumes that no element of "listOfConjuncts" is
  ;;    subsumed by any other;
  ;; The algorithm relies on the fact that a classified "pure-conjunct"
  ;;    has at least two super-concepts
  (when (null (cdr listOfConjuncts))
    (return-from most-specific-conjuncts listOfConjuncts))
  (let ((specificConjuncts 
	  (if destructive-p listOfConjuncts (copy-list listOfConjuncts)))
	candidates candidate disjunctiveConjunctP)
    (prog ()
       loop (loop for originalConjunct in specificConjuncts
		 do
		 (setq candidates (sub-concepts originalConjunct))
		 (loop
		   (unless candidates
		     (return nil))
		   (setq candidate (pop candidates))
		   (setq disjunctiveConjunctP nil)
		   (cond
		     ((and (pure-conjunction-p candidate)
			   (not (member :being-reclassified-original (system-attributes candidate)))
			   (loop for conjuncts in (pure-conjunction-p candidate)
				thereis
				(loop for c in conjuncts
				     ;; We use the original listOfConjuncts,
				     ;; because the pure-conjunction-p slot
				     ;; contains unconditioned conjuncts.
				     always (or (member c listOfConjuncts)
						;; allow search for candidates below disjunction
						(and (eq (defined-as c) :disjunction)
						     (setq disjunctiveConjunctP t))))))
		      (if disjunctiveConjunctP
			  ;; candidate has a disjunctive conjunct,
			  ;; so we allow search for candidates below it;
			  (loop for c in (sub-concepts candidate)
			       do (push c candidates))
			  ;; we have found a better conjunct
			  ;; The length=2 condition no longer holds BK 2/16/90
			  ;; NOTE: must use "all-super-concepts" below,
			  ;; because there may be intervening concepts
			  ;; between "candidate" and some conjunct due to disjunction  BK 2/7/90
			  (let ((candidateSupers (all-super-concepts candidate)))
			    (loop for tail on specificConjuncts
				 when (member (car tail) candidateSupers)
				 do (setf (car tail) nil))
			    (push candidate specificConjuncts)
			    ;; destructive delete always succeeds because of "push":
			    (delf specificConjuncts nil)
			    ;; enable lower down concepts to become candidates:
			    (push candidate listOfConjuncts)      
			    (go loop))))
		     ((eq (defined-as candidate) :disjunction)
		      (loop for c in (sub-concepts candidate)
			do (push c candidates)))
		  ))))
    specificConjuncts) )

(defun delete-task (task)
  ;; Find "task" and remove it;
  ;; Return "task" if deletion actually occurred;
  (let ((queue (where-is-task task)))
    (when queue
      (delf queue task)
      task) ))

;;; Patch 2-1-170    7/14/95
;;; Fix partition naming bug.  Manifests itself on redefining unnamed partitions;

;; Added *partition-name-counter* above
;; Patched reset-global-variables above

(defun form-partition-name (self)
  ;; Generate a new partition name for "self" using either "self"s name 
  ;;    or "P" suffixed with a number one higher than the current count;
  (symbol-append 
    ("$"
     (or (and (null (partitions self))
	      (name self))
	 (format nil "P~D" (incf *partition-name-counter*)))
     "$") 
    (symbol-package (name self))) )

;;; Patch 2-1-171    7/19/95
;;; Fix context restoration in seal-unsealed-concepts (Patch 151 above);

;;; Patch 2-1-172    7/20/95
;;; Fix concept printing that used to break with NON-LOOM-THING

(defmethod print-object ((self UNARY-CONCEPT) stream)
  #+:CLTL2(when *print-readably* (print-readably-error 'UNARY-CONCEPT self))
  (let* ((name
	   (cond
	     ((not (member :expand-system-defined-print-names 
			   *loom-dialogue-features*))
	      (or (name self) :UNNAMED)) 
	     ((system-defined-name-p self)
	      (let ((*expandSystemDefinedConceptsP* t))
		(declare (special *expandSystemDefinedConceptsP*))
		(generate-concept-definition self :definition-only-p t)))
	     (t
	      (or (name self)
		  (getf (cdar (source-definitions self)) :is)
		  (getf (cdar (source-definitions self)) :is-primitive)
		  (let ((conceptRef (getf (parsed-expressions self) :definition)))
		    (when conceptRef
		      (if (concept-p conceptRef) (name conceptRef) conceptRef)))
		  :UNNAMED))))
	 (shortDef
	   (if (and (symbolp name)
		    (eq (defined-as self) :set)
                    (defined-set-feature self))         ;  TAR 7/20/95
	       (generate-set-definition-string (defined-set-feature self))
	       "")))
    (format stream "|C|~S~A"
	    name shortDef) ))

;;; Patch 2-1-173    7/21/95
;;; Fix incompleteness in disproof

(defmethod not-has-instance-p ((concept UNARY-ENTITY) (instance BASIC-INSTANCE))
  ;; Return t iff "instance" is provably not an instance of "concept";
  ;; TO DO: ADD CYCLE CHECK IN BC MODE???
  ;; Semantic Assumption: Skolems represent UNKNOWN values, and hence
  ;;    whether a skolem belongs to a concept is independent of whether
  ;;    or not that concept is closed;
  (declare (special *collectedConceptTests*))
  (let* ((currentType (db-type instance))
	 (testType (consequent-concept concept))
	 resultP)
    (when (consp currentType)
      ;; disproof succeeds only if "concept" is disjoint from all
      ;;    members of the incoherent type:
      (return-from not-has-instance-p
	(loop for c in currentType
	      always (disjoint-concepts-p c concept))))
    (setq resultP
	  (or (disjoint-concepts-p currentType testType)
	      (and (probe-closed-concept-p testType)
		   (not (skolem-instance-p instance))
		   (not (has-instance-p testType instance)))
              (and (partitions concept)         ; RMM 7/21/95
                   (not-has-instance-in-exhaustive-partition-p concept instance))
	      (and (not (instrumented-subconcept-p currentType testType instance))
		   (instance-contradicts-features-p 
		     instance testType currentType (residue-features instance)))))
    (when (and (boundp '*collectedConceptTests*)
	       (primitive-p concept))
      (push (list* instance `(:conflict ,concept) resultP)
	    *collectedConceptTests*))
    resultP ))

(defun not-has-instance-in-exhaustive-partition-p (concept instance)
  ;; Helping function for "UNARY-ENTITY.not-has-instance-p";
  ;; 'concept' has one or more exhaustive partitions;
  ;; Return t if there exists a partition such that 'instance' 
  ;;    provably does not belong to any member of the partition.
  (loop for p in (partitions concept)
        thereis
        (and (exhaustive-partition-p p)
             (loop for member in (partition-members p)
                   always (not-has-instance-p member instance)))) )

;;; Patch 2-1-174    7/25/95
;;; Fix production loop that dropped bindings on the floor.

(defun apply-production-to-binding-sets (production)
  ;; Apply the action for "production" to each of its new binding sets,
  ;;    i.e., instantiate a task for each binding set;
  ;; Afterwards, clear the list of new binding sets;
  (let ((verb (action-verb production))
	(priority (priority production))
        (currentBindingSets (output-binding-sets production)))
    (setf (output-binding-sets production) nil)
    (loop for b in currentBindingSets
	 do
	 (when *trace-all-p*
	   (inform "~&Fire: ~S ~S~%" (name production) b))
	 (case verb
	   (:do
	    (apply (compiled-do-action production) b))
	   (:perform
	    (apply-action (action production) b))
	   (:schedule
	    (schedule-task
	      (create-task b (action production) nil priority)))
	   (:achieve
	    "NOT YET IMPLEMENTED"))) ))



;;; Patch 2-1-175    7/28/95
;;; Make collection relations & functions work for SET-FEATURES

(defmethod compute-members-of-collection-instance ((self SET-FEATURE))
  ;; Return a list of instances that are members of the instance "self";
  (members self) )

(defmethod compute-cardinality-of-collection ((self SET-FEATURE))
  ;; "self" is a SET-FEATURE, return the number of elements or NIL if infinite set;
  (compute-set-cardinality self) )

(defun form-descriptive-retraction (clause)
  ;; Expand a clause containing an existential or universal quantifier into 
  ;;    a form which will retract the corresponding proposition;   
  (let ((keyword (car clause)))
    (case keyword
      (:all
       `(remove-asserted-value-restriction 
	  ,(second clause) ,(third clause) ,(fourth clause)))
      (:some
       `(remove-asserted-number-restriction
	  ,(second clause) ,(third clause)  1 'INFINITY ,(fourth clause)))
      (:at-least
       `(remove-asserted-number-restriction
	  ,(second clause) ,(fourth clause) ,(third clause) 'INFINITY
	  ,(fifth clause)))
      (:at-most
       `(remove-asserted-number-restriction
	  ,(second clause) ,(fourth clause) 0 ,(third clause) ,(fifth clause)))
      (:exactly
       `(remove-asserted-number-restriction
	  ,(second clause) ,(fourth clause) ,(third clause) ,(third clause)
	  ,(fifth clause)))
      (:not-in
       `(retract-not-in ,(second clause) ,(third clause)))
      (:not-filled-by 
       `(remove-asserted-not-filled-by-restriction
         ,(second clause) ,(third clause) ,(fourth clause)))
      (:same-as
       `(merge-instances ,(second clause) ,(third clause) :retraction))         ;  TAR 7/28/95
      ) ))

;;; Patch 2-1-176    8/9/95
;;; Fix problems in clearing contexts when skolems merge with constants

(defun clear-one-partition (partition &key preserve-tbox-constants-p)
  ;; Remove identifiers from the name space of "partition", and
  ;;    zero-out the list of uninterned objects;
  ;; Note: This code takes advantage of the fact that clearing
  ;;    lists and a doubly-linked heap index is identical as long as
  ;;    we don't care about eliminating the links from instances back
  ;;    into the heap;
  (if preserve-tbox-constants-p	
      (let (tboxConstants)			; :instances partition
	(do-context-partition (nil self partition :skip-anonymous-instances-p t)
	  (when (or (typep self 'TBOX-CONCEPT)         ; RMM 12/10/92
                    (and (not (constant-p self))        ; TAR 8/7/95: constants merged skolem
		         (member :tbox-constant (db-attributes self))))
	    (push self tboxConstants)))
	(clrhash (name-space partition))
	(loop for instance in tboxConstants
	     do (add-identifier-to-name-space 
		  (identifier instance) instance
		  (name-space partition))))
      (clrhash (name-space partition)))
  (setf (anonymous-objects partition) nil))

(defun detach-database-instances (instancesPartition &key destroy-tbox-constants-p)
  ;; Helping function for "clear-one-context";
  ;; For each database instance in "instancesPartition", forget all about it;
  ;; We are careful to step outside of the current world to do our
  ;;    forgetting;
  (let (;(saveCurrentWorld *world*)
        )
;; PHASING OUT WORLDS CODE:
;    (change-world nil)
    (do-context-partition (nil self instancesPartition)
      (when (and (not (meta-concept-p self))
                 (not (constant-p self)))       ; TAR 8/7/95: constants merged w/ skolems
        (forget-instance&history
         self :destroy-tbox-constant-p destroy-tbox-constants-p)))
;; PHASING OUT WORLDS CODE:
;    (when saveCurrentWorld
;      (change-world saveCurrentWorld))
    ))

;;; Patch 2-1-177    8/9/95
;;; Add :dont-dwimmify-keywords and :approximate-open-intervals features


(defun set-features (&rest features)
  ;; Enable the features listed in "features";
  (declare (dynamic-extent features))
  (loop for f in features
       do
       (case f
	 ;; these features are controlled by other variables or functions:
	 (:disable-classifier (disable-classifier))
	 (:disable-completion (disable-completion))
         (:prefer-clos-instances (setq *prefer-clos-instances-p* t))
	 (:closed-world (setq *global-closed-world-p* t))
	 (:open-world (setq *global-closed-world-p* nil))
         (:approximate-open-intervals (setq *approximate-open-intervals-p* t))
	 ;; *loom-features*
	 (( :automatic-clos-classes :disable-hyper-classifier
	   :push-down-primitive-restrictions
	   :domain-implies-role
           :load-obsolete-concepts
           :dont-dwimmify-keywords)
	  (pushnew f *loom-features*))
	 ;; *loom-dialogue-features*:
	 (( :emit-classify-dots :ask-about-conjuction-concepts 
	   :expand-system-defined-print-names
	   :ask-for-concept-names :ask-for-names-immediately
	   :dont-name-system-defined-concepts :warn-about-syntax-corrections
           :warn-on-nonprimitive-clos-classes :warn-on-redefinition
	   :suppress-diehard-output
	   :emit-match-stars :warn-on-slot-overflow)
	  (pushnew f *loom-dialogue-features*))
	 ;; *loom-match-features*:
	 (( :clip-roles :clip-types :display-match-changes)
	  (pushnew f *loom-match-features*))
	 (otherwise
	  (if (search "TRACE-" (symbol-name f))
	      (pushnew f *loom-features*) 
	      (complain "~%Ignoring unknown feature ~S~%" f)))))
  (list-features :dont-display-p t) )


(defun unset-features (&rest features)
  ;; Disable the features listed in "features";
  (declare (dynamic-extent features))
  (loop for f in features
       do
       (case f
	 ;; these features are controlled by other variables or functions:
	 (:disable-classifier (enable-classifier))
	 (:disable-completion (enable-completion)) 
         (:prefer-clos-instances (setq *prefer-clos-instances-p* nil)) ;; RMM 8/12 92
	 (:closed-world (setq *global-closed-world-p* nil))
	 (:open-world (setq *global-closed-world-p* t))
         (:approximate-open-intervals (setq *approximate-open-intervals-p* nil))
	 ;; *loom-features*:
	 (( :automatic-clos-classes :disable-hyper-classifier
            :push-down-primitive-restrictions
	   :domain-implies-role :load-obsolete-concepts :dont-dwimmify-keywords)
	  (delf *loom-features* f))
	 ;; *loom-dialogue-features*:
	 (( :emit-classify-dots :ask-about-conjuction-concepts
	   :expand-system-defined-print-names
	   :ask-for-concept-names :ask-for-names-immediately
	   :dont-name-system-defined-concepts :warn-about-syntax-corrections
           :warn-on-nonprimitive-clos-classes :warn-on-redefinition
	   :suppress-diehard-output
	   :emit-match-stars :warn-on-slot-overflow)
	  (delf *loom-dialogue-features* f))
	 ;; *loom-match-features*:
	 (( :clip-roles :clip-types :display-match-changes)
	  (delf *loom-match-features* f))
	 (otherwise
	  (if (search "TRACE-" (symbol-name f))
	      (delf *loom-features* f)
	      (complain "~%Ignoring unknown feature ~S~%" f)))))
  (list-features :dont-display-p t) )

(defun reset-features ()
  ;; Enable default LOOM features only;
  (loop for f in (list-features :dont-display-p t)
       do (unset-features f))
  (loop for f in '( :open-world :emit-classify-dots
		   :warn-about-syntax-corrections
		   :automatic-clos-classes :warn-on-nonprimitive-clos-classes
		   :load-obsolete-concepts
		   :emit-match-stars :warn-on-slot-overflow :clip-roles
		   :display-match-changes :disable-hyper-classifier)
      do (set-features f)) 
  (list-features :dont-display-p t) )

(defun list-features (&key dont-display-p return-possible-features-p)
  ;; Display a list of features currently enabled (set), and another
  ;;    list of all possible features;
  ;; Return a list of currently enabled features (and optionally also
  ;;    a list of all possible features);
  (let ((features (append
                   (when *prefer-clos-instances-p* (list :prefer-clos-instances)) ;;RMM 8/12/92
		    (list (if *global-closed-world-p* :closed-world :open-world))
                    (when *approximate-open-intervals-p*
                      (list :approximate-open-intervals))
		    *loom-dialogue-features*
		    *loom-match-features*
		    *loom-features*))
	(possibleFeatures
	  `(:open-world :closed-world :approximate-open-intervals
            :prefer-clos-instances
	    :disable-classifier :disable-completion
	    ;; *loom-dialogue-features*:
	    :emit-classify-dots :warn-on-redefinition
	    :long-print-names
	    :ask-for-concept-names :ask-for-names-immediately
	    :dont-name-system-defined-concepts :warn-about-syntax-corrections
            :warn-on-nonprimitive-clos-classes
	    :suppress-diehard-output
	    :emit-match-stars :warn-on-slot-overflow
	    ;; *loom-features*:
            :automatic-clos-classes
	    :disable-hyper-classifier
	    :push-down-primitive-restrictions
	    :domain-implies-role :load-obsolete-concepts
            :dont-dwimmify-keywords
            ;; *loom-match-features*
            :clip-roles :clip-types :display-match-changes
            :trace-foo
	    )))
    (unless dont-display-p
      (inform "~%Possible features:")
      (pprint possibleFeatures *trace-output*)
      (inform "~%Current features:"))
    (if return-possible-features-p
      (values features possibleFeatures)       ; 8/9/93  tar
      features) ))


(defun dwimify-keywords-p ()
  ;; Return t if a symbol with the same name as a keyword gets
  ;;    replaced by the keyword by "validate-keyword".
  (not (member :dont-dwimmify-keywords *loom-features*)) )

(defun validate-keyword (keyword &key query-p non-keywords no-error-p)
  ;; Add a ":" prefix if needed; translate keyword aliases;
  ;; Return valid keyword;
  ;; If "keyword" is a symbol, then if it matches a valid keyword 
  ;;    or keyword alias, return the translated keyword;
  ;;    Otherwise, if no-error-p, return the original symbol;
  ;;    Otherwise, generate an error;
  ;; Pass through if it "keyword" matches "non-keywords";
  (flet ((form-unknown-keyword-error ()
           (if no-error-p
             keyword                    ; return bad, unvalidated keyword
	     (if query-p                       ; report bad keyword
	       (form-query-error "Unknown keyword: ~S" keyword)
	       (parsing-error "Unknown keyword: ~S" keyword)))))
    (let (testKeyword canonicalKeyword)
      (cond
	((keywordp keyword)
	 (setq canonicalKeyword
	       (gethash keyword *loom-keyword-lookup-table*))
         (or canonicalKeyword
             (form-unknown-keyword-error)))
	((member keyword non-keywords)
	 keyword)
        ;; "=" is equivalenced to :same-as in queries:
	((and (eq keyword '=)
              query-p)
         :same-as)
        ((symbolp keyword)
	 (setq testKeyword 
               (find-symbol (string-upcase (symbol-name keyword)) 'KEYWORD))
	 ;; note: "gethash" converts alias to real name:
	 (or (and (dwimify-keywords-p)
                  (gethash testKeyword *loom-keyword-lookup-table*))
             ;; try converting prefixed non-keyword into non-prefixed non-keyword:
             (when (extended-identifier-p keyword)
               (let ((nonExtendedKeyword
                      (values (parse-extended-identifier keyword :no-error-p t))))
                 (when (member nonExtendedKeyword non-keywords)
                   nonExtendedKeyword)))
	     (form-unknown-keyword-error)))
        (no-error-p
         ;; we discovered an error, but can't report it:
         keyword)
	(t					; not a symbol
	 (if query-p
	     (form-query-error "Illegal keyword: ~S" keyword)
	     (parsing-error "Illegal keyword: ~S" keyword)))) )))



;;; Patch 2-1-178    8/9/95
;;; Fix restriction problems


(defun convert-comparisons-to-restrictions (self tbox/cbox)
  ;; Look for comparisons between a role and a constant;
  ;; Convert these into restrictions, add new restrictions, and
  ;;    remove the now redundant comparisons;
  (labels ((open-restrictable-p (object)
             (let (range)
               (and (relation-p object)
                    (setq range
                          (non-forcing-compute-range-of-relation object))
                      ;; KLUDGE UNTIL WE IMPLEMENT TRUE OPEN INTERVALS:
                    (subconcept-p range (loom-constant Integer)))))
           (can-be-converted-p (comparisonOperator FirstRole SecondRole)
             (when (and (relation-p FirstRole)
                        (relation-p SecondRole))
               (return-from can-be-converted-p nil))
             (case comparisonOperator
               ((same-as =)
                t)
               ((<= >=)
                (or (numberp FirstRole)
                    (numberp SecondRole)))
               ((< > /=)
                (and (or (numberp FirstRole)
                         (numberp SecondRole))
                     (or *approximate-open-intervals-p*
                         (open-restrictable-p FirstRole)
                         (open-restrictable-p SecondRole)))))))
    (let ((comparisons (ecase tbox/cbox
			 (:tbox (comparisons self))
			 (:cbox (implied-comparisons self))))
	  sourceCmp)
      (loop for tail on comparisons
	    do
	    (setq sourceCmp (car tail))
	    (when (can-be-converted-p (name (second sourceCmp))
                                      (third sourceCmp)
                                      (fourth sourceCmp))
	      ;; create new source restriction
	      (ecase tbox/cbox
	        (:tbox
		 (push
		  (convert-one-comparison-to-restriction (cdr sourceCmp))
		  (restrictions self)))
	        (:cbox
		 (push
		  (convert-one-comparison-to-restriction (cdr sourceCmp))
		  (implied-restrictions self))))
	      ;; eliminate source comparison:
	      (setf (car tail) nil)))
      (ecase tbox/cbox
	(:tbox (delf (comparisons self) nil))
	(:cbox (delf (implied-comparisons self) nil))) )))


(defun unclassify-one-concept (self)
  ;; Unclassify self;
  ;; Note: "self" may or may not be classified upon entry;
  ;;    (It is classified unless called by "eliminate-merging-concept");
  (integrity-check (null (cdr (source-definitions self))))
  (setf (classified-p self) nil)
  (detach-classify-links self)
  (when (typep self 'TBOX-RELATION)
    (detach-dependent-restrictions self)
    (revise-dependent-instances self))
  (empty-concept self :partitions)
  (undefine-partition-memberships self)
  (remove-parent-links self)
  (emit-classify-string  "-")
  ;; if "self" is interned, increment counter;
  (when (context self)
    (incf *count-of-unclassified-concepts*))
  (incf *number-of-unclassifications*) )

;;; Patch 2-1-179    8/8/95
;;; Fix single-valued computation of roles.

(defun compute-role-is-single-valued-p (role &key dont-update-slot-p)
  ;; Set "(role-is-single-valued-p role)" to t if a max 1 number restriction
  ;;    is attached to the implied domain of "role";
  ;; Return the new status of "role";
  ;; BUG: If "role" is marked as "collection-valued" during sealing
  ;;    and later becomes "single-valued", we can't detect the earlier sealed
  ;;    computation; hence, the database can get screwed up;
  ;; Note: "check-single-valued-status-of-relation" deliberately avoids 
  ;;    tranforming a single-valued role into a collection-valued role to
  ;;    minimize the impact of the above-mentioned bug;
  (let (singleValuedP restriction)
    (cond
     ((or (single-valued-p role)
          (total-p role)               ; PROLOG
          (and (or (auxiliary-lambda-function role)
		   (member :role-with-method (system-attributes role)))	;TAR 10/27/93
               (not (member :multiple-valued (attributes role)))))
      (setf singleValuedP t))
     ((implied-domain role)            ; guard against null domain
      (setq restriction
            (loop for res in (implied-restrictions (implied-domain role))
		  when  (and (eq (feature-type res) :max-restriction)
		          ;; TAR 8/1/95: (eq (relation res) role) replaced by:
			  (subconcept-p role (relation res))
			  (or (null (qualification res))
			      ;; Use MORE-RESTRICTIVE-DEFINED-RANGE instead?
			      (subconcept-p (implied-range role)
					    (qualification res))))
                  return res))
      (when (and restriction
                 (= (upper-bound restriction) 1))
        (setf singleValuedP t))))
    (when (and (role-is-single-valued-p role)
	       (not singleValuedP))
      (warn "Bad news:  The relation '~S' was previously determined to
              be single-valued, but now it's not.~%   ~
             If values have already been stored in corresponding roles of ~
             database instances,~%   ~
             the database must be reinitialized and rebuilt~%"
	    (name role)))
    (unless dont-update-slot-p
      (setf (role-is-single-valued-p role) singleValuedP)) ))


;;; Patch 2-1-180    8/9/95
;;; Fix indexing returning the wrong answers

(defun select-inverse-role-generator (roles concepts)
  ;; Helping function for "get-matching-instances";
  ;; Return two values:
  ;;    (1) a role or index that can serve as a generator of instances
  ;;        with values determined by roles in "roles";
  ;;    (2) t if an index was returned;
  ;; Instead of trying for an optimal generator, we pick the first one we find;
  (loop for r in roles
        do
	(when (member :illegal-role-index (system-attributes r))
	  (complain "~&Illegal index: The role ~S is not a primitive, single-valued role
with no subroles or antecedents." r))  ; DGB 7/30/93
        (loop for index in (query-indices r)
              when (and (or (null (rest (index-roles index)))
                            (subset-p (index-roles index) roles))
                        (member (indexed-concept index) concepts          ;  TAR 8/9/95
                                :test #'(lambda (x y) (subconcept-p y x))))
              do (return-from select-inverse-role-generator (values index t)))
        (when (and (inverse r)
                   (generator-predicate-p (inverse r)))
          (return-from select-inverse-role-generator (values r nil))))
  (values nil nil) )

(defun get-matching-instances (conceptList role/fillersPairs)
  "Return a list of all instances that satisfy each of the concepts in `conceptList'
and have role fillers matching each of the fillers in `role/fillersPairs'.  When
none of the roles has an generator on its inverse, the first concept in
the list is used as the generator of instances (so be careful how you order
that list)."
  (let (relationList)
    (setq conceptList (loop for concept in conceptList
	                    collect (get-concept concept)))
    ;; translate role pairs into conses, one filler per cons:
    (setq role/fillersPairs
	  (loop for (role . fillers) in role/fillersPairs
                as relation = (get-sealed-relation role)
                do (push relation relationList)         ;  TAR 8/9/95
	        nconc (loop for filler in fillers
                            as instance = (get-instance filler)
                            when instance         ;  TAR 7/7/95
                            collect (cons relation instance)
                            else do (grumble "Couldn't find instance ~A in GET-MATCHING-INSTANCES" 
                                             filler)
                            (return-from get-matching-instances nil))))
    (ensure-visibility-of-updates)
    (multiple-value-bind 
      (generatorRoleOrIndex indexP)
      (select-inverse-role-generator relationList conceptList)
      (cond
       (indexP
        (get-matching-instances-using-index-generator
         generatorRoleOrIndex conceptList role/fillersPairs))
       (generatorRoleOrIndex
        (get-matching-instances-using-inverse-of-role-generator
         generatorRoleOrIndex conceptList role/fillersPairs))
       (t
        (get-matching-instances-using-concept-generator
         conceptList role/fillersPairs))) )))


;;; Patch 2-1-181    8/15/95
;;; Clean up features patch in #177.  Fix wrong error call in #141.

;;; Patch 2-1-182    8/25/95
;;; Fix inherited relation computations;  Fix computed relations in get-matching-instances

(defun form-nearest-inherited-fillers-function (inverseLink collectFn)
  ;; Helping function for "form-inherited-fillers-function";
  ;; Form code that uses "collectFn" to return either local fillers or 
  ;;    fillers inherited across "inverseLink" from nearest neighbors;
  `(let (alreadyVisitedNodes fillers)
     (labels ((collect-fillers (self)
	        (let ((localFillers (funcall ,collectFn self)))
		  (push self alreadyVisitedNodes)
		  (if localFillers
                    (setq fillers (bag-append localFillers fillers))
                    (loop for neighbor in (all-role-values self ,inverselink)
			  unless (member neighbor alreadyVisitedNodes)
			  do (collect-fillers neighbor))))))
       (collect-fillers ?instance)
       fillers )))

(defun form-inherited-fillers-function (link method relation queryBody)
  ;; Wrap code around "queryBody" that inherits fillers over "link"
  ;;    in the manner specified by "method";
  ;; The inheritance "method" may be :nearest-neighbor or :union, where
  ;;    :union is the default;
  (let* ((singleValuedP (role-is-single-valued-p relation))
         (var (gensym))
         (inverseLink
	  (if (inverse link)
	      (predicate-symbol (inverse link))
	      (error "The inheritance link ~S does not have an inverse" link)))
	 (collectFn
	  `(function (lambda (?instance)
                       ,(if singleValuedP       ;  TAR 8/22/95
                          `(let ((,var ,queryBody))
                             (when ,var (list ,var)))
                          queryBody))))
         (functionBody (if (eq method :nearest-neighbor)
	                 (form-nearest-inherited-fillers-function
                          inverseLink collectFn)
	                 (form-unioned-inherited-fillers-function 
                          inverseLink collectFn)) ))
    (if singleValuedP                   ;  TAR 8/22/95
      (progn (unless (eq method :nearest-neighbor)
               (inform "Using :union inheritance on single-valued relation ~S~%~
                        This is an unusual thing to do." relation))
             `(let ((fillers ,functionBody))
                (if (null (rest fillers))
	          (first fillers)
	          (warn "Multiple inherited fillers of single-valued role: ~S"
	                ',(name relation)))))
      functionBody) ))

(defun filter-matched-instances (instances conceptList role/fillerPairs)
  ;; Helping function for "get-matching-instances" helpers;
  ;; Return a subset of "instances" that satisfied concepts in
  ;;    "concepts" and matches role values in "role/fillerPairs";
  (let (compiledPredicate)
    (loop for i in instances
          when (and (loop for concept in conceptList
		          always (has-instance-p concept i))
	            (loop for (role . filler) in role/fillerPairs
                          as symbol = (predicate-symbol role)
		          always (cond ((setq compiledPredicate 
                                              (get symbol :loom-compiled-predicate))
	                                (funcall compiledPredicate i filler))
                                       ((role-is-single-valued-p role)   ; TAR 9/27/93.  Removed
                                        (equal filler (funcall symbol i)))
                                       (t       ; use function
	                                (member filler (funcall symbol i)
                                                :test #'equal)))))
          collect i) ))

;;; Patch 2-1-183    8/31/95
;;; Fix delete-concept patch above (#138)

;;; Patch 2-1-184    9/8/95
;;; Fix compute-starting-points to not return any NIL entries


(defmethod compute-starting-points ((self MIN-RESTRICTION))
  ;; Return a set of restriction nodes which subsumes all possible
  ;;    locations of "self" in the taxonomic lattice;
  ;; Strategy:  We already went for a quick classification when the
  ;;    lower-bound of "self" equaled 1;
  ;;    We return a list of all min-1 restrictions at and above
  ;;    self EXCEPT for BINARY-TUPLE;
  (let ((relation (relation self)))
    (cons (min-1-restriction relation)
	  (loop for super in (all-super-concepts relation)
	      unless (or (eq super *binary-tuple*)
			 (null (min-1-restriction super)))
	      collect (min-1-restriction super))) ))

(defmethod compute-starting-points ((self FILLED-BY-FEATURE))
  ;; Return a set of restriction nodes which subsumes all possible
  ;;    locations of "self" in the taxonomic lattice;
  ;; Strategy: 
  ;;    We return a list of all null filled-by restrictions at and above
  ;;    "self" EXCEPT for BINARY-TUPLE;
  (let ((relation (relation self)))
    (cons (null-filled-by-restriction relation)
	  (loop for super in (all-super-concepts relation)
	      unless (or (eq super *binary-tuple*)
			 (null (null-filled-by-restriction super)))
	       collect (null-filled-by-restriction super))) ))


(defmethod compute-starting-points ((self NOT-FILLED-BY-FEATURE))
  ;; Return a set of restriction nodes which subsumes all possible
  ;;    locations of "self" in the taxonomic lattice;
  ;; Strategy: 
  ;;    We return a list of all null not-filled-by restrictions at and above
  ;;    "self" EXCEPT for BINARY-TUPLE;
  (let ((relation (relation self)))
    (cons (null-not-filled-by-restriction relation)
	  (loop for super in (all-super-concepts relation)
	      unless (or (eq super *binary-tuple*)
			 (null (null-not-filled-by-restriction super)))
	       collect (null-not-filled-by-restriction super))) ))


(defmethod compute-starting-points ((self COMPARISON-FEATURE))
  ;; Return a set of comparison nodes which subsumes all possible
  ;;    locations of "self" in the taxonomic lattice;
  ;; Strategy:  Return a list of all comparison features at and above
  ;;    "self" EXCEPT for BINARY-TUPLE;
  (let ((relationship (relationship self)))
    (cons (null-comparison relationship)
	  (loop for super in (super-concepts relationship)
	       when (and (super-concepts super)	; skip BINARY-TUPLE and N-ARY-TUPLE
			 (null-comparison super))
	       collect (null-comparison super))) ) )

(defmethod compute-starting-points ((self REIFIED-COMPARISON-FEATURE))
  ;; Return a set of comparison nodes which subsumes all possible
  ;;    locations of "self" in the taxonomic lattice;
  ;; Strategy:  Return a list of all comparison features at and above
  ;;    self EXCEPT for BINARY-TUPLE;
  (let ((relationship (relationship self)))
    (cons (null-reified-comparison relationship)
	  (loop for super in (super-concepts relationship)
	       when (and (super-concepts super)	; skip BINARY-TUPLE and N-ARY-TUPLE
			 (null-reified-comparison super))
	      collect (null-reified-comparison super))) ) )

;;; Patch 2-1-185    9/8/95
;;; Add :warn-on-redefinition feature.

;; Changes to patch #177 above to add feature

(defun redefine-concept-with-old-definition
       (concept newDefinition conceptOrRelation restoringPreviousDefnP)
  ;; Helping function for "redefine-concept";
  ;; "concept" already has an old definition, which is being replaced by
  ;;    "newDefinition";
  (when (eq concept *thing*)            ;  intercept redefinition of "Thing":
    (redefine-thing newDefinition)
    (return-from redefine-concept-with-old-definition nil))
  (when (member :warn-on-redefinition *loom-dialogue-features*)
    (grumble "Redefining ~(~A~) ~S" conceptOrRelation (or (name concept) concept)))
  (let (oldDefinition)
    ;; save old definition in case of bad parse, unless that
    ;;    one is also bad
    (unless (member :bad-concept-definition (system-attributes concept))
      (setq oldDefinition (car (source-definitions concept))))
    (setf (source-definitions concept) (list newDefinition))
    ;; :newly-redefined attribute will be detected and removed by "revise-one-concept"
    (pushnew :newly-redefined (system-attributes concept))
    ;; "concept" gets posted later, so we avoid doing it now:
    (initiate-revise-subgraph concept :dont-post-concept-p t)
    (when (member :bad-concept-definition (system-attributes concept))
      ;; restore old definition by recursively applying "redefine-concept"
      ;;    to old definition
      (when restoringPreviousDefnP
	;; previous definition was bad too!!
	(complain "That one is also bad!!~%")
	(return-from redefine-concept-with-old-definition nil))
      (when oldDefinition
	(complain "Restoring old definition of ~S~%" (name concept))
	(redefine-concept oldDefinition conceptOrRelation
			  :restoring-previous-defn t))
      ;; indicate bad parse
      (complain "Skipping to next definition ...~%")
      (return-from redefine-concept-with-old-definition nil))
    concept ))


;;; Patch 2-1-186    9/20/95
;;; Make sure we test for intrinsic concept as well as CLOS class concept:

(defmethod retract-conjunct ((instance INSTANCE-WITH-CONCEPTS) conjunct justification)
  ;; Remove "conjunct" from the list of asserted conjuncts for "instance";
  ;; Clear the cache containing the type of "instance";
  (declare (ignore justification))
  (cond 
    ((not (member conjunct (dynamically-asserted-conjuncts instance)))
     (warn "Can't retract concept ~S from instance ~S because
the instance is not asserted to be of that type.~%"
	   (name conjunct) instance ))
    ((or (eq conjunct (loom-concept instance))
	 (eq conjunct (intrinsic-concept instance)))
     (warn "Can't retract concept ~S from instance ~S because ~S
matches the creation type or CLOS class of that instance.~%"
	   (name conjunct) instance (name conjunct)))
    ((monotonic-p conjunct)
     (warn "Can't retract concept ~S from instance ~S because
the concept is marked :monotonic"
	   (generate-external-reference conjunct) instance))
    (t
     (delf (dynamically-asserted-conjuncts instance) conjunct)
     (remove-from-local-instances-index conjunct instance)
     (setf (cached-type instance) nil))) )	; clear cached unification of conjuncts


;;; Patch 2-1-187    9/21/95
;;; Make vectorize-features safer; 

(defun vectorize-features ()
  ;; Returns an integer encoding of the settings of loom features;
  (let ((bitVector 0))
    (multiple-value-bind (features possibleFeatures)
	(list-features :dont-display-p t :return-possible-features-p t)
      (loop for feature in features
	  as pos = (position feature possibleFeatures) ; No trace features!
	  when pos
	    do (setf bitVector (dpb 1 (byte 1 pos) bitVector)))
      bitVector )))

  ;; Clear up old features...
(setq *loom-dialogue-features* 
  (delete :ask-about-redefinitions *loom-dialogue-features*))

;;; Patch 2-1-188    10/6/95
;;; Improve warning message for default :at-least and :at-most restrictions.

(defmethod apply-default ((default RESTRICTION-FEATURE) instance)
  ;; Helping method  for "process-default-assertion-queue";
  ;; TO DO: CONSIDER ADDING RECORD OF DEFAULT HIT SOMEWHERE;
  (grumble "Loom doesn't know how to reason with default ~A~%   ~
            of type ~A. The problem was detected on instance ~S.~%   ~
  Loom will ignore this restriction in its reasoning.~%     ~
  Most likely cause: some concept to which the instance belongs specifies~%   ~
 this default.  The restriction could also be implicit in a default :some~%   ~
 or :the restriction.  You can eliminate this warning by changing the~%   ~
 concept definition." default (feature-type default) instance)
;  (push default (default-feature-hits (modification-summary instance)))
  )

;;; Patch 2-1-189    10/13/95
;;; Change patch 30 to include more featureful role access relations

;;; Patch 2-1-190    10/18/95
;;; Don't use phantom inverses as generators

(defun compute-binary-relation-generator (generatorEntry)
  ;; Called by "help-collect-generators-for-variable";
  ;; Situation: The generator is a binary relation;
  ;; Compute values for the slots "(generator-type generatorEntry)" and
  ;;    "(generator-cardinality generatorEntry)";
  ;; Semi-tricky: If we cannot determine whether a particular referenced
  ;;    relation can be a role generator, we post it and the relation being
  ;;    sealed to *undecidedRolePTable*, and assume it can be a role generator.
  ;;    At the end of sealing, this decision is reviewed -- if the assumption
  ;;    is not correct, the access function or predicate is reoptimized;
  (declare (special *variable* *undecidedRolePTable* *codeObjectBeingSealed*))
  (let* ((generatorTerm (generator-term generatorEntry))
	 (relation (first generatorTerm))
	 (domain (implied-domain relation))
	 (range (implied-range relation))
	 (inverseRelation (and (third generatorTerm) (inverse relation)))
	 usedInverseIndexP generatorRelation otherArgument)
    (labels
      ((generator-relation-p (relation)
	 (let ((predicateSymbol (predicate-symbol relation)))
	 (cond
	   ((compiled-generator-p relation))
	   ((get predicateSymbol :loom-compiled-predicate)
	    nil)
	   (t
	    (integrity-check (and (boundp '*undecidedRolePTable*)
				  (boundp '*codeObjectBeingSealed*)))
            (let ((oldCons (assoc relation *undecidedRolePTable*)))
              (if oldCons
                (pushnew *codeObjectBeingSealed* (cdr oldCons))
                (push (list relation *codeObjectBeingSealed*)
                      *undecidedRolePTable*)) )
	    t))))
       (compute-place2-generator-type ()
	 ;; Based  on the indexing for "relation", set "generator-type" to the
	 ;;    appropriate  value, and indicate whether or not we indexed on the
	 ;;    inverse of "relation";
	 (setf (generator-type generatorEntry)
               ;; TO DO: ELIMINATE THE (tuple-index relation) TEST -- ITS UNRELIABLE:
	       (or (cond ((tuple-index relation)
		          (if (hashed-relation-p relation)
			    :hashed-tuple-relation
			    :scanned-tuple-relation))
		         ((generator-relation-p relation)
		          :role))
		   (and inverseRelation
			(tuple-index inverseRelation)
			(progn (setq usedInverseIndexP t)
			       :scanned-tuple-relation))
		   :non-existent)))
       (compute-place1-generator-type ()
	 ;; Based  on the indexing for "relation", set "generator-type" to the
	 ;;    appropriate  value, and indicate whether or not we indexed on the
	 ;;    inverse of "inverseRelation";
	 (setf (generator-type generatorEntry)
	       (or (and inverseRelation
			(cond ((tuple-index inverseRelation)
			       (if (hashed-relation-p relation)
			         :hashed-tuple-relation
			         :scanned-tuple-relation))
			      ((generator-relation-p inverseRelation)
			       (setq usedInverseIndexP t)
			       :role)))
		   (when (tuple-index relation) 
		     (setq usedInverseIndexP t)
		     :scanned-tuple-relation)
		   :non-existent))))
      (if (eq (third generatorTerm) *variable*) 
        (progn (compute-place2-generator-type)
	       (setq generatorRelation relation)
	       (when usedInverseIndexP
	         (setf (inverse-generator-p generatorEntry) t)
	         (setq generatorRelation inverseRelation))
	       (collect-domain-generator
	        range (generator-agent-time-expression generatorEntry))
	       (setq otherArgument (second generatorTerm))
               (when (eq otherArgument *variable*)      ;  TAR 12/6/94
                 ;; We have an (R ?x ?x) form
                 (collect-domain-generator
	          domain (generator-agent-time-expression generatorEntry))))
	  (progn  ;; (eq (second generatorTerm) *variable*)
	    (compute-place1-generator-type)
	    (setq generatorRelation inverseRelation)
	    (when usedInverseIndexP
	      (setf (inverse-generator-p generatorEntry) t)
	      (setq generatorRelation relation))
	    (collect-domain-generator
	      domain (generator-agent-time-expression generatorEntry))
	    (setq otherArgument (third generatorTerm))))
      ;; now compute the expected cardinality:
      (setf (generator-cardinality generatorEntry)
	    (case (generator-type generatorEntry)
	      (:role
	       (cond
		 ((temporal-p generatorRelation)	; Prefer non-temporal TAR 12/16/92
		  $CARDINALITY-MEDIUM$)
		 ((and (relation-is-single-valued-p generatorRelation)
		       (functional-role-chain-p otherArgument))
		  $CARDINALITY-ONE$)
;                 ((computed-features generatorRelation)        ; Prefer concept to :satisifies relation ;TAR 6/13/95
;                  (+ $CARDINALITY-X-LARGE$ 2))
		 (t
		  $CARDINALITY-SMALL$)))
	      ((:scanned-tuple-relation :hashed-tuple-relation)
	       (if (and (relation-is-single-valued-p generatorRelation)
			(functional-role-chain-p otherArgument))
		   $CARDINALITY-ONE$
		   $CARDINALITY-MEDIUM$)))) )))


;;; Patch 2-1-191    12/29/95
;;; Make Symbolic Intervals work for sets of strings as well:

(defmethod help-validate-set-member
	   ((baseSet SYMBOLIC-INTERVAL) member &key lower-bound upper-bound)
  ;; Return the integer which corresponds to the position
  ;;    of "member" in the symbols of "baseSet",
  ;; OR, if "member" is a CONS, encode it's CAR and CDR;
  ;; Include check for bad end-point in interval-segment;
  (declare (ignore lower-bound upper-bound))
  (cond
    ((consp member)
     (unless
       (and 
	 (setf (car member)
	       (help-validate-set-member baseSet (car member) :lower-bound t))
	 (setf (cdr member)
	       (help-validate-set-member baseSet (cdr member) :upper-bound t)))
       (conditioning-error "End-point of interval `~S` not found in base set '~S'"
			   member baseSet))
     member)
    (t
     (position member (symbols baseSet) :test #'equal))) )      ;  TAR 12/29/95

;;; Patch 2-1-192    1/18/96
;;; Mark system-defined partition concepts as being system-defined!

(defun find-or-create-covering-concepts (self)
  ;; Called by "condition-consequents" and "recondition-consequents";
  ;; Generate a list of covering concepts, one for each exhaustive partition
  ;;    owned by "self";
  ;; Tricky: Creates a cover only if there are at least two members.  Otherwise,
  ;;    assumes that a member added later on will call "recondition-consequents"
  ;;    to trigger this computation;
  (let (coverConcepts)
    (loop for p in (partitions self)
	 when (and (exhaustive-partition-p p)
		   (cdr (partition-members p)))
	 do
	 (push
	   (define-concept :is `(:or ,@(partition-members p))
             :characteristics '(:system-defined)         ;  TAR 1/18/96
	     :classify-immediately 'yes)
	   coverConcepts))
    coverConcepts ))


;;; Patch 2-1-193    1/29/96
;;; Add new function.

(export 'get-version)

(defparameter *release-version-number* 2.1)

(defun get-version ()
  "Multiply returns a float identifying the currentt LOOM version and an integer
identifying the current LOOM patch level."
  (values *release-version-number* *patch-level*) )

;;; Patch 2-1-194    2/5/96
;;; Make value restrictions work for sets of strings

(defun augment-local-value-restriction 
       (localRes valueRestriction &optional classifiedRes)
  (let ((oldValue (local-value-restrictions localRes)))
    (unless (or (member valueRestriction oldValue)
		(eq (first oldValue) (loom-constant INCOHERENT))
		(and (atom valueRestriction)
		     (loop for vr in oldValue
			  thereis (and (atom vr)
				       (subconcept-p vr valueRestriction))))
		(and (consp valueRestriction)
		     (eq (first valueRestriction) ':one-of)
		     (loop for vr in oldValue
			   thereis (and (typep vr 'set-feature)
					(set-equal-p (rest
						      valueRestriction)
						     (members vr)
						     :test #'equal)))))
      (push valueRestriction (local-value-restrictions localRes))
      (setf (classified-value-restriction localRes)
	    (if (null oldValue) classifiedRes nil))
      (setf (local-augmented-p localRes) t)) ))


;;; Patch 2-1-195    2/13/96
;;; Fix existential-query generation in Patch 167 above and here;
;;; Make MV-assertions advance agent time (Patch 34);

(defun compute-backward-chaining-p (self)
  ;; If Loom instances don't get classified under "self", then mark
  ;;    "self" as backward chaining;
  ;; SEE BUGS FILE FOR AN EXAMPLE RELATED TO THIS FUNCTION;
  ;; TO DO: FIGURE OUT IF COMPUTED FEATURES ARE *ALWAYS* BC;
  (let ((alreadyVisitedConcepts nil))
    (labels
      ((backward-chaining-concept-p (concept)
         (and (concept-p concept)
              (or (backward-chaining-p concept)
                  (and (not (sealed-p concept))
                       (help-compute-backward-chaining-p concept)))))
       (help-compute-backward-chaining-p (concept)
         (when (member concept alreadyVisitedConcepts)
           (return-from help-compute-backward-chaining-p nil))
         (when (backward-chaining-p concept)
           (return-from help-compute-backward-chaining-p t))
         (push concept alreadyVisitedConcepts)
         (when 
           (or (subconcept-p concept (loom-constant CONSTANT))
               (pure-set-definition-p concept)
               (and (null (primitive-concepts concept))
                    (conjuncts concept)) ;; not Thing or Relates
               (and (not (primitive-p concept))
                    (loop for dep in (conjuncts concept)
                          thereis
                          (backward-chaining-concept-p dep)))
               (loop for ant in (antecedents concept)
                         thereis (backward-chaining-concept-p ant))
               (loop for f in (computed-features concept)
                     thereis (case (feature-type f)     ;  TAR 2/13/96
                               ((:function :predicate) t)
                               (:satisfies (loop for c in (concept-references f)
                                                 thereis (and (typep c 'N-ARY-RELATION)
                                                              (> (arity c) 2)))))))
           (setf (backward-chaining-p concept) t)  ;; Next line is a KLUDGE ; TAR 8/20/93
	   (KBCLASSES::set-dynamic-clos-slot concept 'backward-chaining-p t)
	   )))
      (help-compute-backward-chaining-p self) )))

;;; Patch 2-1-196    3/13/96
;;; Fix free-variables collection to properly handle nested :collect, :exists;

(defun collect-free-variables (queryOrExpression &key validate-keyword-p)
  ;; Return a list of the free variables occurring in "queryOrExpression";
  (let (freeVariables)
    (labels ((walk-expression (queryOrExpression boundVariables)
	       (loop for expr in queryOrExpression
		    do
		    (cond
		      ((and (question-mark-variable-p expr)
			    (not (member expr boundVariables)))
		       (push expr freeVariables))
		      ((consp expr)
		       (let ((operator (if validate-keyword-p
					   (validate-keyword
					     (first expr) :query-p t :no-error-p t)
					   (first expr))))
			 (if (member operator '(:exists :forall :collect :set-of))  ; TAR 4/20/95
			     (walk-expression 
			       (cddr expr)           ; added! TAR 3/13/96
			       (append (list-of (second expr)) boundVariables))
			     (walk-expression expr boundVariables))))))))
      (walk-expression (list queryOrExpression) nil)
      (remove-duplicates freeVariables)) ))

;;; Patch 2-1-197    3/13/96
;;; Fix commutative property not being handled properly in predicates;

(defun permute (list)
  (if (cdr list)
    (if (cddr list)
      (let ((first (first list))
	    (result nil))
	(loop for sl in (permute (rest list))
              do (loop for i from 0 below (length list)
	               as tail on sl by #'cdr
	               do (push (append (subseq sl 0 i) (cons first tail))
				result)
		       finally (push (append sl (list first)) result)))
	result)
      ;; Special case for length 2 lists:
      (list list (reverse list)))
    (list list)) )

(defun permute-tuples (tupleList)
  (loop for tuple in tupleList
        as last = (last tuple)
        nconc (loop for permutation in (permute (butlast tuple))
                    collect (append permutation last))) )

(defun form-completed-predicate-code
       (localQueryCode recursiveQueryCode parameters relation 
	&key predicate-p instrument-query-p)
  ;; Wrap a lambda expression around a query combined from "localQueryCode"
  ;;    and "recursiveQueryCode";
  ;; If necessary, wrap code that blocks infinite recursion around "recursiveQueryCode";
  ;; Called by "form-primitive-generator-function" and "form-predicate-test-code";
  (declare (special *ignoredParameters*))
  (when (and (null localQueryCode)
             (null recursiveQueryCode))
    (return-from form-completed-predicate-code nil))
  (let (combinedQueryCode resultCode)
    (when (and (binary-p relation)
	       (inheritance-link relation))
      (setq localQueryCode 
	    (form-inherited-fillers-function 
	      (inheritance-link relation) (inheritance-method relation) 
	      relation localQueryCode)))
    (when (and (member :directly-recursive (system-attributes relation))
	       recursiveQueryCode)
      (setq recursiveQueryCode
	    `(let ((goal (list ',(predicate-symbol relation)
			       ,@parameters)))
	       (declare (special *queryGoalTable*))
	       (if (gethash goal *queryGoalTable*)
		   (progn
		     (report-duplicate-subgoal goal nil)
		     nil ;; duplicate goal, return failure
		     )
		   (prog2
		     (setf (gethash goal *queryGoalTable*) t)
		     ,recursiveQueryCode
		     ;; CONSIDER CALLING "remhash" INSTEAD:
		     (setf (gethash goal *queryGoalTable*) nil))))))
    (setq combinedQueryCode
          (combine-query-code relation localQueryCode recursiveQueryCode
                              :predicate-p predicate-p))
    (when (member :commutative (attributes relation))
      (setq combinedQueryCode
            `(permute-tuples ,combinedQueryCode)) )
    (setq resultCode
	  `(lambda ,parameters
	     ,@(when *ignoredParameters*
		 `((declare (ignore ,@(truly-ignored-parameters 
					combinedQueryCode *ignoredParameters*)))))
	     ,@(if (and instrument-query-p
			(not (perfect-p relation)))                 ; DGB 12/17/92
		 `((declare (special *collectedRoleGenerators*))
		   (when (boundp '*collectedRoleGenerators*)
		     (push (cons ,(first parameters) ,(predicate-symbol relation))
			   *collectedRoleGenerators*))
		   ,combinedQueryCode)
		 `(,combinedQueryCode))))
    (if (boundp '*tracePredicateP*)
	(trace-predicate-goal&answer
	  relation parameters resultCode)
	resultCode) ))

;;; Patch 2-1-198    3/13/96
;;; Make assertions to :read-only entities complain;

(defun form-unary-assertion (clause)
  ;; Expand a clause containing a unary predicate into a form which will
  ;;    assert the corresponding proposition;
  (let ((conceptForm (first clause)))   ;  TAR 3/13/96
    (if (and (symbolp conceptForm)
             (boundp conceptForm) 
             (member :read-only (attributes (symbol-value conceptForm))))
      (progn (complain "Error: Attempt to assert to read-only concept ~A" conceptForm)
             nil)
      `(assert-conjunct ,(second clause) ,conceptForm :assertion)) ))

(defun form-binary-assertion (clause)
  ;; Expand a clause containing a binary predicate into a form which will
  ;;    assert the corresponding proposition;   
  ;; TO DO: CREATE EXPRESSION TO PASS AS THE FIRST ARG TO "assert-role-filler";
  ;; TO DO: OPTIMIZE THIS TO CALL "form-assert-role-filler";
  (let ((relationForm (first clause)))   ;  TAR 3/13/96
    (if (and (symbolp relationForm) 
             (boundp relationForm) 
             (member :read-only (attributes (symbol-value relationForm))))
      (progn (complain "Error: Attempt to assert to read-only relation ~A" relationForm)
             nil)
      (if (and (consp (car clause))
               (eq (caar clause) :index))
        `(assert-nth-role-filler 
          ,(caar clause) ,(second clause) ,(third clause) ,(cadar clause))
        `(assert-role-filler ,(second clause) ,relationForm
                             ,(third clause) :assertion))) ))

(defun form-n-ary-assertion (clause)
  ;; Expand a clause containing an n-ary predicate into a form which will
  ;;    assert the corresponding proposition;
  (let ((relationForm (first clause)))   ;  TAR 3/13/96
    (if (and (symbolp relationForm) 
             (boundp relationForm) 
             (member :read-only (attributes (symbol-value relationForm))))
      (progn (complain "Error: Attempt to assert to read-only relation ~A" relationForm)
             nil)
      `(assert-tuple (list ,@(cdr clause)) ,relationForm)) ))


(defun form-unary-retraction (clause)
  ;; Expand a clause containing a unary predicate into a form which will
  ;;    retract the corresponding proposition;
  (let ((conceptForm (first clause)))   ;  TAR 3/13/96
    (if (and (symbolp conceptForm)
             (boundp conceptForm) 
             (member :read-only (attributes (symbol-value conceptForm))))
      (progn (complain "Error: Attempt to assert to read-only concept ~A" conceptForm)
             nil)
      `(retract-conjunct ,(second clause) ,conceptForm :retraction)) ))

(defun form-binary-retraction (clause)
  ;; Expand a clause containing a binary predicate into a form which will
  ;;    retract the corresponding proposition;   
  ;; TO DO: CREATE EXPRESSION TO PASS AS THE FIRST ARG TO "retract-role-filler";
  ;; TO DO: OPTIMIZE THIS TO CALL "form-retract-role-filler";
  (let ((role (car clause))
	(instance (second clause))
	(value (third clause)))
    (cond 
      ((consp role)
       `(retract-nth-role-filler ,(car role) ,instance ,value ,(cadr role)))
      ((and (symbolp role)           ;  TAR 3/13/96
            (boundp role)
            (member :read-only (attributes (symbol-value role))))
       (complain "Error: Attempt to assert to read-only relation ~A" role)
       nil)
      ((eq value :star)
       `(retract-list-of-role-fillers 
	  ,instance ,role 
	  (get-slot-values ,instance ,role)))
      (t
       `(retract-role-filler ,instance ,role ,value :retraction))) ))

(defun form-n-ary-retraction (clause)
  ;; Expand a clause containing an n-ary predicate into a form which will
  ;;    retract the corresponding proposition;
  (let ((relationForm (first clause)))   ;  TAR 3/13/96
    (if (and (symbolp relationForm) 
             (boundp relationForm) 
             (member :read-only (attributes (symbol-value relationForm))))
      (progn (complain "Error: Attempt to assert to read-only relation ~A" relationForm)
             nil)
      `(retract-tuple (list ,@(cdr clause)) ,relationForm)) ))

;;; Patch 2-1-199    3/13/96
;;; Patches found while working on CL-HTTP stuff.

(defun query (variableList expression)
  "Functional interface for running arbitrary queries.  Supports the
same query language as RETRIEVE.  `variableList' is either a single
variable or a list of query variables.  It may be empty.  `expression'
is a query expression suitable for RETRIEVE."
  ;; First analyze the variable list and expression to determine whether a 
  ;;   simpler query form such as "ask" or "get-matching-instances" can be used.
  ;;   If not, then create and compile a call to retrieve.
  (declare (inline compile-query-function)
	   (special *queryPicture*))
  (let ((conceptList nil)
	(role/fillersPairs nil))
    (labels ((basic-form-p (variable form)
	       (and (consp form)
		    (symbolp (first form))
		    (not (keywordp (first form)))
		    (eql (second form) variable)))
	     (concept-form-p (variable form)
	      (and (basic-form-p variable form)
                   (not (property-p (find-concept (first form) :no-warning-p t)))       ;  TAR 3/8/96
		   (null (cddr form))))
	     (binary-relation-form-p (variable form)
	      ;; NOTE: This must follow concept-form-p in tests because
	      ;;   it only tests for length <= 3, instead of = 3.
	      (and (basic-form-p variable form)
		   (not (question-mark-variable-p (third form)))
		   (null (cdddr form))))
	     (check-for-simple-query-p ()
	      ;; Determine whether the "variableList" and "expression" are
	      ;;   simple enough to be handled by "get-matching-instances";
	      ;; It is simple enough if all of the following hold:
              ;;   (1)  only a single variable
              ;;   (2)  at least one concept argument
	      ;;   (3)  either the concept alone at top-level or a single
	      ;;        top-level :and construct
	      ;;   (4)  nothing but concept and binary relation forms.
	      ;; If so, generate the arguments;
	     (let (variable)
	       (when (and variableList
			  (or (symbolp (setq variable variableList))
			      (and (consp variableList)
				   (null (cdr variableList))
				   (symbolp (setq variable
						  (car variableList))))))
		 (cond ((not (consp expression)) nil)
		       ((member (first expression) '(:and and))
			(loop for form in (rest expression)
			      do (cond ((concept-form-p variable form)
					(push (first form) conceptList))
				       ((binary-relation-form-p variable form)
					(push `(,(first form) ,(third form))
					      role/fillersPairs))
				       (t (return-from
					    check-for-simple-query-p nil))))
			(setq conceptList (nreverse conceptList))) ; Make sure at least 1 concept
		       ((concept-form-p variable expression)
			(push (first expression) conceptList)
			t)
		       (t nil))) )))
      (if (check-for-simple-query-p)
	  (if (consp variableList)
	      (mapcar #'list (get-matching-instances conceptList role/fillersPairs))
	      (get-matching-instances conceptList role/fillersPairs))
	  (progn (setq *queryPicture* `(query ',variableList ',expression))
		 (catch 'form-query-catcher
		   (funcall (compile-query-function variableList expression))))) )))

;; help-collect-generators-for-variable patched above (#116)


(defmethod probe-all-fillers-in-concept-p ((self INTERVAL-FEATURE) setOfFillers)
  ;; Helping method for "probe-all-p";
  ;; Return t if all members of "fillers" are instances of "self";
  ;; Note: Logic borrowed from "INTERVAL-FEATURE.has-instance-p";
  ;; BUG: WE DON'T HANDLE REAL NUMBERS YET; - FIXED
  (let ((intervals (members self))) 
    (loop for filler in setOfFillers
	 always
	 (and (numberp filler)                 ;  TAR 3/11/96 ; was integerp
	      (loop for segment in intervals
		   thereis
		   (subsegment-p filler segment)))) ))

(defmethod context ((self T)) nil)

(defun determine-context-of-system-defined-concept (self)
  ;; Called by "intern-concept";
  ;; Situation: "self" is being interned, and doesn't have an assigned
  ;;    context;
  ;; Determine a context for "self" by locating other concepts
  ;;    that "self" depends on that have been assigned a context, and
  ;;    choosing a context that inherits all of them;
  ;; TO DO: CONSIDER ADDING LOGIC THAT AVOIDS RETURNING "BUILT-IN-THEORY"
  ;;    (POSSIBLY IT COULD RETURN *context* INSTEAD);
  (flet ((help-determine-context (self)
	   (or (context self)
	       (determine-context-of-system-defined-concept self)) ))
    (let ((contexts (loop for dep in (depend-ons self)
		      when (and (typep dep 'TBOX-CONCEPT)     ;  TAR 6/27/95
                                (neq dep (loom-constant THING)))
		      collect (help-determine-context dep))))
      ;; note: concepts and relations can't directly depend on depend-ons
      ;;    of computed features (because of cycles)
      (loop for f in (implied-computed-features self)
            as cxt = (context-of-feature f)
	    when cxt do (pushnew cxt contexts))
      ;; Add in contexts of the instances that participate in the set relation.
      (when (and (typep self 'UNARY-ENTITY)
                 (defined-set-feature self)          ;  TAR 6/27/95
                 (consp (members (defined-set-feature self))))          ;  TAR 3/11/96
        (loop for m in (members (defined-set-feature self))
              for cxt = (context m)
              when cxt do (pushnew cxt contexts)))
      (highest-encompassing-context contexts) )))

;;; Patch 2-1-200    2/14/96
;;; Make local restrictions work (patched down from 3.0)

(defun create-local-restriction-safely
       (localRelation localQualification
	              &key local-lower-bound local-upper-bound
                      local-value-restrictions local-non-role-fillers)
  ;; Compute a relation with the defined range (if any) eliminated, and
  ;;    moved into the qualification.
  ;; Then use the new relation and qualification to create a local
  ;;    restriction.
  ;; Called by "add-asserted-xxx-restriction" and friends;
  (multiple-value-setq (localRelation localQualification)
    (compute-local-relation&qualification localRelation localQualification))
  (create-local-restriction 
   localRelation localQualification
   :local-lower-bound local-lower-bound
   :local-upper-bound local-upper-bound
   :local-value-restrictions local-value-restrictions
   :local-non-role-fillers local-non-role-fillers) )

(defun add-asserted-number-restriction
       (instance relation lowerBound upperBound qualification)
  ;; Create a number restriction on "relation", and add the restriction to the
  ;;    asserted restrictions of "instance" and add "qualification" to the
  ;;    qualifications;
  (assert-feature
    instance
    (create-local-restriction-safely 
      relation qualification
      :local-lower-bound lowerBound :local-upper-bound upperBound)) )

(defun add-asserted-value-restriction (instance relation concept)
  ;; Create a value restriction on "relation", and add the restriction to the
  ;;    asserted restrictions of "instance";
  (assert-feature
    instance
    (create-local-restriction-safely 
      relation nil
      :local-value-restrictions concept :local-lower-bound 0)) )

(defun add-asserted-not-filled-by-restriction (instance relation filler)
  ;; Create a not-filled-by restriction on "relation", and add the restriction
  ;;    to the asserted restrictions of "instance";
  (assert-feature
    instance
    (create-local-restriction-safely  
      relation nil
      :local-non-role-fillers (list filler))) )

(defun remove-asserted-number-restriction
       (instance relation lowerBound upperBound qualification)
  ;; Create a (possibly qualified) number restriction on "relation", and
  ;;   remove the restriction from the asserted restrictions of "instance";
  (retract-feature
    instance
    (create-local-restriction-safely 
      relation qualification
      :local-lower-bound lowerBound :local-upper-bound upperBound)) )

(defun remove-asserted-value-restriction (instance relation concept)
  ;; Create a value restriction on "relation", and remove the restriction from the
  ;;    asserted restrictions of "instance";
  (retract-feature
    instance
    (create-local-restriction-safely 
      relation nil
      :local-value-restrictions concept :local-lower-bound 0)) )

(defun remove-asserted-not-filled-by-restriction (instance relation filler)
  ;; Remove a not-filled-by restriction on "relation" from the instance
  ;;    "instance" for the filler "filler";
  (retract-feature
    instance
    (create-local-restriction-safely  
      relation nil
      :local-non-role-fillers (list filler))) )


;;; Patch 2-1-201    3/20/96
;;; Add new functions

(export '(source-definition concept-names relation-names))


(defun source-definition (concept &optional name)
  "Returns the source definition for CONCEPT, using optional NAME to choose
between merged concepts.  Returns :is or :is-primitive as a second value."
  (let ((defns (source-definitions concept))
	(definitionKeyword (if (primitive-p concept) :is-primitive :is)))
    (values
     (if name
	 (getf (cdr (find name defns :key #'car)) definitionKeyword)
         (getf (cdar defns) definitionKeyword))
     definitionKeyword) ))

(defun concept-names (conceptOrName)
  "Return a list of symbols that are the names including synonyms of
'conceptOrName'"
  (mapcar #'car (source-definitions (get-concept conceptOrName))))

(defun relation-names (relationOrName)
  "Return a list of symbols that are the names including synonyms of
'relationOrName'"
  (mapcar #'car (source-definitions (get-relation relationOrName))))


;;; Patch 2-1-202    3/28/96
;;; Speed up :domain-imples-range by 2+ orders of magnitude


(defun compute-role-relations (concept)
  ;; Return a list of binary relations that correspond to roles of "concept";
  (let ((relations nil)
	(domainImpliesRoleP (member :domain-implies-role *loom-features*))
	(testConcept (or (more-specific-consequent concept) concept)))
    (flet ((collect-relations (c)
             (loop for role in (role-cache c)
                   do (pushnew (relation role) relations))
	     ;; Rule 3 of the slot inheritance rules:
	     (when (and domainImpliesRoleP (neq c *thing*))
               ;; Note: This is expensive, but is disabled by default:
;               (do-subconcepts (?r *binary-tuple*)
;                 (when (and (neq (implied-domain ?r) *thing*)
;                            (subconcept-p concept (implied-domain ?r)))
;                   (pushnew ?r relations)))
	       ;; Faster method:  ; TAR 3/28/96
	       (loop for dep in (non-tbox-dependents c)
		     when (and (typep dep 'BINARY-RELATION)
			       (user-defined-p dep))
		     do (if (eq c (implied-domain dep))
			    (pushnew dep relations)
			    (when (and (inverse dep)
				       (eq c (implied-range dep)))
			      (pushnew dep relations))))
		 (loop for dep in (dependents c)
		     when (and (typep dep 'BINARY-RELATION)
			       (user-defined-p dep))
		     do (if (eq c (implied-domain dep))
			    (pushnew dep relations)
			    (when (and (inverse dep)
				       (eq c (implied-range dep)))
			      (pushnew dep relations))))
	       )  ; End domainImpliesRoleP
             ;; Rule 2 of the slot inheritance rules:
             (loop for ftr in (implied-restrictions c)
                   do (pushnew (relation ftr) relations))))
      (convert-roles-to-objects concept)
      (collect-relations testConcept)
      (loop for super in (all-super-concepts testConcept)
            do (collect-relations super))
      relations )))

;;; Patch 2-1-203    4/2/96
;;; Fix wrong argument order in 2nd call to "decode-set-member";

(defmethod generate-decoded-set-members ((self SYMBOLIC-INTERVAL))
  ;; Return a list of (decoded) members of "self";
  ;; CAUTION: Assumes that CALLING function has apriori determined
  ;;    that the set is finite;
  (let (result)
    (loop for segment in (members self)
	 do
	 (if (integerp segment)
	     (push (decode-set-member self segment) result)
	     (loop for i from (lower-bnd segment) to (upper-bnd segment)
		  do (push (decode-set-member self i) result))))
    result ))

;;; Patch 2-1-204    4/5/96
;;;Tricky role fixes having to do with implied domains and consequent concepts

;; Patch compute-role-relations above;

(defun get-role (conceptOrName relationOrName)
  "Return a role for relation `relationOrName' on concept `conceptOrName', or
nil if no such role can exist."
  (let ((concept (get-concept conceptOrName))
        (relation (get-relation relationOrName)))
    (when (and concept relation
               (subconcept-p (or (more-specific-consequent concept ) concept)
			     (implied-domain relation)))
      (or (loop for role in (role-cache concept)
                when (eq (relation role) relation)
                  return role)
          (let ((newRole (create-role)))
            (setf (concept newRole) concept)
            (setf (relation newRole) relation)
            (push newRole (role-cache concept))
            newRole))) ))

;;; Patch 2-1-205    4/18/96
;;; Make this function respect startingTuples in all cases.


(defun form-retrieve-conjunctive-query 
       (outputVariables normalizedQuery inputVariables startingTuples
                        allowDuplicatesP)
  ;; Called by "form-retrieve-query";
  ;; Return a form which corresponds to "normalizedQuery", and contains 
  ;;    nested generator functions and restrictions;
  ;; The original order of the variables is preserved in "outputVariables";
  ;; Note: "freeVariables" combines output variables with any existential
  ;;    variables found during "lifting";
  (let* ((freeVariables
	   (set-difference (collect-free-variables normalizedQuery)
			   inputVariables))
	 (outputTupleForm (if (listp outputVariables)
			      `(list ,@outputVariables)
			      outputVariables))
	 (collectTuplesForm
	   `(push ,outputTupleForm resultTuples))
         (*inputVariables* inputVariables)
	 queryCode didntUseCollectTuplesFormP duplicateFreeP filterCode)
    (declare (special *inputVariables*))
    (flet
      ((maybe-wrap-with-duplicate-removal-code (code)
	 (cond
	   ((or allowDuplicatesP (and duplicateFreeP (not startingTuples)))
	    code)
	   ((consp outputVariables)
	    `(fast-remove-equal-duplicates ,code))
	   (t
	    `(fast-remove-duplicates ,code)))))
      ;; separate out fully-grounded terms:
      (multiple-value-bind (filterQuery residueQuery)
	  (extract-filter-query normalizedQuery freeVariables nil)
	(when filterQuery
	  (setq filterCode (form-boolean-query filterQuery))
	  (setq normalizedQuery residueQuery)))
      (multiple-value-setq (queryCode didntUseCollectTuplesFormP duplicateFreeP)
	(if normalizedQuery
	    (form-collection-query 
	      normalizedQuery outputVariables freeVariables collectTuplesForm)
	    (values `(list ,outputTupleForm) t t)))
      (when filterCode			; wrap with fully-grounded test
	(setq queryCode
	      `(when ,filterCode ,queryCode)))
      (maybe-wrap-with-duplicate-removal-code
       (if didntUseCollectTuplesFormP
	 (if startingTuples		; TAR 4/18/96
	   `(bag-append ,startingTuples ,queryCode)
	   queryCode)
         `(let ((resultTuples ,startingTuples))
            ,queryCode
            resultTuples))) )))


(defun form-retrieve-query (outputVariables normalizedQuery inputVariables 
                                            startingTuples allowDuplicatesP)
  ;; Called by "form-query-code" and "help-translate-collection-formula";
  ;; Return a Lisp form that generates bindings for the variables in "outputVariables"
  ;;    as specified in "normalizedQuery";
  ;; "inputVariables" are variables bound externally to the query;
  ;; "startingTuples" are used to initialize the tuple variable for the query.
  ;;     This feature is used by "form-non-primitive-generator-code" to add
  ;;     additional tuples that the query might miss.  Other callers should
  ;;     pass NIL;
  (declare (special *QueryPicture*))
  (flet ((help-form-retrieve-query (query)
	   (wrap-with-final-generators-declaration
	     (form-retrieve-conjunctive-query
	       outputVariables query inputVariables startingTuples allowDuplicatesP)))
         (test-disjunct-for-use-of-output-variables (disjunct)          ;  TAR 6/13/95
           (let ((unreferencedVars 
                  (remove-if-not #'symbolp
                                 (set-difference 
                                  (list-of outputVariables)
                                  (collect-free-variables disjunct)))))
             (when unreferencedVars
	       (warn "The output variable~P ~{~S~^, ~} not referenced within ~
                      disjunct:~%   ~S~%inside query:~%   ~S"
                     (length unreferencedVars) unreferencedVars disjunct
                     *QueryPicture*)
	       (return-from form-retrieve-query nil)))) )
    (if (eq (first normalizedQuery) :or)
      (if allowDuplicatesP
        `(append ,@(loop for disjunct in (rest normalizedQuery)
                         do (test-disjunct-for-use-of-output-variables disjunct)
                         collect (help-form-retrieve-query 
                                  (eliminate-top-level-existentials disjunct))))
	`(fast-remove-duplicates 
          (append ,@(loop for disjunct in (rest normalizedQuery)
                          do (test-disjunct-for-use-of-output-variables disjunct)
			  collect (help-form-retrieve-query 
                                   (eliminate-top-level-existentials disjunct))))))
      (help-form-retrieve-query normalizedQuery)) ))


(defun form-query-code (outputVariables normalizedQuery inputVariables
			&key generators query-picture embedded-p starting-tuples)
  ;; Generate Lisp form representing optimized code for evaluating the
  ;;    query "normalizedQuery";
  ;; "embedded-p" indicates that the query is embedded inside of another, and
  ;;    hence outer-most declaration should not be wrapped around it;
  (labels ((recursive-query-p (expression)
	     ;; return t if "expression" references a recursive concept;
	     ;;    (not being used as an individual); 
	     (when (consp expression)
	       (or (and (typep (first expression) 'TBOX-CONCEPT)
			(recursive-p (first expression)))
		   (loop for item in (rest expression)
			thereis (recursive-query-p item))))))
    (let ((*userDesignatedGenerators* generators) 
	  (*queryPicture* query-picture) (*worldTimeSuffix* nil)
	  *letVariables* query)
      (declare (special *userDesignatedGenerators* *queryPicture* 
			*letVariables* *worldTimeSuffix*))
      (catch 'form-query-catcher
	(setq normalizedQuery
	      (expand-detects-clauses normalizedQuery))
 	(setq query 
	      (if (null outputVariables)
		  (form-ask-query normalizedQuery inputVariables)
		  (form-retrieve-query 
                   outputVariables normalizedQuery inputVariables 
                    starting-tuples nil)))
	(unless embedded-p
	  (setq query (form-completed-query
			query
			:recursive-p (recursive-query-p normalizedQuery))))
	(return-from form-query-code query))
      nil )))

(defun help-translate-collection-formula (formula)
  ;; Helping function for "help-translate-formula";
  ;; Generate Lisp code representing the collection expression "formula";
  (let* ((outputVariables (second formula))
	 (collectionBody (third formula))
         (inputVariables (set-difference   ; Must be done before existential call
                          (collect-free-variables collectionBody) 
                          (list-of outputVariables))))
    (setq collectionBody (eliminate-top-level-existentials collectionBody))     ;  TAR 10/20/94
    (if (eq (first formula) :set-of)
      ;; BUG: THIS WORKS FOR SIMPLE CASES, *EXCEPT* THAT IT RETURNS THE
      ;;    EMPTY SET ON FAILURE -- NOT RIGHT!!!  THE CATCH NEEDS TO BE
      ;;    PLACED INSIDE OF A PREDICATE THAT HAS SET-VALUED ARGUMENTS:
      (let* ((*runTimeClosedRoleGeneratorP* t)
             (queryCode
              (form-retrieve-query 
               outputVariables collectionBody inputVariables nil nil)))
        (declare (special *runTimeClosedRoleGeneratorP*))
        (wrap-with-run-time-open-role-catcher queryCode t))
      (form-retrieve-query outputVariables collectionBody inputVariables nil t)) ))

;;; Patch 2-1-206    5/2/96
;;; Fix generate-instances for recursive concepts

(defun generate-instances (concept &key asserted-p)
  ;; Generate instances of the concept "concept" in the temporal
  ;;    context *agent-time*;
  (declare (special *collectedConceptGenerators*))
  (when (and (boundp '*collectedConceptGenerators*)
	     (primitive-p concept))
    (pushnew concept *collectedConceptGenerators*))
  (if (recursive-p concept)		; TAR 5/2/96
    (wrap-with-recursion
     (execute-query
      (generate-instances-in-query concept :asserted-p asserted-p)))
    (execute-query
     (generate-instances-in-query concept :asserted-p asserted-p))) )


;;; Patch 2-1-207    5/9/96
;;; Patch N-Ary relation generator code to do better domain generator collect (p85 above)

;;; Patch 2-1-208    5/13/96
;;; Fix handling of temporary concepts


(defun condition&classify-subgraph (self &key classify-only-p)
  ;; If the concepts that "self" depends on have been classified,
  ;;    then condition, and classify "self";
  ;; Nothing happens if some concept which "self" depends on is still
  ;;    unclassified -- we presume that "self" will be revisited later
  ;;    on and built-up then;
  ;; If "self" gets classified, build-up dependents of "self";
  (declare (special *completionMode* *conceptBeingConditioned*))
  (when (or (classified-p self)
	    (member :being-classified (system-attributes self)))
    (return-from condition&classify-subgraph self))
  (when (member :discarded-by-merge (system-attributes self))
    (return-from condition&classify-subgraph (follow-merge-concept-pointers self)))
  (when (not (loop for dep in (depend-ons self)
		  always (classified-p dep)))
    (return-from condition&classify-subgraph self))
  (let (resultConcept status stackContext abortCompletionP)
    (when (and (boundp '*conceptBeingConditioned*)
	       (typep *conceptBeingConditioned* 'TBOX-CONCEPT))
      ;; remember whether *conceptBeingConditioned* represents a conditioning context
      ;; or a completion context, because this attribute might be wiped out later by revision;
      (setq stackContext
	    (cond
	      ((member :being-classified (system-attributes *conceptBeingConditioned*))
	       :being-classified)
	      ((member :being-completed (system-attributes *conceptBeingConditioned*))
	       :being-completed))))
    (addf (system-attributes self) :being-classified)
 #L:trace-build (trace-values "~%condition&classify-subgraph:" self stackContext)
    (unless classify-only-p
      (setq status (condition-one-concept self)))
    (cond
      ((null status)				; failure during conditioning
       (disengage-badly-conditioned-concept self)
       (return-from condition&classify-subgraph nil))
      ((eq status :already-classified)
	(setq resultConcept
	      (and (member :discarded-by-merge (system-attributes self))
		   (follow-merge-concept-pointers self))))
      (t
	(setq status (catch 'classify-concept-catcher
		       (setq resultConcept (classify-one-concept self))))))
    (when (not (keywordp status))
      ;; "status" is neither :reclassify nor :already-classified
      ;; if "self" is interned, decrement counter;
      (when (and (typep self 'TBOX-CONCEPT)
		 (context self))
	(decf *count-of-unclassified-concepts*)))
    ;; :being-classified must be removed before classifying dependents,
    ;;    in case a revision of "self" occurs while classifying them
    (delf (system-attributes self) :being-classified)	; DGB 9/16/91
    
    (cond
      (resultConcept  ;; "self" was actually classified
       (post-uncompleted-concept resultConcept)
       ;; gather statistics, and possibly output a dot:
       (emit-classify-string  ".")
       (incf *number-of-classifications*)
       ;; build-up dependents, except for features:
       (loop for dep in (dependents resultConcept)
	    when (and (typep dep 'TBOX-CONCEPT)
		      (not (undefined-p dep))
		      (not (member :temporary (system-attributes dep)))) ;TAR 3/6/96
	    do (condition&classify-subgraph dep)))
      (status  ;; "self" was not classified, because of abnormal exit
       (integrity-check (member status '(:reclassify :already-classified)))
       #L:trace-build (trace-values "condition&classify-subgraph:" status self)
       (setq abortCompletionP (and (boundp '*completionMode*)
				   (eq *completionMode* :reclassify)))
       (if (member :discarded-by-merge (system-attributes self))
	   ;; must return a concept, even if not classified
	   (setq resultConcept (follow-merge-concept-pointers self))
	   (when (eq status :reclassify)
	     ;; reclassify any concepts that were revised
	     #L:trace-build (trace-values "revisiting classification queue")
	     (classify-all-concepts))))
      (t  ;; Error during conditioning or classification
       (disengage-badly-conditioned-concept self)
       (setq resultConcept self)  ;; must return bad concept
       ))

    ;; Determine whether there is a conditioning context that must be aborted,
    ;; i.e., *conceptBeingConditioned* was already revised and classified;
    ;; Note that this must be checked after all concepts classify,
    ;; because revision of *conceptBeingConditioned* may not force revision
    ;; of all of its nested sub-expressions
    (when (and stackContext
	       (eq stackContext :being-classified)
	       (or abortCompletionP
		   (classified-p *conceptBeingConditioned*)
		   (member :discarded-by-merge
			 (system-attributes *conceptBeingConditioned*))))
      (when (not (classified-p self))
	;; eliminate "self" since a copy of it has already been classified
	#L:trace-build (trace-values "reclaiming sub-expression:" self)
	(unintern-concept self :being-discarded-p t)
	(reclaim-classifiable-object self))
      (throw 'condition-concept-catcher :already-classified))

    ;; Clean up, if reclassification has occurred:
    (when (not resultConcept)
      ;; abort completion if some classified concept had to be revised;
      (when abortCompletionP
	(when (not (classified-p self))
	  #L:trace-build (trace-values "reclaiming aborted consequent:" self)
	  (unintern-concept self :being-discarded-p t)
	  (reclaim-classifiable-object self))
	(throw 'complete-one-concept-catcher nil))
      (if (eq status :reclassify)
	  (progn
	    ;; restart classification of "self" (does nothing if "self" has already classified):
	    #L:trace-build (trace-values "reclassifying subgraph:" self)
	    (setq resultConcept (condition&classify-subgraph self)))
	  (setq resultConcept (follow-merge-concept-pointers self))))
    resultConcept) )

;;; Patch 2-1-209    5/31/96
;;; Forgot to update for lite instances.

(defun find-instance (instanceOrSymbol &key no-warning-p context ignore-package-p)
  ;; Return the ABox instance corresponding to "symbol";
  (let ((permitWarning (not no-warning-p))
	instance)
    (when (stringp instanceOrSymbol)         ; DGB 9/14/92
      (setq instanceOrSymbol (intern (string-upcase instanceOrSymbol))))
    (when (null instanceOrSymbol)
      (when permitWarning
	(warn "Can't find an instance named NIL~%"))
      (return-from find-instance nil))
    (when (or (instance-identifier-p instanceOrSymbol)
	      (instance-p instanceOrSymbol))
      (setq instance 
	    (if ignore-package-p
		(help-find-object instanceOrSymbol :instances t context)
		(get-instance instanceOrSymbol :context context))))
    (when (and instance
	       (mergeable-instance-p instance)
               (discarded-p instance))
      (setq instance nil))
    (when (and (null instance) permitWarning)
      (warn "'~S' is not an instance" instanceOrSymbol))
    instance ))

;;; Patch 2-1-210    6/12/96
;;; Fix a missing function bug; Change List to be a subtype of Cons-Or-Null

;; Done Above

;;; Patch 2-1-211    6/14/96
;;; Don't save system-defined concept assertions in files!

(defmethod generate-asserted-conjuncts ((self INSTANCE-WITH-CONCEPTS))
  ;; Return a list of conjuncts asserted for "instance";
;  (loop for concept in (dynamically-asserted-conjuncts self)
;        collect (name concept))
  (declare (special *saving-to-a-file*))
  (let ((allowSystemDefinedP (not (boundp '*saving-to-a-file*))))
    ;; THIS IS A KLUDGE:
    (loop for concept in (remove (intrinsic-concept self)
				 (dynamically-asserted-conjuncts self))
	  when (or allowSystemDefinedP (user-defined-p concept))
	  collect (name concept)) ))

(defmethod generate-asserted-conjuncts ((self DB-INSTANCE))
  ;; Return a list of conjuncts asserted for "instance";
  (declare (special *saving-to-a-file*))
  (let ((allowSystemDefinedP (not (boundp '*saving-to-a-file*))))
    (loop for (concept . flag) in (conjuncts-table self)
	  when (and (assertion-p flag)
		    (neq concept (intrinsic-concept self))
		    (or allowSystemDefinedP (user-defined-p concept)))
	  collect (name concept)) ))


;;; Patch 2-1-212    7/19/96
;;; Fix functions to handle Franz' interpreted function compilation lossage

;;; Patch 2-1-213    8/8/96
;;; Fixed wrong sense of default mode test

(defmethod withdraw-forward-inferences-from-filler ((filler DB-INSTANCE) instance role)
  ;; Look for value-restrictions on "instance" whose relations
  ;;    specialize or are specialized-by "role";
  ;; For each such restriction, remove support for the value-restriction
  ;;    from the conjuncts of "filler";
  (let (concept)
    (if (eq (strict-cumulative-value-restrictions instance)
	    (cumulative-value-restrictions instance))
	(loop for res in (cumulative-value-restrictions instance)
	     when (subconcept-p role (relation res))
	     do
	     (retract-conjunct filler (value-restriction res) :strict)) 
	(loop for res in (cumulative-value-restrictions instance)
	     when (subconcept-p role (relation res))
	     do
	     (setq concept (value-restriction res))
	     (if (member res (strict-cumulative-value-restrictions instance))
		 (retract-conjunct filler concept :strict)
		 (progn
                   (integrity-check (default-mode-p))   ; Removed bogus NOT TAR 8/8/96
		   ;; if propagation is based on a default value restriction,
		   ;;    then both "instance" and "filler" have to have their
		   ;;    defaults reprocessed:
		   (post-non-analyzable-modified-instance instance :retraction t)
		   (post-non-analyzable-modified-instance filler :retraction t))))) ))

;;; Patch 2-1-214    8/12/96
;;; Patch within-context above to make it safer.

;;; Patch 2-1-215    8/13/96
;;; Suppress warning message, since this function is obviously still needed.

;; Note:  this function is declaimed inline, so we need to include its callers

(defun compute-most-general-antecedents (self)
  ;; Compute the set of most general antecedents of the concept
  ;;    "self" and cache the result;
  ;; Side-effect: Also compute the backward chaining complexity of "self";
  ;; If "(backward-chaining-complexity self)" is non-nil, we assume
  ;;    that both values have already been computed and cached;
  ;; Called by functions that can't be sure whether or not the
  ;;    most general antecedents have already been computed;
  (when (not (backward-chaining-complexity self))
  ;  (warn "OOPS! FAILED TO PRECOMPUTE BC COMPLEXITY")
    (compute-backward-chaining-complexity self))
  (most-general-antecedents self) )

(defun help-generate-instances-in-query (concept &key asserted-p)
  ;; Called by "generate-instances-in-query";
  ;; Return a list containing all CLOS instances that match "concept";
  ;; If "asserted-p", retrieve only CLOS instances whose asserted types
  ;;    specialize concept;
  ;; Strategy: Examine subtrees rooted at (1) the most specific primitive
  ;;    ancestors of "concept", and (2) primitive antecedents of those
  ;;    ancestors (recursively);
  ;; Note:  Unless "concept" is temporal, we don't want to use any temporal
  ;;    sub-concepts for generation.  This is because we can't guarantee that
  ;;    that we will be in an appropriate world time environment.  It also
  ;;    causes problems with semantics since all possible times would need to
  ;;    be searched;
  ;; Comment: This logic is an abbreviated version of that found in
  ;;    "generate-instances-in-query";
  (let ((startingConcepts nil)
        (result nil)
        (alreadyVisitedConcepts nil)
	(dontUseTemporalConceptsP (not (temporal-p concept))))
    (labels
      ((compute-starting-concepts (c)
         (cond
          ((or asserted-p
               (compiled-generator-p c))
           (push c startingConcepts))
	  ((primitive-p c)
           (push c startingConcepts)
           ;; insure computation of "most-general-antecedents":
           (loop for ant in (compute-most-general-antecedents c)
		 unless (or (member ant startingConcepts)
			    (and dontUseTemporalConceptsP (temporal-p ant)))
                do (compute-starting-concepts ant)))
          (t
           (loop for super in (super-concepts c)
                unless (member c startingConcepts)
                do (compute-starting-concepts super)))))
       (compute&filter-local-instances (c)
	 (if (or (subconcept-p c concept)
		 asserted-p)
	     (do-time-sensitive-local-instances (i c)
               (push i result))
	     (do-time-sensitive-local-instances (i c) 
	       (when (has-instance-p
                      concept (get-temporally-offset-instance i))
		 (push i result)))))
       (compute-instances-of-subtree (c)
         (push c alreadyVisitedConcepts)
         (if (and (compiled-generator-p c)
                  (not asserted-p))
           (if (subconcept-p c concept)         ; Check for filtering ; TAR 8/18/93
             (prependf result (funcall (predicate-symbol c)))     ; RMM 8/13/93
             (loop for i in (funcall (predicate-symbol c))
                   when (has-instance-p
                         concept (get-temporally-offset-instance i))
                   do (push i result)))
           (progn
	     (compute&filter-local-instances c)
	     (loop for sub in (sub-concepts c)
	           unless (or (member sub alreadyVisitedConcepts)
			      (and dontUseTemporalConceptsP (temporal-p sub)))
	           do (compute-instances-of-subtree sub)))))
       (compute-instances-of-thing (self)       ; tar 6/3/93 2.0; 2.1 8/12/93
         ;; note: assumes thing does not have a compiled generator predicate;
	 (push self alreadyVisitedConcepts)
	 (compute&filter-local-instances self)
	 (loop for sub in (sub-concepts self)
	       unless (or (eq sub (loom-constant "NON-LOOM-THING"))
			  (member sub alreadyVisitedConcepts)
                          (and dontUseTemporalConceptsP (temporal-p sub)))
	       do (compute-instances-of-subtree sub))))
      ;; instance generation starts here:
      (if (eq concept (loom-constant THING))    ; TAR 8/12/93
        (compute-instances-of-thing concept)
        (progn (compute-starting-concepts concept)
               (loop for sc in startingConcepts
	             unless (member sc alreadyVisitedConcepts)
	             do (compute-instances-of-subtree sc))))
      result )))

;;; Patch 2-1-216    8/16/96
;;; Improve no generators error message in compute-optimal-generators (Patch #137)

;;; Patch 2-1-217    9/10/96
;;; Fix property single-valued-p

;;; Patch 2-1-218    10/2/96
;;; Fix inheritance of :perfect & :monotonic;  Fix not-has-instance-p for constants
;;; Fix :collect & :set-of generators (Patch #116 above)

(defun complete-state-transition-characteristics (self)
  ;; Helping function for "complete-one-concept";
  ;; Inherit :monotonic, :perfect and :temporal characteristics;
  ;; Also, compute :read-only characteristic.
  (let ((allDependOns (list-depend-ons self)))
    (when (and (not (primitive-p self))
	       (or (subconcept-p self (loom-constant CONSTANT))
		   (loop for dep in allDependOns
		         always
                         (or (perfect-p dep)
                             (when (not (completed-p dep))
			       (and (not (primitive-p dep))
				    (subconcept-p
				     dep (loom-constant CONSTANT))))))))
      (setf (perfect-p self) t))
    (when (or (perfect-p self) 
	      (and (not (primitive-p self))
		   (loop for dep in allDependOns
		         always (or (monotonic-p dep)
				    (when (not (completed-p dep))
				      (and (not (primitive-p dep))
					   (subconcept-p 
					    dep (loom-constant CONSTANT))))))))
      (setf (monotonic-p self) t))
    ;; inherit :temporal attribute and have it imply :backward-chaining
    (when (or (temporal-p self)				; TAR 2/11/93
	      (loop for dep in allDependOns
		    thereis (temporal-p dep)))
      (pushnew :temporal (attributes self))
      (complete-temporal-characteristics self)
      )
    ;; inherit :read-only attribute:
    (when
      ;; BUG: CONCEPT WITH NO PRIMITIVENESS AND NOT COMPUTED
      ;;    SHOULD BE READ-ONLY ALSO!!!???
      (and (not (or (member :read-write (attributes self))
                    (and (typep self 'BINARY-RELATION) 
                         (inverse self)
                         (member :read-write (attributes (inverse self))))))
           (or (computed-p self)
               (and (not (primitive-p self))
                    (or (loop for super in (super-concepts self)
                              thereis (member :read-only (attributes super)))
                        (and (depend-ons self)   ; this test is suspect
                             (loop for dep in (depend-ons self)
                                   always (member :read-only (attributes dep))))
                        (and (typep self 'BINARY-RELATION)
                             (inverse self)
                             (member :read-only 
                                     (attributes (inverse self))))))))
      (pushnew :read-only (attributes self))) ))

(defmethod not-has-instance-p (concept instance)          ; TAR 10/2/96
  ;; Situation: "instance" is a non-LOOM object;
  ;; Return t iff "instance" is provably not an instance of "concept";
  (let ((alreadyVisitedConcepts nil)
	(currentType (find-type&residue-features instance))
        (allTypes nil))
    (labels ((collect-satisfied-concepts-in-subtree (rootConcept)
	       (unless (member rootConcept alreadyVisitedConcepts)
		 (push rootConcept alreadyVisitedConcepts)
		 (when (has-instance-p rootConcept instance)
		   (push rootConcept allTypes)
                   (loop for subConcept in (sub-concepts rootConcept)
                         do (collect-satisfied-concepts-in-subtree 
			     subConcept))))))
      (and (not (has-instance-p concept instance))
	   (or (probe-closed-concept-p concept)
	       (and (not (subconcept-p currentType concept))
		    (instance-contradicts-features-p 
		     instance concept currentType nil))
	       (progn (collect-satisfied-concepts-in-subtree *thing*)
		      (loop for c in allTypes
			    thereis (disjoint-concepts-p c concept))))) )))


;;; Patch Loom2.1-219    Halloween 96
;;; Don't let large, finite sets be generators:


(defun generate-instances-in-query
       (concept &key asserted-p dont-remove-duplicates-p)
  ;; Return a list containing all instances that match "concept";
  ;; Note: The keyword :asserted-p is set by rete routines and unsealing
  ;;    routines that scan for cached instances and don't want to see derived
  ;;    instances;
  (cond
   ((and (compiled-generator-p concept)
         (not asserted-p))
    (funcall (predicate-symbol concept)))
   ((eq (defined-as concept) :set)
    (if (primitive-p concept)
      (list-local-instances concept)
      (let* ((setFtr (defined-set-feature concept))
	     (cardinality (and setFtr (compute-set-cardinality setFtr))))
	;; Heuristic to eliminate truly inifinte sets (cardinality = NIL)
	;;   and also very large sets  (cardinality >= $CARDINALITY-INFINITE$)
	;;  - TAR 10/31/96
        (and cardinality
	     (< cardinality $CARDINALITY-INFINITE$)
             (generate-decoded-set-members setFtr)))))
   (t
    (let ((instances
           (help-generate-instances-in-query concept :asserted-p asserted-p)))
      (unless dont-remove-duplicates-p
        (setq instances (fast-remove-duplicates instances)))
      instances))) )

(defmethod generator-predicate-p ((self UNARY-CONCEPT))
  ;; Return t is "self" is capable of acting as a generator of instances;
  ;; "self" can generate instances if it has an auxiliary function, or
  ;;    if it has an ancestor that is a generator, or
  ;;    if it is a non-constant primitive and has no auxiliary predicate;
  ;; CAUTION: "generator-predicate-p" cannot account for the generative
  ;;    abilities of a :satisfies feature (when "self" is not sealed, it
  ;;    may return nil even though a :satisfies exists that can generate
  ;;    instances);
  (or (auxiliary-lambda-function self)
      (and (primitive-p self)
           (not (auxiliary-lambda-predicate self))
           (not (read-only-p self)))
      (and (eq (defined-as self) :set)
	   (let* ((setFtr (defined-set-feature self))
		  (cardinality (and setFtr (compute-set-cardinality setFtr))))
	     ;; Heuristic to eliminate truly inifinte sets (cardinality = NIL)
	     ;;   and also very large sets  (cardinality >= $CARDINALITY-INFINITE$)
	     ;;  - TAR 10/31/96
	     (and cardinality (< cardinality $CARDINALITY-INFINITE$))))
      ;; Tricky:  THING is primitive, but it doesn't show up on the list of 
      ;;    primitive concepts:
      (and (primitive-concepts self)
           (not (subconcept-p self (loom-constant CONSTANT)))       
           (loop for super in (most-specific-concepts (all-super-concepts self))
                 thereis (generator-predicate-p super))) ))

(defun compute-concept-generator (generatorEntry)
  ;; Called by "help-collect-generators-for-variable";
  ;; Situation: The generator is a concept;
  ;; Compute values for the slots "(generator-type generatorEntry)" and
  ;;    "(generator-cardinality generatorEntry)";
  (let* ((generatorTerm (generator-term generatorEntry))
         (concept (first generatorTerm)))
    (setf (generator-type generatorEntry)
          ;; BUG:??? THIS LOOKS LIKE IT WILL IMPROPERLY PROHIBIT RECURSIVELY
          ;;    DEFINED CONCEPTS.  SEE "compute-binary-relation-generator" FOR
          ;;    HOW THOSE CASES CAN BE HANDLED (ITS MESSY):
          (if (generator-predicate-p concept)
            :concept
            :non-existent))
    (when (or (and (eq (generator-type generatorEntry) :non-existent) ;; RMM 2/11/94
                   (not (subconcept-p concept (loom-constant NON-LOOM-THING))))
              ;; Last resort generator for temporal concepts -- 3/22/93 tar
              ;;    This allows generation in the absence of a bound world
              ;;    time variable;
              (temporal-p concept))
      (collect-domain-generator *thing* '*agent-time*))
    (when (not (temporal-p concept))
      (setf (generator-world-time-expression generatorEntry) nil))
    (setf (generator-cardinality generatorEntry)
	  (cond
           ((user-designated-generator-p generatorTerm)
            $CARDINALITY-MEDIUM$)
           ((temporal-p concept)	; Prefer non-temporal TAR 12/16/92
            $CARDINALITY-X-LARGE$)
           ((eq concept *thing*)
            $CARDINALITY-HUGE$)
	   ((eq (defined-as concept) :set)
	    ;; This should always return a computed set cardinality because
	    ;;   of the call to 'generator-predicate-p' above, but we include
	    ;;   the default of infinity cardinality just to be safe. TAR 10/31/96
	    (or (and (defined-set-feature concept)
		     (compute-set-cardinality (defined-set-feature concept)))
		$CARDINALITY-INFINITE$))
           (t
            $CARDINALITY-LARGE$))) ))


;;; Patch 2-1-220   Halloween 96
;;; Other fixes:  Implication dependents, printed representations, set values

(defun collect-implication-dependents (self)
  ;; Helping function for "uncomplete-sublattice" and
  ;;   "post-dependents-for-recompletion";
  ;; Return a list of concepts and relations who must be recompleted
  ;;    because they have an implication, implied-range (of relation),
  ;;    or implied value restriction that depends on a deductive
  ;;    closure that referenced "(more-specific-consequent self)";
  (let (dependents)
    (loop for dep in (non-tbox-dependents self)
	 when (and (typep dep 'TBOX-CONCEPT)
		   (completed-p dep)
		   (neq dep self))
	 do
	 (typecase dep
	   (UNARY-ENTITY
	    (when (or (loop for res in (implied-restrictions dep)
			   thereis (and (eq (feature-type res) :value-restriction)
					(eq (value-restriction res) self)))
		      (and (more-specific-consequent dep)
			   (subconcept-p
			     (more-specific-consequent dep)
			     self)))
	      (pushnew dep dependents)))
	   (TBOX-RELATION
	    (when (eq (implied-range dep) self)
	      (pushnew dep dependents)))))
    dependents))

(defmethod generate-reference-definition ((self INSTANCE-IN-CONTEXT)) ; TAR 10/25/96
  ;; Generate the identifier of the instance "self";
  (when (dont-substitute-names-p)
    (return-from generate-reference-definition self))
  (identifier self) )


(defun find-base-set-in-source-feature (feature)
  ;; Helping function for "compute-base-set";
  ;; Return a base set for "feature" if one exists;
  (flet ((concept--base-set (concept)
           (let ((definedSetFeature (defined-set-feature concept)))
	     (and definedSetFeature (base-set definedSetFeature)))))
    (let (baseSet)
      (if (atom feature)
	  (typecase feature
	    (NUMBER (concept--base-set (loom-constant NUMBER)))
	    (SET-FEATURE (base-set feature))
	    (UNARY-CONCEPT (concept--base-set feature))
	    (otherwise nil))
	  (case (first feature)
	    (:through
	     (when (or (numberp (second feature)) (numberp (third feature)))
	       (concept--base-set (loom-constant NUMBER))))
	    (:one-of
	     nil)		 
	    ((:and :or)
	     (loop for ftr in (rest feature)
		  while (null baseSet)
		  do (setq baseSet (find-base-set-in-source-feature ftr)))
	     baseSet)
	    (:not
	     (find-base-set-in-source-feature (second feature))))) )))

(defun condition-set-value-restriction (concepts localRestriction)
  ;; Helping function for "condition-value-restrictions";
  ;; Return a classified set-feature OR concept representing the conjunction
  ;;    of "concepts";
  ;; Set-features are capable only of representing the restriction of
  ;;    a primitive concept by a set;  If the value restriction represents
  ;;    the restriction of a non-primitive concept by a set, then a new concept
  ;;    must be generated to capture the full definition;
  (declare (special *conceptBeingConditioned*))
  ;; add in a relation range restriction (when one exists)
  ;; note: we cheat here, allowing an implied-range to enter into a tbox restriction:
  (let* ((relation (local-relation localRestriction))
	 range sourceSetFeatures classifiedSetFeatures unaryConcepts
	 newSet members definingConcept)
    (labels ((distribute-concepts (conceptList)
	       ;; Distributes components of conceptList into the appropriate
	       ;; sublists;
	       (loop for c in conceptList
		     do (typecase c
			  (CONS (if (eq (first c) :and)
				    (distribute-concepts (cdr c))
				    (push c sourceSetFeatures)))
			  (SET-FEATURE (push c classifiedSetFeatures))
			  (otherwise
			   (push (defined-set-feature c) classifiedSetFeatures)
			   (push c unaryConcepts))))))
    (setq range (non-forcing-compute-range-of-relation relation))
    (distribute-concepts concepts)
    (when (and range (neq range *Thing*))
      (pushnew (defined-set-feature range) classifiedSetFeatures)
      (push range unaryConcepts))
    (setq newSet
	  (compute-set-feature classifiedSetFeatures sourceSetFeatures nil))
    (setq members (members newSet))
    (when (null members)
      (return-from condition-set-value-restriction :incoherent))
    ;; return either "newSet" or a concept conjoining "newSet" and
    ;;    the unary concepts
    (setq definingConcept (defining-concept (base-set newSet)))
    (pushnew definingConcept unaryConcepts)
    ;; insure that *conceptBeingConditioned* depends on the defining concept
    ;;    for the base set
    (when (typep *conceptBeingConditioned* 'TBOX-CONCEPT)
      (add-link depend-ons *conceptBeingConditioned* definingConcept))
    ;; QUESTION: SHOULD WE JUST ALWAYS GENERATE A CONCEPT HERE???:
    (if (loop for c in unaryConcepts
	     always (subconcept-p definingConcept c))
	newSet
	(define-concept
	  :is `(:and ,@unaryConcepts
		     ,(generate-set-definition newSet))
	  :characteristics (list :system-defined) 
	  :system-characteristics '(:definition-only)
	  :classify-immediately 'yes))
    )))


;;; Patch 2-1-221   1/29/97
;;; Make GET-RELATION check arity if it is supplied for relations;

(defun get-relation (relationOrName &key context kb arity no-error-p)
  "Return the relation named `relationOrName', or `relationOrName' itself if its
not a symbol.  Search looks in `context' (or the current context) and its
super contexts.  If no such relation exists, return nil if `no-error-p' is set;
otherwise, generate an error."
  (when (not (symbolp relationOrName))
    (return-from get-relation relationOrName))
  (obsolete-argument get-relation kb context #'get-context-from-kb)
  (when (eql arity 1)
    (return-from get-relation
      (get-concept relationOrName :context context :no-error-p no-error-p)))
  (let ((rel (or (evaluate-identifier relationOrName :relations context)
		 (and (extended-identifier-p relationOrName)
		      (evaluate-extended-identifier
		       relationOrName :relations)))))
    (when (and arity (not (eql arity (arity rel))))
      (setq rel nil))
    (cond (rel rel)
	  (no-error-p nil)
	  (t (cerror "Return the value NIL" 
		     "There is no relation named `~S'~@[ with arity ~D~]"
		     relationOrName arity))) ))


;;; Patch 2-1-222   3/10/97
;;; Make similar context test use context objects rather than names;

(defun define-context (name typeOfContext parentContexts 
                            &key creation-policy monotonic-p)
  "Create a new context called `contextName' of type `typeOfContext' that
inherits the contexts `parentContexts'.  Legal types are :theory, :workspace,
:island, and :world.  `creation-policy' indicates the meta-class for
instances created in `context' -- this establishes the inference policy
for the context.  Legal policies are `:classified-instance', `:lite-instance',
and :clos-instance.  The default policy creates CLOS instances for workspaces
and LITE instances for theories."
  (when (and (null parentContexts)
             (not (eq name 'BUILT-IN-THEORY)))          ; avoid bootstrap problem
    ;; (make "BUILT-IN-THEORY" the default parent):
    (setq parentContexts '(BUILT-IN-THEORY)))
  (when (null typeOfContext) (setq typeOfContext :workspace)) ; Default value!
  (setq parentContexts                ;  TAR 3/1/94
          (loop for parentName in parentContexts
                as parent = (find-context parentName)
                when parent
                  collect parent
                  else do 
                  (grumble "Can't inherit context ~S while defining context ~S~%~
                             because ~S is undefined.  Abandoning definition of ~S."
                            parentName name parentName name)
                  (return-from define-context nil)))
  (let* ((newCxt (or (find-preexisting-but-compatible-context
                      name typeOfContext parentContexts)
                     (make-instance 
                       (case typeOfContext
                         (:theory 'THEORY-CONTEXT)
                         (:island 'ISLAND-CONTEXT)
                         (otherwise 'WORKSPACE-CONTEXT)))))
         (preexistingContextP (type-of-context newCxt)))
    (cond
     ((eq newCxt :exit)
      (return-from define-context nil))
     ((not (symbolp name))
      (complain "Illegal context name ~A.  Context names must be symbols." name)
      (return-from define-context nil)))
    (setf (type-of-context newCxt) typeOfContext)
    ;; assign parameters common to defining and REdefining a context:
    (setf (instantiation-class newCxt)
          (compute-instantiation-class newCxt creation-policy))
    (setf (monotonic-mode-p newCxt) monotonic-p)
    ;; exit if its a preexisting context:
    (when preexistingContextP
      (return-from define-context nil))
    (setf (name newCxt) name)
    ;; assign its parents (which are now actual contexts)
    (setf (parent-contexts newCxt) parentContexts)
    ;; THIS IS MESSED UP -- IT APPARENTLY WAS NEVER EXECUTED IN 2.0:
    ;    (when (eval-concept-id 'CONTEXT)       ; add to the extension of "Context";
    ;      ;; note: conditionalized here to assist bootstrapping
    ;      (add-to-local-instances-index (eval-concept-id 'CONTEXT) newCxt))       
    ;; finish the initialization
    (initialize-context newCxt)
    (when (theory-p newCxt)
      (relink-bottom-theory))
    newCxt ))

(defun relink-bottom-theory ()
  ;; Find or create BOTTOM-THEORY, and relink it so that it is below all
  ;;    other :theory contexts;
  (let ((bottomCxt (find-or-create-BOTTOM-THEORY)))
    (labels ((collect-leaf-theories ()
	       (loop for cxt in (list-contexts)
		    when (and (neq cxt bottomCxt)
                              (theory-p cxt)
                              (loop for child in (child-contexts cxt)
                                   never (theory-p child)))
		    collect cxt)))
      (loop for parentCxt in (parent-contexts bottomCxt)
	   do (delf (child-contexts parentCxt) bottomCxt))
      (setf (parent-contexts bottomCxt) (collect-leaf-theories))
      (setf (context-precedence-list bottomCxt) nil)
      (initialize-context bottomCxt) )))


(defun initialize-context (context)
  ;; Allocate and initialize partitions;
  ;; If "exported-partitions" is NIL, inherit its value;
  ;; Insure value for "kb-package-name";
  ;; Add "context" to *context-table*;
  ;; TO DO: FIGURE OUT IF WE CAN SPEED THIS UP FOR WORKSPACE CONTEXTS
  (loop for parent in (parent-contexts context)
	do (push context (child-contexts parent)))
  (compute-context-precedence-list context)
  (create-all-context-partitions context)
    ;; add new context object to *context-table*
  (addf-assoc *context-table* (name context) context :test #'equal) )


(defun find-preexisting-but-compatible-context (name typeOfContext newParents)
  ;; Helping function for "define-context";
  ;; If a preexisting context with the same name exists, check to
  ;;    see if its type and parents are the same;
  ;; If so, return the old context for reuse;
  ;; Otherwise, ask the user if its ok to destroy the old context;
  ;; If not, return :exit;
  (let ((oldCxt (find-context name)))
    (when (setq oldCxt (find-context name))
      (when (and (eq (type-of-context oldCxt) typeOfContext)
                 (loop for oldParent in (parent-contexts oldCxt)
                       always (member oldParent newParents))
                 (= (length newParents) (length (parent-contexts oldCxt))))
        (return-from find-preexisting-but-compatible-context oldCxt))
      (grumble "Can't define a context named ~A because another context with
the same name and different definition already exists." name)
      (if (yes-or-no-p "Destroy old context ~A and all contexts below it?"
                       (name oldCxt))
        ;; if yes, destroy old context and its children, and return nil;
        (progn
          (destroy-context oldCxt)
          nil)
        ;; signal abandonment of new context definition:
        :exit)) ))


;;; Patch 2-1-223   3/20/97
;;; Make this work for (:at-least 1 ?r)

;; Patched help-collect-generators-for-variable above (#116)

;;; Patch 2-1-224   4/2/97
;;; Make more-specific-consequent code work properly

;; Patched compute-role-relations above (#202)

;;; Patch 2-1-225   4/3/97
;;; Make this not do bad things with very very large finite sets.

;; Patch propagate-within&between-restrictions above (#134)


(defun propagate-set-restriction-to-fillers&upper-bound (setFeature localRestriction)
  ;; Called by "propagate-using-value-restrictions" ;
  ;; If the cardinality of the members of "setFeature" is less than the
  ;;    upper bound, then reduce the upper bound;
  ;; If the cardinality equals the lower bound, then insure that all
  ;;    set members are also role fillers;
  (declare (special *conceptBeingConditioned*))
  (let ((cardinality (compute-set-cardinality setFeature))
	(upperBound (local-upper-bound localRestriction))
	(lowerBound (local-lower-bound localRestriction))
	oldFillers newFillers)
    (when (or (null cardinality)	        ;; exit unless set cardinality
	      (and upperBound			;;    is at most the upper bound
		   (< upperBound cardinality)))
      (return-from propagate-set-restriction-to-fillers&upper-bound nil))
    ;; make upper bound at most the cardinality of the set:
    (augment-local-upper-bound localRestriction cardinality)
    (when (and (eql cardinality lowerBound)
	       (< cardinality 11))		; don't get too ridiculous
      ;; push list of set members into set of role fillers;
      (setq oldFillers (local-role-fillers localRestriction))
      (when (= cardinality (length oldFillers))
	(return-from propagate-set-restriction-to-fillers&upper-bound))
      (setq newFillers (generate-decoded-set-members setFeature))
;      (setq definingConcept (non-forcing-compute-range-of-relation
;			      (local-relation localRestriction)))
;; THIS APPEARS TO BE A REMNANT INHERITED FROM 1.4 THAT IS NO LONGER APPLICABLE: RMM 9/30/92
;      (when (not (or (typep *conceptBeingConditioned* 'TBOX-CONCEPT)
;		     (subconcept-p definingConcept (loom-constant CONSTANT)))) 
;	;; situation: we are conditioning an instance, so we must convert
;	;;    "newFillers" to instances immediately (instead of at sealing time)
;	(setq newFillers
;	      (loop for f in newFillers
;		   collect
;		   (or (get-instance f)
;		       (create f definingConcept)))))
      (loop for f in newFillers
	   do (augment-local-role-fillers localRestriction f))) ))


;;; Patch 2-1-226   */*/97
;;; Allow NIL in (tell (:create FOO NIL))

(defun condition-create-proposition (proposition)
  ;; Condition "proposition" of the form (:create <variable> <concept> <closP>)
  ;; Return a clause of the form (:create <variable> <concept> <closP> <identifier>)
  ;;    where <identifier> is an optional identifier of the instance to be created;
  ;; Tricky: If "<variable>" is an identifier, the gensym of that variable must be
  ;;    placed into the top-most let variables, so that subsequent propositions will
  ;;    substitute the variable for the identifier;
  ;;    Otherwise, "<variable>" will be declared in an inner "let" clause, and treated
  ;;    by subsequent clauses as if it were an external variable;
  (let ((variable (second proposition))
        (concept (third proposition))
        (identifier nil))
    (when (identifier-reference-p variable)
      (setq identifier variable)
      (setq variable (form-conditioned-instance variable :create-p t)))      
    `(:create
      ,variable
      ,(and concept (form-conditioned-predicate concept)) ;TAR 4/30/97 Allow NIL
      ,(fourth proposition)             ; :clos or nil
      ;; append a fourth value if an identifier for the created instance
      ;;    is provided:
      ,@(when identifier
          (list identifier))) ))

;;; Patch 2-1-227   Cinqo de Mayo, 1997
;;; generate-dereferenced-expression fix to handle :relates for arbitrary relation

;; Patched in #19 above.

;;; Patch 2-1-228   7/17/97
;;; Make perfect concepts closed all the time;  Don't dwim quotes.

;; probe.lisp

(defun probe-closed-concept-p (self)
  ;; Return t iff the set of fillers of "self" is closed;
  ;; Note:  Roles can only be closed during default mode;
  (or (perfect-p self)			; TAR 7/16/97
      (and (default-mode-p)
	   (concept-is-closed-p self))) )

;; condition.lisp

(defun touch-conjunction-concept (conjuncts &key source-terms temporary-p)
  ;; Find or create a concept which represents the conjunction
  ;;    of the concepts "conjuncts"; Return the result;
  ;; If :log-system-generated-concepts is set, add an entry to
  ;;    *system-generated-concept-log* indicating which concept
  ;;    definition was responsible for this new concept;
  ;; Called by "condition-value-restrictions", "condition-xxx-domain",
  ;;    "condition-xxx-range" and "condition-implication";
  ;; If a new concept is created the user may be asked to name it,
  ;;    and a test for incoherence is made;
  ;; Note: "touch-conjunction-concept" is destructive;
  ;; CAUTION: This function can't handle recursive classification, and hence
  ;;    should not be passed complex conjuncts;
  (declare (special *conceptBeingConditioned*))
  (labels ((quote-symbol-references
	     (expression)
	     (cond
	       ((atom expression) expression)
	       ((member (first expression) '(:one-of :filled-by :not-filled-by))
		(case (first expression)
		  (:one-of 
		   `(:one-of ,@(generate-instance-references (rest expression))))
		  (otherwise
		   `(,(first expression)
		     ,(second expression)
		     ,@(generate-instance-references (cddr expression))))))
	       (t
		(loop for term in expression
		     collect
		     (quote-symbol-references term))))))
    (when (not (or conjuncts source-terms))
      (return-from touch-conjunction-concept *Thing*))
    (when source-terms				; RMM 3/30/92
      ;; try to move concepts in the source into the list of conjuncts
      (let ((sourceTerms source-terms))
	(setq source-terms nil)
	(loop for term in sourceTerms
	     do
	     (if (and (consp term)
		      (eq (first term) :and))
		 (loop for c in (rest term)
		      do
		      (if (concept-p c)
			  (pushnew c conjuncts)
			  (push c source-terms)))
		 (push term source-terms)))))
    (setq conjuncts
	  (most-specific-conjuncts (most-specific-concepts conjuncts)))
    ;; At this point "conjuncts" contains the most specific
    ;;    concepts existing in the classified taxonomy
    (if (or (cdr conjuncts) source-terms)
	(let (conjunctionConcept)
	  ;; put quotes back on symbols inside of :one-of and :filled-by:
	 ; (setq source-terms (quote-symbol-references source-terms))  ; No. TAR 7/16/97
	  (setq conjunctionConcept
		(define-concept
		  :type (if source-terms
			    :concept
			    (concept-or-relation (car conjuncts)))
		  :is `(:and ,@conjuncts ,@source-terms)
		  :characteristics '(:system-defined)
		  :system-characteristics (if temporary-p
					 '(:definition-only :temporary)
					 '(:definition-only))
		  :classify-immediately 'yes))
	  (when (not temporary-p)
	    (acquire-concept-name-immediately conjunctionConcept))
	  (when (and (boundp '*insideMatch/FireLoopP*)
		     (not (boundp '*completionMode*)))
	    ;; if we are in the middle of a match, complete and seal immediately:
	    (complete-all-concepts))
	  conjunctionConcept)
	;; else just return single conjunct:
      (car conjuncts)) ))


;;; Patch 2-1-229   7/24/97
;;; Make this correctly handle ?variable in function position.

(defun destructively-substitute-variable-name
       (expression newParameter oldParameter &key form-p)
  ;; Called by "reparameterize-lambda-expression" and "rename-symbols-in-form";
  ;; Destructively substitute for any symbol "oldParameter" used as a
  ;;    variable in "expression" the symbol "newParameter";
  ;; "form-p" is true if "expression" is a form; otherwise it is assumed
  ;;    to be a list of forms;
  ;; TO DO: REWRITE THIS USING A REAL CODE WALKER;
  ;; UPGRADE: PUT IN CODE FOR macrolet AND ...;
  (let (item)
    (cond
      (form-p
       (case (car expression)
	 ((let prog let*)
	  (integrity-check (not (member newParameter (second expression))))
	  (loop for tail on (cadr expression)
	       do
	       (let ((varAssign (car tail)))
		 (cond
		   ((consp varAssign) 
		    (destructively-substitute-variable-name
		      varAssign newParameter oldParameter))
		   ((eq varAssign oldParameter)
		    (setf (car tail) newParameter)))))	       
	  (destructively-substitute-variable-name
	    (cddr expression) newParameter oldParameter))
	 (lambda
	   (integrity-check (not (member newParameter (second expression))))
	   (destructively-substitute-variable-name
	     (cadr expression) newParameter oldParameter)
	   (destructively-substitute-variable-name
	     (cddr expression) newParameter oldParameter))
	 ((flet labels)
	  (loop for fdef in (cadr expression)
	       do
	       (integrity-check (not (member newParameter (second fdef))))
	       (destructively-substitute-variable-name
		 (cadr fdef) newParameter oldParameter)
	       (destructively-substitute-variable-name
		 (cddr fdef) newParameter oldParameter))
	  (destructively-substitute-variable-name
	    (cddr expression) newParameter oldParameter))
	 (cond
	  (loop for condition in (cdr expression)
	       do (destructively-substitute-variable-name
		    condition newParameter oldParameter)))
	 (quote nil)
	 (otherwise
	  (destructively-substitute-variable-name
	   expression  ; (cdr expression)  ; (?c ?i) is legal now! TAR 7/24/97
	   newParameter oldParameter))))
      (t
       (loop for tail on expression
	    do
	    (setq item (car tail))
	    (cond
	      ((consp item)
	       (destructively-substitute-variable-name
		 item newParameter oldParameter :form-p t))
	      ((eq item oldParameter)
	       (setf (car tail) newParameter)))))))
  expression )

;;; Patch 2-1-230   7/28/97
;;; Fix problem introduced by the split into baseRelation & qualification.

(defun compute-value-restriction (concept relation &key return-a-list-p)
  ;; Return the value-restriction of "concept" on "relation";
  ;; If "return-a-list-p", return a list of concepts, rather than
  ;;    joining them to form a single concept;
  ;; Note: Assumes that "concept" and "relation" have been classified;
  (let (baseRelation qualification restriction valueRestrictions)
    (multiple-value-setq (baseRelation qualification)
      (compute-local-relation&qualification relation nil))
    (setq restriction
          (loop for res in (implied-restrictions concept)
                when (and (eq (feature-type res) :value-restriction)
                          (eq (relation res) baseRelation)
                          (eq (qualification res) qualification))
                return res))
    (when restriction
      (return-from compute-value-restriction 
        (let ((result (consequent-concept
                       (compute-defining-concept
                        (or (value-restriction restriction) 
                            (implied-range relation))))))
          (if return-a-list-p
            (list result)
            result))))                            
    (setq valueRestrictions			
          (loop for res in (implied-restrictions concept)
               when (and (subconcept-p baseRelation (relation res))
                         (eq (feature-type res) :value-restriction)
                         (value-restriction res))
               collect (consequent-concept 
                        (compute-defining-concept
                         (value-restriction res)))))
    (cond
     (return-a-list-p
      (let ((impliedRange (consequent-concept (implied-range relation))))
        (if valueRestrictions
          (cons impliedRange valueRestrictions)
          (list impliedRange))))
     (valueRestrictions
      (consequent-concept
       (compute-conjunction-concept 
        (cons (implied-range relation) valueRestrictions))))
     (t
      (consequent-concept (implied-range relation)))) ))



;;; Patch 2-1-231   9/9/97
;;; Make this respect asserted negations:

(defmethod detect-default-conflict-p ((default UNARY-ENTITY) instance)
  ;; Helping method for "process-default-assertion-queue";
  ;; Return t if "default" is inconsistent with "instance";
  ;; We test:
  ;;    (1) If "default" is disjoint from concepts in "(db-type instance)", OR
  ;;    (2) If the implied restrictions attached to "default" conflict
  ;;        with asserted or strictly inherited restrictions on "instance";
  ;;    (3) If a value restriction attached to "default" conflicts with
  ;;        a filler of the corresponding role;
  ;;    (4) If "default" is a subtype of an asserted Negation concept of "instance";
  (or (disjoint-concepts-p (strict-db-type instance) default)
      (loop for feature in (implied-restrictions default)
	  thereis (detect-default-conflict-p feature instance))
      (loop for concept in (asserted-negations instance) ; TAR 9/9/97
	  thereis (subconcept-p default concept))) )


;;; Patch 2-1-232   11/13/97
;;; Fix some duplicate-free generation and incoherence problems

(defmethod duplicate-free-predicate-p ((self TBOX-RELATION))
  ;; Return t if a retrieve of fillers of the predicate "self"
  ;;    is guaranteed to be free of duplicates (without the necessity
  ;;    of applying "remove-duplicates" anywhere inside of the call);
  (or (relation-is-single-valued-p self)
      (and (or (primitive-p self)
	       (eq (defined-as self) :inverse))	; RMM 12/12/91
	   (null (sub-concepts self))
	   (null (antecedents self))
	   (not (recursive-p self)))) )

(defmethod duplicate-free-predicate-p ((self UNARY-ENTITY))
  ;; Return t if a retrieve of instances of "self" is guaranteed
  ;;    to be free of duplicates;
  (and (primitive-p self)
       (null (sub-concepts self))
       (null (antecedents self))
       (not (recursive-p self))) )

(defun recompute-retracted-instance-type (instance)
  ;; Replace the TYPE of "instance" with a rock-bottom type;
  ;; If this causes the type to change (i.e., to become more general),
  ;;    withdraw any forward inferences that are now unsupported,
  ;;    detonate any type bombs affected by the change, and recompute
  ;;    any strict role fillers inferred for "instance";
  ;;    Finally, check for incoherence;
  ;; Note: "post-incoherent-instance" and (indirectly)
  ;;    "propagate-forward-inferences-to-filler" and "propagate-forward-inferences",
  ;;    set the slot "retraction-message" to :detect-incoherence.  Also,
  ;;    "compute-rock-bottom-type" sets it.  This forces a check for incoherence
  ;;    even when the type remains constant (i.e., by checking for feature conflicts);
  ;; Note: The value of "(residue-features instance)" is recomputed either by
  ;;    "detect-incoherence-p" (where it aids the incoherence checking) or here
  ;;    in the case that incoherence detection is skipped;
 #L:trace-types (trace-values "recompute-retracted-instance-type" instance)
  (let* ((oldType (db-type instance))
	 (newType (compute-rock-bottom-type instance))
	 (modificationSummary (modification-summary instance))
	 (checkForIncoherenceP
	   (eq (retraction-message modificationSummary) :detect-incoherence)))
    (if (or (neq oldType newType)
	    checkForIncoherenceP)
	(progn
	  (setf (strict-db-type instance) newType)
	  (setf (db-type instance) newType)
	  (detonate-type&conflict-bombs instance newType :retraction nil)
	  (withdraw-all-strict-role-fillers instance)
	  ;; nullify asserted features before they get recomputed by "detect-incoherence-p":
	  (setf (residue-features instance) nil)
	  (detect-incoherence-p instance oldType)
	  (withdraw-unsupported-forward-inferences instance))
	;; set initial value for "residue-features"
	;; ELMINATE M-V-BIND WHEN WE ELIMINATE INTEGRITY CHECK:
	(multiple-value-bind (residue incoherentP)
	    (compute-residue-features-p instance)
	  (integrity-check (not incoherentP))
	  (setf (residue-features instance) residue)
          (when (member :recompute-features (db-attributes instance))
            (withdraw-unsupported-forward-inferences instance)
            (delf (db-attributes instance) :recompute-features))))
    ;; note: no forward propagation is needed at this point, i.e., things
    ;;    are already up to date in this regard.
    ))


;;; Patch 2-1-233   2/6/98
;;; Fix argument order bug.

(defun project-range-of-n-ary-relation (relation butLastPlaces)
  ;; Called by "form-n-ary-generator" and "run-time-apply-function";
  ;; Situation: The range (last place) of "relation" is not single-valued
  ;;    wrt the preceeding places;
  ;; Scan all tuples in "relation" and for those that match "butLastPlaces"
  ;;    on all but the last place, project out the value of the last place;
  (update-tuple-index-for-merges relation)
  (let ((tupleIndex (tuple-index relation))
	result)
    (flet ((collect-from-matching-tuples (dummy tuple)
	     (declare (ignore dummy))
	     (when (loop for v1 in butLastPlaces
		       as v2 in tuple
		       always (equal v1 v2))
	       (push (car (last tuple)) result))))
      (typecase tupleIndex
	(LIST (loop for tuple in tupleIndex
		  do (collect-from-matching-tuples nil tuple)))
	(otherwise			; hash table
	 (maphash #'collect-from-matching-tuples tupleIndex)))
      result )))

;;; Patch 2-1-234   3/6/98
;;; Fixed Patch 100 above.  Added :at-most 0 to short cut on incoherent :all

;;; Patch 2-1-235   3/10/98
;;; Make redefinitions of built-in sets be more robust:

(defvar *built-in-set-alist* nil)

(defun initialize-set-features ()
  ;; Helping function for "initialize-network";
  ;; Create set features for the concepts Constant, Number, Integer,
  ;;    Symbol, and String;
  ;; Assign the value :infinite-set to the set features so that
  ;;    "condition-set-features" won't combine them with local set features;
  ;; Note: the allXxx sets are NOT marked as primitive (by assigning the
  ;;    slot "defining-concept" because that would prevent sets without
  ;;    base sets from classifying under them;
  (flet ((create-set
	   (type members)
	   (let ((newSet (make-loom-instance type :members members)))
	     (setf (classified-p newSet) 0)
	     (when (null (members newSet))
	       (setf (members newSet) :infinite-set))
	     ;; return "newSet":
	     (setf (base-set newSet) newSet)))
	 (link-concept-to-defining-set-feature
	   (concept feature)
	   (setf (defined-set-feature concept) feature)
	   (setf (defining-concept feature) concept)))					       
    (define-constant-number&integer)
    (map-transitively
      (loom-constant CONSTANT) sub-concepts
      (lambda (concept)
	(loop for f in (computed-features concept)
	     do (seal-computed-feature f))))
    (let ((allConstants (create-set 'SET-FEATURE nil))
	  (allNumbers (create-set 'INTERVAL-FEATURE '((-infinity . +infinity))))
	  (allIntegers (create-set 'INTERVAL-FEATURE '((-infinity . +infinity)))))
      (setq *allThings* (create-set 'SET-FEATURE nil))
      ;; establish subsumption links between built-in set features, but
      ;;    DO NOT link "allConstants" below *allThings*
      (add-specializes-link allNumbers allConstants)
      (add-specializes-link allIntegers allNumbers)
      ;; note: to save space (i.e., to avoid inheriting *allThings*),
      ;;    *allThings* points to |C|THING, but |C|THING doesn't point to
      ;;    *allThings*:
      (setf (defining-concept *allThings*) *thing*)
      (setq *built-in-set-alist* (list (cons (loom-constant CONSTANT) allConstants)
				       (cons (loom-constant NUMBER) allNumbers)
				       (cons (loom-constant INTEGER) allIntegers)))
      (loop for pair in  *built-in-set-alist*
	   do (link-concept-to-defining-set-feature (car pair) (cdr pair)))
      (loop for f in (list *allThings* allConstants allNumbers allIntegers)
	   do
	   (setf (all-super-concepts f)
		 (delete f (collect-transitively
			     f super-concepts (lambda (self) self)))))
      (define-symbol-string&character) )))


(defun compute-set-feature (classifiedFeatures sourceFeatures definingConcept)
  ;; Called by "condition-set-features" and "condition-set-value-restriction";
  ;; Return a classified set-feature representing the conjunction of "concepts",
  ;;    "classifiedFeatures" and "sourceFeatures";
  ;; The code is optimized for cases when simple set-intersections suffice
  ;;    for evaluating the result;
  (let (initialBaseSet newSet members)
    ;; Quick Escape when reconditioning a specially-built built-in set:
    (when (setq newSet (cdr (assoc definingConcept *built-in-set-alist*)))
      (return-from compute-set-feature newSet))
    (setq classifiedFeatures
	  (delete nil classifiedFeatures :test #'eq))
    (when (and (null classifiedFeatures) (null sourceFeatures))
      (return-from compute-set-feature nil))
    (when (rest classifiedFeatures)
      (setq classifiedFeatures (most-specific-concepts classifiedFeatures)))
    (setq initialBaseSet
	  (compute-initial-base-set classifiedFeatures sourceFeatures))
    (when (typep initialBaseSet 'SYMBOLIC-INTERVAL)
      ;; try to coerce other features into the format assumed by "initialBaseSet"
      (multiple-value-setq (classifiedFeatures sourceFeatures)
	(coerce-features-to-symbolic-interval
	  initialBaseSet classifiedFeatures sourceFeatures)))
    (cond
      (sourceFeatures
       (setq members (compute-set-intersection
	              (append
		       sourceFeatures
		       classifiedFeatures)
	              initialBaseSet
	              nil)))
      ;; no source features:
      ((and (null (rest classifiedFeatures))
	    ;; don't exit if there is a :base-set mark on "definingConcept":
	    definingConcept
	    (not (member :base-set (attributes definingConcept))))
       (return-from compute-set-feature (car classifiedFeatures)))
      (t
       (setq members (members (car classifiedFeatures)))
       (loop for f in (rest classifiedFeatures)
	     do (setq members (compute-intersection-of-lists 
		               initialBaseSet members (members f))))))
    (setq newSet
	  (create-set-feature initialBaseSet members definingConcept))
    ;; return classified set feature:
    (classify-one-concept newSet) ))

;;; Patch 2-1-236   3/12/98
;;; Changed role-is-single-valued-p to relation-is-single-valued-p so that
;;;   this will work with N-Ary relations.

(defun combine-query-code (relation code1 code2 &key predicate-p)
  ;; Called by "form-completed-predicate-code" and ???
  ;; Produce a query representing the union of the query code "code1" and
  ;;    "code2";
  (if (and code1 code2)
    (if (or predicate-p
            ;; single valued "or" avoids recursion if asserted
            ;;    filler is located:
            (role-is-single-valued-p relation))
      `(or ,code1 ,code2)
      `(bag-append ,code1 ,code2))
    (or code1 code2)) )

;;; Patch 2-1-237   6/5/98
;;; Modified macro obsolete-argument for Lispworks compatibility.

;;; Patch 2-1-238   7/21/98
;;; Fix cerror call.  Wrong arguments.

(defun find-context (contextOrName &key error-p)
  "Return the context whose name matches `contextOrName'.
If `error-p', then generate an error if there is no such context.
Note: `get-context' is slightly faster, but can't handle strings and
eliminates type checking."
  (let ((context
         (typecase contextOrName
           (SYMBOL (or (get-context contextOrName)
                       (string-find-context (symbol-name contextOrName))))
           (CONTEXT contextOrName)
           (STRING (string-find-context contextOrName))
           (otherwise 
            (grumble "Argument ~A to `find-context' must be a symbol or a
context." contextOrName)
            (return-from find-context nil)))))
    (when (and (null context) error-p)
      (cerror "Return NIL" "No context matches the name ~S." contextOrName))
    context ))

;;; Patch 2-1-239   3/28/2000
;;;  Make parse-clause reject :not for relations; default Q processing; composition classification

;; parse-clause patched above #57
;; updated default Q processing

(defun subconcept-wrt-conjuncts-p (concept2) ; TAR 2/10/99
  ;; Returns t if "concept1" specializes or is equivalent to
  ;;    "concept2" with respect to conjuncts in concepts;
  ;; The algorithm depends on prior placement of "concept-is-below-counter"
  ;;    flags on defined concepts inherited by "concept1";
  (let ((passCounter *concept-is-below-pass-counter*))
    (loop for dc in (conjuncts concept2)
	 always 
	  ;; See if each of the defined concepts inherited by "concept2"
	  ;;    is flagged, indicating it is also inherited by "concept1"
	  (eql (concept-is-below-counter dc) passCounter)) ))


(defmethod specializes-classified-concept-p
	   ((relation1 BINARY-RELATION) relation2 checkForEqualityFlag dontCheckPrimsFlag)
  ;; Perform a subsumption test on the relations "relation1" and "relation2";
  ;; Returns t or :equal if "relation1" specializes or is equivalent to
  ;;    "relation2";
 #L:trace-spec (trace-values "specializes-classified-concept-p:" relation1 relation2) 
  (cond
    ((defined-as relation1)
     (case (defined-as relation1)
       (:inverse
	(when (and (inverse relation2)
		   (subconcept-p (inverse relation1) (inverse relation2)))
	  (return-t-or-equal
	    (eq (inverse relation1) (inverse relation2)))))
       (:composition
	(when (and (components relation2)
		   (= (length (components relation1)) (length (components relation2)))
		   (loop for component1 in (components relation1)
			as component2 in (components relation2)
			always (subconcept-p component1 component2)))
	  (return-t-or-equal
	    (equal (components relation1) (components relation2)))))))
    ((defined-as relation2)
     (case (defined-as relation2)
       (:inverse
	(when (and (inverse relation1)
		   (subconcept-p (inverse relation1) (inverse relation2)))
	  (return-t-or-equal
	    (eq (inverse relation1) (inverse relation2)))))
       (:composition
	(integrity-check (null (components relation1)))
	nil
;	(when (and (components relation1)
;		   (= (length (components relation1)) (length (components relation2)))
;		   (loop for component1 in (components relation1)
;			as component2 in (components relation2)
;			always (subconcept-p component1 component2)))
;	  (return-t-or-equal
;	    (equal (components relation2) (components relation1))))
	)))
    (t
     (let ((passCounter *concept-is-below-pass-counter*))
       (when (and
	       (or dontCheckPrimsFlag 
		   (subconcept-wrt-primitiveness-p relation2))
	       (subconcept-wrt-defined-concepts-p relation1 relation2)
	       (subconcept-wrt-conjuncts-p relation2) ; TAR 2/10/99
	       (loop for ftr2 in (computed-features relation2)
		    always (= (feature-is-below-counter ftr2) passCounter))
	       (or (null (defined-range relation2))
		   (and (defined-range relation1)
			(subconcept-p (defined-range relation1)
				      (defined-range relation2))))
	       (or (null (defined-domain relation2))
		   (and (defined-domain relation1)
			(subconcept-p (defined-domain relation1)
				      (defined-domain relation2))))
               (loop for neg2 in (negated-concepts relation2)
                    always (disjoint-concepts-p relation1 neg2)))
	 (return-t-or-equal
	   (= (length (primitive-concepts relation1))
	      (length (primitive-concepts relation2)))
	   (eq (defined-range relation1) (defined-range relation2))
	   (eq (defined-domain relation1) (defined-domain relation2))
	   (set-equal-p (computed-features relation1)
			(computed-features relation2))
           (loop for neg1 in (negated-concepts relation1)
                    always (disjoint-concepts-p relation2 neg1))
	   (set-equal-p (disjunctive-features relation1)
			(disjunctive-features relation2))))))) )

;;; Patch 2-1-240   3/20/01
;;; Remove misspelled and unused feature from list-features

;;  See 177 above

;;; Patch 2-1-241   11/9/01
;;; Fix set-values error checking, see patch #52 above.

;;; Patch 2-1-242   11/9/01
;;; Fix existential problem to allow test suite to run.

(defun rename-existential-variables (existentialClause collectNewNamesP)
  ;; Return a transformation of "existentialClause" in which all the
  ;;    existential variables have been given unique names;
  (declare (special *newExistentialNames*))     ; TAR 12/31/96
  (let ((namePairs 
	  (loop for var in (list-of (second existentialClause))
                as newVar = (form-gensym-variable (symbol-name var))
	        collect (cons var newVar)
                when collectNewNamesP do (push newVar *newExistentialNames*))))
    (sublis namePairs existentialClause) ))

(defun eliminate-top-level-existentials (query &key collect-new-names-p)
  ;; Called by "normalize-query";
  ;; Eliminate all existentials not inside of disjunctions or universals:
  ;; Return a transformation of "query" in which top-level :exists
  ;;    clauses have been replaced by simple conjunctions;
  ;; Note: This causes some of the variables in "query" to be unquantified;
  ;; Note: Some small effort is made to preserve the original order of
  ;;    clauses;
  (when (or (atom query)
	    (not (member (car query)			
		       '(:and :exists :now :previously :at-agent-time
			 :at-world-time :at-world-time+ :at-world-time-
                         :within-theory :within-world))))
    (return-from eliminate-top-level-existentials query))
  (let (topLevelClauses)
    (labels ((collect-term
	       (term agentTimeOperator)
	       (push
		 (if agentTimeOperator `(,agentTimeOperator ,term) term)
		 topLevelClauses))
	     (collect-conjunctive-clauses (subQuery agentTimeOperator)
	       (when (atom subQuery)
		 (collect-term subQuery agentTimeOperator)
		 (return-from collect-conjunctive-clauses nil))
	       (case (first subQuery)
		 (:exists
		  (let ((renamedSubQuery
			  (rename-existential-variables subQuery
                                                        collect-new-names-p)))
		    (collect-conjunctive-clauses (third renamedSubQuery)
						 agentTimeOperator)))
		 (:and
		  (loop for term in (rest subQuery)
			do (collect-conjunctive-clauses term
							agentTimeOperator)))
		 ((:now :previously)
		  (collect-conjunctive-clauses (second subQuery)
					       (first subQuery)))
		 ((:at-world-time :at-world-time+ :at-world-time- ; TAR 3/11/93
				  :at-agent-time :within-theory :within-world)
		  (collect-term `(,(first subQuery) ,(second subQuery)
				  ,(eliminate-top-level-existentials
				    (third subQuery)))
				agentTimeOperator))
		 (otherwise
		  (collect-term subQuery agentTimeOperator)))))
      (collect-conjunctive-clauses query nil)
      `(:and ,@(nreverse topLevelClauses)) )))

(defun form-existential-query (existentialVariables existentialClause)
  ;; Return a form corresponding to "existentialClause", which is a
  ;;    clause headed by an :exists operator;
  ;; This function builds nested generators and filters in the same
  ;;    manner as "form-collection-query";
  (let ((*newExistentialNames* nil))    ; TAR 12/31/96
    (declare (special *newExistentialNames*))
    ;; We need to handle potentially nested existential clauses here:
    (setq existentialClause
          (eliminate-top-level-existentials existentialClause
                                            :collect-new-names-p t))
    (setq existentialVariables
          (sparse-append *newExistentialNames* existentialVariables)))
  (let* ((generatorSequence
          (compute-optimal-generator-sequence 
           existentialClause existentialVariables existentialVariables))
	 (remainingGeneratorVars 
          (loop for pair in generatorSequence collect (car pair)))
         (remainingNonGenExistentials
          (set-difference existentialVariables remainingGeneratorVars)))
    (labels ((form-tuple-scan-query-body (iterationVariable generatorEntry subQuery)
	       (let ((candidateGeneratorVars 
		       (cons iterationVariable remainingNonGenExistentials))
		     (tupleVars (rest (generator-term generatorEntry)))
		     filterQuery residueQuery)
		 (setq remainingNonGenExistentials
		       (set-difference remainingNonGenExistentials tupleVars))
		 (multiple-value-setq (filterQuery residueQuery remainingNonGenExistentials)
		   (extract-filter-query 
		     subQuery remainingGeneratorVars remainingNonGenExistentials))
                 (if residueQuery
		   (form-tuple-scan-layer 
		    generatorEntry candidateGeneratorVars filterQuery
                    (help-form-existential-query residueQuery))
		   (let (*outerCodeLayers* innerCode) ; TAR 9/6/00
		       (declare (special *outerCodeLayers*))
		       (setq innerCode
			 (help-form-tuple-scan-layer generatorEntry
						     candidateGeneratorVars
						     filterQuery
						     'return t)) ; was 'collect iterationVariable ; TAR 2/13/96
		       (if (null *outerCodeLayers*)
			   innerCode
			 (subst innerCode 'DUMMYBODY *outerCodeLayers*)) )
		   )))
             (help-form-existential-query (subQuery)
	       (let* ((iterationVariable (pop remainingGeneratorVars))
                      (generatorEntry (cdr (pop generatorSequence)))
		      filterCode) 
                 (when (eq (generator-type generatorEntry) :scanned-tuple-relation)
                   (return-from help-form-existential-query
                     (form-tuple-scan-query-body
                      iterationVariable generatorEntry subQuery)))
                 (multiple-value-bind (generatorCode duplicateFreeP singleValueP)
		     (form-generator-code iterationVariable generatorEntry)
		   (declare (ignore duplicateFreeP))
		   (multiple-value-bind (filterQuery residueQuery)
		       (extract-filter-query subQuery remainingGeneratorVars nil)
		     (when filterQuery 
		       (setq filterCode (form-boolean-query filterQuery)))
		     (cond 
		      (residueQuery
		       (form-layer-of-query
                        iterationVariable
                        generatorCode
                        singleValueP
                        (if filterCode          ; tar 9/22/92
                          `(and ,filterCode
                                ,(help-form-existential-query residueQuery))
                          (help-form-existential-query residueQuery))
                        'thereis))
                    (filterCode
		     (form-layer-of-query iterationVariable generatorCode
                                          singleValueP filterCode 'thereis))
                    (t 
                     generatorCode)))))))
     (multiple-value-bind (filterQuery residueQuery)   ;  TAR 6/20/95
                       (extract-filter-query existentialClause
					     remainingGeneratorVars
					     remainingNonGenExistentials) ; TAR 2/13/96
        (if filterQuery 
          (let ((filterCode (form-boolean-query filterQuery)))
            (if filterCode          ; tar 9/22/92
              `(and ,filterCode
                    ,(help-form-existential-query residueQuery))
              (help-form-existential-query residueQuery)) )
          (help-form-existential-query existentialClause)) ) )))


;;; Patch 2-1-243   11/26/01
;;; Make this work for multi-context merged definitions.

(defun defined-in-context-p (name concept context)
  ;; Helping function for "generate-source-definition";
  ;; Return t if the definition of the concept with name "name" that
  ;;    is (or merged with) "concept" was defined in the context "context";
  (unless (rest (source-definitions concept))
    (return-from defined-in-context-p
      (eq (context concept) *context*)))
  (let ((metaType (if (concept-p concept) :concept :relation)))
    (flet ((visible-in-context-p (aContext)
             (case metaType
               (:concept (get-concept name :context aContext :no-error-p t))
               (otherwise (get-relation name :context aContext :no-error-p t)))))
      (and (visible-in-context-p context)
           (loop for parent in (parent-contexts context)
	       never (visible-in-context-p parent))) )))

;;; Patch 2-1-244   9/11/02
;;; Make this record productions for reintroduction.

(defun uncompile-one-cohort (cohort)
  ;; Eliminate "cohort" and post its corresponding production on the
  ;;    list of uncompiled productions;
  (when (primary-production cohort)
    (uncompile-production (primary-production cohort))
    (pushnew (primary-production cohort) *list-of-uncompiled-productions*)) )

;;; Patch 2-1-245   */*/01
;;; 

;;; END OF LOOM 2.1 PATCHES -------------------------------------------------- ;

(in-package "LOOM")

(setf *patch-level* 243)
(setf *patch-date* "11-Sep-2002")


#+:TI(eval-when (load eval compile)
        (setq TICL::inhibit-fdefine-warnings inhibitRedefinitionWarningsP))
#+:LUCID(eval-when (load eval compile)
           (setq USER::*redefinition-action* inhibitRedefinitionWarningsP))
#+:EXCL(eval-when #-:allegro-v4.1(eval load compile)
                  #+:allegro-v4.1(:execute :load-toplevel :compile-toplevel)
          (setq EXCL::*redefinition-warnings* inhibitRedefinitionWarningsP))
#+:MCL(eval-when (:execute :load-toplevel :compile-toplevel)
	(setq CCL::*warn-if-redefine* inhibitRedefinitionWarningsP))
