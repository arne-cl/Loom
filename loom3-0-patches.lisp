;; -*- Mode: LISP; Syntax: Common-lisp; Package: LOOM; Base: 10. -*-
;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;                                                                             ;
;  Copyright (c) 1998, 1999, 2003, 2004 University of Southern California     ;
;  All rights reserved.                                                       ;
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
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;
;;;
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

(eval-when (eval compile load) 
  (set-dispatch-macro-character #\# #\L #'trace-char-reader)
  ) ;; end eval-when

;;; BEGINNING OF LOOM 3.0 PATCHES ----------------------------------------- ;


;;; Patch Loom3-0-1    10/22/96
;;; Fix computation of role types for the case where the type restriction
;;;    is a SET-FEATURE VALUE;

(export 'with-context)   ;; Exporting oversight

(defun compute-role-types-for-concept (concept relation)
  ;; Return the type (value-restriction) of the role on "concept" and 
  ;;    "relation";
  (let ((restrictions (implied-restrictions (or (more-specific-consequent concept)
						concept)))
        (types nil))                    ;  TAR 10/22/96
    (loop for res in restrictions
          when (and (eq (feature-type res) :value-restriction)
                    (subconcept-p relation (relation res)))      ;  TAR 3/23/95
          do (pushnew (value-restriction res) types))
    (or (find-most-specific-named-super-concepts types)
        (list-of (implied-range relation)))) )          ;  TAR 10/22/96

(defun compute-role-types-for-instance (instance relation)
  ;; Return the concept representing the value restriction that
  ;;    applies to "instance" for the binary relation "relation";
  ;; Note: Assumes that the type of "instance" has been computed;
  (or (find-most-specific-named-super-concepts
       (nconc (loop for c in (list-of (find-type&residue-features instance))
        ;; Code commented out doesn't return SET-INTERVALs.  But the substitute
        ;;   code may break if FIND-TYPE&RESIDUE-FEATURES returns > 1  value!
;                    nconc (compute-value-restriction c relation 
;                                                     :return-a-list-p t)
                    nconc (compute-role-types-for-concept c relation)
                    )
              (compute-local-role-type-for-instance instance relation
                                                    :return-a-list-p t)))
      (list-of (implied-range relation))) )     ;  TAR 10/22/96


;;; Patch Loom3-0-2    10/22/96
;;; Fix restrictions to work as expected;

(defmethod restrictions ((self T)) nil)
(defmethod restrictions ((self BINARY-RELATION))
  (let ((result nil))
    (loop for dep in (dependents self)
	  when (typep dep 'RESTRICTION-FEATURE)
	  do (push dep result))
    (loop for dep in (non-tbox-dependents self)
	  when (typep dep 'RESTRICTION-FEATURE)
	  do (pushnew dep result)) 
    result))

;; TBox changes moved down to patch #200


;;; Patch Loom3-0-3    Halloween 96
;;; Don't let large, finite sets be generators:

;; generate-instances-in-query patched below (#68)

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
           (not (read-only-p self))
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
      (collect-domain-generator
       *thing* '*agent-time* (generator-context generatorEntry)))
    (when (not (temporal-p concept))
      (setf (generator-world-time-expression generatorEntry) nil))
    (setf (generator-cardinality generatorEntry)
	  (cond
           ((user-designated-generator-p generatorTerm)
            $CARDINALITY-MEDIUM$)
	   ((question-mark-variable-p concept)
	    $CARDINALITY-LARGE$)
           ((temporal-p concept)	; Prefer non-temporal TAR 12/16/92
            $CARDINALITY-X-LARGE$)
           ((eq concept *thing*)
            $CARDINALITY-HUGE$)
	   ((eq (name (context concept)) 'built-in-theory)
	    $CARDINALITY-X-LARGE$)      ; Prefer lower context concepts TAR 7/24/97
	   ((eq (defined-as concept) :set)
	    ;; This should always return a computed set cardinality because
	    ;;   of the call to 'generator-predicate-p' above, but we include
	    ;;   the default of infinity cardinality just to be safe. TAR 10/31/96
	    (or (and (defined-set-feature concept)
		     (compute-set-cardinality (defined-set-feature concept)))
		$CARDINALITY-INFINITE$))
           (t
            $CARDINALITY-LARGE$))) ))


;;; Patch Loom3-0-4    Halloween 96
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

;;; Patch Loom3-0-5    11/8/96
;;; Only assert set membership for user-defined sets...

(defun add-set-members-to-concept-index (self)
  ;; Helping function for "help-seal-one-concept";
  ;; Push set members for "self" onto its local instances slot unless
  ;;    the members are numeric or the set is system-defined;
  ;; QUESTION: DOES THIS FILL TOO MANY CONCEPTS (I.E., NOT JUST BASE SETS)?
  (let ((setFeature (defined-set-feature self))
	(constantP (subconcept-p self (loom-constant CONSTANT))))
    (when (and (eq (defined-as self) :set)
               (neq (members setFeature) :INFINITE-SET)       ; RMM 11/30/94
	       (user-defined-concept-p self)                  ; TAR 11/8/96
	       (not (subconcept-p self (loom-constant NUMBER))))
      (loop for m in (typecase setFeature
		       (SYMBOLIC-INTERVAL (symbols setFeature))
		       (otherwise (members setFeature)))
	    do
	    (cond
             (constantP
              (add-to-local-instances self m))
             ((classified-instance-p m)     ; RMM 3/12/93
              (when (null (conjuncts-table  m))	; RMM 4/27/92
                (post-non-analyzable-modified-instance m :retraction nil))
              (assert-conjunct m self :assertion))
             ((typep m 'INSTANCE-WITH-CONCEPTS)         ;  TAR 3/29/95
              (assert-conjunct m self :assertion))))) ))

;;; Patch Loom3-0-6    11/8/96
;;; Don't complain when creating an existing instance with a null concept.

;; patched below 83.

;;; Patch Loom3-0-7    11/11/96
;;; Make this work for single-valued relations:

;; patched append-most-specific-default-fillers below #11

;;; Patch Loom3-0-8    11/11/96
;;; Make this less sensitive to dwimmified-keywords and also make it cons less:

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
  (declare (special *validatingAssertionP*))    ; DGB 12/9/93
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
		    ,(validate-predicate (third description) :relation 2)
		    ,@(when (fourth description)
			`(,(validate-predicate (fourth description) :concept 1)))))
		 ((:all :some)  ; :the handled as special case
		  `(,operator ,subject
		    ,(validate-predicate (second description) :relation 2)
		    ,(validate-predicate (third description) :concept 1)))
		 ((:same-as :not-same-as)
		  (if (boundp '*validatingAssertionP*)    ; DGB 12/9/93
		      `(:equivalent-roles
			,subject
			,(validate-predicate (second description) :relation 2)
			,(validate-predicate (third description) :relation 2))
		      `(,operator
			(,(validate-predicate (second description) :relation 2) ,subject)
			(,(validate-predicate (third description) :relation 2) ,subject))))
		 ((:and :or)
		  (form-query-error
		    "Use of ~S inside :about clause is not supported"
		    operator))
		 (:filled-by-list
		  (validate-filled-by-list description subject))
		 (:create
		  `(,operator ,subject
                              ,(validate-predicate (second description) :concept 1)
                              ,@(cddr description)))
		 ((:at-world-time :at-world-time+ :at-world-time- :at-agent-time
                                  :within-theory :within-world)
		  ;; TO DO: WE DON'T VALIDATE (OR SUBSTITUTE) FOR TEMPORAL ARGUMENT YET:
		  `(,operator ,(second description)
		    ,@(loop for desc in (cddr description)
			    when (world-time-transition-p (car desc))
			      collect `(,(car desc)
					,(expand-about-description (list-of (cadr desc))))
			    else 
			      collect (expand-about-description (list-of desc)))))
		 (:within-context
		  (form-query-error "The keyword :WITHIN-CONTEXT has been replaced by
the keywords :WITHIN-THEORY and :WITHIN-WORLD.  You will need to choose an appropriate
replacement.  For details, see the release notes."))
		 (otherwise
		  (form-query-error
		   "Illegal description inside of :about clause: ~S~
                    ~:[~%   ~S mapped to keyword ~S~;~2*~]"
		   description
		   (eq operator (first description))
		   (first description)
		   operator)))
               ;; not a keyword, so it must be a predicate:
	       (validate-formula
                `(,operator ,subject ,@(rest description)) :predicate))))
       (expand-filled-by-clause (clause)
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
	(grumble "Generating non-optimal code for :about clause because query~%~
                  optimizer is not yet completed--Compound subject replicated."))
      (when subClauses				; DGB 3/6/92
	`(:and ,@(loop for desc = (pop subClauses)
                       while desc
		       when (atom desc)	; TAR 11/11/96
		       collect (validate-formula `(,desc ,subject) :predicate)
                       else when (eql (car desc) :the)
                         do (push `(:some ,@(cdr desc)) subClauses)
                            (push `(:all ,@(cdr desc)) subClauses)
                            (push `(:at-most 1 ,(second desc)) subClauses)
                       else collect (expand-about-description desc)))) )))

;;; Patch Loom3-0-9    11/12/96
;;; Make this work when inheriting from someone outside the walked tree;

(defmacro parents-first-do-subconcepts ((variable concept) &body body)
  ;; Iterate over all concepts in parents-first order, and evaluate "body" 
  ;;    with "variable" bound to each concept in turn;
  ;; Tricky:  We first mark everyone we need to visit with a distinguished value
  ;;    so we can identify superconcepts of subconcepts that are not in the
  ;;    tree being walked.  We then ignore them.
  `(let ((passCounter (decf *revise-subgraph-pass-counter*))
	 (passCounter-1 (decf *revise-subgraph-pass-counter*)))
     (labels ((prepfn (c)
		(unless (eql (already-revised-counter c) passcounter-1)
		  (setf (already-revised-counter c) passcounter-1)
		  (loop for sub in (sub-concepts c) do (prepfn sub))))
	      (walkfn (,variable)
		(setf (already-revised-counter ,variable) passcounter)
		,@body
		(loop for neighbor in (sub-concepts ,variable)
                      when (and (not (eql (already-revised-counter neighbor)
					  passcounter))
				(loop for super in (super-concepts neighbor)
				      ;; Either already visited or doesn't need to
				      ;;  be visited, since only unvisited children
				      ;;  have a counter = passcounter-1
				      always (not 
					      (eql (already-revised-counter super)
						   passcounter-1))))
		      do (walkfn neighbor))))
       (prepfn ,concept)
       (walkfn ,concept))))

(defun compute-strict&default-fillers-tables (relation)
  ;; Called by "recompute-inherit-fillers-tables";
  ;; Recompute the indices for "relation" used in inheriting
  ;;    strict and default role fillers;
          ;; Safety test:  There could be unprocessed concepts that get
	  ;;   picked up by the subconcept walk.  This skips them.  If they
          ;;   are relevant, then they will cause this function to be invoked
          ;;   again once they seal.
    (parents-first-do-subconcepts (concept (implied-domain relation))
     (when (completed-p concept)
       (loop for ftr in (implied-restrictions concept)
	  when (and (eq (feature-type ftr) :filled-by)
		     (eq (relation ftr) relation))
	  do (augment-strict-fillers-table relation concept (role-fillers ftr)))
       (loop for ftr in (default-features concept)
	  when (and (eq (feature-type ftr) :filled-by)
		     (eq (relation ftr) relation))
	  do (augment-default-fillers-table relation concept (role-fillers ftr))))) )

;;; Patch Loom3-0-10    11/21/96
;;; Speed up the revision of instances due to concept redefinition;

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
      (execute-in-contexts-depth-first
        (do-local-instances (i self)
	  (when (and (typep i 'DB-INSTANCE)
		     ;(or (null (home-ctxt i)) ...)
		     (subctxt-p *current-ctxt* (home-ctxt i)))
	    (revise-one-instance i))))
      (setf (backward-chaining-p self) nil))
    (setf (backward-chaining-complexity self) nil))
  (delf (system-attributes self) :posted-on-recursive-p-queue)
  (when (recursive-p self)
    (setf (recursive-p self) nil)
    (delf (system-attributes self) :directly-recursive))
  (setf (completed-p self) :conditioned-defaults)       ; RMM 3/29/95
  (setf (concept-is-closed-p self) nil)
  (post-unsealed-concept self) )

;; revise-instances-of-parent-concepts patched below

;;; Patch Loom3-0-11    12/9/96
;;; Update append-strict-fillers to remove a latent bug uncovered by Patch 9


(defun append-strict-fillers (instance relation fillers)
  ;; Run-time helping function for "wrap-with-inherited-fillers-query";
  ;; Append strict fillers on the role "relation" inherited by "instance"
  ;;    with "fillers" and return the result;
  ;; Special care is needed not to inherit strict fillers from concepts
  ;;    that "instance" satisfies by default;
  ;; More special care is needed because this function could be called by 
  ;;    code that is asking if "instance" satisfies a feature on "relation" 
  ;;    and therefore asks what "relation"'s fillers are.  This means we
  ;;    need to wrap recursion code and use "backtracking-has-instance-p";
  (let ((type (find-strict-type instance))      ; RMM 2/7/94
	(fillersTable (strict-fillers-table relation)))
    (flet ((check-entries () 
	     (declare (special *appendFillersRecursionTable*))
	     (let ((recursiveEntries (gethash instance *appendFillersRecursionTable*)))
	       (loop for entry in fillersTable
		     as testConcept = (inherit-fillers-test-concept entry)
		     when (if (inherit-fillers-assertion-only-test-p entry)
			      (or (subconcept-p type testConcept)
				  ;; If ...assertion-only-test-p, then antecedents need
				  ;;   to be checked against the instance.
				  (loop for ant in (most-general-antecedents testConcept)
					; thereis (has-instance-p ant instance)
					; thereis (backtracking-has-instance-p ant instance type)  ; TAR 12/9/96
					thereis (if (member ant recursiveEntries)
						    nil
						    (progn 
						      (push ant (gethash instance
									 *appendFillersRecursionTable*))
						      (has-instance-p ant instance)))
					))
			    ; (has-bc-instance-p testConcept instance nil t)  ; RMM 2/7/94
			    ; (backtracking-has-instance-p testConcept instance type)  ; TAR 12/9/96
			    (if (member testConcept recursiveEntries)
				nil
			      (progn 
				(push testConcept (gethash instance
							   *appendFillersRecursionTable*))
				(has-bc-instance-p testConcept instance nil t))))
			do (setq fillers (union fillers (inherit-fillers-fillers entry)
						:test #'equal))) )))
    (when (consp type)                  ; downgrade type to coherent level:
      (setq type (intrinsic-concept instance)))       ; RMM 2/7/94
    (when (null type)                   ;  TAR 3/28/96
      ;; Occurs when the instance is incoherent without an intrinsic-concept
      (return-from append-strict-fillers nil))
    (or (fast-append-fillers fillersTable type relation fillers nil)
	(progn 
	  (if (boundp '*appendFillersRecursionTable*)
	      (check-entries)
	    (let ((*appendFillersRecursionTable* (make-hash-table)))
	      (declare (special *appendFillersRecursionTable*))
	      (check-entries)))
	  fillers)) )))

(defun append-most-specific-default-fillers (instance relation fillers)
  ;; Run-time helping function for "wrap-with-inherited-fillers-query";
  ;; Append the most specific default fillers on the role "relation" 
  ;;    inherited by "instance" to "allFillers";
  (multiple-value-bind (type residueFeatures) 
                       (find-type&residue-features instance)
    (let ((fillersTable (default-fillers-table relation)))
      (when (consp type)                                       ; DGB 6/5/92
        (return-from append-most-specific-default-fillers nil))	
      (or (fast-append-fillers fillersTable type relation fillers residueFeatures)
       ;; look for satisfied concepts with no satisfied subconcepts:
          (inherit-non-blocked-fillers
           fillers
           (loop for entry in fillersTable
                 when (and (subconcept-p type (inherit-fillers-test-concept entry))
                           (loop for subC in (inherit-fillers-subconcepts entry)
                                 never (subconcept-p type subC)))
                 append (inherit-fillers-fillers entry))
           relation
           residueFeatures)) )))

;;; Patch Loom3-0-12    12/10/96
;;; Preserve :system-generated-name

(defun revise-one-concept (self)
  ;; Helping function for "CONCEPT.revise-subgraph";
  ;; Also called by "eliminate-merging-concept";
  ;; Reinitialize "self" and then re-parse "(source-definitions self)",
  ;;    leaving an unconditioned version of the concept;
  ;; Note: If "self" has multiple source definitions, we do NOT unmerge first;
  ;;       unmerging is done by revise-subgraph
  ;; MODIFIED TO DETECT PRESENCE OF :dnf ON SYSTEM-ATTRIBUTES:
  ;; when :dnf is present,
  ;;   (1) the normal form used to reparse will be DNF,
  ;;   (2) :dnf will be preserved as a system-attribute after reinitialization,
  ;;   (3) the pure-conjunction-p slot will be preserved after reinitialization; BK 3/25/90
 #L:trace-build (trace-values "revise-one-concept:" self)
  (integrity-check (not (classified-p self)))
  (let (*normalForm* systemAttributes pureConjunction DNFDependOns mergePointer
	(newlyRedefinedP (member :newly-redefined (system-attributes self))))
    (declare (special *normalForm*))
    (unless newlyRedefinedP
      ;; :newly-redefined attribute is added by redefined-concept-with-old-definition
      ;; it prevents saving slots that must otherwise be preserved,  BK 4/6/90
      ;; LIST OF PRESERVED SLOTS: merged-into-concept, pure-conjunction-p,
      ;;                          some system-attributes, depend-ons with :dnf system-attribute
      (setq systemAttributes
	    (loop for a in (system-attributes self)
		 when (member a '(:dnf :not-dnf :definition-only :temporary :discarded-by-merge
				       :system-generated-name))
		 collect a))
      (when (member :dnf systemAttributes)
	(setq *normalForm* :dnf))
      (when (member :discarded-by-merge systemAttributes)
	(setq mergePointer (merged-into-concept self)))
      ;; preserve record of pure-conjunctions that are equivalent to "self"
      (setq pureConjunction (pure-conjunction-p self))
      (when (and (null (source-definitions self))
		 (not mergePointer))
	;; "self" has no source-definition, and it is not being merged:
	;; decide whether to generate one, or to discard it
	;; TO DO: consider discarding some system-defined concepts that have source-definitions
	(if (or *normalForm*  ;; expanded to DNF
		(and (name self)
		     (or (dependents self)
			 (non-tbox-dependents self)))  ; BK 4/27/90
		;; condition could be refined to exclude cases where it is safe to discard "self":
		;; e.g. all dependents of "self" are not system-defined (therefore
		;;    can't refer to "self" by name)
		(not (system-defined-concept-p self))
		(member :being-classified (system-attributes self))
		(cdr pureConjunction))
	    ;; NOTE: we use change-source-definition here,
	    ;; because install-source-definition sometimes generates too much for unnamed subexpressions
	    (change-source-definition self)
	    (progn ;; discard self
	      #L:trace-build (trace-values "discarding system-defined concept during revision:" self)
	      (incf *number-of-revision-discards*)
	      ;; NOTE: How much do we really need to do here to fix up dependents?
	      ;; NOTE: duplication of code with eliminate-merging-concept and unmerge-concepts
	      ;;       Should the revision of stragglers be moved into "reclaim-classifiable-object"?
	      ;; force revision of any stragglers not caught by "initiate-revise-subgraph"
	      ;;    (only happens if they were previously unclassified);
	      (loop for dep in (dependents self)
		   do (revise-one-concept dep))
	      ;; force revision of any stragglers not caught by "initiate-uncomplete-subgraph"
	      ;;    (happens if they were previously uncompleted):
	      (loop for dep in (non-tbox-dependents self)
		   do (uncomplete-sublattice dep))
	      (unintern-concept self :being-discarded-p t)
	      (reclaim-classifiable-object self)
	      (return-from revise-one-concept))))
      ;; preserve depend-ons which have been expanded to DNF,
      ;; so that an equivalent sub-expression will not classify first, and then be forced to expand;
      ;; we must follow merged-into-concept pointers to avoid preserving depend-ons that are :discarded-by-merge
      ;;    BK 4/4/90
      (setq DNFDependOns
	    (loop for dep in (depend-ons self)
		 when (and (typep dep 'TBOX-CONCEPT)
			   (member :dnf (system-attributes dep)))
		 collect (follow-merge-concept-pointers dep)))
      ;; if estimated size of dnf expansion is too large,
      ;; and definition is not already a disjunction,
      ;; then replace :dnf attribute by :not-dnf BK 4/12/90
      (when *normalForm*
	(let* ((def (or (getf (cdar (source-definitions self)) :is)
			(getf (cdar (source-definitions self)) :is-primitive)))
	       (size (unless (and (consp def)
				  (eq (car def) :or))
		       (dnf-size def))))
	  (when (and size
		     (> size *dnf-limit*))
		(warn "Concept ~S inhibited from expanding to DNF,~%~
                      because it would have ~S disjuncts." self size)
		(setq *normalForm* nil)
		(delf systemAttributes :dnf)
		(addf systemAttributes :not-dnf)))))
    (reinitialize-classifiable-object self)
    ;; We mark "self" as :being-revised, so that "distribute-reified-relation"
    ;;    will not revise the relation component of a reified relation
    ;;    when the concept component is revised (we have to break a cycle of revisions)
    (addf (system-attributes self)
	  (if newlyRedefinedP :newly-redefined :being-revised))
    (parse-source-definitions self :revising-p t)
    (delf (system-attributes self)
	  (if newlyRedefinedP :newly-redefined :being-revised))
    ;; restore slots that need to be preserved
    (loop for dep in DNFDependOns
	 do (add-link depend-ons self dep))
    (when pureConjunction
      (setf (pure-conjunction-p self) pureConjunction))
    (when systemAttributes
      (setf (system-attributes self)
	    (nconc (system-attributes self) systemAttributes))
      (when mergePointer
	(setf (merged-into-concept self) mergePointer)))
    (incf *number-of-revisions*)
    self ))

;;; Patch Loom3-0-13    12/16/96
;;; Assert Type for CLOS-INSTANCES that are subtypes of INSTANCE-WITH-CONCEPTS

(defun create-instance (identifier concept context creationPolicy)
  ;; Create and return a new instance with identifier "identifier";
  ;; Assert that it belongs to the concept "concept";
  ;; Allocation an instance of the class named "(instantiation-class context)"
  ;;    if it is non-nil and "closInstanceP" is not set;
  ;; Otherwise allocate a CLOS instance if the CLOS class corresponding
  ;;    to "concept" exists;
  ;; Otherwise, allocate a lite instance;
  ;; If "closInstanceP" equals :no-warning, don't generate a warning if Loom
  ;;    must allocate a lite instance instead of a CLOS instance;
  (let (instantiationClass instance extIdCxt)
    (multiple-value-setq (identifier extIdCxt)  ; DGB 10/20/93
      (parse-extended-identifier identifier))
    (when extIdCxt (setq context extIdCxt))
    (when concept
      (let ((conceptName concept))
        (setq concept (get-sealed-concept concept :no-error-p t))
        (when (null concept)            ; RMM 12/6/94
          (grumble 
	   "Can't create an instance of `~A' because it hasn't been defined yet."
	   conceptName)
	  (return-from create-instance nil)) ; TAR 5/13/96
        (when (and (not (sealed-p concept))
                   (not (member :existing-class (system-attributes concept))))
          (grumble "Can't create an instance of `~A' because its not sealed yet,~%~
                   probably because it references another undefined concept."
		   conceptName)
	  (return-from create-instance nil))))
    (when (and concept (temporal-p concept))
      (grumble "Cannot create instance ~A of temporal concept ~A.~%~
                Temporal concepts cannot have instances directly created for them."
	       identifier (name concept))
      (return-from create-instance nil)) ; TAR 5/13/96
    (setq instantiationClass (compute-instance-creation-class 
			      identifier concept context creationPolicy))
    (case instantiationClass
      (LITE-INSTANCE
       (let ((*defaultModeP* nil))
	 ;; make sure we aren't in default mode for the benefit of "assert-conjunct";
	 (declare (special *defaultModeP*))
	 (setq instance (create-workspace-instance
			 identifier instantiationClass concept context))
	 (setf (intrinsic-concept instance) concept)
	 ;; TAR 8/20/93 ; lucid compiler bug??:
	 #+:lucid (integrity-check (eq (intrinsic-concept instance) concept))
	 (assert-conjunct instance (or concept *Thing*) :assertion) ))
      (DB-INSTANCE
       (let ((*defaultModeP* nil))
	 ;; make sure we aren't in default mode for the benefit of "assert-conjunct";
	 (declare (special *defaultModeP*))
	 (setq instance (create-classified-instance identifier concept context))
	 (setf (intrinsic-concept instance) concept)
	 ;; TAR 8/20/93 ; lucid compiler bug??:
	 #+:lucid (integrity-check (eq (intrinsic-concept instance) concept))
	 (assert-conjunct instance (or concept *Thing*) :assertion) ))
      (t
       (setq instance
	     (create-clos-instance identifier instantiationClass context))
       (when (typep instance 'INSTANCE-WITH-CONCEPTS)           ; TAR 12/16/96
         (assert-conjunct instance (or concept *Thing*) :assertion))))
    (when (and concept ;; post a check for unfilled keys
               (keyed-concept-p concept))
      (loop for key in (get-keys concept)
            do (push (cons instance key) *instances-with-unfilled-keys*)))
    instance ))

;;; Patch Loom3-0-14    12/17/96
;;; Fix :generators keyword;  Make TEST-TYPE-P work.

;; form-query-code patched below (#48)

(export 'test-type-p)

(defmethod ftest-type-p ((self DB-INSTANCE) type)
  "Fast version of `test-type-p' that assumes that `self' and `type' are
objects.  Return true if `self' satisfies the concept `type'."
  (if (consp (db-type self))
      (loop for c in (db-type self)
	    thereis (subconcept-p c type))
      (subconcept-p (db-type self) type)) )


;;; Patch Loom3-0-15    12/23/96
;;; Fix generator-predicate-p above to not accept READ-ONLY concepts;

;; patch  help-generate-instances-in-query below;

;;; Patch Loom3-0-16    12/31/96
;;; Fix problems with nested Existential queries inside disjunctions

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

;;; Patch Loom3-0-17    1/29/97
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

;;; Patch Loom3-0-18    3/10/97
;;; Make similar context test use context objects rather than names;

;; define-context patched below, #130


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



(defun save-context (&rest arguments)
  "(SAVE-CONTEXT [Context] :pathname aPathName :stream aStream :partitions aPartition 
              :rename newContextName :rename-package newPackageName
              :user userID :user-name userName).
Write the definitions, rules, facts, etc. in `Context' to the specified
`pathname'."
  ;; Tricky:  The ~(~S~) format directive with a constant argument is used
  ;;    to make the output robust in the face of weird package situations,
  ;;    specifically for packages that doesn't use the LOOM package.
  (when (plusp *count-of-unclassified-concepts*)
    ; (grumble "Can't save context when unclassified concepts exist.")
    ; (return-from save-context nil)
    (grumble "Saving context even though unclassified concepts exist.")
    )
  (let ((context nil))
    (multiple-value-bind (contextList options)
	(KBCLASSES::separate-optional&key-arguments 
	 arguments '(:partitions :pathname :stream :rename :rename-package :user :user-name)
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
	    (rename (getf options :rename))
	    (rename-package (getf options :rename-package))
	    (userID (getf options :user))
	    (userName (getf options :user-name))
	    (*print-level* nil)
	    (*print-length* nil)
	    #+:CLTL2(*print-readably* t)
	    (*print-array* t)
	    (*saving-to-a-file* t)
	    (*package* 
	     (or (find-package (get-value context 'background-package-name))
		 *package*)))

        (declare (special *saving-to-a-file*))
        (flet ((save-context-to-stream (toStream)
	         (format toStream ";;; -*- Mode: LISP; Syntax: Common-Lisp; ~
                                   Package: ~A; Base: 10. -*-~%~%"
			 (or rename-package (package-name *package*)))
		 (pprint (make-defpackage-form *package* :rename rename-package) toStream)
	         (format toStream "~%~%(~(~S~) ~S)~%~%"
		         'in-package (or rename-package (package-name *package*)))
	         (format toStream ";;;       Context:   ~@[~S    derived from ~]~S~%"
			 rename contextName)
	         (format toStream ";;; Last Saved On:    ~A~%"
		         (current-time-string))
		 (format toStream
		      ";;;    Written By:    ~@[~A~]~@[~:*~:[~A~;    (~A)~]~]~%~%"
		      userID userName)
	         (format toStream "(~(~S~) savedContext ~(~S~))~%"
		         'defparameter '(current-context))	; was '*context*  -TAR 4/6/93
	         (format toStream "(~(~S~) savedCreationPolicy ~(~S~))~%"
		         'defparameter nil)
		 (format toStream "#+:loom3 (~(~S~) savedAutoAdvance ~(~S~))~%"
			 'defparameter '*automatically-advance-state-p*)
		 (format toStream 
			 "(~(~S~) savedLoomFeatures (~S :dont-display-p ~S))~2%"
			 'defparameter 'list-features t)

		 (format toStream
			 "(~S :allow-duplicate-creates)~%"
			 'set-features)
		 (format toStream "(~(~S~) ~:[~S~;~:*~A~*~] ~S ~S~%   ~
                        :open-closed-mode ~S~%  ~
                        :monotonic-p ~S )~%"
		     'defcontext rename contextname (type-of-context context)
		     (mapcar #'name (parent-contexts context))
		     (open-closed-mode context)
		     (monotonic-mode-p context))
                 (if partitions
		     (save-one-context
		      context rename rename-package toStream partitions)
                     (save-one-context context rename rename-package toStream))
                 (format toStream "~%(~(~S~) savedContext)~%" 'change-context)
                 (format toStream "~%#+:loom3 (~(~S ~S~) savedAutoAdvance)~%"
			 'setq  '*automatically-advance-state-p*)
		 (format toStream "(~(~S~) #'~(~S~) savedLoomFeatures)~%"
			 'apply 'set-features)))
          
	  (unless (or pathName (getf options :stream))
	    (grumble "No output file specified for saving context.")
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


;;; Patch Loom3-0-19    3/20/97
;;; Make this work for :at-least queries with ?relation.

(defun help-collect-generators-for-variable
  (subQuery agentTimeExpression worldTimeExpression contextExpression functionP)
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
  ;; If "functionP", then the subQuery is used as a functional form, ie it
  ;;    is a relation without having its last argument specified;
  ;; TO DO: FIGURE OUT HOW TO COLLECT DISJUNCTIVE GENERATOR;
  (declare (special *variable* *generatorEntries* *closedGeneratorsOnlyP*
		    *worldTimeSuffix* *freeVariables*))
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
		       (list *worldTimeSuffix* worldTimeExpression))
                     :generator-context contextExpression))
	     (push generatorEntry *generatorEntries*)))
      (if (keywordp (car subQuery))
	  (case (first subQuery)
	    (:and
	     (loop for term in (cdr subQuery)
		   do (help-collect-generators-for-variable
		       term agentTimeExpression worldTimeExpression 
                       contextExpression nil)))
	    (:exists
	     ;; FIGURE OUT WHY THIS TERM WASN'T EXPANDED AWAY!!!
	     (help-collect-generators-for-variable
	      (third subQuery) agentTimeExpression worldTimeExpression
              contextExpression nil))
	    (:now
	     (help-collect-generators-for-variable
	      (second subQuery) '*agent-time* worldTimeExpression
              contextExpression nil))
	    (:previously
	     (help-collect-generators-for-variable
	      (second subQuery) '*previously* worldTimeExpression
              contextExpression nil))
	    (:at-agent-time
	     (if (eq (second subQuery) *variable*)
		 (collect-temporal-generators-for-variable
		  (third subQuery) nil worldTimeExpression contextExpression)
		 (help-collect-generators-for-variable
		  (third subQuery) (second subQuery) worldTimeExpression
                  contextExpression nil)))
	    ((:at-world-time :at-world-time- :at-world-time+)	; Need to set world temporal context?
	     (if (eq (second subQuery) *variable*)
		 (collect-temporal-generators-for-variable
		  (third subQuery) agentTimeExpression nil contextExpression)
		 (let ((*worldTimeSuffix* (case (first subQuery)
					    (:at-world-time 'none)
					    (:at-world-time- '-)
					    (:at-world-time+ '+))))
		   (declare (special *worldTimeSuffix*))	; 12/29/92 TAR
		   (help-collect-generators-for-variable
		    (third subQuery) agentTimeExpression (second subQuery)
                    contextExpression nil) )))
	    (:becomes
	     (unless worldTimeExpression
	       (grumble ":BECOMES in a generator that is not in the scope of an :AT-WORLD-TIME"))
	     (let ((*worldTimeSuffix* '+))	; Fix up for generating values at a particular time.  Filtered later.
	       (declare (special *worldTimeSuffix*))
	       (help-collect-generators-for-variable 
                (second subQuery) agentTimeExpression worldTimeExpression
                contextExpression nil) ))
	    (:ceases
	     (unless worldTimeExpression
	       (grumble ":CEASES in a generator that is not in the scope of an :AT-WORLD-TIME"))
	     (let ((*worldTimeSuffix* '-))	; Fix up for generating values at a particular time.  Filtered later.
	       (declare (special *worldTimeSuffix*))
	       (help-collect-generators-for-variable 
                (second subQuery) agentTimeExpression worldTimeExpression
                contextExpression nil) ))
	    ((:the :some)
	     (when (eq (second subQuery) *variable*)
	       (collect-domain-generator
		 (implied-domain (third subQuery)) agentTimeExpression contextExpression)))
	    ((:at-least :exactly)
             (when (and (eq (second subQuery) *variable*)
                        (not (or (question-mark-variable-p (third subQuery))
                                 (zerop (third subQuery))))    ; TAR 8/11/93
			(not (question-mark-variable-p (fourth subQuery)))) ; TAR 3/20/97
               (collect-domain-generator
                (implied-domain (fourth subQuery)) agentTimeExpression contextExpression)))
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
                         subSubQuery agentTimeExpression worldTimeExpression
                         contextExpression t))))
            (:within-world
             (when (eq (second subQuery) *variable*)
                (collect-domain-generator
                 (loom-constant CONTEXT) agentTimeExpression contextExpression))
             (help-collect-generators-for-variable 
              (third subQuery) agentTimeExpression worldTimeExpression 
              (cons (second subQuery) nil) nil))
            (:within-theory
              (when (eq (second subQuery) *variable*)
                (collect-domain-generator
                 (loom-constant CONTEXT) agentTimeExpression contextExpression))
              ;; LET BINDING HERE for *DOMAINGENERATORS*?
              (if (question-mark-variable-p (second subQuery))
                (help-collect-generators-for-variable 
                 (third subQuery) agentTimeExpression worldTimeExpression 
                 (cons (second subQuery) t) nil)
                (if (quoted-p (second subQuery))
                  (within-context (second (second subQuery))
                    (help-collect-generators-for-variable 
                     (third subQuery) agentTimeExpression worldTimeExpression 
                     (cons (second subQuery) t) nil))
                  (within-context (second subQuery)
                    (help-collect-generators-for-variable 
                     (third subQuery) agentTimeExpression worldTimeExpression 
                     (cons (second subQuery) t) nil)))))
;;  Removed 10/2/96  -- Allows generators to appear outside scope of the 
;;                      :collect / :set-of variables.  (oops!)
;            ((:collect :set-of)         ;  TAR 4/7/95
;             (unless (if (consp (second SubQuery))
;                       (member *variable* (second subQuery))
;                       (eq (second subQuery) *variable*))
;	       (if (consp (second SubQuery))
;		   (loop for v in (second subQuery) do (pushnew v *freeVariables*))
;		   (pushnew (second subQuery) *freeVariables*))
;               (help-collect-generators-for-variable
;                (third subQuery) agentTimeExpression worldTimeExpression
;                contextExpression nil)))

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
                                        agentTimeExpression 
                                        contextExpression))
	    (cond
;         ((question-mark-variable-p predicate) nil)      ;  TAR 2/13/95 ;17
              ((property-p predicate)      ; TAR 8/12/93
               (when (and (eq *variable* (second subQuery))
                          (implied-domain predicate))   ;  TAR 3/11/96
                 (collect-domain-generator (implied-domain predicate)
                                           agentTimeExpression
                                           contextExpression)))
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
		  (collect-domain-generator *thing* 
					    agentTimeExpression
					    contextExpression))
		 ((concept-p predicate)
		  (compute-concept-generator generatorEntry))
		 ((binary-p predicate)
		  (compute-binary-relation-generator generatorEntry)
		  (unless (temporal-p predicate)
		    (setf (generator-world-time-expression generatorEntry) nil)))
		 (t
		  (compute-n-ary-relation-generator generatorEntry)))
               ;; When the form is functional, then we can't use it as a 
               ;;   generator because some arguments are missing.  We still
               ;;   run the code above in order to get possible domain 
               ;;   generators, but then we disable any non-domain generator:
               (when functionP          ;  TAR 8/22/94
                 (setf (generator-type generatorEntry) :non-existent)))
	      ;; "predicate" is not a generator, but perhaps we can find a
	      ;;     domain generator from a functional form:
              ((search-tree-p *variable* (rest subQuery))       ;  TAR 8/9/94
               (loop for subSubQuery in (rest subQuery)
                     when (and (consp subSubQuery)
			       (neq (car subSubQuery) 'quote))
                     do (help-collect-generators-for-variable
                         subSubQuery agentTimeExpression worldTimeExpression
                         contextExpression t)))
	      (t nil)))) )))


;;; Patch Loom3-0-20    3/20/97
;;; Single value generators with implicit loops work now.

(defun single-valued-functional-term-p (term)
  ;; Called by "form-generator-code";
  ;; Return T if TERM is a functional term that will always have a single
  ;;   value;
  ;; Used to decide if an equivalence generator is single valued or if
  ;;  it has an implicit loop in it caused by multiple-valued relations;
  (or (atom term)
      (and (relation-p (first term))
	   (relation-is-single-valued-p (first term))
	   (loop for arg in (rest term)
		 always (single-valued-functional-term-p arg)))))


(defun form-generator-code (variable generatorEntry &key closed-role-test-p)
  ;; Return three values:
  ;;    (1) Lisp code which computes the value of the generator term;
  ;;    (2) t iff values generated are necessarily free of duplicates;
  ;;    (3) t iff only a single value is generated (not in a list!);
  ;; Note: The return form generally contains LOOM-generated global variables;
  ;; Note: Binding the special variable *runTimeClosedRoleGeneratorP*
  ;;    signals "wrap-with-run-time-open-role-throw" inside of "form-n-ary-generator"
  ;;    that a run-time conditional throw must be inserted into the code;
  ;; TO DO: FIGURE OUT MORE PRECISELY WHEN THE WORLDTIME WRAPPER IS NEEDED!
  (let* ((generatorTerm (generator-term generatorEntry))
	 (agentTimeExpression (generator-agent-time-expression generatorEntry))
	 (worldTimeExpression (generator-world-time-expression generatorEntry))
         (contextExpression (generator-context generatorEntry))
	 (singleValueGeneratorP nil)
	 query bindings generatorForm)
    (flet ((compute-generator-query ()
            (case (generator-type generatorEntry)
	      (:role
	       (if closed-role-test-p
                 (let ((*runTimeClosedRoleGeneratorP* t))
                   (declare (special *runTimeClosedRoleGeneratorP*))
                   (form-role-generator-function variable generatorTerm))
                 (form-role-generator-function variable generatorTerm)))
	      ((:concept :computed-relation)
	       (translate-relational-formula (butlast generatorTerm) :function))
	      (:equivalence
	       ;; Equivalence generators can produce multiple values if
	       ;;  they are used to bind variables to the output of
	       ;;  multiple-valued relational forms.
	       (setq generatorForm 
		     (if (eq variable (first (rest generatorTerm)))
			 (second (cdr generatorTerm))
		       (first (cdr generatorTerm))))
	       (setq singleValueGeneratorP
		     (single-valued-functional-term-p generatorForm))
	       (translate-relational-formula 
		generatorForm :function
		:dont-listify-p singleValueGeneratorP))         ; TAR 1/29/97
	      ((:scanned-tuple-relation :hashed-tuple-relation)
	       (if (eq variable (first (last generatorTerm)))
                 (translate-relational-formula
                  (butlast generatorTerm)
                  :function)
                 (help-form-tuple-scan-layer 
                  generatorEntry (list variable) nil 'collect variable)))
	      ((:world-transition :becomes :ceases :detects :undetects)
	       ;; :WORLD-TRANSITION is TEMPORARY UNTIL MULTIPLE GENERATORS WORK!
	       (form-temporal-generator-function variable
                                                 generatorTerm
						 (generator-type generatorEntry)
                                                 t)))))          ; TAR 9/2/93
      (if (cdr contextExpression)
        (let ((*queryContext* (car contextExpression)) *letVariables*)
          (declare (special *queryContext* *letVariables*))
          (setq query (compute-generator-query))
          (loop for entry in *letVariables*
            when (search-tree-p (third entry) query) ;RMM 4/7/92
            do (push (form-query-let-binding-clause entry nil) bindings)))
        (setq query (compute-generator-query)))
    (when worldTimeExpression
      (setq query (wrap-with-worldTime-offset query worldTimeExpression)))
    (when contextExpression
      (if bindings
        (setq query `(within-context 
                       ,(translate-context-formula (car contextExpression))
                       (let ,bindings (and ,@(mapcar #'first bindings) ,query))))
        (setq query `(within-context
                       ,(translate-context-formula (car contextExpression))
                       ,query))))
    (values
      (case agentTimeExpression
	(*agent-time* query)
	(otherwise (wrap-with-agent-time-offset query agentTimeExpression)))
      (or (member (generator-type generatorEntry)	
		  '(:world-transition :becomes :ceases))	; Always duplicate free!
	  (duplicate-free-generator-p generatorTerm))
      singleValueGeneratorP) )))

;;; Patch Loom3-0-21    4/2/97
;;; Fix this up again to properly use more-specific consequent!

;; Patched below #99

;;; Patch Loom3-0-22    4/3/97
;;; Fix problem with comparing cardinality of large sets!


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
                                  (set-equal-p  (generate-decoded-set-members vr)
					       fillers
                                               :test #'equal)))   ; RMM 11/21/94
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


;;; Patch Loom3-0-23    4/10/97
;;; Make the recursive markings work properly!

;; patched below.

;;; Patch Loom3-0-24    4/28/97
;;; Fix format string

(defun complete-restricted-relation (self)
  ;; Situation: "self" is a binary-relation that is either a pure
  ;;    conjunction, or a relation with a defined domain or range
  ;;    restriction more specific than any inherited domain or range
  ;;    restrictions;
  ;; Condition slots that cache the list of base relations
  ;;    and that note the existence of more restrictive domain or 
  ;;    range definitions;
  (let ((baseRelations (most-specific-concepts
			 (loop for super in (all-super-concepts self)
			      when (or (primitive-p super) (defined-as super))
			      collect super)))
	(definedDomain (defined-domain self))
	(definedRange (defined-range self))
	(mostSpecificInheritedDomain *Thing*)
	(mostSpecificInheritedRange *Thing*)
	baseRelDomain baseRelRange)
    (setf (base-relations self) baseRelations)
    ;; compute most specific inherited defined domain and defined range:
    (loop for baseRel in baseRelations
	 do
	 (when (and definedDomain
		    (setq baseRelDomain (defined-domain baseRel))
		    (subconcept-p baseRelDomain mostSpecificInheritedDomain))
	   (setq mostSpecificInheritedDomain baseRelDomain))
	 (when (and definedRange
		    (setq baseRelRange (defined-range baseRel))
		    (subconcept-p baseRelRange mostSpecificInheritedRange))
	   (setq mostSpecificInheritedRange baseRelRange)))
    (when (and definedDomain
	       (neq definedDomain mostSpecificInheritedDomain))
      (setf (more-restrictive-defined-domain self) definedDomain))
    (when (and definedRange
	       (neq definedRange mostSpecificInheritedRange))
      (setf (more-restrictive-defined-range self) definedRange)
      ;; THIS IS A FUNNY PLACE TO PUT THIS CODE.  TRY PUTTING IT INTO
      ;;    "BINARY-RELATION.help-seal-one-concept":
      (when (and (member :closed-world (attributes self))
		 (not (or (concept-is-closed-p definedRange)
			  (compute-concept-is-closed-p definedRange))))
	(delf (attributes self) :closed-world)
	(complain "~%Warning -- removing :closed-world attribute from relation ~S~%   ~
                   because its defined range ~S is an open world concept."
		(generate-external-reference self)
		(generate-external-reference definedRange)))) ))


;;; Patch Loom3-0-25    4/30/97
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

;; html-print-object patched below


;;; Patch Loom3-0-26    Cinqo de Mayo, 1997
;;; generate-dereferenced-expression fix to handle :relates for arbitrary relation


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
    (COMPUTED-FEATURE (generate-computed-feature-clause expression))
   ; (CONTEXT (name expression))         ;  TAR 12/13/93
    (otherwise (or (name expression) expression))) )

;;; Patch Loom3-0-27    5/21/97
;;; Add this function

(export 'context-p)

(defun context-p (self)
  ;; Return t iff "self" is a context;
  (typep self 'CONTEXT) )

;;; Patch Loom3-0-28    5/23/97
;;; Fix some recursion related problems.


(defun has-bc-instance-p (concept instance forwardP strictP)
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
  (let ((currentType 
         (if (temporal-p concept)    ;  TAR 12/14/93
           (if (time-map instance)
             (find-type&residue-features (time-map instance))
             (return-from has-bc-instance-p nil))
           (if strictP                  ; RMM 2/7/94
             (find-strict-type instance)
             (find-type&residue-features instance))))
        resultP)
    (setq resultP
          (cond
           ((consp currentType)
            ;; incoherent instance returns t iff some member of its
            ;;    type specializes "concept":
            (loop for c in currentType thereis (subconcept-p c concept)))
           ((subconcept-p currentType concept))
           (forwardP ;; fail if both "concept" and "instance" are forward chaining
            nil)
           ((and (primitive-p concept)
                 (null (most-general-antecedents concept)))
            nil)
           (t
            (case (backward-chaining-complexity concept)
              (:standard            ; non-recursive proof
               (standard-has-instance-p concept instance currentType))
              (:backtrack ;; duplicate subgoals detected during proof
	       (wrap-with-recursion
		(backtracking-has-instance-p concept instance currentType)))
              (otherwise                ; "concept" is not yet sealed
               (integrity-check (null (backward-chaining-complexity concept)))
;               (if (boundp '*queryGoalTable*)
;                 (backtracking-has-instance-p concept instance currentType)
;                 (standard-has-instance-p concept instance currentType))
	       ;; If we're not sure, assume we need to handle recursion:
	       (wrap-with-recursion
		(backtracking-has-instance-p concept instance currentType))
	       )))))
    (when (and (boundp '*collectedConceptTests*)
               (or (typep instance 'DB-INSTANCE)      ;  TAR 12/22/93
                   (typep instance 'INSTANCE-IN-MATCH-NETWORK)))
      (push (list* instance concept resultP)
            *collectedConceptTests*))
    resultP ))


(defvar *recursive-p-hash-table*  (make-hash-table :size 200))

(defun compute-directly-recursive-p (self)
  ;; Return t if "self" depends on itself in some manner that
  ;;    can affect recognizing instantiations of "self" as a
  ;;    predicate;
  (labels ((search-generalized-depend-ons (dep)
	     (cond
	      ((gethash dep *recursive-p-hash-table*) nil) ; skip over "dep"
	      ((eq dep self)
	       ;; "self" is directly recursive, return t:
	       (pushnew :directly-recursive (system-attributes self))
	       (compute-backward-chaining-complexity self)
	       (return-from compute-directly-recursive-p t))
	      (t
	       (setf (gethash dep *recursive-p-hash-table*) t)
	       (loop for depOfDep in (collect-logical-depend-ons dep)
		   do (search-generalized-depend-ons depOfDep))))))
    (clrhash *recursive-p-hash-table*)
    (loop for dep in (collect-logical-depend-ons self)
	do (search-generalized-depend-ons dep))
    nil ))


;;; Patch Loom3-0-29    6/24/97
;;; Fix relation BUILT-IN-DOCUMENTATION  (patched above)

;;; Patch Loom3-0-30    4/25/97
;;; Add this, so concept class membership is context-sensitive.

(CLOS::defmethod home-ctxt ((self TBOX-CONCEPT))
  (let ((context (context self)))
    (and context (ctxt context)) ))

;;; Patch Loom3-0-31    7/14/97
;;; Fix TMS bug.

;; ensure-sealed-predicate patched below #59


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
                              (eq (trigger-concept matchingBomb) triggerConcept)
			      (eq (feature-was-satisfied-p matchingBomb) featureIsSatisfiedP)
			      (eq (concept-was-satisfied-p matchingBomb) conceptIsSatisfiedP)
			      (eq (bomb-type matchingBomb) bombType))
		    do
		    (loop for i in triggerInstances
			 when (not (member matchingBomb (remote-type-bombs i))) 
			 do
			 (push matchingBomb (remote-type-bombs i))
			 (incf (trigger-instances-counter matchingBomb))) 
		    (return-from plant-type-or-conflict-bomb nil)))))
      (integrity-check triggerConcept)	; TAR 7/9/97
      (check-for-matching-bomb)
      ;; have to create new bomb; first, we do some housekeeping:
      (loop for instance in triggerInstances
	   do
	   ;; dispose of top-most deactivated type bombs on trigger instance
	   ;;    (we're too lazy to dispose of ALL deactivated bombs):
	   (loop for tail on (remote-type-bombs instance)
		when (car tail)			; skip already deleted bombs
		do
		(when (not (deactivated-p (car tail)))
		  (return nil))
		(discard-remote-bomb (car tail))
		(setf (remote-type-bombs instance)
		      (cdr tail))))
      
      (setq bomb (or ; (pop *recycled-remote-bombs*)
		     (make-REMOTE-BOMB)))
      (setf (bomb-type bomb) bombType)	; 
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
      bomb )))


(defun probe-filled-by-p (instance role fillers)
  ;; Return true if the set of fillers of the role "(role instance)"
  ;;    includes "fillers";
  ;; Note: Binds and discards *collectedTriggerInstances* to avoid spurious
  ;;       trigger bindings when collect-all-role-fillers makes calls.
  (let* ((*collectedTriggerInstances* nil)        ; TAR 7/10/97
	 (queryFillers (collect-all-role-fillers instance role)))
    (declare (special *collectedTriggerInstances*))
    (loop for i in fillers
	 always (member i queryFillers :test #'equal)) ))

(defun probe-not-filled-by-p (instance role nonFillers qualification)
  ;; Return true if the set of fillers of the role "(relation instance)"
  ;;    includes "fillers";
  ;; Note: Binds and discards *collectedTriggerInstances* to avoid spurious
  ;;       trigger bindings when collect-subsuming-set-of-fillers-p makes calls.
  (let ((*collectedTriggerInstances* nil))        ; TAR 7/10/97
    (declare (special *collectedTriggerInstances*))
    (multiple-value-bind (closedSetP queryFillers)
	(collect-subsuming-set-of-fillers-p instance role qualification)
      (and closedSetP
	   (loop for i in nonFillers 
	       never (member i queryFillers :test #'equal))) )))


;;; Patch Loom3-0-32    7/17/97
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


;;; Patch Loom3-0-33    7/18/97
;;; Make :cache-computation work for :function-defined relations as well.

(defun form-predicate-generator-code (self)
  ;; Return a lambda expression which computes the fillers of the
  ;;    slot "(name self)" when applied to a list of arguments;
  (let ((auxiliaryFunction (auxiliary-lambda-function self)))
    (cond
     (auxiliaryFunction
      (if (and (member :cache-computation (attributes self)) ; TAR 7/18/97
	       (eql (arity self) 2))
	  (if (symbolP auxiliaryFunction)
	      (let ((arg (gensym "ARG")))
		`(lambda (,arg)
		   ,(form-cache-computation-function
		     self `(,auxiliaryFunction ,arg)
		     (list arg))))
	      `(lambda ,(first auxiliaryFunction)
		 ,(form-cache-computation-function 
		   self (if (cddr auxiliaryFunction)
			    `(progn ,@(rest auxiliaryFunction))
			  (second auxiliaryFunction))
		   (first auxiliaryFunction))))
	   (if (symbolp auxiliaryFunction)
	       auxiliaryFunction
	     `(lambda ,@auxiliaryFunction))))
     ((and (total-p self)               ; PROLOG
           (primitive-p self))
      (form-term-creating-generator-code self))
     (t
      (help-form-predicate-generator-code self))) ))


(defun form-binary-retraction (clause)
  ;; Expand a clause containing a binary predicate into a form which will
  ;;    retract the corresponding proposition;   
  ;; TO DO: CREATE EXPRESSION TO PASS AS THE FIRST ARG TO "retract-role-filler";
  ;; TO DO: OPTIMIZE THIS TO CALL "form-retract-role-filler";
  (let ((role (car clause))
	(instance (second clause))
	(value (third clause))
	attributes)
    (cond 
      ((consp role)
       `(retract-nth-role-filler ,(car role) ,instance ,value ,(cadr role)))
      ((and (symbolp role)           ;  TAR 3/13/96
            (boundp role)
            (member :read-only (setq attributes (attributes (symbol-value role))))
	    (not (member :cache-computation attributes)))
       (complain "~%Error: Attempt to retract from read-only relation ~A." role)
       nil)
      ((eq value :star)
       `(retract-list-of-role-fillers 
	  ,instance ,role 
	  (get-slot-values ,instance ,role)))
      (t
       `(retract-role-filler ,instance ,role ,value :retraction))) ))


;;; Patch Loom3-0-34    7/22/97
;;; Reduced consing in collect-logical-depend-ons; fix has-bc-instance-p above.

(defun collect-logical-depend-ons (self)
  ;; Specialized helping function for "compute-directly-recursive-p"
  ;;    and "compute-closure-of-recursive-concepts";
  ;; Return a list representing the union of "(depend-ons self)",
  ;;    concepts in antecedents of "self", concepts referenced
  ;;    in :satisfies features within the definition of "self",
  ;;    and (if "self" is a relation) dependent implied :filled-by
  ;;    features that imply "self";
  ;; However, if "self" is primitive, collect only concepts in
  ;;    antecedents of "self";
  (declare (special *logicalDependOnsCache*))
  (multiple-value-bind (result cachedP)
      (gethash self *logicalDependOnsCache*)
    (when cachedP
      (return-from collect-logical-depend-ons result)))
  (let ((dependOns
         (loop for ant in (collect-direct-antecedents self)
	     when (typep ant 'TBOX-CONCEPT)
	     collect ant
	     else when (eq (feature-type ant) :satisfies)
	     append (concept-references ant))))
    (unless (primitive-p self)
      (setq dependOns
	    (sparse-append
             dependOns
             (depend-ons self)
             (loop for f in (computed-features self)
		   when (eq (feature-type f) :satisfies)
		   append (concept-references f)))))
    (when (typep self 'TBOX-RELATION)
      (loop for dep in (non-tbox-dependents self)
	  when (and (concept-p dep)
		     ;; This can be called before all defaults are conditioned!
		    (or (and (member (completed-p dep) ; Make sure defaults are conditioned!
				     '(:conditioned-defaults :sealed))
			     (loop for f in (default-features dep)
				 thereis (and (eq (feature-type f) :filled-by)
					      (eq (relation f) self)
					      (not (member f (restrictions dep))))))
			(loop for f in (implied-restrictions dep)
			    thereis (and (eq (feature-type f) :filled-by)
					 (eq (relation f) self)
					 (not (member f (restrictions dep)))))))
	    do (push dep dependOns)))
    (setq dependOns (fast-remove-duplicates dependOns))
    (setf (gethash self *logicalDependOnsCache*) dependOns) ))


;;; Patch Loom3-0-35    7/24/97
;;; Make this correctly handle ?variables in function position.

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

(defun select-current-best-generator-for-variable (vGR boundVariables)
  ;; Helping function for "select-k-best-generators";
  ;; Using "vGR", scan the set of generators for the corresponding
  ;;    variable;  Return the (heuristically-selected) best, among the subset
  ;;    of those generators that could currently generate the variable, based on
  ;;    the bindings represented by the list "boundVariables";
  (declare (special *freeVariables*))
  (labels ((bound-term-p (variable extraBoundVars)
	     (cond ((question-mark-variable-p variable)
		    (or (member variable boundVariables)	  ; bound variable
			(member variable extraBoundVars)          ; parallel bound var
			(not (member variable *freeVariables*)))) ; external var
		   ((atom variable) t)
		   (t			                          ; formula
		    (loop for arg in variable
			  always (bound-term-p arg extraBoundVars)))))
	   (bound-second-term-p (variable extraBoundVars)
	     ;; Specialization of "bound-term-p" to only check the second item of lists;
	     (if (question-mark-variable-p variable)
		 (or (member variable boundVariables)	; bound variable
		     (member variable extraBoundVars)	; parallel bound variable
		     (not (member variable *freeVariables*)))	; external variable
		 (or (atom variable)		; constant
		     (if (keywordp (first variable))
			 (loop for arg in (rest variable)
			       always (bound-second-term-p arg extraBoundVars))
			 (bound-second-term-p (second variable) extraBoundVars)))))
	   (lower-cardinality-p (entry1 entry2)
	     (< (generator-cardinality entry1)
		(generator-cardinality entry2)))
	   (more-recent-entry-p (entry1 entry2)
	     (and (neq (generator-agent-time-expression entry2) '*agent-time*)
		  (eq (generator-agent-time-expression entry1) '*agent-time*)))
	   (better-generator-p (genEntry1 genEntry2)
	     ;; Return t if the generator entry "genEntry1" is heuristically
	     ;;    determined to be preferable to the entry "genEntry2";
	     ;; This test is context free except for the case of comparing
	     ;;    two tuple relations;
	     (or (user-designated-generator-p (generator-term genEntry1))
		 (lower-cardinality-p genEntry1 genEntry2)
		 (and (not (lower-cardinality-p genEntry2 genEntry1))
		      (or (more-recent-entry-p genEntry1 genEntry2)
			  (and (not (more-recent-entry-p genEntry2 genEntry1))
			       (and
				 (eq (generator-type genEntry1) :hashed-tuple-relation)
				 (eq (generator-type genEntry2) :scanned-tuple-relation)
				 (loop for arg in (butlast (cdr (generator-term genEntry1)))
				     always (bound-term-p arg nil)))))))) )
    (let (bestEntry generatorTerm newGeneratorEntry)
      (loop for entry in (generator-entries vGR)
	   when (and (or (null bestEntry)
			 (better-generator-p entry bestEntry)) 
		     (setq generatorTerm (generator-term entry))
                     (bound-term-p (car (generator-context entry)) nil)
		     (bound-term-p (generator-agent-time-expression entry) nil)	; TAR 12/28/92
		     (bound-term-p (generator-world-time-expression entry) nil)	; TAR 12/28/92
		     (ecase (generator-type entry)
		       (:concept 
                        (bound-term-p (first generatorTerm) nil))        ;  TAR 8/9/94
		       (:role
                        (and (bound-term-p (first generatorTerm) nil)   ;  TAR 8/9/94
			     (if (inverse-generator-p entry)
			       (bound-term-p (third generatorTerm) nil)
			       (bound-term-p (second generatorTerm) nil))))
		       (:computed-relation
                        (and (bound-term-p (first generatorTerm) nil)   ;  TAR 8/9/94
			     (loop for arg in (butlast (rest generatorTerm))
			           always (bound-term-p arg nil))))
		       ((:scanned-tuple-relation :hashed-tuple-relation)
                        (and (bound-term-p (first generatorTerm) nil)   ;  TAR 8/9/94
			     (loop for arg in (rest generatorTerm)
			           always
			           (or (not (consp arg))
				       (bound-term-p arg 
                                                     (rest generatorTerm))))))
		       (:equivalence
			(or (bound-term-p (second generatorTerm) nil)
			    (bound-term-p (third generatorTerm) nil)))
		       ((:world-transition) 	; world temporal generators TAR 12/17/92.
			;; TO DO: VERIFY THAT THIS TEST IS APPROPRIATE FOR AGENT TIME OPERATORS:
			;;        ALSO EXTEND FOR N-ARY RELATIONS?
			;; We can generate the other values, although relation names are difficult.
			(bound-second-term-p  generatorTerm nil))
		       ((:becomes :ceases :detects :undetects)	; agent temporal generators TAR 12/29/92.
			;; Require all variables to be bound for agent time queries (BUT SEE ABOVE).
			(loop for arg in (rest generatorTerm)
			      always (bound-term-p arg nil)))))
	   do (setq bestEntry entry))
      (if (and bestEntry
	       (or (<= (generator-cardinality bestEntry) $CARDINALITY-MEDIUM$)
                   (null (domain-generator vGR))))      ; RMM 9/24/92
               
	  bestEntry
          ;; use the better of "bestEntry" and the domain generator:
	  (and
	    (domain-generator vGR)
	    (progn
	      (setq newGeneratorEntry 
		    (create-generator-entry
		      :generator-term (list (domain-generator vGR)
					    (generator-variable vGR))
		      :generator-agent-time-expression '*agent-time*))
	      (compute-concept-generator newGeneratorEntry)
	      (if (and bestEntry
                       (if (eq (generator-type bestEntry) :concept)     ; TAR 8/12/93
                         ;; better-generator-p doesn't consider subconcept relations, so...
			   (or (lower-cardinality-p bestEntry newGeneratorEntry)  ; TAR 7/24/97
			       (better-concept-generator-p (first (generator-term bestEntry))
							   (domain-generator vGR)
							   (generator-agent-time-expression bestEntry)
							   '*agent-time*))
                         (better-generator-p bestEntry newGeneratorEntry)))
		  bestEntry
		  newGeneratorEntry)))) )))

;; Patched compute-concept-generator above;

;;; Patch Loom3-0-36    7/28/97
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

;;; Patch Loom3-0-37    8/1/97
;;; Add more output for instance recognition and queue events.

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
      (emit-classify-string  "Q" :emit-match-stars)
      (post-instance instance queueLevel) )))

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
      (emit-classify-string  "q" :emit-match-stars)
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
    (emit-classify-string "r" :emit-match-stars)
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


;;; Patch Loom3-0-38    8/25/97
;;; Make N-Ary relations context-sensitive

;; tbox/classdefs.lisp

(defclass TBOX-RELATION (TBOX-CONCEPT)
  ((concept-or-relation :allocation :class :initform :relation)
   (implied-domain :range UNARY-ENTITY :accessor implied-domains)
   (implied-domains :allocation :none :aliases implied-domain :collection-p t)
   (implied-range :range UNARY-ENTITY)
   (arity :range INTEGER)
   (tuple-index :range LIST :collection-p t
		:context-sensitive-p t)	; TAR 8/25/97
   (if-added-cohorts :range PRODUCTION-COHORT :collection-p t
                     :context-sensitive-p t)
   (if-removed-cohorts :range PRODUCTION-COHORT :collection-p t
                       :context-sensitive-p t)
   ))


;; abox/tuples.lisp

(defun assert-tuple (tuple relation)
  (execute-in-contexts-depth-first
   (local-assert-tuple tuple relation)))

(defun retract-tuple (tuple relation)
  (execute-in-contexts-depth-first
   (local-retract-tuple tuple relation)))

(defun local-assert-tuple (tuple relation)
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
      (return-from local-assert-tuple nil))
    (when singleValuedP
      (when (not (member :clip-roles *loom-match-features*))
	(warn "Clipping tuple ~S from the relation ~S" matchingTuple relation))
      ;; clip old tuple:
      (local-retract-tuple matchingTuple relation :guaranteed-p t))
    (setq historyIndex (find-or-create-history-index relation))
    (if (member tuple (removed-next-time-quantum historyIndex) :test #'equal)
	(delf (removed-next-time-quantum historyIndex) tuple)
	(addf (added-next-time-quantum historyIndex) tuple))
    (setq *match-is-pending-p* t)   ; TAR 2/13/96
    (typecase tupleIndex
      (LIST (push tuple (tuple-index relation)))
      (otherwise (setf (gethash key tupleIndex) tuple))) ))

(defun local-retract-tuple (tuple relation &key guaranteed-p)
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
    (setq *match-is-pending-p* t)   ; TAR 2/13/96
    (typecase tupleIndex
      (LIST
	(setf (tuple-index relation)  ;Can't be destructive w/contexts ;TAR 8/25/97 
	  (remove tuple (tuple-index relation) :test #'equal :count 1)))
      (otherwise
       (setq key (if singleValuedP (butlast tuple) tuple))
       ;; note: if "relation" is single-valued, the "gethash" makes sure that
       ;;    the tuple we are deleting really exists
       (unless (and singleValuedP
		    (not guaranteed-p)
		    (not (tuple-satisfies-relation-p tuple relation)))
	 ;; SHOULD WE BE CALLING "remhash" OR SETTING THE ENTRY TO NIL???:
	 (remhash key tupleIndex)))) ))


;;; Patch Loom3-0-39    9/9/97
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

;;; Patch Loom3-0-40    9/11/97
;;; Pathological case of an instance with only a single INCOHERENT type.
;;;   This can apparently occur if the only other type information would
;;;   be thing.  Generally only for :domain/range implications.

(defmethod incoherent-instance-p ((self BASIC-INSTANCE))
  ;; Return t if the instance "self" is incoherent.
  (if (consp (db-type self))
      (member (loom-constant INCOHERENT) (db-type self))
      (eq (loom-constant INCOHERENT) (db-type self))) )

;;; Patch Loom3-0-41    9/25/97
;;; Handle the case of mixed lite and classified instances with Bomb setting!

(defmethod specializes-classified-concept-p 
	   ((self DB-INSTANCE) concept checkForEqualityFlag dontCheckPrimsFlag)
  ;; Perform a subsumption test between the loom instance "self" and the
  ;;    unary-concept "concept";
  ;; Returns t if "self" is an instance of "concept";
  ;; The algorithm depends on prior placement of "feature-is-below" flags 
  ;;    on restrictions inherited by "self";
  ;; CAUTION: If this logic changes, update "CLOS-INSTANCE.s-c-c-p" as well;
  (declare (special *matchBackwardChainingConceptsP*)
	   (ignore checkForEqualityFlag))
 #L:trace-match (trace-values "specializes-classified-concept-p:" self concept) 
 (let ((passCounter *concept-is-below-pass-counter*)
       (*testConcept* concept))		; LITEBUG
   (declare (special *testConcept*))	; LITEBUG
    ;; Test to see if each of the primitive concepts, restrictions and
    ;;    computed-features inherited by "concept" is flagged, indicating it
    ;;    is also inherited by "self";
    (when (and (backward-chaining-p concept)
	       (not *matchBackwardChainingConceptsP*))
      (return-from specializes-classified-concept-p nil))
    (catch :mixed-instances		; LITEBUG
      (and
       ;; first match primitiveness
       (or dontCheckPrimsFlag 
	   (subconcept-wrt-primitiveness-p concept))
       ;; return nil if we find a feature of "concept" which is not
       ;;    specialized by a feature of "self":
       (loop for feature in (restrictions concept)
	   always (or (eql (feature-is-below-counter feature) passCounter)
		      (test&mark-feature-p self feature passCounter)))
       (loop for feature in (comparisons concept)
	   always (or (eql (feature-is-below-counter feature) passCounter)
		      (test&mark-feature-p self feature passCounter)))
       (loop for feature in (computed-features concept)
	   always (or (eql (feature-is-below-counter feature) passCounter)
		      (test&mark-feature-p self feature passCounter)))
       (loop for nc in (negated-concepts concept)
	   always (not-has-instance-p nc self))
       (or (null (defined-set-feature concept))
	   (test&mark-feature-p self (defined-set-feature concept) passCounter))
       (subconcept-wrt-defined-concepts-p self concept))) ))

(defun probe-at-least-p (instance role integer qualification)
  ;; Return t if there are at least "integer" fillers of the role "role"
  ;;    of "instance";
  ;; If *collectedTriggerInstances* is bound and "qualification" is non-null,
  ;;    set *collectedTriggerInstances* to be a list of instances that 
  ;;    satisfied the qualification;
  ;; Note: Asserted features are tested inside of "MIN-RESTRICTION.feature-is-satisfied-p";
  (declare (special *collectedTriggerInstances* *testConcept*)
	   (fixnum integer))
  (integrity-check (null (more-restrictive-defined-range role))) 
  (if (null qualification)
      (if (= integer 1)
	  (collect-all-role-fillers-with-duplicates instance role)
	  (>= (length (collect-all-role-fillers instance role)) integer))
      ;; if "role" is qualified, we do a lot more work:
      (let* ((fillers (collect-all-role-fillers instance role))
	     (goodFillerCount 0) (nonClassifiedGoodFillerCount 0)
	     goodFillers badFillers 
	     nonClassifiedGoodFillers nonClassifiedBadFillers)
	(declare (fixnum goodFillercount nonClassifiedGoodFillerCount))
	(loop for i in fillers
	     do
	     (if (probe-instance-of-p i qualification)
		 (progn
		   (cond ((monotonic-p qualification) ; LITEBUG
			  (incf goodFillerCount))
			 ((classified-instance-p i)
			  (incf goodFillerCount)
			  (push i goodFillers))
			 (t (incf nonClassifiedGoodFillerCount)
			    (push i nonClassifiedGoodFillers)))
		   (when (= integer goodFillerCount)
		     ;; exit with success:
		     (when (boundp '*collectedTriggerInstances*)
		       (setq *collectedTriggerInstances* goodFillers))
		     (return-from probe-at-least-p t)))
;		 (when (individual-p i)
;		   (push i badFillers))
	       (cond ((perfect-p qualification) nil)
		     ((classified-instance-p i)
		      (push i badFillers))
		     (t (push i nonClassifiedBadFillers)))))
	(when (boundp '*testConcept*) ; LITEBUG
	  (cond ((>= (+ goodFillerCount nonClassifiedGoodFillerCount) integer)
		 (inform "~%Missed Inference:~%~
                     ~@[While testing for membership in concept ~A,~%~]~
                     ~A has at least ~D ~A filler~P~@[of type ~A~],~%~
             but Loom cannot monitor this condition because filler~P ~{~A~^, ~}~%~
              ~:[are not classified instances~;is not a classified instance~], ~
              so Loom must disregard the match.~%"
			 (and (boundp '*testConcept*) *testConcept*)
			 instance integer role integer qualification
			 (length nonClassifiedGoodFillers) nonClassifiedGoodFillers
			 (rest nonClassifiedGoodFillers))
		 (throw :mixed-instances nil))
		(nonClassifiedBadFillers ; LITEBUG
		 (inform "~%Possible Missed Inference:~%~
                     ~@[While testing for membership in concept ~A,~%~]~
                     ~A does not have at least ~D ~A filler~P~@[of type ~A~],~%~
              but Loom cannot monitor this condition because filler~P ~{~A~^, ~}~%~
              ~:[is not a classified instance~;are not classified instances~].~%"
			 (and (boundp '*testConcept*) *testConcept*)
			 instance integer role integer qualification
			 (length nonClassifiedBadFillers) nonClassifiedBadFillers
			 (rest nonClassifiedBadFillers)))))
	(when (boundp '*collectedTriggerInstances*)
	  (setq *collectedTriggerInstances* badFillers))
	(>= (+ goodFillerCount nonClassifiedGoodFillerCount) integer) )) ) ;; exit with result.


;; Redefined to take a different set of arguments:
(eval-when (:load-toplevel :compile-toplevel :execute)
  (when (fboundp 'probe-all-fillers-in-concept-p)
    (fmakunbound 'probe-all-fillers-in-concept-p)))
(CLOS::defgeneric probe-all-fillers-in-concept-p (self instance role fillers))

(defun probe-all-p (instance role concept qualification)
  ;; Return t if all fillers of the role "role" of "instance" are
  ;;     instances of "concept";
  ;; Very obscure bug: IF "roleClosedByDefaultP" AND there are no fillers
  ;;    AND a default filler is inferred in a LATER cycle whose type
  ;;    conflicts with "concept", THEN we have an error; The computational
  ;;    overhead to catch this seems too high (unless users complain);
  (multiple-value-bind (closedSetP setOfFillers)
      (collect-subsuming-set-of-fillers-p instance role qualification)
    (and closedSetP
	 (or (null setOfFillers)
	     (probe-all-fillers-in-concept-p concept instance role setOfFillers))) ))

(defmethod probe-all-fillers-in-concept-p ((self UNARY-CONCEPT) instance role setOfFillers) ;LITEBUG
  ;; Helping method for "probe-all-p";
  ;; Return t if all members of "fillers" are instances of "self";
  ;; If *collectedTriggerInstances* is bound, then set it to
  ;;     IF t result THEN all fillers (or NIL if "self" is :monotonic)
  ;;     ELSEIF nil result THEN one filler whose type does not include concept
  ;;        (unless that filler is a constant);
  (declare (special *collectedTriggerInstances* *testConcept*))
  (let (badFiller nonClassifiedFillers)
    (loop for filler in setOfFillers
	unless (classified-instance-p filler)
	do (push filler nonClassifiedFillers)
	when (not (probe-instance-of-p filler self))
	     do (setq badFiller filler) and return nil)
    (cond (badFiller
	   (cond ((perfect-p self) nil)
		 (;(boundp '*collectedTriggerInstances*)
		  (boundp '*testConcept*)
		  (unless (classified-instance-p badFiller)
		    (inform "~%Possible Missed Inference:~%~
                     ~@[While testing for membership in concept ~A,~%~]~
                     ~A does not have all ~A fillers of type ~A,~%~
              but Loom cannot monitor this condition because filler ~A~%~
              is not a classified instance.~%"
			(and (boundp '*testConcept*) *testConcept*)
			instance role self badFiller)
		    (throw :mixed-instances nil))
		  (when (boundp '*collectedTriggerInstances*)
		    (setq *collectedTriggerInstances* (list badFiller)))
		  nil)
		 (t (when (boundp '*collectedTriggerInstances*)
		      (setq *collectedTriggerInstances* (list badFiller)))
		    nil)))
	  ((monotonic-p self)
	   t)				; hit, no trigger instances
	  (t
	   (when (and (boundp '*testConcept*) nonClassifiedFillers)
	     ;(boundp '*collectedTriggerInstances*)
	     (inform "~%Missed Inference:~%  ~
                     ~@[While testing for membership in concept ~A,~%  ~]~
                     ~A has all ~A fillers of type ~A,~%  ~
             but Loom cannot monitor this condition because filler~P ~{~A~^, ~}~%  ~
              ~:[is not a classified instance~;are not classified instances~], ~
              so Loom must disregard the match.~%"
		     (and (boundp '*testConcept*) *testConcept*)
		     instance role self
		     (length nonClassifiedFillers) nonClassifiedFillers
		     (rest nonClassifiedFillers))
	     (throw :mixed-instances nil))
	   ;; hit, set of trigger instances
	   (when (boundp '*collectedTriggerInstances*)
	     (setq *collectedTriggerInstances* setOfFillers))
	   t)) ))


(defmethod probe-all-fillers-in-concept-p ((self SET-FEATURE) instance role setOfFillers)
  ;; Helping method for "probe-all-p";
  ;; Return t if all members of "fillers" are instances of "self";
  (declare (ignore instance role))
  (loop for filler in setOfFillers
	 always (has-instance-p self filler)) )

(defmethod probe-all-fillers-in-concept-p ((self INTERVAL-FEATURE) instance role setOfFillers)
  ;; Helping method for "probe-all-p";
  ;; Return t if all members of "fillers" are instances of "self";
  ;; Note: Logic borrowed from "INTERVAL-FEATURE.has-instance-p";
  ;; BUG: WE DON'T HANDLE REAL NUMBERS YET; - FIXED
  (declare (ignore instance role))
  (let ((intervals (members self))) 
    (loop for filler in setOfFillers
	 always
	 (and (numberp filler)                 ;  TAR 3/11/96 ; was integerp
	      (loop for segment in intervals
		   thereis
		   (subsegment-p filler segment)))) ))

(defmethod probe-all-fillers-in-concept-p ((self SYMBOLIC-INTERVAL) instance role setOfFillers)
  ;; Helping method for "probe-all-p";
  ;; Return t if all members of "fillers" are instances of "self";
  (declare (ignore instance role))
  (loop for filler in setOfFillers
       always (has-instance-p self filler)) )

;;; Patch Loom3-0-42    10/6/97
;;; Make this accept (:or A B) as domain features.

(defmethod incorporate-feature ((self TBOX-RELATION) feature context)
  ;; Add the feature "feature" to "self" as determined by "context";
  ;; Caution: We DON'T evaluate any concept references since the proper
  ;;    context for such evaluations occurs during domain and range
  ;;    conditioning;
  (flet ((term-or-conjunction-of-terms
	     (newDomain oldDomains)
	   (cond
            ((null oldDomains)
             newDomain)
            ((atom oldDomains)
             (if (eq oldDomains *thing*) newDomain `(:and ,newDomain ,oldDomains)))
	    ((eq (first oldDomains) :and)  ;; "oldDomains" is an :and'ed list of domains
	     `(:and ,newDomain ,@(rest oldDomains)))
            (t
	     `(:and ,newDomain ,oldDomains)))))
    (let* ((keyword (first feature))
           (arguments (rest feature)))
      (case keyword
	((:satisfies :predicate :function)
	 (ecase context
	   (:definition
	     (addf (computed-features self) feature))
	   (:implies
	    (addf (implied-computed-features self) feature))))
	(:range
         (when (rest arguments)
           (conditioning-error "A :range clause can have only one argument"))
         (case context
           (:definition
             (setf (defined-range self)
                   (term-or-conjunction-of-terms (first arguments) (defined-range self))))
           (:implies
            (setf (implied-range self)
                  (term-or-conjunction-of-terms (first arguments) (implied-range self))))))
        ((:domain :domains)
         (case context
           (:definition
             ;; can't tell arity yet, so can't tell  whether one or several arguments is legal: 
             (setf (defined-domain self) 
                   (if (cdr arguments)
                     arguments		; <== BUG HERE;
                     (term-or-conjunction-of-terms (first arguments) (defined-domain self)))))
           (:implies
            (cond
             ((binary-p self)
              (when (cdr arguments)
                (conditioning-error
                 "Can't assign multiple domains to a binary relation"))
              (setf (implied-domain self) 
                    (term-or-conjunction-of-terms (first arguments) (implied-domain self))))
             (t				; n-ary relation
              (setf (implied-domain self) arguments))))))
        (otherwise
         (grumble "Illegal keyword constructor ~S in description of relation ~S"
                  (if (eq keyword :relates) (first arguments) keyword)
                  (name self)))) )))

;; Make this safe.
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
  (when (and (concept-p self)       ; RMM 3/30/95   ALERT-PATCH
	     (not (consp (first (implied-restrictions self))))
	     (not (consp (first (default-features self)))))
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
    (uncompile-all-predicate-cohorts self) ))

;; compute-set-cardinality patched below (109)

 ;; Make this print more useful information for unnamed concepts!
(defun warn-of-incoherent-restriction (incoherentRestriction concept typeOfIncoherence) 
  ;; Warn the user of a restriction whose effective lower-bound
  ;;    exceeds its effective upper-bound, or which has an incoherent
  ;;    value-restriction
  (unless (or (boundp '*insideComputeConditionedRestrictionsP*)
	      (member :temporary (system-attributes concept)))
    (with-feature-changes (:set '(:long-print-names))
      (complain "~&Warning: The process of conditioning the Concept ~S derived ~%~
             a restriction " (or (name concept) concept)))
    (ecase typeOfIncoherence
      (number (complain "whose lower bounds exceed its upper bounds.~%"))
      (value  (complain "whose value-restriction is incoherent,~% while it has a ~
                       non-zero lower-bound.~%"))
      (filler (complain "containing an illegal role filler.~%"))
      (non-filler (complain "containing a filler that's not a filler.~%")))
    (complain "   Role = ~S; Value Restriction = ~S;~%   Fillers = ~S;~%   ~
               Min = ~S; Max = ~S; Non-Fillers = ~S"
	      (generate-external-reference (local-relation incoherentRestriction))
	      (generate-external-reference (local-value-restrictions incoherentRestriction))
	      (local-role-fillers incoherentRestriction)
	      (local-lower-bound incoherentRestriction)
	      (local-upper-bound incoherentRestriction)
	      (local-non-role-fillers incoherentRestriction))) )

 ;; Make this clean up the completed-p flag:
(defun disengage-badly-conditioned-concept (self)
  ;; Situation: An error occurred while conditioning or completing
  ;;    "self";
  ;; Possibly emit the character "F", and insure that queues are
  ;;    cleaned up;
  (addf (system-attributes self) :bad-concept-definition)
  (setf (completed-p self) nil)		; TAR 10/6/97
  (emit-classify-string  "F")
  (delf *top-level-unclassified-concepts* self)
  (delf *top-level-uncompleted-concepts* self)
  (delf *top-level-unconditioned-defaults-concepts* self)
  (delf *top-level-unsealed-concepts* self) )


(defmethod post-classify-concept ((self TBOX-CONCEPT) selfWasMerged)
  ;; Inherit partitions from superconcepts of "self";
  ;; QUESTION: DO FUNNY THINGS HAPPEN IF MERGING CONCEPT BRINGS
  ;;    IN COVERING KNOWLEDGE???
  (declare (ignore selfWasMerged))
  (loop for c in (negated-concepts self)
        when (subconcept-p self c)
	do (with-feature-changes (:set '(:long-print-names))
	     (grumble "Concept ~S is incoherent because it is a subconcept of~%~
                       both ~S and its negation." self c))
	(mark-as-incoherent self))
  (catch 'parse-concept-definition-catcher  ; DGB 1/26/94
    (install-partition-memberships self)) )



(defmethod print-object ((self UNARY-CONCEPT) stream)
  #+:CLTL2(when *print-readably* (print-readably-error 'UNARY-CONCEPT self))
  (let* ((name
	   (cond
	     ((not (member :long-print-names *loom-dialogue-features*))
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
	   (when (and (symbolp name)
		      (eq (defined-as self) :set)
		      (defined-set-feature self))
	     (generate-set-definition-string (defined-set-feature self)))))
    (if *html-print-p*
      (if (name self)
	  (format stream "~A~@[~A~]"
		  (html-reference self)
		  (and (system-defined-name-p self) shortDef))
        (format stream "~S~@[~A~]" name shortDef))
      #+:CLTL2
      (if (eq name :unnamed)
	  (print-unreadable-object (self stream :identity t)
	    (format stream "|C|~S~@[~A~]" name shortDef))
	(format stream "|C|~S~@[~A~]" name shortDef))
      #-:CLTL2
      (format stream "|C|~S~@[~A~]" name shortDef)) ))


(defmethod help-validate-set-member
	   (baseSet member &key lower-bound upper-bound cant-be-interval-p)
  ;; Return "member" UNENCODED if it is an instance of "baseSet";
  (declare (ignore lower-bound upper-bound cant-be-interval-p))
  ;; Lists can now be used.
  (when (or (null baseSet)
	    (eq (members baseSet) :infinite-set)
	    (has-instance-p baseSet member))
    member) )


(defmethod help-validate-set-member
	   ((baseSet INTERVAL-FEATURE) member &key lower-bound upper-bound cant-be-interval-p)
  ;; Return "member" UNENCODED if it is an instance of "baseSet";
  ;; "member" is an integer or segment;
  (declare (ignore lower-bound upper-bound))
  (when (not (numberp member))
    (if cant-be-interval-p
	(conditioning-error "Illegal set member: ~S can't be in ~S" member baseSet)
      (let ((lowerBound (lower-bnd member))
	    (upperBound (upper-bnd member)))
	(unless (or (numberp lowerBound)
		    (eq lowerBound '-INFINITY))
	  (conditioning-error "Illegal lower bound ~S" lowerBound))
	(unless (or (numberp upperBound)
		    (eq upperBound '+INFINITY))
	  (conditioning-error "Illegal upper bound ~S" upperBound))))
    ;; return interval even if it exceeds bounds of base set (since it
    ;;    will get truncated later on):
    (return-from help-validate-set-member member))
  (when (loop for segment in (members baseSet)
	     thereis (subsegment-p member segment))
    member) )

(defmethod help-validate-set-member
	   ((baseSet INTERVAL-FEATURE) (member SYMBOL) &key lower-bound upper-bound cant-be-interval-p)
  ;; Situation: "baseSet" is a NON-SYMBOLIC interval, and "member" is a
  ;;    symbol which must represent either +INFINITY or -INFINITY;
  ;; If so, return either +INFINITY or -INFINITY;
  (declare (ignore cant-be-interval-p))
  (cond
    (lower-bound
     (when (member member '(-INFINITY -INF nil))
       '-INFINITY))
    (upper-bound
     (when (member member '(+INFINITY INFINITY +INF INF nil))
       '+INFINITY))) )

(defun validate&encode-set-member (baseSet member &key cant-be-interval-p)
  ;; Verify that "member" belongs to "baseSet";
  ;; If so, return "member" unencoded;
  (or (help-validate-set-member baseSet member :cant-be-interval-p cant-be-interval-p)
      (conditioning-error "Reference '~S' does not specialize the base set '~S'~%"
			member baseSet)) )

(defun compute-algebraic-set-expression (algebraicExpression baseSet relativeMembers)
  ;; Return a list containing the members defined by the algebraic
  ;;    expression "algebraicExpression" in the context of the set
  ;;    "baseSet";
  ;; Ground terms within "algebraicExpression" may be literals, set
  ;;    features, or concepts;
  (cond
   ((consp algebraicExpression)
    (ecase (car algebraicExpression)
      (:and
       (compute-set-intersection
        (rest algebraicExpression) baseSet relativeMembers))
      (:or (compute-set-union
            (rest algebraicExpression) baseSet relativeMembers))
      (:not
       (compute-set-complement
        (cadr algebraicExpression) baseSet relativeMembers))
      ((:one-of :the-ordered-set)
       (normalize-members-of-list
        baseSet
        (loop for mem in (remove-duplicates (rest algebraicExpression) :test #'equal)
              collect (validate&encode-set-member baseSet mem :cant-be-interval-p t))))
      (:through
       (normalize-members-of-list
        baseSet
        (list (validate&encode-set-member
               baseSet
               (make-interval-segment (second algebraicExpression) 
                                      (third algebraicExpression))))))))
   (t
    (compute-set-reference algebraicExpression baseSet))) )

(defun condition-one-concept (self &key dont-incorporate-p)
  ;; If self is marked to be expanded to DNF,
  ;;    then replace (in the parsed definition of self)
  ;;    any concepts that are defined as disjunctions
  ;;    with their definitions, and renormalize the definition of self.
  ;; Incorporate expressions into slots of "self";
  ;; Validate the expressions;
  ;; Condition "self";
  #L:trace-build (trace-values "condition-one-concept" self)
  (let ((*conceptBeingConditioned* self)
	(*normalForm* (when (member :dnf (system-attributes self))
			:dnf)))
    (declare (special *conceptBeingConditioned* *normalForm*))
    (when *normalForm*
      (renormalize-disjunctive-definition self)
      ;; don't cause other concepts (sub-expressions) to be expanded to DNF! BK 4/12/90
      (setq *normalForm* nil))
    (or (catch 'condition-concept-catcher
	  (when (not dont-incorporate-p)
	    ;; We only incorporate tbox expressions here, since non-tbox expression
	    ;; may not yet be classifiable, they get incorporated in complete-one-concept.
	    (incorporate-parsed-expressions self :context :definition))
	  (catch 'classify-concept-catcher
	    (condition-concept self)))
	(progn (disengage-badly-conditioned-concept self) ;; TAR 10/6/97
	       nil)) ))


(defun non-forcing-compute-range-of-relation (relation)
  ;; Rather specialized funtion called by "condition-set-value-restriction",
  ;;    "propagate-set-restriction-to-fillers&upper-bound", and
  ;;    "evaluate-restriction-subexpressions";
  ;; Return the implied or defined range of "relation";
  ;; If relation is not completed, try to complete it (or its last component
  ;;    if its a :composition) before computing its range;

  (when (member :being-completed (system-attributes relation)) ; TAR 10/6/97
    ;; When being invoked recursively (possibly via a convoluted chain of other
    ;;  classifier actions), return just the defined-range, since the value of
    ;;  the implied-range slot might not be valid, since it can be in the middle
    ;;  of transforming the value.
    (if (listp (implied-range relation))  ; Includes NIL!
	(return-from non-forcing-compute-range-of-relation (defined-range relation))
        (return-from non-forcing-compute-range-of-relation (implied-range relation))))

  (when (not (completed-p relation))
    (if (eq (defined-as relation) :composition)
	;; try to complete last component, because completing a composition
	;;    before its components might produce wrong result:
	(progn
	  (setq relation (first (last (components relation))))
	  (when (not (completed-p relation))
	    (nonforcing-complete-one-concept relation)))
	(nonforcing-complete-one-concept relation)))
  (or (implied-range relation)
      (defined-range relation)) )


;;; Patch Loom3-0-43    10/13/97
;;; Make initialize-network clear out context assertions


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
  (with-time-consuming-operation
    (without-redefinition-warnings
      (let ((savedCurrentCxt (unless destroy-contexts-p *context*)))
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
            (reset-ctxt-variables)        ;  TAR 11/22/93
            (defcontext BUILT-IN-THEORY :theory ()))
          (loop for cxt in (list-contexts)
                ;; Note: "clear-context-sublattice" doesn't restore *context*!
                do (clear-context-sublattice cxt nil :fast-p t)))
        (change-context 'BUILT-IN-THEORY)
        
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
          (seal-predicate-symbol binaryTuple)    ; TAR 10/19/93 ; Need to seal!
          (new-time-point)

	  ;; -TAR 10/13/97
	  (let ((*dontSubstituteNamesP* t))
	    (declare (special *dontSubstituteNamesP*))
	    (loop for cxt in (list-of-assoc *context-table*)
	        do (add-to-local-instances
		    (get-concept 'context) cxt)
		   (loop for entry in (list-dynamic-slot-role-names&values cxt)
		       unless (read-only-p (first entry))
		       do (fclear-value cxt (first entry)))) )
          ;; Add KB instances back into BUILT-IN-THEORY;
          (loop for (name . kb) in *knowledge-base-table*   ; TAR 11/9/93
                do (coerce&initialize-clos-instance kb
                                                    (intern name "LOOM")
                                                    *context*))     ; = BUILT-IN-THEORY
          
          
          (new-time-point)
	  (loop for item in (reverse *initialize-network-functions*)
	      do (cond ((and (symbolp item) (fboundp item))
			(funcall (symbol-function item)))
		       ((functionp item)
			(funcall item))
		       (t (grumble "Bogus item ~S found in *initialize-network-functions* hook." item))))
	  (new-time-point)
          ;; restore current context (which is now empty):
          (when savedCurrentCxt
	    (change-context savedCurrentCxt))
          *context* ) ))) )

;;; Patch Loom3-0-44    10/17/97
;;; 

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
  (when (eq concept *thing*) (return-from has-instance-p t))    ;  TAR 12/22/93
  (let ((assertedTypes nil))
    (labels ((has-local-instance-p (c)
               (let ((compiledTest 
                      (get (predicate-symbol c) :loom-compiled-predicate)))
                 (if compiledTest
                   (funcall compiledTest instance)
                   ;; BUG: THIS IS NOT CONTEXT SENSITIVE:
                   (current-local-instance-of-p instance c))))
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

;;; Patch Loom3-0-45    10/21/97
;;; Make this skip over NIL roles, which can happen if the role relation
;;;   is determined to not have a domain outside the tree of "conceptOrName"

(defun get-roles (conceptOrName)
  "Return a list of roles for the concept `conceptOrName'."
  (let ((concept (get-sealed-concept conceptOrName)))
    (when concept
      (loop for r in (compute-role-relations concept)
	  when (get-role concept r) collect it)) ))

;;; Patch Loom3-0-46    11/13/97
;;; Fix duplicate-free computation to consider more problems.
;;; Fix come incoherence detection problems.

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
	 ;; Can change (retraction-message modificationSummary):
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
            (removef (db-attributes instance) :recompute-features))))
    ;; note: no forward propagation is needed at this point, i.e., things
    ;;    are already up to date in this regard.
    ))


;;; Patch Loom3-0-47    11/18/97
;;; Speed up instance revision in some cases.

(defun create-conjunction-concept (conjuncts temporaryP)
  (let ((conjunctionConcept
         (define-concept
           :type :concept
           :is `(:and ,@conjuncts)
           :characteristics '(:system-defined)
           :system-characteristics 
           (if temporaryP 
             '(:temporary :definition-only) 
             '(:definition-only))))
	(*dontReviseInstancesP* t)             ; TAR 8/5/97
	)
    (declare (special *dontReviseInstancesP*)) ; TAR 8/5/97
    (when (boundp '*insideMatch/FireLoopP*)
      ;; if we are in the middle of a match seal immediately:
      ;; PREVIOUS VERSION TEMPORARILY DISABLED DEFAULT MODE, BUT WE
      ;;    CAN'T DO THAT IN THIS VERSION.  IS THAT A PROBLEM???:
      (seal-unsealed-concepts))
    conjunctionConcept ))

(defun revise-instances-of-parent-concepts (self)
  ;; Called by "UNARY-CONCEPT.help-seal-one-concept";
  ;; Push instances of parents of "self" onto the queue for rematching, since
  ;;    they may now match the new definition of "self", even though they
  ;;    didn't match it previously;
  (declare (special *dontReviseInstancesP*))   ; TAR 8/5/97
  (when (boundp '*dontReviseInstancesP*)
    (return-from revise-instances-of-parent-concepts nil))
  (let ((definitionOnlyP (member :definition-only (system-attributes self)))
	startingConcept ersatzStartingConcept)
    (when (and (not (backward-chaining-p self))
	       (not (primitive-p self)))
      ;; Try to find a generator concept with primitiveness, if possible.
      (setq startingConcept
	(or (loop for c in (super-concepts self)
		when (primitive-concepts c)
		do (cond ((not (backward-chaining-p c))
			  (return c))
			 (ersatzStartingConcept nil)
			 (t (setq ersatzStartingConcept c))))
	    ersatzStartingConcept
	    (first (super-concepts self))))
      (execute-in-contexts-depth-first
       (loop for i in (generate-instances startingConcept)
	   do (revise-one-instance i :monotonic-p definitionOnlyP))))) )

;;; Patch Loom3-0-48    11/21/97
;;; Make :satisfies work when there are references to constants inside
;;;   the query used in concept or relation definitions
;;; Handle merged super concepts during classification!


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
    (let ((*userDesignatedGenerators* (loop for g in generators     ; TAR 12/17/96
					    collect (normalize-query g)))
	  (*queryPicture* query-picture) (*worldTimeSuffix* nil)
	  *letVariables* *queryContext* query)
      (declare (special *userDesignatedGenerators* *queryPicture* 
			*letVariables* *worldTimeSuffix* *queryContext*))
      (catch 'form-query-catcher
	(setq normalizedQuery
	      (expand-detects-clauses normalizedQuery))
 	(setq query 
	      (if (null outputVariables)
		  (form-ask-query normalizedQuery inputVariables)
		  (form-retrieve-query 
                   outputVariables normalizedQuery inputVariables 
                    starting-tuples nil)))
	(setq query (form-completed-query
		     query
		     :recursive-p (recursive-query-p normalizedQuery)
		     :embedded-p embedded-p))
	(return-from form-query-code query))
      nil )))


(defun form-completed-query (query &key recursive-p embedded-p)
  ;; Helping function for "form-query-code";
  ;; Return Lisp code representing a finalized version of "query";
  ;; If needed, wrap let bindings around "query", and add code to declare
  ;;    a goal table iff query is recursive;
  (declare (special *letVariables*))
  (let ((body (if (and recursive-p (not embedded-p)) ; Don't generate unnecessary code ; tar 6/7/93
		  `(prog1 ,query
		     (discard-query-goal-table *queryGoalTable*))
		  query))
	(bindings (unless embedded-p (list '(*insideQueryP* t)))))
    (loop for entry in *letVariables*
	when (search-tree-p (third entry) query) ;RMM 4/7/92
	do (push (form-query-let-binding-clause entry t) bindings))
    (when (and recursive-p (not embedded-p))
      (push '(*queryGoalTable* (create-query-goal-table)) bindings))
    (if bindings
	`(let ,bindings
	   ,@(when recursive-p
	       '((declare (special *queryGoalTable*))))
	   ,body)
	body) ))

(defun follow-super-concept-pointers (self)
  ;; Fix any concept pointers in "(super-concepts self)" that
  ;;    have been merged;
  (loop for tail on (super-concepts self)
      when (member :discarded-by-merge (system-attributes (car tail)))
      do (setf (car tail) (follow-merge-concept-pointers (car tail)))) )

(defmethod pre-classify-concept ((self TBOX-CONCEPT))
  ;; If "self" has no conjuncts, add the conjunct at the top
  ;;    of its sublattice (e.g., Things, Relates, etc.)
  ;; Compute the list of local and inherited primitive concepts;
  (if (null (conjuncts self))
      (let ((listOfTop (list (follow-merge-concept-pointers 
			      (top-of-hierarchy self)))))
	(setf (conjuncts self) listOfTop)
	(setf (super-concepts self) listOfTop))
      (follow-super-concept-pointers self))
  (compute-primitive-concepts self) )

;;; Patch Loom3-0-49    11/24/97
;;; Make this work for inheritance-link relations when the link relation
;;;   isn't sealed yet;
;;; Bind variables for error conditioning error messages.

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
  (when (and (typep self 'BINARY-RELATION)
	     (inheritance-link self)
	     (or (null (predicate-symbol (inheritance-link self)))
		 (null (inverse (inheritance-link self)))
		 (null (predicate-symbol (inverse (inheritance-link self))))))
    ;; Need to have sealed the predicate-symbol of the inheritance relation
    ;;  before we can generate code for any users of it.  ; TAR 11/24/97
    (throw :too-early :too-early))
  (when (and (> (arity self) 2) ;; CONSIDER REDOING TEST WHEN WE HAVE 2-ARY TUPLES
	     (primitive-p self)
             (not (total-p self))       ; PROLOG
             (null (auxiliary-lambda-function self))
             (null (auxiliary-lambda-predicate self))
	     (null (antecedents self)))
    ;; THIS IS A KLUDGE:
    ;; don't seal n-ary relations with explicit extensions:
    (clear-loom-predicate-property-list (predicate-symbol self))    ; DGB 2/23/94
    (return-from seal-predicate-symbol self))
  (emit-classify-string "^" :emit-classify-dots)
  ;; clear out any functions generated by previous sealing (better late than
  ;;    never):
  (let* ((symbol (predicate-symbol self))
	 (*codeObjectBeingSealed* self)
	 (generatorForm (form-predicate-generator-code self))
	 (hadPredicateP (get symbol :loom-compiled-predicate))
	 (hadTupleGeneratorP (get symbol :loom-compiled-tuples-function))
	 predicateForm)
    (declare (special *codeObjectBeingSealed*))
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
      (setf (get symbol :loom-source-predicate) predicateForm))
    (when hadTupleGeneratorP
      (compile-generate-tuples-code-p self))))

(defun recomplete-sublattice--value-restrictions (concept)
  ;; Recompute the implied value-restrictions for "concept"
  ;;    and its descendants;
  ;; TO DO: CALL "post-for-cbox-classification";
  (let ((*conceptBeingConditioned* concept))
    (declare (special *conceptBeingConditioned*))
    (recondition-implied-value-restrictions concept))
  (loop for subConcept in (sub-concepts concept)
       do (recomplete-sublattice--value-restrictions subConcept)) )

(defun recomplete-sublattice--implications (concept)
  ;; Recompute the "more-specific-consequent" slot for
  ;;    "concept" and its descendants;
  ;; If the value changes, post dependents for recompletion;
  (let ((*conceptBeingConditioned* concept))
    (declare (special *conceptBeingConditioned*))
    (recondition-consequents concept))
  (loop for subConcept in (sub-concepts concept)
       do (recomplete-sublattice--implications subConcept)) )

(defun recondition-implied-range (relation newRange)
  ;; Recompute the implied-range of "relation";
  ;; Then do the same for all subrelations of "relation"
  ;; Note: We assume (possibly incorrectly?) that dependents
  ;;    of "relation" will get recompleted by virtue of their
  ;;    restricting the range of "relation" directly;
  ;; TO DO: THIS DOES NOT PROPERLY HANDLE CHANGES TO SUBRELATIONS
  ;;    OR SUBRELATIONS OF AN INVERSE
  (let ((*conceptBeingConditioned* relation))
    (declare (special *conceptBeingConditioned*))
    (propagate-domain-and-range-constraints
     relation
     (implied-domain relation)
    newRange))
  (loop for subRelation in (sub-concepts relation)
       do (recondition-implied-range subRelation newRange)) )
    
(defmethod cancel-disjuncts ((self UNARY-ENTITY) listOfConjuncts)
  ;; Return a subset of the disjuncts belonging to "self" that do not
  ;;    conflict with members of "listOfConjuncts";
  (labels ((quote-symbol-references (expression)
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
    (let ((features (bag-append (loop for cmp in (comparisons self)
				    collect (cdr cmp))
				(restrictions self)))
	  disjunctions otherIndefinites
	  *incompleteCancellation*)
      (declare (special *incompleteCancellation*))
      (when (search-tree-list-p '(:one-of :filled-by :not-filled-by) features)
	(setq features (quote-symbol-references features))); TAR 11/24/97
      (loop for d in (disjunctive-features self)
	  do
	    (if (eq (defined-as d) :disjunction)
		(push d disjunctions)
		(push d otherIndefinites)))
      (multiple-value-bind (newConjuncts newDisjunctions)
	  (cancel-disjuncts-unless-depth-exceeded disjunctions listOfConjuncts features)
	(setf (disjunctive-features self)
	  (nconc newDisjunctions otherIndefinites))
;	#L:trace-cond (trace-values "cancel-disjuncts" self listOfConjuncts
;				    newConjuncts newDisjunctions *incompleteCancellation*)
	(when *incompleteCancellation*
	  (pushnew self *list-of-reclassify-concepts*))
	newConjuncts) )))

;;; Patch Loom3-0-50    12/11/97
;;; Eliminate some compiler warnings.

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

;; Add default method to stop some calls from breaking:

(defmethod attributes ((self T)) nil)

;;; Patch Loom3-0-51    12/11/97
;;; Update some context-related lossage when change-class was used to
;;;   turn instances into concepts:

(defmethod CLOS::update-instance-for-different-class :after
	   ((previous CONTEXT-SENSITIVE-INSTANCE) (current CONTEXT-SENSITIVE-INSTANCE)
	    &rest init-args)
  (declare (ignore init-args))
  nil)

(defmethod CLOS::update-instance-for-different-class :after
	   ((previous CONTEXT-SENSITIVE-INSTANCE) current &rest init-args)
  ;; When an instance gets changed from CONTEXT-SENSITIVE-INSTANCE to something that
  ;;   isn't one, we need to make sure that certain once context-sensitive slots
  ;;   get cleared so that they don't break on non-context sensitive accesses.
  ;; This will normally only occur when a system-defined instance (such as
  ;;   those introduced by set-constructing operators) is redefined as a
  ;;   different type of object (ie, by a subsequent defconcept)
  (declare (ignore init-args))
  (let ((homeContext (context previous)))
    (loop for s in '(dynamically-asserted-conjuncts cached-types
		     asserted-features asserted-negations violated-features
		     rete-role-bombs rete-concept-bombs)
	when (slot-exists-p current s)
	do (setf (slot-value current s)
	     (access-in-ctxt (slot-value previous s) *context* homeContext))) ))


(defmethod CLOS::update-instance-for-different-class :after
	   ((previous DB-INSTANCE) (current DB-INSTANCE) &rest init-args)
  (declare (ignore init-args))
  nil)

(defmethod CLOS::update-instance-for-different-class :after
	   ((previous DB-INSTANCE) current &rest init-args)
  ;; When an instance gets changed from DB-INSTANCE, we need to clear
  ;;   it from the match queues or else it can cause processing to break.
  ;; This will normally only occur when a system-defined instance (such as
  ;;   those introduced by set-constructing operators) is redefined as a
  ;;   different type of object (ie, by a subsequent defconcept)
  (declare (ignore init-args))
  (let ((*doInSubcontextsP* t))	; TAR 7/13/99
    (execute-in-contexts-depth-first	; TAR 7/12/99
     (when (modification-summary previous)
       (loop for i from 0 to $ACT-ON-Q$
	   do (setf (aref *match-queues* i)
		;; I think just deleting CURRENT will work, but this is safer:
		(delete-if #'(lambda (x) (or (eq x current)
					     (eq x previous)))
			   (aref *match-queues* i)))))) ))


(defun create&parse-concept (definition concept/relation context)
  ;; Create a concept, using the name found in "definition",
  ;;    add "definition" to the slot "source-definitions",
  ;;    and parse the definition;
  ;; Note: We avoid placing unnamed concepts onto the uninterned list until
  ;;    after the definition is parsed, so that it won't get named BEFORE
  ;;    it is parsed;
  (let* ((instanceWithMatchingId 
	  (get-instance (getf (rest definition) :identifier)))
	 (conceptName (car definition))
	 (instanceWithMatchingName (get-instance conceptName))
	 newConcept)
    (setq newConcept
	  (cond ((and instanceWithMatchingId
		      (not (meta-thing-p instanceWithMatchingId)))
		 (mark-instance-as-system-defined instanceWithMatchingId nil)
		 (change-class
		  ;; BUG HERE:
		  instanceWithMatchingId
		  (ecase concept/relation
		    (:concept (CLOS::find-class 'UNARY-CONCEPT))
		    (:relation (CLOS::find-class 'BINARY-RELATION))
		    (:property (CLOS::find-class 'UNARY-RELATION))))
		 (setf (name instanceWithMatchingId) conceptName)
		 (intern-concept instanceWithMatchingId conceptName context)
		 instanceWithMatchingId)
		((and instanceWithMatchingName
		      (not (meta-thing-p instanceWithMatchingName))
		      (system-defined-instance-p instanceWithMatchingName))
		 (mark-instance-as-system-defined instanceWithMatchingName nil)
		 ;; DO WE NEED TO COPY OVER ASSERTIONS/ROLE FILLERS???
		 (change-class
		  instanceWithMatchingName
		  (ecase concept/relation
		    (:concept (CLOS::find-class 'UNARY-CONCEPT))
		    (:relation (CLOS::find-class 'BINARY-RELATION))
		    (:property (CLOS::find-class 'UNARY-RELATION))))
		 (setf (name instanceWithMatchingName) conceptName)
		 (intern-concept instanceWithMatchingName conceptName context)
		 instanceWithMatchingName)
		(t (create-concept (first definition) concept/relation context
				   :dont-list-as-uninterned t))))
    ; (setf (sequence-number newConcept) (incf *concept-sequence-counter*))
    (setf (source-definitions newConcept)
	  (list definition))
    (parse-source-definitions newConcept)
    (when (null (name newConcept))
      (push newConcept *list-of-uninterned-concepts*))
    (setq *reseal-network-p* t)
    newConcept ))


;;; Patch Loom3-0-52    2/2/98
;;; Fix some production rule and transaction problems.

(defun update-query-indices (instance role filler assertion/retraction)
  ;; Helping function for "assert-half-role-filler" and "retract-half-role-filler";
  ;; Update any query indices attached to "role";
  (setq *match-is-pending-p* t)   ; Make sure we advances time. ; TAR 2/2/98
  (loop for index in (query-indices role)
        when (or (blanket-index-p index)
                 (subconcept-p 
                  (intrinsic-concept instance) (indexed-concept index)))
        do (update-query-index
            index instance role filler assertion/retraction)) )




(defun open-transaction (transactionTag)
  ;; Helping function for "transaction";
  ;; Generate a new time point (if necessary) to insure that the state prior to the
  ;;    beginning of the transaction is consistent;
  ;; Set *previously* to the time point at the beginning of the transaction;
  ;; QUESTION: SHOULD WE LOOP, CALLING "new-time-point" UNTIL *list-of-*agent-time*-histories*
  ;;    IS NULL???
;  (setq *previously* (1- (if *list-of-*agent-time*-histories*
;			   (new-time-point)
;			   *agent-time*)))
  (when (first-update-p)	  ;; Must be done before entering transaction!
    (advance-time-clock))
  (when (null *generating-histories-p*)
    (setq *generating-histories-p* :transaction)
    (setq *history-limit* *previously*))
  (when *trace-all-p*
    (inform "~&Opening trans ~S" transactionTag)) )


(defun close-outermost-transaction ()
  ;; Helping function for "transaction";
  ;; Fire productions;
  ;; If histories are turned of, then clean up by discarding all history instances
  ;;    between *agent-time* and *previously*;
  ;; Update *previously* to mark time point at end of transaction (unless production
  ;;    firing caused time to advance);
  (when (inside-of-transaction-p)
    (return-from close-outermost-transaction nil))
  (let ((endOfTransactionTime *agent-time*))
    (trigger-productions :recheck-concept-cohorts-p t)
    (if (eq *generating-histories-p* t)
	;; ??? DO WE NEED TO DO THIS:
	(if (eql endOfTransactionTime *agent-time*)
	    (setq *previously* (1- endOfTransactionTime))
	    (setq *previously* endOfTransactionTime))
      (progn
	(compute-now-1-histories-from-oldest-histories)
	(setq *previously* (1- *agent-time*)))) ))


;;; Patch Loom3-0-53    2/5/98
;;; Make this context sensitive.

(defun clear-deleted-instances ()
  ;; Helping function for "clear-context-sublattice";
  ;; Remove any deleted instances that still exist somewhere in a
  ;;   "local-instances" slot;
  (map-transitively
   (loom-constant Thing) sub-concepts
   (lambda (self)
     (let ((*current-ctxt* (home-ctxt self)))
       (execute-in-contexts-depth-first
	(do-local-instances (i self)
	  (when (discarded-p i)		; RMM 5/10/94
	    (remove-from-local-instances self i))))))
   :pruning-test
   (lambda (self) (not (subconcept-p self (loom-constant CONSTANT))))
   :use-pass-counter t) )

;;; Patch Loom3-0-54    2/6/98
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

;;; Patch Loom3-0-55    2/13/98
;;; A few more robustness patches.

(defmethod compute-concept-is-closed-p ((self UNARY-ENTITY))
  ;; Mark "self" as closed world if:
  ;;    (1) "self" has the property :closed-world or :perfect; OR
  ;;    (2) all of its definitional referents are closed, OR
  ;;    (3) "self" defines a finite set, OR
  ;;    (4) "self" is computed, OR
  ;;    (5) (open-closed-mode *context*) is :closed and "self"
  ;;          is primitive;
  (when (eq (completed-p self) :sealed)
    ;; quick exit if another concept or role is being sealed:
    (return-from compute-concept-is-closed-p (concept-is-closed-p self)))
  (setf (concept-is-closed-p self)
        (or (member :closed-world (attributes self))
	    (perfect-p self)
	    (and (eq (defined-as self) :set)
		 (subconcept-p self (loom-constant SYMBOL)))
            (and (or (and (not (primitive-p self))
		          (loop for dep in (depend-ons self)
		                always (compute-concept-is-closed-p dep)))
                     (computed-p self)
	             (and (eq (open-closed-mode *context*) :closed) ; was *global-closed-world-p* ; TAR 6/11/96
		          (primitive-p self)))
                 (not (member :open-world (attributes self)))))) )

;; Modified compute-strict&default-fillers-tables in Patch 9 above.

;;; Patch Loom3-0-57    3/6/98
;;; Make the INCOHERENT short cut in this routine also set MAX to 0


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
	     (cond ((and (local-lower-bound localRestriction)        ; RMM 7/11/94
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
		    (touch-conjunction-concept concepts))))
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


;;; Patch Loom3-0-57    3/10/98
;;; Make redefinitions of built-in sets be more robust:

(defvar *built-in-set-alist* nil)

(defun initialize-set-features ()
  ;; Helping function for "initialize-network";
  ;; Create set features for the concepts Constant, Number, Integer,
  ;;    Symbol, and String;
  ;; Assign the value :infinite-set to the set features so that
  ;;    "condition-set-features" won't combine them with local set features;
  ;; Note: the allXxx sets are NOT marked as primitive (by assigning the
  ;;    slot "defining-concept") because that would prevent sets without
  ;;    base sets from classifying under them;
  (flet ((create-set (type members)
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
      (loop for pair in *built-in-set-alist*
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

;;; Patch Loom3-0-58    3/12/98
;;; Reduce brain-dead consing.

;; assert-annotations patched below #110


;;; Patch Loom3-0-59    3/16/98
;;; Efficienty improvements for sealing:

;; backchain
(defmethod get-cached-types ((self BASIC-INSTANCE))
  ;; Return a list of all asserted or inferred types of "self";
  (declare (special *analysisModeP*))
  (let (type)
    (if (boundp '*analysisModeP*)
      (case *analysisModeP*
	(0				; $STRICT-RETRACTION-Q$
	 (setq type (compute-rock-bottom-type self :side-effect-free-p t)))
	(3				; $DEFAULT-ASSERTION-Q$
	 (setq type (db-type self)))
	(otherwise			; $STRICT-ASSERTION-Q$ or $DEFAULT-RETRACTION-Q$
	 (setq type (strict-db-type self))))
      (setq type (db-type self)))
    (if (listp type) type (list type)) ))

;; roles

(defun create-role ()
  ;; Create a new role instance;
  ;; We DO NOT intern role into a knowledge base;
  ;; NOTE: If we change our mind, and decide to intern roles, then
  ;;    functions that scan relations may break (e.g., "detach-tbox-concepts"
  ;;    will break);
  (let ((newRole (create-clos-instance nil 'ROLE *context*)))
    newRole ))

;; instances
(defmethod current-local-instance-of-p
           ((instance CONTEXT-SENSITIVE-MIXIN) concept)
  ;; Helping function for "do-time-sensitive-local-instances" tests
  ;;    *agent-time* membership of "instance" in "concept";
   ;; TO DO: IF WE DECIDE TO KEEP THIS LOGIC, DEFINE "in-current-context-p"
  ;;    REPLACE THE CODE BELOW WITH A CALL TO THAT TEST FUNCTION:
  (when (subctxt-p (ctxt *context*) (home-ctxt instance))
    (setq instance (get-agent-time-offset-instance instance))
    (and (not (discarded-p instance))
         (loop for c in (get-cached-types instance)
	     thereis (subconcept-p c concept)))) )

;; build
(defun post-unsealed-concept (self &key sealable-p)
  ;; If all super-concepts of "concept" are sealed, add it to the list
  ;;    of unsealed concepts;
  ;; "sealable-p" is true if the above check is guaranteed to succeed;
  ;; Called by "complete-all-concepts", "nonforcing-complete-one-concept"
  ;;    and "find-or-create-clos-class";
  (integrity-check (not (boundp '*sealingInProgressP*))
   :message "Trying to add new concepts to seal while processing existing ones.")
  (when (or sealable-p
	    (and (not (member :temporary (system-attributes self)))
		 (loop for super in (super-concepts self)
		      always (eq :sealed (completed-p super)))))
    (when (typep self 'UNARY-ENTITY)
      (push self *top-level-unconditioned-defaults-concepts*))
    (push self *top-level-unsealed-concepts*)
    (setq *reseal-network-p* t)) )


;; Left-over patch that should have been included long ago.

(defun help-save-one-context (context rename rename-package outputStream
			      listOfRelations listOfConcepts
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
      (format outputStream "(~(~S~) '~:[~S~;~:*~A~*~])~%"
	      'change-context rename (name context))
      (format outputStream "(~(~S~) savedCreationPolicy ~(~S~))~%"
              'setf '(creation-policy))
      (format outputStream "(~(~S~) ~S)~2%" 'creation-policy (creation-policy))
      (when (or listOfConcepts listOfRelations)
        (write-eval-when-beginning 1)
        (loop for concept in listOfConcepts
              when (eq (defined-as concept) :set)
	    do (write-source-definition concept))
	(loop for concept in listOfRelations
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
	  (setq *namedClosInstances*
		(sort *namedClosInstances* #'string-lessp
		      :key #'(lambda (x) (symbol-name (cdr x)))))
	  (setq *anonymousClosIdentifierAlist*
		(sort *anonymousClosIdentifierAlist* #'string-lessp
		      :key #'(lambda (x) (symbol-name (cdr x)))))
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
	;; Save concept and relation annotations:
        (loop for concept in listOfConcepts
	    as attributes = (generate-instance-attributes
			     concept
			     (generate-instance-identifier concept nil)
			     nil)
	    as fillerForms = (generate-role-filler-forms concept)
	    when (or attributes fillerForms)
	    do #+:CLTL2(let ((*print-readably* nil))
			 (inform "~%~S" concept))
	       #-:CLTL2(inform "~%~S" concept)
	       (when attributes
		 (pprint `(tell ,@attributes) outputStream))
	       (loop for fillerForm in fillerForms
		   do (pprint fillerForm outputStream)))
	(loop for concept in listOfRelations
	    as attributes = (generate-instance-attributes
			     concept
			     (generate-instance-identifier concept nil)
			     nil)
	    as fillerForms = (generate-role-filler-forms concept)
	    when (or attributes fillerForms)
	    do #+:CLTL2(let ((*print-readably* nil))
			 (inform "~%~S" concept))
	       #-:CLTL2(inform "~%~S" concept)
	       (pprint `(tell ,@attributes) outputStream)
	       (loop for fillerForm in fillerForms
		   do (pprint fillerForm outputStream))
	      )
        ;; Save N-Ary relation values:
        (loop for relation in listOfRelations   ;  TAR 4/18/96
              when (> (arity relation) 2)
              do #+:CLTL2(let ((*print-readably* nil))
                           (inform "~%~S" relation))
                 #-:CLTL2(inform "~%~S" relation)
                 (loop with relationForm = (generate-filler relation)
                       for tuple in (list-tuples relation)
                       do (pprint `(assert-tuple ,(generate-filler tuple) 
						 ,relationForm)
                                 outputStream)))

	;; Save this context annotations:  ; TAR 7/11/96
	#||  ;; THIS IS CODE TO USE OF CONTEXTS BECOME CONTEXT SENSITIVE:
	(loop for c in (list-contexts)
	      as cRef = (generate-filler c)
	      as dynamicConcepts = (dynamically-asserted-conjuncts c)
	      as roleFillers = (generate-role-filler-forms c)
	      when (or dynamicConcepts roleFillers)
	        do #+:CLTL2(let ((*print-readably* nil))
                              (inform "~%~S" c))
                   #-:CLTL2(inform "~%~S" c)
		   (loop for concept in dynamicConcepts
		         do (pprint `(add-type ,cRef ,(generate-filler concept))
			  	    outputStream))
	           (loop for f in roleFillers
			 do (pprint f outputStream)))
	||#
	;; ... in the meantime just save this context's annotations:
	#+:CLTL2(let ((*print-readably* nil)) (inform "~%~S" context))
	#-:CLTL2(inform "~%~S" context)
	(let ((cRef (generate-filler context)))
	  (when rename
	    (setq cRef (subst rename (name context) cRef)))
	  (loop for concept in (dynamically-asserted-conjuncts context)
	        do (pprint `(add-type ,cRef ,(generate-filler concept))
			   outputStream))
	  (loop for f in (generate-role-filler-forms context)
	      when rename
	      do (if (and rename-package 
			  (equal (third f) ''background-package-name))
		     (pprint `(set-value
			       ,cRef 'background-package-name ,rename-package)
			     outputStream)
		   (pprint `(,(first f) ,cRef ,@(cddr f)) outputStream))
	      else do (pprint f outputStream)) )
	  )
      (format outputStream "~%(~(~S~) savedCreationPolicy)~%"
              'creation-policy) )))


;; Reorderd tests to do subconcept-p test only after type is determined.
(defun compute-local-role-type-for-instance (instance relation &key return-a-list-p)
  ;; Return the value restriction asserted for the relation "relation"
  ;;    on "instance";
  ;; REWRITE THIS WHEN RESTRICTIONS ARE RE-IMPLEMENTED;
  (let ((valueRestrictions (list (domain relation))))
    (loop for f in (asserted-features instance)
	 when (and (eq (feature-type f) :value-restriction) ; DGB 9/20/90
                   (suBconcept-p relation (relation f))
		   (value-restriction f))
	 do
	 (push (consequent-concept (value-restriction f))
	       valueRestrictions))
    (cond
      (return-a-list-p
       valueRestrictions)
      ((cdr valueRestrictions)
       (consequent-concept (compute-conjunction-concept valueRestrictions)))
      (t					; zero or one restriction found
       (car valueRestrictions))) ))



(defmethod seal-relation ((self BINARY-RELATION))
  ;; Called by "help-seal-one-concept";
  ;; Define slot accessors for the binary relation "self", compute
  ;;    whether "self" is single- or set-valued, compute
  ;;    whether or not "self" is referenced within the TBox;
  ;; Comment: The slot "role-is-value-restricted-p" is computed inside of
  ;;    "classify-local-restriction", and is only inherited here.
  (declare (special *unsealedRelationPredicates*))
  (compute-role-is-single-valued-p self)
  (when (loop for super in (super-concepts self)     ; RMM 5/16/95
             thereis (role-is-value-restricted-p super))
    (setf (role-is-value-restricted-p self) t))

;; THIS IS SPECULATIVE CODE STILL:
;  ;; TO DO: UPGRADE TO wrap BLOCKING FUNCTION AROUND PRE-EXISTING add-fillers-fn:
;  (when (read-only-p self)
;    (setf (add-fillers-fn self) #'block-writes-to-read-only-role))

  (if (and (not (computed-p self))
	   (or (primitive-p self)
	       (and (eq (defined-as self) :inverse)
		    (primitive-p (inverse self))))
	   (multiple-value-bind (subroles antecedents inverseAntecedents)
	       (collect-subroles&antecedents self)
	     (and (null inverseAntecedents)
		  (null antecedents)
		  (loop for subrole in subroles
		      always (predicate-symbol subrole)))))

      (when (eq (progn (delf (system-attributes self) :unsealed-predicate)
		       (catch :too-early (immediately-seal-predicate-symbol self)))
		:too-early)
	(push self *unsealedRelationPredicates*)
	(pushnew :unsealed-predicate (system-attributes self)))

      ;; defer compilation of predicates that might generate
      ;;    calls to "form-query":
      (progn (push self *unsealedRelationPredicates*)
             (pushnew :unsealed-predicate (system-attributes self)))))


(defun form-role&subrole-fillers-query (listOfRelations inputParameter topRelation)
  ;; Helping function for "form-primitive-generator-function";
  ;; Return a form that computes the set of asserted fillers of the
  ;;    relations in "listOfRelations" applied to "inputParameter";
  ;; BUG:  WHEN ONE OF THE ListOfRelations IS COMPUTED, IT IS NECESSARY TO CALL
  ;;       THE FUNCTION AS WELL AS JUST DOING THE get-slot-value CALL. tar 5/17/93
  ;; Fixed: TAR 4/25/96
  (let ((predicateSymbols (loop for role in listOfRelations
			      when (predicate-symbol role)
			      collect it
			      else do (throw :too-early :too-early))))
    (cond
     ((null (rest listOfRelations))
      `(get-slot-value ,inputParameter ,(first predicateSymbols)))
     ;; if multiple relations combine to generate fillers, some form of 
     ;;    dynamic append must be inserted into the code:
     ((> (length listOfRelations) 10)
      `(let ((fillers nil))
	 (loop for pred in ',predicateSymbols
	     do
	       (setq fillers
		 (bag-append
		  (if (computed-p (symbol-value pred)) ; TAR 4/25/96
		      (funcall (symbol-function pred) ,inputParameter)
		    (get-slot-values ,inputParameter (symbol-value pred)))
		  fillers)))
	 ,(if (role-is-single-valued-p topRelation)
	      '(first fillers)
	    'fillers)))
     ((role-is-single-valued-p topRelation)
      `(or ,@(loop for role in listOfRelations
		 as predSym in predicateSymbols
		 when (computed-p role)	; TAR 4/25/96
		 collect `(funcall ',predSym ,inputParameter)
		 else collect
		      `(get-slot-value ,inputParameter ,predSym))))
     (t
      `(sparse-append
	,@(loop for role in listOfRelations
	      as predSym in predicateSymbols
	      when (computed-p role)	; TAR 4/25/96
	      collect (if (role-is-single-valued-p role)
			  `(let ((,*temp-var* (funcall ',predSym ,inputParameter)))
			     (when ,*temp-var* (list ,*temp-var*)))
			`(funcall ',predSym ,inputParameter))
	      else collect
		   `(get-slot-values ,inputParameter ,predSym))))) )) ;  TAR 1/5/94


(defun ensure-sealed-predicate (relation)
  ;; Ensure that query code for "relation" has been generated and
  ;;    compiled.
  ;; Assumption: If "relation" is not sealed, then "on-demand" sealing
  ;;    is in effect, and relations it references may also need to be
  ;;    sealed.
  ;; Caveat: If *sealingUnsealedPredicatesP* is bound, then we are already
  ;;    inside of a recursive sealing operation, so we push "relation"
  ;;    on a queue of relation predicates to be sealed.
  (declare (special *sealingUnsealedPredicatesP* *unsealedRelationPredicates*))
  (when (not (predicate-is-sealed-p relation))
    (if (boundp '*sealingUnsealedPredicatesP*)
	(unless (member :unsealed-predicate (system-attributes relation))
	  (pushnew relation *unsealedRelationPredicates*))
      (seal-cluster-of-predicates relation))) )

;;; Patch Loom3-0-60    3/17/98
;;; Make this more robust, handle additional sealing as result of instance
;;;   type creation.




;; seal


(defmethod help-seal-one-concept ((self UNARY-CONCEPT) resealSupersP)
  ;; Called by "seal-one-concept";
  ;; Situation: "self" is a concept which has been defined or redefined;
  ;; Do sealing common to both properties and concepts;
  ;; Then:
  ;;    Revise instances;
  ;;    Turn role specifications into role objects;
  ;;    Redefine already-existing CLOS class;
  ;; Semi-tricky: We do NOT necessarily create a CLOS class during sealing,
  ;;    but if one already exists, then we ensure that its up-to-date by 
  ;;    redefining it during sealing;
  ;; Also, we create a class if roles with computed accessors are attached
  ;;    to "self";
  (declare (special *conceptsWithClosClasses*
		    *reviseInstancesOfParentConcepts*))
  (call-next-method)
  (when resealSupersP
    (push self *reviseInstancesOfParentConcepts*))
  ;; validate keys, inherit :keyed characteristic, create query indices:
  (seal-keys&indices self)
  ;; seal roles:
  (convert-roles-to-objects self)
  (let ((computedRoles 
         (loop for role in (role-cache self)
               when (getf (role-specification role) :function)
               collect role)))
    ;; if a CLOS class with a name matching the concept name exists,
    ;;    and if "self" is shadowed by a CLOS class, then ensure that
    ;;    the definition of the CLOS class matches that of the concept:
    (when (or (CLOS::find-class (name self) nil)
              (member :clos-class (attributes self))    ; RMM 8/2/93
              computedRoles)
      (pushnew (cons self computedRoles) *conceptsWithClosClasses*
               :test #'equal)) )) ; TAR 9/24/93


;;; Patch Loom3-0-61    3/27/98
;;; Patched "revise-instances-of-parent-concepts" above for more efficiency. (#47)

;;; Patch Loom3-0-62    3/30/98
;;; Change line length

(defun bump-dot-counter ()
  ;; Emit a newline every so many characters to prevent buffer overload.
  (declare (fixnum *emit-dot-counter*))
  (setq *emit-dot-counter* (mod (the fixnum (+ *emit-dot-counter* 1)) 79)) ; Was 80
  (when (zerop *emit-dot-counter*) (inform "~&")))

;;; Patch Loom3-0-63    4/2/98
;;; Fix a bug.  Add support.

(defun retract-discard-from-rete-network (self detonateP)
  ;; Situation:  "self" has been discarded;
  ;; Eliminate it from the rete net;
  (let ((oldTypes (list-of (or (get-cached-types self)
                               (intrinsic-concept self)
                               *thing*))))
    (update-type-modified-rete-instance self oldTypes *list-of-thing* detonateP))
  nil )


(defun list-tuples (relation &key asserted-p)
  ;; Return a list of tuples in the n-ary relation "relation";
  ;; Note: Code partially copied from "get-local&removed-instances";
  (if (eql (arity relation) 2)
      (let ((result nil)
	    (domain (domain relation)))
	(loop for x in (get-instances domain)
	    initially (when (eq domain *thing*)
			(complain "~&Performance Warning: `List-Tuples' scans entire
context to generate instances while generating tuples for ~A~%" relation))
	    unless (constant-p x)
	    do (loop for y in (get-values x relation 
					       :no-error-p t
					       :asserted-p asserted-p)
		   do (push (list x y) result)))
	(fast-remove-equal-duplicates result))
    (progn 
      (update-tuple-index-for-merges relation)
      (let ((tupleIndex (tuple-index relation)))
	(typecase tupleIndex
	  (LIST tupleIndex)
	  (otherwise
	   (KBCLASSES::coerce-hash-table-to-value-list tupleIndex))) ))) )


;;; Patch Loom3-0-64    4/8/98
;;; Enable multiple-variable :collect and :set-of forms!


(defun validate-collection-clause (clause)
  ;; Called by "validate-query";
  ;; Perform syntactic checks on the collection expression "clause";
  (let ((variable (second clause))
	(body (third clause)))
    (when (and (consp variable) (null (rest variable)))
      (inform "New behavior:  Loom no longer strips singleton :collect and :set-of variables~%of the extra set of parentheses: ~S" variable))
;      (setq variable (first variable)))
    (when (if (consp variable)
	      (loop for v in variable
		  thereis (not (question-mark-variable-p v)))
	      (not (question-mark-variable-p variable)))
      (form-query-error "Illegal collection variable ~S" variable))
	    
    (when (fourth clause)
      (form-query-error "Too many arguments to :set-of or :collect.~%   ~
                            Offending clause: ~S.~%   Possibly an :AND ~
                            is missing." clause))
    
    `(,(first clause)				; :set-of or :collect
      ,variable
      ,(validate-query body)) ))

;;; Patch Loom3-0-65    4/14/98
;;; Add warning about non-support for negated defaults:

(defun initiate-uncomplete-subgraph (self)
  ;; Decrement *revise-subgraph-pass-counter* and then call "revise-subgraph";
  ;; Note, we use the same slot as does *classify-concept-pass-counter*, but
  ;;    all values are negative, so the counters can't be confused;
 #L:trace-build (trace-values "initiate-uncomplete-subgraph:" self)
 (let ((*uncompletingP* t))
   ;; Set this variable to allow suppression of some error messages.
   (declare (special *uncompletingP*))
   (setq *network-is-sealed-p* nil)
   (decf *revise-subgraph-pass-counter*)
   (uncomplete-subgraph self)))

(defun parse-top-level-expression (self expression option)
  ;; Situation: "expression" defines a concept or relation, or defines
  ;;     constraints or defaults;
  ;; Parse "expression" so that symbolic references have been
  ;;    replaced by pointers to actual concepts;
  ;; Store the result in the slot "parsed-expressions";
  ;; Also, check for the presence of :or or :not subexpressions, and
  ;;    set expressions;
  ;; Establish dependency links;
  (declare (special *uncompletingP*))
  (when (and (eq option :antecedents)
             (consp expression)
             (eq (first expression) :or))
    ;; kludge to avoid breaking on disjunctive antecedent:   RMM 1/25/94
    (loop for antecedent in (rest expression)
          do (parse-top-level-expression self antecedent option))
    (return-from parse-top-level-expression nil))
  (let (algebraicP normalizedExpr parsedExpression)
    ;; transform concept references into objects:
    (multiple-value-setq (parsedExpression algebraicP)
      (initiate-parse-expression expression (concept-or-relation self)))
    ;; Detect primitiveness, and eliminate :primitive from expression,
    ;;    so that it will not be manipulated during normalization  BK 3/7/90
    ;; NOTE: THE :is-primitive OPTION MAKES :primitive OBSOLETE -- THIS
    ;;    ELIMINATION LOGIC SHOULD BE REMOVED WHEN :primitive GOES AWAY;
    (cond
      ((eq parsedExpression :primitive)
       (mark-primitive-concept self option))
      ((and (consp parsedExpression)
	    (eq (first parsedExpression) :and)
	    (member :primitive parsedExpression))
       (mark-primitive-concept self option)
       (setq parsedExpression (remove :primitive parsedExpression))
       (when (null (cddr parsedExpression))
	 (setq parsedExpression (second parsedExpression)))))
    (when (and (neq option :definition)
               (search-tree-list-p '(:predicate :function) parsedExpression))
      (parsing-error
       "Illegal :predicate or :function expression in ~S clause:~%    ~S"
       option expression))
    ;; fill parsed-expressions slot of "self" with appropriate values:
    (record-parsed-expression
      self option
      (if algebraicP
	 ;; Perform syntactic normalization
	 ;; for algebraic expressions containing :OR or :NOT
	 (setq normalizedExpr (normalize-algebraic-expression parsedExpression))
	 parsedExpression)
      :old-expression (case option
			(:definition nil)
			((:implies :defaults) :conjoin)
			(:antecedents :disjoin)
			(otherwise nil)))
    (when (and (eq option :defaults)
	       (not (boundp '*uncompletingP*))   ; Don't warn if UNcompleting!
	       (search-tree-p :not parsedExpression))
      (parsing-warning
       "Negated defaults are not supported.  Negations in~%    ~S~%  will be ignored"
       expression))
    ;; compute depend-on/dependent links:
    (let (*dependOns*)
      (declare (special *dependOns*))
      (collect-depend-ons-in-expression
	(or normalizedExpr parsedExpression))
      (case option
	(:definition
	 (loop for dep in *dependOns*
	      do (add-link depend-ons self dep)))
	(otherwise
	 (loop for dep in *dependOns*
	      do (add-link non-tbox-depend-ons self dep))))) ))


;;; Patch Loom3-0-66    4/14/98
;;; Make deleted methods disappear from the context symbol tables:

(defun delete-method (&key action title method error-p)
  ;; Delete the method indicated either with :action and :title,
  ;;    or with :method; 
  (cond
    ((and action title)
     (setq method (get-method action title :no-error-p t)))
    ((null method)
     (error "'delete-method' requires either :action AND :title or :method")))
  (cond
    (method
     (uncompile-method method)
     (delf (methods (action method)) method)
     (delf *traced-method-specs* (name (action method)))  ; DGB 11/24/92
     (unintern-object method :behaviors (context method)) ; TAR 4/14/98
     method)
    (error-p
     (error "Can't delete non-existent method: ~S~%" title))) )


;;; Patch Loom3-0-67    4/15/98
;;; Added wrapping code to LOAD-OBSOLETE-CONCEPTS to allow loading
;;;   without needed to reinitialize the network.  Also added this warning:

(defmethod classify-into-hierarchy ((self UNARY-ENTITY))
  ;; Set-up classification flags, compute starting points,
  ;;     and classify "self" below them;
  ;; This method handles the special case that "self" has no primitiveness;
  ;;    In that case, "self" gets placed right below the top of the hierarchy;
  (if (or (primitive-concepts self) (eq (defined-as self) :disjunction))
    (call-next-method)
    (let (supers)
      (unless (system-defined-p self)
	(inform "~S has no primitive parent other than THING,~%   so it will not be classified.~%" self)) ; TAR 12/5/96
      (setq supers (super-concepts self))
      ;; make "add-specializes-link" happy:
      (setf (super-concepts self) nil)
      ;; install super-concepts links:
      (install-parent-links self supers)
      ;; mark "self" as classified:
      (setf (classified-p self) 0)
      self)) )

;;; Patch Loom3-0-68    4/28/98
;;; Make properties work.

(defun generate-instances-in-query
       (concept &key cached-p dont-remove-duplicates-p)
  ;; Return a list containing all instances that match "concept";
  ;; Note: The keyword :cached-p is set by rete routines and unsealing
  ;;    routines that scan for cached instances and don't want to see derived
  ;;    instances;
  (cond
   ((and (compiled-generator-p concept)
         (not cached-p))
    (funcall (predicate-symbol concept)))
   ((property-p concept)
    (let ((generatorConcept (or (implied-domain concept) *thing*)))
      (when (eq generatorConcept *thing*)
	(complain 
	 "~&Performance Warning: Get-Instances scans the entire top level context ~
           to generate~%   instances with property ~S.~%   Redefining the ~
           property with a more specific domain will fix this.~%" concept))
      (delete-if #'(lambda (i) (not (has-instance-p concept i)))
		 (generate-instances-in-query generatorConcept))))
   ((eq (defined-as concept) :set)
    (if (primitive-p concept)
      (list-current-local-instances concept)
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
           (help-generate-instances-in-query concept :cached-p cached-p)))
      (unless dont-remove-duplicates-p
        (setq instances (fast-remove-duplicates instances)))
      instances))) )

(defun add-to-local-instances (concept instance)
  ;; Add "instance" to the local instances index for "self";
  (unless (property-p concept)
    (add-to-mutable-heap-index instance (local-instances concept)) ))

(defun remove-from-local-instances (concept instance)
  ;; Remove "instance" from the local instances index for "concept";
  ;; Presently, this is ONLY called by "clear-deleted-instances";
  (unless (property-p concept)
    (remove-from-mutable-heap-index instance (local-instances concept)) ))

;;; Patch Loom3-0-69    5/1/98
;;; Make get-instances seal its concepts


(defun get-instances (conceptOrName &key direct-p asserted-p)
  "Return a list of all instances that satisfy the concept indicated
by `conceptOrName'.  If `direct-p', return only those instances
that belong to the concept, but not to any of its subconcepts.  If
`asserted-p', then only return those instances directly asserted to
belong to the concept."
  (let* ((concept (get-sealed-concept conceptOrName))
         instances subConcepts)
    (when concept
      (ensure-visibility-of-updates)    ; TAR 5/22/95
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


;;; Patch Loom3-0-70    5/6/98
;;; Fix up some classified instance bugs


(defmethod assert-half-role-filler
           ((instance DB-INSTANCE) role filler oldValue justification)
  ;; Assert to the database that "filler" is a filler of "role" of "instance".
  ;; "assert-role-filler" is responsible for asserting the inverse link,
  ;;    if there is one;
  ;; Notify the TMS of changes which it needs to know about;
  (let ((mergedInstance (womp-merge-pointers instance)))
    ;; Tricky:  Need to use a low-level slot-value access because single-valued
    ;;   roles could have multiple-values if the instance is incoherent;
    (setq oldValue (access-in-ctxt (dynamic-slot-value instance (name role))
                                   nil
                                   (home-ctxt instance)))
    (when (neq mergedInstance instance)
      (setq instance mergedInstance)
      (setq oldValue (access-in-ctxt (dynamic-slot-value instance (name role))
                                     nil
                                     (home-ctxt instance)))
      (when (not (classified-instance-p instance))
        (assert-half-role-filler instance role filler oldValue justification)
        (return-from assert-half-role-filler nil))))
  (setq filler (womp-merge-pointers filler))
  (when (member filler oldValue :test #'equal)
    (when (eq justification :assertion)
      (insure-asserted-role-filler instance role filler))
    (return-from assert-half-role-filler nil))
  (help-assert-half-role-filler instance role filler oldValue justification)
  ;; infer skolem fillers along the role-chain of compositions:
  (when (and *monotonic-mode-p*
             (eq (defined-as role) :composition)
             (role-is-single-valued-p role))
    (infer-component-fillers instance role filler justification))
  ;; assert support for implied domain to be a conjunct of "instance",
  ;; Tricky: If value got clipped, we avoided retracting domain-
  ;;    induced conjunct, and the now invalid "oldValue" blocks
  ;;    an attempt to reassert the same domain-induced conjunct;
  (when (and (null oldValue)
             (neq (implied-domain role) *Thing*))
    (assert-conjunct instance (implied-domain role) :domain/range))
  ;; propagate forward constraints implied by value-restrictions:
  (when (role-is-value-restricted-p role)
    (propagate-forward-inferences-to-filler filler instance role))
  ;; post role-modified instance if a role-bomb needs to be analyzed:
  (scan-trigger-role-bombs instance role :assertion) 
  ;; update query indices attached to "role":
  (update-query-indices instance role filler :assertion)
  ;; react within cohort queues and rete network:
  (when (eq justification :assertion)
    (save-now-role-fillers instance role (slot-values-to-value oldValue role))
    ;; react within cohort queues and rete network:
    (react-to-role-modification-on-rete-instance 
     instance role filler :assertion))
  ;; clip any not-filled-by features that clash with "filler" and
  ;;  recognize if needed:   ;  TAR 4/1/94
  (let ((negatedFeatures (clip-not-filled-by-features instance role filler)))
    (when negatedFeatures
      (loop for ftr in negatedFeatures
            do (push ftr (violated-features instance)))
      (post-incoherent-instance instance))) )


;;; Patch Loom3-0-71    5/7/98
;;; Fix save context to save concept & relation role fillers.

;; Patched help-save-one-context above;


;;; Patch Loom3-0-72    5/13/98
;;; Update this for N-Ary tuples

(defun predicate-is-sealed-p (relation)
  ;; Return t if "relation" has already been sealed.
  ;; Called by "ensure-sealed-predicate".
  (let ((symbol (predicate-symbol relation)))
    (or (get symbol :loom-source-function)
        (get symbol :loom-source-predicate)
	(get symbol :loom-source-tuples-function)) ))

;;; Patch Loom3-0-73    5/21/98
;;; Fix bad modification of source definitions.

(defun initialize-multiple-parent-context (context parents)
  ;;  Do additional initialization for multiple inheritance;
  ;;  TO DO:  MAKE THIS MORE EFFICIENT, SINCE IT CALLS THE LISTING FUNCTION TWICE;
  (let ((instanceAList nil) found)
    (multiple-value-bind (instanceList conceptList relationList behaviorList)
                         (find-all-visible-items-in-contexts 
                          parents (list (find-context 'built-in-theory)))
      (when (check-for-conflicts-p (name context) parents instanceList conceptList relationList behaviorList)
         (return-from initialize-multiple-parent-context nil))
      (loop for c in parents
            do 
            (within-context c
              (loop for i in instanceList
                    do (when (get-instance (identifier i))   ; Visible
                         (setq found (assoc i instanceAList))
                         (if found
                           (setf (cdr found) 
                                 (combine-role-values i 
                                                      (list-role-names&values i)
                                                      (cdr found)))
                           (push (cons i (list-role-names&values i)) instanceAList))))))
            ; (setq instanceList (union instances instanceList))
      (within-context context
        ;; Loop through concepts and relations & define the ones we can't see;
        (loop for c in conceptList
              unless (eq c (get-concept (name c)))
              do (loop for defn in (source-definitions c)
                       do (redefine-concept defn :concept)))
        (loop for r in relationList
              unless (eq r (get-relation (name r)))
              do (loop for defn in (source-definitions r)
                       do (redefine-concept defn :relation)))
        ;; Add behaviors here!
        ;; Go through the role values and make sure that they are visible.
        (loop for (instance . data) in instanceAList
              when data
              do (loop for (roleName . values) in data
                       do
                       (loop for v in values
                             do (assert-role-filler instance 
                                                    (get-relation roleName)
                                                    v :assertion)))
              (multiple-value-bind (multipleP conjunctListofLists)
                                   (multiple-inheritance-p instance 
                                                           'dynamically-asserted-conjuncts
                                                           parents)
                (when multipleP
                  (loop for conjunctList in conjunctListofLists
                        do (loop for conjunct in conjunctList
                                 do (assert-conjunct instance conjunct :assertion)))) )))
  t )))

;;; Patch Loom3-0-74    5/27/98
;;; Updated DEFINE-CONTEXT to return a preexisting context if found.




;;; Patch Loom3-0-75    6/2/98
;;; Make this check for the right number of domains.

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
      (loop repeat numberOfDomains
	   do (push *Thing* (implied-domains self))))
      (when (< (length (implied-domains self)) numberOfDomains)
      (complain "~%Conditioning Error:  ~D-ary relation ~S should have ~D domains~%~
                  specified, but only has ~D: ~S~%Filling extra place~P with THING."
		(arity self) self numberOfDomains (length (implied-domains self))
		(implied-domains self) 
		(- numberOfDomains (length (implied-domains self))))
      (setf (implied-domains self)
	(append (implied-domains self)
		(loop repeat (- numberOfDomains (length (implied-domains self)))
			     collect *thing*))))
    (when (> (length (implied-domains self)) numberOfDomains)
      (complain
       "~%Conditioning Error: ~D-ary relation ~S should only have ~D domains~%~
        specified, but ~D were specified: ~S~%Truncating excess domain~P."
       (arity self) self numberOfDomains (length (implied-domains self))
       (implied-domains self)
       (- (length (implied-domains self)) numberOfDomains))
      (setf (implied-domains self)
	(butlast (implied-domains self)
		 (- (length (implied-domains self)) numberOfDomains))))
    (loop for i from 0 to (1- numberOfDomains)
	 do (condition-nth-domain self i))
    (condition-implied-range self)
    (condition-antecedents self)        ; RMM 2/10/94
    (setf (completed-p self) t) ))

;;; Patch Loom3-0-76    6/9/98
;;; Fix initialize-network (above).

;;; Patch Loom3-0-77    6/16/98
;;; Make :backward-chaining attribute affect backward-chaining computation
;;; Improve efficiency of revise-instances-of-parent-concepts above (#47)

(defun compute-backward-chaining-p (self)
  ;; If Loom instances don't get classified under "self", then mark
  ;;    "self" as backward chaining;
  ;; SEE BUGS FILE FOR AN EXAMPLE RELATED TO THIS FUNCTION;
  ;; TO DO: FIGURE OUT IF COMPUTED FEATURES ARE *ALWAYS* BC;
  (let ((alreadyVisitedConcepts nil))
    (labels
	(
;; Only appears in commented out code below.
;	 (backward-chaining-concept-p (concept)
;         (and (concept-p concept)
;              (or (backward-chaining-p concept)
;                  (and (not (sealed-p concept))
;                       (help-compute-backward-chaining-p concept)))))
       (help-compute-backward-chaining-p (concept)
         (when (member concept alreadyVisitedConcepts)
           (return-from help-compute-backward-chaining-p nil))
         (when (backward-chaining-p concept)
           (return-from help-compute-backward-chaining-p t))
         (push concept alreadyVisitedConcepts)
         (when 
           (or (member :backward-chaining (attributes concept))
	       (subconcept-p concept (loom-constant CONSTANT))
               (pure-set-definition-p concept)
               (and (null (primitive-concepts concept))
                    (conjuncts concept)) ;; not Thing or Relates
;; NEW THEORY OF BACKWARDCHAINING SAYS THAT ONLY CONSTANTS AND
;;    CONCEPTS WITH NO PRIMITIVENESS ARE BC.    RMM 1/25/94
;               (and (not (primitive-p concept))
;                    (loop for dep in (conjuncts concept)
;                          thereis
;                          (backward-chaining-concept-p dep)))
;               (loop for ant in (antecedents concept)
;                         thereis (backward-chaining-concept-p ant))
               ;; THIS SHOULD NEVER HAPPEN:
;               (loop for f in (computed-features concept)
;                     thereis (member (feature-type f) '(:function :predicate)))
	       (loop for f in (computed-features concept)   ; TAR 2/13/96
		     thereis (and (eq (feature-type f) :satisfies)
				  (loop for c in (concept-references f)
					thereis (and (typep c 'N-ARY-RELATION)
						     (> (arity c) 2)))))
               )
           (setf (backward-chaining-p concept) t)  ;; Next line is a KLUDGE ; TAR 8/20/93
	   (KBCLASSES::set-dynamic-clos-slot concept 'backward-chaining-p t)
	   )))
      (help-compute-backward-chaining-p self) )))


;;; Patch Loom3-0-78    6/17/98
;;; Make inherited links work when predicates are being formed as well as functions

(defun form-unioned-inherited-fillers-function (inverseLink collectFn parameter)
  ;; Helping function for "form-inherited-fillers-function";
  ;; Form code that uses "collectFn" to return the union of local fillers 
  ;;    and fillers inherited recursively across "inverseLink";
  `(let ((collectFn ,collectFn))
     (append-transitively
       ,parameter
       (lambda (self) (all-role-values self ,inverseLink))
       (lambda (self) (funcall collectFn self))) ))


(defun form-nearest-inherited-fillers-function (inverseLink collectFn parameter)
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
       (collect-fillers ,parameter)
       fillers )))


(defun form-inherited-fillers-function (link method relation queryBody parameter)
  ;; Wrap code around "queryBody" that inherits fillers over "link"
  ;;    in the manner specified by "method" using parameter "parameter";
  ;; The inheritance "method" may be :nearest-neighbor or :union, where
  ;;    :union is the default;
  (let* ((singleValuedP (role-is-single-valued-p relation))
         (var (gensym))
         (inverseLink
	  (if (inverse link)
	      (predicate-symbol (inverse link))
	      (error "The inheritance link ~S does not have an inverse" link)))
	 (collectFn
	  `(function (lambda (,parameter)
                       ,(if singleValuedP       ;  TAR 8/22/95
                          `(let ((,var ,queryBody))
                             (when ,var (list ,var)))
                          queryBody))))
         (functionBody (if (eq method :nearest-neighbor)
	                 (form-nearest-inherited-fillers-function
                          inverseLink collectFn parameter)
	                 (form-unioned-inherited-fillers-function 
                          inverseLink collectFn parameter)) ))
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

;;; Patch Loom3-0-79    7/6/98
;;; Fix up some n-ary relations stuff.

(defun permute-one-tuple (tuple)
  (let ((last (last tuple)))
    (loop for permutation in (permute (butlast tuple))
	collect (append permutation last))) )

(defun permute-tuples (tupleList)
  (loop for tuple in tupleList
      nconc (permute-one-tuple tuple)))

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
      (if (cdr role&subRoles)
	  (setq directAssertionQueryBody
	    `(append
	      ,@(loop for rel in role&subRoles
		    collect `(collect-directly-asserted-tuples
			      ,(predicate-symbol rel)))))
	(setq directAssertionQueryBody `(collect-directly-asserted-tuples
					 ,(predicate-symbol relation))))
      (setq queryBody
	    (form-query-for-antecedents-function
	     inputParameters outputParameter impliedBys))
      (when (member :commutative (attributes relation))
	(setq directAssertionQueryBody
	  `(permute-tuples ,directAssertionQueryBody))
	(when queryBody
	  (setq queryBody
	    `(permute-tuples ,queryBody))))
      (form-completed-predicate-code
       directAssertionQueryBody 
       queryBody
       (and (member :directly-recursive (system-attributes relation))
	    (append inputParameters '(?instanceN)))
       relation)) ))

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
	      relation localQueryCode (first parameters))))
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
    (when (and predicate-p
	       (member :commutative (attributes relation)))
      (setq resultCode
	`(lambda ,parameters
	   (loop for tuple in (permute-one-tuple (list ,@parameters))
	       thereis (apply (function ,resultCode) tuple)))))
    (if (boundp '*tracePredicateP*)
	(trace-predicate-goal&answer
	  relation parameters resultCode)
      resultCode) ))

(defun generate-tuples-in-query (relation &rest args)
  ;; Return a list of tuples that satisfy the n-ary relation "relation";
  ;; Compute the tuples from the compiled generation function attached to
  ;;    "relation"s predicate symbol;
  ;; If no such function can be found, create and attach a new generation function;
  (declare (dynamic-extent args))
  (let ((fn (or (get (predicate-symbol relation) :loom-compiled-tuples-function)
             (compile-generate-tuples-code-p relation))))
    (when fn 
      (apply fn args)) ))


(defun tuple-satisfies-relation-p (tuple relation)
  ;; Called by "form-n-ary-test" and "run-time-apply-predicate";
  ;; Return t if "tuple" is found in the extension of the
  ;;    primitive n-ary relation "relation";
  ;; TO DO: UPGRADE TO HANDLE TEMPORAL QUERIES;
  (flet ((test-tuple-p (testTuple)
           (if (single-valued-p relation)
             (equal (car (last testTuple))
		    (car (last (find-matching-tuple
				relation (butlast testTuple)))))
             (find-matching-tuple relation testTuple))))
    (or (test-tuple-p tuple)
	(and (member :commutative (attributes relation))
	     (loop for tpl in (permute-one-tuple tuple)
		   thereis (test-tuple-p tpl)))
	(loop for sub in (sub-concepts relation)
	      thereis (tuple-satisfies-relation-p tuple sub))) ))


(defun relation-includes-tuple-p (relation &rest tuple)
  ;; Helper for next function.  Allows use of parameter passing mechanism
  ;;  rather than consing up a list.
  (declare (dynamic-extent tuple))
  (tuple-satisfies-relation-p tuple relation))

(defmethod form-collect-directly-asserted-role-fillers
	   ((relation N-ARY-RELATION) inputParameters &key predicate-p)
  ;; Called by "form-non-primitive-generator-code";
  ;; Wrap code around "queryBody" that collects directly-asserted tuples
  ;;    and appends them to the result generated by "queryBody";
  (if predicate-p 
      `(relation-includes-tuple-p ,(predicate-symbol relation) ,@inputParameters)
    nil ))

(defun form-asserted-tuples-code (relation inputParameters)
  ;; Helping function for "form-non-primitive-generator-code";
  ;; Produces code that returns the asserted tuples for "relation";
  (let ((role&subRoles (collect-subroles&antecedents relation))
        (temporaryVariable (gensym "TEMP"))
        (code nil))
    (if (binary-p relation)
	(setq code (wrap-with-inherited-fillers-query ;  TAR 3/29/94
		    role&subRoles
		    (first inputParameters)
		    (form-role&subrole-fillers-query role&subRoles
						     (first inputParameters)
						     relation)
		    relation))
      (setq code
	(if (cdr role&subRoles)
	    `(sparse-append 
	      ,@(loop for rel in role&subRoles
		    collect `(project-range-of-n-ary-relation
			      ,(predicate-symbol rel)
			      (list ,@inputParameters))))
	  `(project-range-of-n-ary-relation
			      ,(predicate-symbol relation)
			      (list ,@inputParameters)))))
    (when (relation-is-single-valued-p relation)
      (setq code
	`(let ((,temporaryVariable ,code))
	   (when ,temporaryVariable	; Make list only if non-nil
	     (list ,temporaryVariable)))))
    code ))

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
		       ,@satisfiesClause))))
	 (antecedentsQuery
	  (multiple-value-bind (role&subRoles impliedBys inverseImpliedBys)
	      (collect-subroles&antecedents relation)
	    (declare (ignore role&subRoles inverseImpliedBys))
	    (form-query-for-antecedents-function
	     inputParameters outputParameter impliedBys))) )
    (if antecedentsQuery
	`(bag-append ,antecedentsQuery
		     ,(form-query
		       parameters
		       (generate-dereferenced-expression queryBody)
		       :embedded-p t) )
      (form-query
       parameters
       (generate-dereferenced-expression queryBody)
       :embedded-p t)) ))


(defun form-non-primitive-generator-code (relation)
  ;; "relation" is non-primitive, not a :composition, and
  ;;    not the inverse of a computed relation;
  ;; Return a lambda expression that collects fillers from either a parent
  ;;    role of "relation" or a local :satisfies generator, intersects the
  ;;    fillers with other parent roles, applies domain and range restrictions
  ;;    to those fillers, and applies :satisfies tests to those fillers;
  ;; If antecedent functions exist, add code which appends their
  ;;    computations to the fundamental computation;
  ;; Return nil if no generator is found;
  ;; "form-query-for-predicate" performs the search for a generator;
  (let* ((inputParameters (form-input-parameters relation :function))
         (startingTuples (form-asserted-tuples-code relation inputParameters))
	 localSatisfiesFeatures
	 queryBody directAssertionQueryBody)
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
      (multiple-value-bind (dummy impliedBys inverseImpliedBys)
	  (collect-subroles&antecedents relation)
	(declare (ignore dummy))
	(when (or impliedBys inverseImpliedBys)
	  (setq queryBody 
	    (combine-query-code relation 
				queryBody
				(make-single-valued-relations-single-valued
				 (form-antecedents-query-code
				  inputParameters '?filler impliedBys inverseImpliedBys))))) )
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


(defun form-inverse-of-non-primitive-generator-code (relation)
  ;; "relation" is an inverse of a non-recursive relation defined by a
  ;;    :satisfies clause;
  ;; Return a lambda expression that collects fillers from either a parent
  ;;    role of "relation" or a local :satisfies generator, intersects the
  ;;    fillers with other parent roles, applies domain and range restrictions
  ;;    to those fillers, and applies :satisfies tests to those fillers;
  ;; Return nil if no generator is found;
  ;; "form-query-for-predicate" performs the search for a generator;
  ;; Note: The result of swapping arguments to compute the inverse of
  ;;    a recursive relation is likely to be inefficient, so we don't
  ;;    do it.
  (let* ((inputParameters (form-input-parameters relation :function))
         (startingTuples (form-asserted-tuples-code relation inputParameters))
         (inverseRelation (inverse relation))
	 inverseSatisfiesFeatures
	 queryBody directAssertionQueryBody)
    (setq inverseSatisfiesFeatures
          (compute-local-satisfies-features inverseRelation))
    ;; INSERT CODE THAT STIMULATED GENERATION OF SINGLE-VALUED "OR"
    ;;    HERE:
    (flet ((make-single-valued-relations-single-valued (queryCode) ; RMM 12/7/93
             (if (relation-is-single-valued-p relation)
		 `(first ,queryCode)
		 queryCode)))
      (setq queryBody
            (make-single-valued-relations-single-valued	; RMM 12/7/93
	     (form-query-for-predicate
              inverseRelation inputParameters '?filler inverseSatisfiesFeatures
              :starting-tuples startingTuples
              :inverse-p t)))
      (when (null queryBody)
	(return-from form-inverse-of-non-primitive-generator-code nil))
      (pushnew :directly-recursive (system-attributes relation))
      (when (and inverseSatisfiesFeatures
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




;;; Patch Loom3-0-80    7/7/98
;;; Make this more robust:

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
		   ;; Sometimes in CLEAR-CONTEXT this gets called at other times.
                   ;(integrity-check (default-mode-p)) ; Removed bogus NOT TAR 8/8/96
		   ;; if propagation is based on a default value restriction,
		   ;;    then both "instance" and "filler" have to have their
		   ;;    defaults reprocessed:
		   (post-non-analyzable-modified-instance instance :retraction t)
		   (post-non-analyzable-modified-instance filler :retraction t))))) ))

;;; Patch Loom3-0-81    7/9/98
;;; Make revisions to :satisfies features update implications properly

(defmethod unclassify-feature ((self COMPUTED-FEATURE))
  ;; Called by "revise-subgraph";
  ;; Unlink the feature "self" from the classification hierarchy and
  ;;    discard it;
  ;; DANGER: IF "self" HAS SUBFEATURES, THEN THIS CODE FAILS TO REVISE
  ;;    THEIR DEPENDENTS (BUT "self" DOESN'T, YET);
  (integrity-check (null (sub-concepts self)))	; REMOVE THIS WHEN WE CLASSIFY :satisfies
  (let ((dependents (dependents self))
	(nonTBoxDependents (non-tbox-dependents self))
	(consequents (consequents-of-feature self)))
    (empty-feature-sublattice self)
    (loop for dep in dependents
	 do (revise-subgraph dep)
	    (post-unclassified-concept dep))
    (loop for con in consequents
	do (revise-subgraph con)
	   (post-unclassified-concept con))
    (loop for dep in nonTBoxDependents
	do (uncomplete-sublattice dep)) ))

(defun condition-antecedents (relation)
  ;; Situation: Members of the slot "(antecedents relation)" are either
  ;;    relations or source versions of computed features;
  ;; Convert the latter to objects;
  (when (antecedents relation)
    (setf (antecedents relation)
	  (loop with context = (context relation)
	      for r in (antecedents relation)
	      when (consp r)
	      collect (let ((conditionedFeature 
			     (condition-one-computed-feature r context)))
			(addf (consequents-of-feature conditionedFeature)
			      relation)
			conditionedFeature )
	      else unless (discarded-p r)
	      collect r))) )

;;; Patch Loom3-0-82    */98
;;; More antecedent & n-ary relation fixes.

(defun tuple-satisfies-relation-p (tuple relation)
  ;; Called by "form-n-ary-test" and "run-time-apply-predicate";
  ;; Return t if "tuple" is found in the extension of the
  ;;    primitive n-ary relation "relation";
  ;; TO DO: UPGRADE TO HANDLE TEMPORAL QUERIES;
  (flet ((test-tuple-p (testTuple)
           (if (single-valued-p relation)
             (equal (car (last testTuple))
		    (car (last (find-matching-tuple
				relation (butlast testTuple)))))
             (find-matching-tuple relation testTuple))))
    (if (member :commutative (attributes relation))
	(loop for tpl in (permute-one-tuple tuple)
	    thereis (test-tuple-p tpl))
      (test-tuple-p tuple)) ))

(defun form-n-ary-test (relationForm tupleForm &key relation)
  ;; Generate a query that returns t if "tupleForm" satisfies the
  ;;    relation "relationForm";
  (when relation
    (ensure-sealed-predicate relation))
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
      (if (and relation (sealed-p relation))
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
          (if (and (primitive-n-ary-relation-p relation)
		   (null (antecedents relation))
		   )
            (form-search-for-matching-tuple)
            (form-apply-predicate)))
	(if (= (length tupleForm) 2)
	  `(run-time-apply-role-predicate ,relationForm ,@tupleForm)
	  `(run-time-apply-predicate ,relationForm (list ,@tupleForm)))) )))


;;; Patch Loom3-0-83    7/13/98
;;; Fix bug.

(defun create-instance-safely (identifier concept context creationPolicy)
  ;; Calls "create-instance" after making sure no instance with identifier
  ;;   "identifier" already exists.;
  ;; When an instance with the same name (idenfitier) already exists, two
  ;;    actions are possible, depending on whether or not the existing
  ;;    instance is local or inherited.  In the former case, the old
  ;;    instance is destroyed (unless the user commands an exit).  If the
  ;;    old instance is inherited, it is destroyed if its in a theory, and
  ;;    shadowed otherwise;
  (when (null context)
    (setq context *context*))
  (let ((instance  (get-instance identifier :context context)))
    (cond ((null instance)
	   (within-context context
	      (if (find-new-instance-conflict identifier)
		  (warn "An instance with the name ~A is visible in one of the~%~
                        sub-contexts below ~A.  The creation of a new instance~%~
                        has been aborted." identifier context)
		  (create-instance identifier concept context creationPolicy))))
	  ((system-defined-instance-p instance)
	   (change-class instance
			 (compute-instance-creation-class 
			  identifier concept context creationPolicy))
	   ;; DO WE NEED TO CHECK FOR HIGHER CONTEXT???
	   ;; DO WE NEED TO COPY OVER ASSERTIONS/ROLE FILLERS???
	   (mark-instance-as-system-defined instance nil)
	   (if concept
	       (create-existing-instance instance concept)
	     instance))
	  ((member :allow-duplicate-creates *loom-dialogue-features*)
	   (if (null concept)
	       instance
	       (create-existing-instance instance concept)))
	  ((and (or (theory-p context)
		    (workspace-has-instance-p context instance))
		(not (y-or-n-p
	     "~&Warning: Attempting to create another instance named ~S.~%~9T~
            (Y) Create new instance and destroy the existing instance, or~%~9T~
            (N) Proceed, ignoring request to create new instance.  "
	     identifier)))
	   instance)
	  (t (destroy instance)
	     (create-instance identifier concept context creationPolicy))) ))

(defun ensure-visibility-of-updates ()
  ;; If necessary, run the recognizer to insure that recent updates are
  ;;    visible to the query facility;
  ;; Strategy: Check for updates that either created a history (e.g., a role
  ;;    update) or posted an instance for rerecognition (e.g., a conjunct
  ;;    update);
  (seal-network)
  (when (or *match-is-pending-p* *queued-world-time-instance-list*)
    (update-derived-facts))
  )

;;; Patch Loom3-0-84    7/13/98
;;; Fix bug introduced as part of patch 82.

(defmethod help-form-predicate-test-code (relation)
  ;; Return a lambda expression representing a computed predicate
  ;;    for "relation";
  ;; Called when a function could not be produced for "relation", or
  ;;    when generating a compiled predicate for "form-n-ary test";
  ;; Note: test predicates are guaranteed not be be primitive (unless read-only)
  ;;    and not to have :function features:
  ;; TO DO: FIGURE OUT HOW TO EXTRACT DIRECTLY ASSERTED QUERY BODY;
  (integrity-check (or (read-only-p relation)
		       (antecedents relation); TAR 7/10/98
                       (not (or (primitive-p relation)
                                (eq (defined-as relation) :composition)))))
  (when (and (typep relation 'BINARY-RELATION)
	     (eq (defined-as relation) :inverse))
    ;; return test based on inverse definition:
        (return-from help-form-predicate-test-code
          `(lambda (?arg1 ?arg2)
             ,(form-n-ary-test nil '(?arg2 ?arg1) :relation (inverse relation)))))
  (let* ((parameters (form-input-parameters relation :predicate))
	 coreQueryBody antecedentQueryBody directAssertionQueryBody
	 *ignoredParameters*)
    (declare (special *ignoredParameters*))
    (when (or (read-only-p relation)
	      (not (or (primitive-p relation)
		       (eq (defined-as relation) :composition))))
      (setq coreQueryBody
	(form-query-for-predicate
	 relation (butlast parameters) 
	 (first (last parameters))
	 (compute-local-satisfies-features relation)
	 :predicate-p t)))
    (multiple-value-bind (dummy impliedBys inverseImpliedBys)
	(collect-subroles&antecedents relation)
      (declare (ignore dummy)) 
      (setq antecedentQueryBody (form-antecedents-query-code
				  (butlast parameters) (first (last parameters))
				  impliedBys inverseImpliedBys :predicate-p t)))
    (unless (or (read-only-p relation)
		(etypecase relation
		  (BINARY-RELATION (collection-concept-p (implied-domain relation)))
		  (N-ARY-RELATION (loop for domain in (implied-domains relation)
				      thereis (collection-concept-p domain)))))
      (setq directAssertionQueryBody 
	    (form-collect-directly-asserted-role-fillers 
	      relation  parameters :predicate-p t)))
    (form-completed-predicate-code
      directAssertionQueryBody
      (cond                             ; RMM 9/23/92
       ((null antecedentQueryBody) coreQueryBody)
       ((null coreQueryBody) antecedentQueryBody)
       (t `(or ,coreQueryBody ,antecedentQueryBody)))
      parameters relation
      :predicate-p t :instrument-query-p t) ))


;;; Patch Loom3-0-85    7/15/98
;;; Add better syntax check to parser.


(defun parse-restriction (keyword arguments numberRestrictionP)
  ;; Verify that "(keyword ,@arguments)" is a legal restriction, and replace
  ;;    concept and relation references by objects;
  ;; "(keyword ,@arguments)" should have the form 
  ;;     "(<keyword> <integer> <relation> [<qualification>])"
  ;;     or "(<keyword> <relation> <concept> [<qualification>])";
  (when (or (< (length arguments) 2)
	    (> (length arguments) (if (eq keyword :some) 2 3)))
      (parsing-error "Wrong number of arguments in restriction ~S"
		     `(,keyword ,@arguments)))
  (let ((fourth (third arguments))
	second third)
    (if numberRestrictionP
	(progn
	  (setq second (first arguments))
	  (cond
	    ((member second `(+INFINITY INFINITY))
	     (setq second '+INFINITY))
	    ((or (not (integerp second)) (minusp second))
	     (parsing-error "Expected a non-negative integer instead of ~S in~%   ~
                          the restriction ~S"
			    second `(,keyword ,@arguments))))
	  (setq third (initiate-parse-expression (second arguments) :relation)))
	(progn
	  (setq second (initiate-parse-expression (first arguments) :relation))
	  (setq third (initiate-parse-expression (second arguments) :concept))))
    (if fourth
	`(,keyword ,second ,third
	  ,(initiate-parse-expression fourth :concept))
	`(,keyword ,second ,third)) ))


;;; Patch Loom3-0-86    7/17/98
;;; Fix up comparison features for N-Ary Relations & also truth maintenance.

;; TMS patched below, # 112

(defclass N-ARY-RELATION (TBOX-RELATION)
  ((loom-concept :allocation :class :initform nil)
   (top-of-hierarchy :allocation :class :initform 'n-ary-tuple)
   (key-matches-tuple-p-fn :range COMPILED-LAMBDA-EXPR)
   (merge-updated :allocation :dynamic)
   (previous-index :range HISTORY-INDEX :context-sensitive-p t)
   (null-comparison :range COMPARISON-FEATURE      ; TAR 7/17/98
		    :allocation :dynamic :do-not-reinitialize t)
   ))


;;; Patch Loom3-0-87    7/21/98
;;; Fix error call:  Wrong arguments.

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

;;; Patch Loom3-0-88    7/23/98
;;; Add this to make sure changes to DB-INSTANCE initialize properly.

(defmethod CLOS::update-instance-for-different-class :after
	   (previous (current DB-INSTANCE) &rest init-args)
  ;; When an instance gets changed to DB-INSTANCE, we need to make sure
  ;;   that DB-TYPE is properly initialized, as well as marking the it
  ;;   as having an identifier.
  ;; This will normally only occur when a system-defined instance (such as
  ;;   those introduced by set-constructing operators) is redefined as a
  ;;   different type of object (ie, by a create)
  (declare (ignore init-args previous))
  (let ((*doInSubcontextsP* t))	; Force even during production rules!  ;  TAR 6/19/96
      (execute-in-contexts-depth-first
       (setf (db-type current) *thing*)
       (push :user-defined-name (db-attributes current))
       ;; post "current" for classification in multiple contexts:
       (post-non-analyzable-modified-instance current :retraction nil)
       (setf (never-before-matched-p (modification-summary current)) t)) ))

;;; Patch Loom3-0-89    7/23/98
;;; Better updating of potentially recursive concepts when new rules are added.

(defun collect-bc-nonrecursive-logical-dependents (self)
  ;; Specialized helping function for "compute-closure-of-recursive-concepts";
  ;; Return a list of non-maintainable, non-recursive concepts selected
  ;;    from the union of non-primitive dependents of
  ;;    "self", non-primitive concepts that reference "self" within
  ;;    a :satisfies feature included in their definition,
  ;;    :satisfies features that have a concept/relation as a consequent,
  ;;    and concepts at or above consequents of "self";
  ;; Explanation: "self" has just been marked as recursive, and
  ;;    this search looks for dependents or consequents of "self" that
  ;;    might now be computed as recursive as well;
  (let (dependents)
    (flet ((push-dependent (dep)
	     (when (not (recursive-p dep))
	       (pushnew dep dependents)))
	   (get-consequents (self)
	     ;; Consequents are not stored for Relations, but
	     ;;   we can find them by looking at non-tbox dependents
	     ;;   and checking to see if self is in their antecedents
	     ;;   list:
	     (typecase self
	       (TBOX-RELATION
		(loop for dep in (non-tbox-dependents self)
		    when (member self (antecedents dep))
		    collect dep))
	       (t (consequents self)))))
      
      (loop for dep in (dependents self)
	  do (typecase dep
	       (TBOX-CONCEPT
		(when (not (primitive-or-inverse-primitive-p dep))
		  (push-dependent dep)))
	       (COMPUTED-FEATURE
		(loop for c in (dependents dep)
		    unless (primitive-or-inverse-primitive-p c)
		    do (push-dependent c))
		(loop for c in (consequents-of-feature dep)
		    do (push-dependent c)))))
      (loop for dep in (conjuncts self)	;  TAR 9/21/94
	  when (super-concepts dep)	; Don't collect BINARY-TUPLE or THING!
	  do (push-dependent dep))
      (loop for con in (get-consequents self)
	  do (push-dependent con)
	     (loop for superOfCon in (super-concepts con)
		 unless (subconcept-p self superOfCon)
		 do (push-dependent superOfCon)))
      dependents )))

;;; Patch Loom3-0-90    7/30/98
;;; Fix arguments in calls to project-range-of-n-ary-relation above.

;;; Patch Loom3-0-91    7/30/98
;;; Fix typo.

(defmethod feature-is-contradicted-p ((feature COMPUTED-FEATURE) instance)
  ;; Return t iff the attributes of "instance" violate the computed
  ;;    feature "feature";
  (not (feature-is-satisfied-p feature instance)) )


(defmethod feature-is-contradicted-p ((feature SET-FEATURE) instance)
  ;; Return t iff the attributes of "instance" violate the set
  ;;    feature "feature";
  (not-has-instance-p feature instance) )


;;; Patch Loom3-0-92    8/7/98
;;; Make this work for non-context-sensitive instances as well.

(defun delete-identifier-from-context (identifier partition context)
  ;; Remove the entry mapping "identifier" to some object in the context
  ;;   "context" or one of its ancestors;
  ;; Return non-nil if a matching object was found (i.e., if something got deleted);
  (let (nameSpace matchingObject)
    (flet ((find-matching-object (context)
	     (setq nameSpace (get-name-space-in-context partition context))
	     (setq matchingObject (gethash identifier nameSpace))))
        ;; (1) Look in the current context
      (find-matching-object context)
        ;; (2) If that fails, Look in all visible contexts
      (when (null matchingObject)
	(loop for cxt in (rest (context-precedence-list context))
	      do (find-matching-object cxt)
	    until matchingObject))
        ;; (3) If that fails, Look in ALL contexts.  Note: This should only
        ;;     occur for CLOS instances that have INSTANCE-IN-CONTEXT but not
        ;;     CONTEXT-SENSITIVE-INSTANCE-MIXIN.
      (when (null matchingObject)
	(loop for (nil . cxt) in *context-table*
	      do (find-matching-object cxt)
              until matchingObject))
      (if matchingObject
	  (delete-identifier-from-name-space identifier nameSpace)
	(grumble "Tried to unintern object named ~S but couldn't find it!" identifier))
      matchingObject )))


;;; Patch Loom3-0-93    8/31/98
;;; Make this safer!

(defmacro within-context (contextOrName &body body)
  "Execute `body' with context temporarily set to `contextOrName'."
  (let ((contextVar (gensym "CONTEXT-"))
	(contextNameVar (gensym "CONTEXT-"))
	(savedContext (gensym "SAVED-"))
	(errorP (gensym "ERROR-")))
    `(let ((,savedContext (cc))
	   (,contextNameVar ,contextOrName))
       (multiple-value-bind (,contextVar ,errorP)
	   (coerce-to-context ,contextNameVar :dont-break-p t)
	 (if ,errorP
	     (grumble "There is no context ~A in WITHIN-CONTEXT form.~%Skipping body."
		      ,contextNameVar)
	     (unless (bottom-theory-p ,contextVar)
	       (change-context ,contextVar)
	       (unwind-protect
		   (progn ,@body)
		 (change-context ,savedContext)))) )) ))


;;; Patch Loom3-0-94    9/3/98
;;; A potential fix for modification summary problems!

(defmethod modification-summary (self) (declare (ignore self)) nil)
;(defmethod (setf modification-summary) (value self) nil)


;;; Patch Loom3-0-95    9/8/98
;;; Make this not fail for a redundant add to a single-valued role.

;; Patched below #188

;;; Patch Loom3-0-96    9/10/98
;;; Efficiency improvement; flag cleanup; major hole patched.

(defun post-uncompleted-concept (self)
  ;; If all super-concepts of "concept" are completed, add it to the list
  ;;    of uncompleted concepts;
  (when (and (not (completed-p self))
	     ;; The following test is an efficiency hack, since sometimes
	     ;;  (often?) concepts are posted in succession.
	     (not (eq self (first *top-level-uncompleted-concepts*)))
	     (loop for super in (super-concepts self)
		  always (completed-p super)))
      (push self *top-level-uncompleted-concepts*)) )

(defun seal-unsealed-concepts ()
  ;; Seal all concepts in *top-level-unsealed-concepts*, together with their
  ;;    subconcepts;
  ;; Reseal predicates for all relations ABOVE relations in
  ;;    *top-level-unsealed-concepts*;
  ;; Called by "seal-network";
  (when (boundp '*unsealedRelationPredicates*)	; prevent-recursive sealing
    (return-from seal-unsealed-concepts nil))
  ;; Moved up top to allow error message for posting new concepts to be
  ;;   sealed while inside this function.
  (classify-undefined-concepts)		; RMM 12/20/94  ; Moved. TAR 3/13/98
  (let ((savedContext *context*)
	resealSupersP
	*uncompiledComputedFeatures* *unsealedRelationPredicates* 
	*unannotatedMetaObjects* *undecidedNonMaintainablePConcepts* 
	*undecidedRecursivePConcepts* *undecidedRolePTable*
	(*reviseInstancesOfParentConcepts* nil)
	(*conceptsWithClosClasses* nil)
	(sealCount 0))
    (declare (special
              *uncompiledComputedFeatures* *unsealedRelationPredicates*
              *unannotatedMetaObjects* *undecidedNonMaintainablePConcepts* 
              *undecidedRecursivePConcepts* *undecidedRolePTable*
	      *reviseInstancesOfParentConcepts*
               *conceptsWithClosClasses*))
    (labels ((seal-sublattice (self)
	       ;; Situation: "self" has been completed and default conditioned,
	       ;;    but it has not been sealed;
	       ;; Seal "self" and all of its subconcepts;
	       (unless (member :temporary (system-attributes self))
		 (incf sealcount)
		 (seal-one-concept self resealSupersP))
	       (delf (system-attributes self) :about-to-seal)
	       (setf (completed-p self) :sealed)
	       ;; seal sub-concepts of "self":
	       (loop for sub in (sub-concepts self)
		   do (pushnew :about-to-seal (system-attributes sub)))
	       (loop for sub in (sub-concepts self)
		   when (completed-p sub) ; RMM 11/22/94
		   do (when (or (null (setq resealSupersP (cdr (super-concepts sub))))
				(loop for s in (all-super-concepts sub)
				    always (and (sealed-p s)
						(not (member :about-to-seal
							     (system-attributes s))))))
			(seal-sublattice sub))
		   else do (delf (system-attributes self) :about-to-seal))))
      (unwind-protect
	  (progn
;      (when (and (plusp *count-of-unclassified-concepts*)  ; RMM 11/22/94
;		 (list-unclassified-concepts))
;	(warn-of-unclassified-concepts-during-sealing))
	    (intern-uninterned-concepts)
	    (let ((*sealingInProgressP* t))
	      (declare (special *sealingInProgressP*))
	      (loop for concept in *top-level-unsealed-concepts*
		  when (and (not (member :garbage-concept (system-attributes concept)))
			    (completed-p concept) ; RMM 5/19/94
			    (not (sealed-p concept))
			    (loop for s in (all-super-concepts concept)
				always (sealed-p s)))
		  do (setq resealSupersP t)
		     (seal-sublattice concept))
	      (setq *top-level-unsealed-concepts* nil))
	    (when (and (plusp sealCount)
		       (member :emit-classify-dots *loom-dialogue-features*))
	      (inform "~%#sealing operations = ~D~%" sealCount))
	    (reoptimize-invalid-query-code *undecidedRolePTable*)
	    (setq *undecidedRolePTable* nil) ;  TAR 4/28/94
	    ;; note: "*undecidedRecursivePConcepts*" filled by "compute&set-backward-chaining-p":
	    (when *undecidedRecursivePConcepts*
	      (compute-closure-of-recursive-concepts))
	    ;; recompute non-current inherited role fillers tables:
	    (recompute-inherit-fillers-tables) ; RMM 3/30/95   ALERT-PATCH
	    (setq *reseal-network-p* nil)
	    (when (zerop *count-of-unclassified-concepts*) ; RMM 5/19/94
	      (setq *network-is-sealed-p* t))

	    ;; This next operation can be very time consuming, so we only do it if
	    ;;  classified instances exist.  Otherwise it isn't necessary.
	    (when (loop for cxt in (context-precedence-list *context*)
		      thereis (do-context-partition 
				  (nil i (loop for p in (context-partitions cxt)
					     when (eq (key p) :instances)
					     return p))
				(when (classified-instance-p i)
				  (return t))))
	      (loop for concept in *reviseInstancesOfParentConcepts*
		  do (revise-instances-of-parent-concepts concept)))
	    (when (seal-predicates-immediately-p)
	      (seal-unsealed-predicates))
	    ;; AFTER the network is sealed, compile query features:
	    (loop for feature in *uncompiledComputedFeatures*
                do (seal-computed-feature feature))
	    ;; compile any uncompiled productions:
	    (compile-productions-after-sealing)
	    ;; assert any unasserted meta concepts
	    (loop for c in *unannotatedMetaObjects*
                do (assert-annotations c))
	    (reoptimize-invalid-query-code *undecidedRolePTable*) ;  TAR 4/28/94
	    ;; Concepts with pre-existing CLOS classes which may need redefinition:
	    (loop for (concept . computedRoles) in (nreverse *conceptsWithClosClasses*) ; TAR 9/24/93
                do (redefine&relink-clos-class concept)
		   (loop for role in computedRoles
		       do (define-role-accessor-function role))))
        (change-context savedContext)) ))
  (when *top-level-unsealed-concepts*
    ;; New unsealed concepts have been added in processing, most likely by the
    ;;   code that causes instance revision (conjunction concepts can be formed
    ;;   then).  That means we should recursively invoke the sealing code.
    ;; NOTE:  This recursive call must be outside the scope of the variables
    ;;    introduced by the LET block, because otherwise the early exit will
    ;;    be triggered.
    (seal-unsealed-concepts))
  )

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
	      :caused-by-definition-only-p causedByDefinitionOnlyP)
	    (post-uncompleted-concept dep)))    ; TAR 9/10/98
  (when (more-specific-consequent self)         ;  TAR  4/5/95
    ;; Tricky:  We need to test this condition again, because the call to
    ;;   "uncomplete-sublattice" may have called (via an indirect route)
    ;;   "help-uncomplete-indirect-dependents" on the same argument as this
    ;;   call.  If that is so, "most-specific-consequent" is NIL and the
    ;;   following code would break:
    (post-supers-of-consequent-for-resealing
      (more-specific-consequent self) self)
    (empty-concept self :consequents)) )

;;; Patch Loom3-0-97    9/23/98
;;; Update this to handle Properties that appear as starting concept candidates.

(defun help-generate-instances-in-query (concept &key cached-p unfiltered-p)
  ;; Called by "generate-instances-in-query";
  ;; Return a list containing all CLOS instances that match "concept";
  ;; If "cached-p", retrieve only CLOS instances whose asserted or cached
  ;;    types specialize concept;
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
      ((compute-a-starting-concept-p (c)
         (cond
          ((or cached-p (compiled-generator-p c))
           (push c startingConcepts)
           t)
	  ((read-only-p c) nil)   ; TAR 12/23/96
	  ((property-p c)		; TAR 9/23/98
	   (when (implied-domain c)
	     (compute-a-starting-concept-p (implied-domain c))))
	  ((primitive-p c)
	   (unless (member c startingConcepts)
	     (push c startingConcepts)
	     ;; insure computation of "most-general-antecedents":
	     (loop for ant in (compute-most-general-antecedents c)
		 unless (or (member ant startingConcepts)
			    (and dontUseTemporalConceptsP (temporal-p ant)))
                 do (compute-starting-concepts ant)))
	   t)
          (t nil)))
       (compute-starting-concepts (c)
         (or (compute-a-starting-concept-p c)
             (loop for super in (all-super-concepts c)
                   until (compute-a-starting-concept-p super))))
       (compute&filter-local-instances (c)
	 (cond
	  ((property-p c) nil)  ;; Don't descend into properties.
	  (unfiltered-p 
	   (do-local-instances (i c) (push i c)))
          ((subconcept-p c concept)
           (do-time-sensitive-local-instances (i c)
             (push i result)))
          (t
           (do-time-sensitive-local-instances (i c) 
             (when (has-instance-p
                    concept (get-temporally-offset-instance i))
               (push i result))))))
       (compute-instances-of-subtree (c)
         (push c alreadyVisitedConcepts)
         (if (and (compiled-generator-p c)
                  (not cached-p))
           (if (or unfiltered-p (subconcept-p c concept))     ; Check for filtering ; TAR 8/18/93
             (prependf result (funcall (predicate-symbol c))) ; RMM 8/13/93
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

;;; Patch Loom3-0-98    9/23/98
;;; Patched definitions for MIN, MAX, SUM above to make them work with NIL.


;;; Patch Loom3-0-99    10/8/98
;;; Fix this for concepts that inherit properties.

(defun compute-role-relations (concept)
  ;; Return a list of binary relations that correspond to roles of "concept";
  (let ((relations nil)
	(nonRoleRelations nil)		; Used to filter out :at-most 0 entries
	(domainImpliesRoleP (member :domain-implies-role *loom-features*))
	(testConcept (or (more-specific-consequent concept) concept)))
    (labels ((collect-transitively (rel)
	       (unless (or (member rel relations)
			   (member rel nonRoleRelations))
	         (when (or (user-defined-concept-p rel)
			   (member :referenced-by-role (system-attributes rel)))
                   (push rel relations))
                 (loop for r in (sub-concepts rel)
	             when (subconcept-p testConcept (implied-domain r))
		     do (collect-transitively r))))
	     (collect-relations (c)
	       (loop for role in (role-cache c)
		     do (collect-transitively (relation role)))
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
				 (user-defined-concept-p dep))
		       do (if (eq c (implied-domain dep))
			      (collect-transitively dep)
			      (when (and (inverse dep)
					 (eq c (implied-range dep)))
				(collect-transitively (inverse dep)))))
		 (loop for dep in (dependents c)
		     when (and (typep dep 'BINARY-RELATION)
			       (user-defined-concept-p dep))
		     do (if (eq c (implied-domain dep))
			      (collect-transitively dep)
			      (when (and (inverse dep)
					 (eq c (implied-range dep)))
				(collect-transitively (inverse dep)))))
		 )
             ;; Rule 2 of the slot inheritance rules:
	       (loop for ftr in (implied-restrictions c)
				;; Max 0 restrictions mean NOT a role.
		   when (and (eq (feature-type ftr) :max-restriction)
			     (eql (upper-bound ftr) 0))
		   do (push (relation ftr) nonRoleRelations)
		      (setf relations (delete (relation ftr) relations))
		      ;; Not filled-by doesn't imply a role.
		   else unless (eq (feature-type ftr) :not-filled-by)
		   do (collect-transitively (relation ftr)))
	       (loop for ftr in (default-features c)
				;; Default value can never stop something
				;; from being a role, but :max 0 doesn't
				;; imply being a role.
		   unless (or (and (eq (feature-type ftr) :max-restriction)
				   (eql (upper-bound ftr) 0))
			      (eq (feature-type ftr) :not-filled-by))
		   do (collect-transitively (relation ftr)))))
      (convert-roles-to-objects concept)
      (collect-relations testConcept)
      (loop for super in (all-super-concepts testConcept)
	    unless (property-p super)
            do (collect-relations super))
      relations )))


;;; Patch Loom3-0-100    10/9/98
;;; Fix bug here, when null context concepts appear.

(defun clear-deleted-instances ()
  ;; Helping function for "clear-context-sublattice";
  ;; Remove any deleted instances that still exist somewhere in a
  ;;   "local-instances" slot;
  (map-transitively
   (loom-constant Thing) sub-concepts
   (lambda (self)
     (let ((*current-ctxt* (or (home-ctxt self) *current-ctxt*)))
       (execute-in-contexts-depth-first
	(do-local-instances (i self)
	  (when (discarded-p i)		; RMM 5/10/94
	    (remove-from-local-instances self i))))))
   :pruning-test
   (lambda (self) (not (subconcept-p self (loom-constant CONSTANT))))
   :use-pass-counter t) )

;;; Patch Loom3-0-101    10/13/98
;;; Add quotes to concept and relation names

(defun generate-filler (filler)
  ;; Called by "generate-asserted-clos-role-names&values", 
  ;;   "generate-asserted-role-names&values" and
  ;;   "generate-asserted-temporal-information";
  ;; Generates the appropriate form for "filler" base on its type;
  (declare (special *saving-to-a-file*))
  (labels ((no-loom-objects-p (form)
             (if (consp form)
               (and (no-loom-objects-p (car form))
                    (no-loom-objects-p (cdr form)))
               (or (constant-p form) (symbolp form))) ))
    (cond ((boundp '*saving-to-a-file*)  
           (typecase filler
             (UNARY-ENTITY `(the-relation ',(generate-reference-name filler) 1))
             (TBOX-RELATION `(the-relation ',(generate-reference-name filler) ,(arity filler)))
             (CONTEXT `(the-context ',(generate-reference-name filler))) ;TAR 7/11/96
             ((or CLOS-INSTANCE DB-INSTANCE) 
              (if (consp (identifier filler))
                (generate-instance-identifier filler t)
                `(get-instance ',(generate-instance-identifier filler t))))
             ((or NUMBER STRING) filler)
             (CONS (if (no-loom-objects-p filler)    ;  TAR 3/8/95
                     `',filler
                     (map-onto-cons #'generate-filler filler)))     ;  TAR 7/29/94
             (otherwise `',filler)))
           ((dont-substitute-names-p) filler)
           (t (typecase filler
                (UNARY-ENTITY `(the-relation ',(generate-reference-name filler) 1))
                (TBOX-RELATION 
		 `(the-relation ',(generate-reference-name filler) ,(arity filler)))
		(CONTEXT 
		 `(the-context ',(generate-reference-name filler))) ; TAR 7/11/96
                ((or CLOS-INSTANCE DB-INSTANCE)
		 (generate-instance-identifier filler t))
                ((or NUMBER STRING) filler)
                (otherwise `',filler)))) ))

;;; Patch Loom3-0-102    10/21/98
;;; More complicated features to be monitored.


(defun monitor-feature/fillers-conflict-p (feature instance)
  ;; Return t if "feature" if role fillers on "instance" conflict with
  ;;    the feature "feature";
  ;; Side-effect: Plant twin role bombs to detect updates to the
  ;;    restricted role that should trigger a rematch (so that the
  ;;    incoherence may be reevaluated);
  ;; Note: One of the bombs is probably unnecessary, but we don't try
  ;;    to deterimine which one;
  (let ((*collectedTriggerInstances* nil) 
	(*collectedRoleGenerators* nil)
	(*collectedConceptTests* nil)
	(*collectedConceptGenerators* nil)
	resultP)
    (declare (special *collectedTriggerInstances* *collectedRoleGenerators* 
		      *collectedConceptTests* *collectedConceptGenerators*))
    (setq resultP
      (detect-feature/fillers-conflict-p feature instance))
    (when resultP
	(if (instrument-p feature)
	    (when (or *collectedRoleGenerators*
		      *collectedConceptTests*
		      *collectedConceptGenerators*)
	      (monitor-instrumented-feature 
	       feature instance :conflict (default-mode-p) *collectedRoleGenerators*
	       *collectedConceptTests* *collectedConceptGenerators*))
	  (when *collectedTriggerInstances*
	     ;; plant type bomb (and possibly plant role bomb):
	    (monitor-simple-feature 
	     feature instance :conflict (default-mode-p) *collectedTriggerInstances*)))
      ;; "monitor-simple-feature" may be too smart to plant a role bomb,
      ;;    so we insure that it gets planted:
      (plant-trigger-role-bomb 
	instance (relation feature) feature t nil :if-removed-p t))
    resultP ))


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
				instance (relation self) (qualification self))  ; RMM 2/18/94
 		when (and (not (has-instance-p valueRestriction filler))
			  (let ((*defaultModeP* nil))   ; TAR 10/20/98
			    (not-has-instance-p valueRestriction filler)))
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


;;; Patch Loom3-0-103    10/22/98
;;; A few more efficiency fixes.  One bug fix.

;; compute-directly-recursive-p above
;; seal-unsealed-concepts above
;; help-generate-instances-in-query above for recursive concepts bug fix.

;;; Patch Loom3-0-104    11/3/98
;;; More quoting issues

(defun condition-unevaluated-value-restriction (terms &key complete-immediately-p)
  ;; Helping function for "condition-value-restrictions";
  ;; Situation: "terms" contains concept expressions which must be parsed;
  ;; Return a classified concept representing the conjunction of "terms";
  (declare (special *conceptBeingConditioned*))
  (let ((*parserContextStack* (list *loom-parse-graph*))
	(*conceptBeingParsed* *conceptBeingConditioned*)
	newConcept)
    (declare (special *parserContextStack* *conceptBeingParsed*))
    ;; Don't do this after all!
    ;; It causes problems with :FILLED-BY in embedded restrictions in :SOME
    ;;   or :ALL clauses.  Question:  Does this still need to be done for :ONE-OF or
    ;;   :INTERVAL clauses?
;    (setq terms (loop for item in terms
;                      collect (requote-symbolic-set-constants item)))
    (setq newConcept (condition&classify-subgraph 
		       (evaluate-expression `(:and ,@terms) :concept)))
    (unless (eq (primitive-p newConcept) 'BAD-CONCEPT-DEFINITION)
      (if complete-immediately-p
	(nonforcing-complete-one-concept newConcept)
	(post-uncompleted-concept newConcept)))
    newConcept ))

;;; Patch Loom3-0-105    11/4/98
;;; Fix up some recursive calling problems.

(defun initiate-revise-subgraph (self &key dont-post-concept-p)
  ;; Revise "self", and recursively revise dependents and sub-concepts;
  ;; Revision for concepts consists of uncompleting, unclassifying,
  ;;    reinitialization, and reparsing;
  ;; Decrement *revise-subgraph-pass-counter* and then call "revise-subgraph";
  ;; Note, we use the same slot as does *classify-concept-pass-counter*, but
  ;;    all values are negative, so the counters can't be confused;
  (declare (special *reviseSubgraphConcepts*))
#L:trace-build (trace-values "initiate-revise-subgraph:" self)
  (flet ((initiate-revise-subgraph-internal (self dont-post-concept-p)
	   (let (result)
	     (initiate-uncomplete-subgraph self)
	     (setq result (revise-subgraph self :dont-post-concept-p dont-post-concept-p))
	     (unless dont-post-concept-p 
	       (if (consp result)
		   (loop for c in result
		       do (post-unclassified-concept c))
		 (post-unclassified-concept self)))
	     result )))
    (if (boundp '*reviseSubgraphConcepts*)
	(initiate-revise-subgraph-internal self dont-post-concept-p)
      (let ((*reviseSubgraphConcepts* nil))
	(declare (special *reviseSubgraphConcepts*))
	(initiate-revise-subgraph-internal self dont-post-concept-p))) ))

(defun revise-subgraph (self &key dont-post-concept-p)
  ;; Called by "initiate-revise-subgraph" (and no one else);
  ;; Revise "self", and recursively revise dependents and sub-concepts;
  ;; Revision for concepts consists of uncompleting, unclassifying,
  ;;    reinitialization, and reparsing;
  ;; Note: If "self" contains multiple source definitions, we return
  ;;    a LIST of concepts;
  (declare (special *reviseSubgraphConcepts*))
 #L:trace-build (trace-values "revise-subgraph:" self)
  (when (or (garbage-concept-p self) (member self *reviseSubgraphConcepts*))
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
  (push self *reviseSubgraphConcepts*)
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

;;; Patch Loom3-0-106    11/10/98
;;; Add an INFORM note when min restrictions cause implication of a subconcept.
;;; Speed up duplicate removal


(defun condition-consequents (concept)
  ;; Compute the closure of all consequents of "concept"
  ;;    (concepts implied by "concept"):
  ;; First, add in domain-induced consequents (only for
  ;;    locally-restricted at-least-1 relations);
  ;; Next, compute the closure of the "more-specific-consequent" links;
  ;; Next, add in all inherited consequents;
  ;; Finally, compute the conjunction of all consequents
  ;;    (unless "concept" is the only consequent), and
  ;;    create a (double) more-specific-consequent link between
  ;;    "concept" and the conjunction consequent;
  (let ((consequents (list concept))
	newConsequent relation impliedDomain)
    (loop for res in (restrictions concept)
	 when (eq (feature-type res) :min-restriction)
	do (setq relation (relation res))
	   (setq impliedDomain (implied-domain relation))
	   (when (not (subconcept-p concept impliedDomain ))
	     (when (subconcept-p impliedDomain concept)
	       (with-feature-changes (:set '(:long-print-names))
		     (inform "~&Concept ~S will imply subconcept ~S because~%  ~
                         the domain of relation ~S is more specific and~%  ~
                         concept ~S must have at least one relation ~S.~%"
			     concept impliedDomain relation concept relation)))
	     (pushnew impliedDomain consequents)))
    (loop for sourceRes in (implied-restrictions concept)
	 when (eq (first sourceRes) :at-least)
	 do (setq relation (third sourceRes))
	    (setq impliedDomain (implied-domain relation))
	    (when (and (not (subconcept-p concept impliedDomain))
		      (/= (second sourceRes) 0))
	     (when (subconcept-p impliedDomain concept)
	       (inform "Concept ~S will imply subconcept ~S because~%  ~
                         the domain of relation ~S is more specific and~%  ~
                         relation ~S is restricted by concept ~S."
		       concept impliedDomain relation concept))
	     (pushnew impliedDomain consequents)))
    ;; construct any covering concepts:
    (loop for c in (find-or-create-covering-concepts concept)	
	 do (pushnew c consequents))
    ;; compute closure of locally-defined consequents:
    (setq consequents
	  (collect-closure-of-consequents consequents))
    ;; inherit consequents:
    (loop for super in (super-concepts concept)
	 do
	 (let ((consequentOfSuper (more-specific-consequent super)))
	   (when consequentOfSuper
	     (unless (subconcept-p concept consequentOfSuper)
	       (pushnew consequentOfSuper consequents)))))
    (setq newConsequent
	  (if (and (rest consequents)
                   (not (boundp '*disjointnessDepth*)))
            ;; create conjunction unless in the middle of a disjointness test:
            (touch-conjunction-concept
		consequents
		:temporary-p (member :temporary (system-attributes concept)))
	      (first consequents)))
    (when (neq newConsequent concept)
      (setf (more-specific-consequent concept) newConsequent)
      ;; add inverse link to named concept or named supers
      (push concept (antecedents newConsequent))       ; RMM 8/4/93
      (add-non-tbox-depend-ons-link concept newConsequent)
      (post-supers-of-consequent-for-resealing newConsequent concept)
      (post-dependents-for-recompletion concept)) ))

(defvar *remove-list-duplicates-table* (make-hash-table :size 8000))

(defun fast-remove-equal-duplicates (list)
  ;; Accelerated version of "remove-duplicates" with equal test that utilizes
  ;;    variable-sized hash tables to eliminate duplicates from very long lists;
  ;; TRICKY:  For conses, we hash on the first item in the cons and store the
  ;;          entire item in a list as the hash value.  This means adding a
  ;;          a test for membership in the resulting hash value.
  (labels ((firstAtom (x) 
	     ;; Returns the first atom in the list X
	     (let ((a (first x)))
	       (cond #+:measures
		     ((ms:dim-number-p a)
		      (ms::dim-value0 a))
		     ((atom a)
		      a)
		     (t 
		      (firstAtom (first a)))))))
    (let ((duplicatesP nil)
	  length table result hashkey)
      (cond
       ((< (setq length (length list)) 100)
	;; CONSIDER USING "delete-duplicates" HERE:
	(remove-duplicates list :test #'equal))
       (t
	(setq table (cond
		     ((< length 200) *remove-duplicates-table-200*)
		     ((< length 600) *remove-duplicates-table-600*)
		     ((< length 2000) *remove-duplicates-table-2000*)
                     ((< length 8000) *remove-duplicates-table-8000*)
		     (t *remove-duplicates-table-unlimited*)))
	(clrhash table)
	(clrhash *remove-list-duplicates-table*)
	#+:measures
	(clrhash *remove-dim-duplicates-table*)
	(loop for item in list
	    do (cond ((consp item)
		      (setq hashkey (firstAtom item))
		      (if (member item (gethash hashkey *remove-list-duplicates-table*)
				  :test #'equal)
			  (setq duplicatesP t)
			(push item (gethash hashkey *remove-list-duplicates-table*))))
		     #+:measures
		     ((ms:dim-number-p item)
		      (if (gethash (setq hashkey (list (ms::dim-value0 item)
						       (ms::dim-prim-id item)))
				   *remove-dim-duplicates-table*)
			  (setq duplicatesP t)
			(setf (gethash hashkey *remove-dim-duplicates-table*)
			  item)))
		     (t (if (gethash item table)
			    (setq duplicatesP t)
			  (setf (gethash item table) item)))) )
	(if duplicatesP
	    (progn
	      (maphash #'(lambda (key value) (declare (ignore key)) 
				 (push value result))
		       table)
	      #+:measures
	      (maphash #'(lambda (key value) (declare (ignore key)) 
				 (push value result))
		       *remove-dim-duplicates-table*)
	      (maphash #'(lambda (key value) (declare (ignore key))
				 (dolist (v value) (push v result)))
		       *remove-list-duplicates-table*)
	      result)
	  list))) )))


;;; Patch Loom3-0-107   12/1/98
;;; Fixed seal-relation above (#59) to handle :too-early throw;

;;; Patch Loom3-0-108   12/2/98
;;; Make $variables respect creation-policy.

(defun form-tell-let-binding-clause (letVariablesEntry)
  ;; Each "letVariablesEntry" is built by "form-query-let-variable" and has the form 
  ;;    (<expression> <expression-type> <variable> <relation>);
  ;; Return a "let" clause that binds <variable> to the concept, relation, or
  ;;    instance indicated by <expression>;
  ;; The value of the variable <relation> is used at run-time to determine
  ;;    whether <expression> is an instance identifier or a constant;
  (let ((expression (car letVariablesEntry))
	(exprType (second letVariablesEntry))
	(variable (third letVariablesEntry))
	(relation (fourth letVariablesEntry)))
    (when (and (member exprType '(:instance :instance-or-constant))
	       (identifier-reference-p expression))
      (setq expression `',expression))
    (ecase exprType
      ((:concept :relation)
       `(,variable
	 ,(if (symbolp expression)
	      (case exprType
		(:relation (create-predicate-symbol expression *context*))
		;; THIS DOESN'T ALWAYS GET THE CONTEXT REFERENCE RIGHT:
		(:concept `(get-concept ',expression)))
	      (form-concept-referent expression t))))
      (:dollar-instance
       `(,variable (create nil nil)))
      (:create-instance                 ; a create statements binds "variable" later
       `(,variable nil))
      (:instance
       `(,variable (find-or-create-instance ,expression nil)))
      (:instance-or-constant
       `(,variable (coerce-to-instance-or-constant ,expression ,relation)))
      (:world-time
       `(,variable (parse-time-expression ,expression)))) ))



(defun validate-create-clause (clause)
  ;; Called by "validate-query";
  ;; Perform syntactic checks on the create clause "clause";
  (let ((variable (second clause))
        (concept (third clause)))
    `(:create
      ,(progn
         (unless (or (null variable)
		     (question-mark-variable-p variable)
                     (dollar-variable-p variable)  ; TAR 12/2/98
		     (identifier-reference-p variable))
           (form-query-error "The first argument to :create must be a ~
                question mark variable or an instance identifier, not ~S."
                             variable))
         variable)
      ,(progn
         (unless (or (question-mark-variable-p concept)
                     (identifier-reference-p concept)
		     ; (null variable)  ; Why is this here?  TAR 12/2/98
		     )
           (form-query-error "The second argument to :create must be a ~
             question mark variable or a concept identifier, not ~S."
                             concept))
         (validate-predicate concept :concept 1))
      ,(cond
        ((eq (fourth clause ) :clos) :clos)
        ((null (fourth clause)) nil)
        (t
         (form-query-error "The third argument to :create must be :clos ~
                            or nothing.")))) ))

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
    (when (or (dollar-variable-p variable)  ; TAR 12/2/98
	      (identifier-reference-p variable))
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


;;; Patch Loom3-0-109   12/7/98
;;; Change EQ test to SUBCONCEPT-P test.

(defmethod compute-set-cardinality ((self INTERVAL-FEATURE))
  ;; Return the number of members of the set "self";
  ;; If infinite, return nil;
  ;; Comment: The code below assumes that segments of type integer
  ;;    are necessarily either integers or conses;
  ;; Note: For sets of type NUMBER we return NIL;
  (let ((sum 0))
    (cond
     ((subconcept-p (defining-concept (base-set self)) (loom-constant INTEGER))
      (loop for segment in (members self)
	    do
	    (if (consp segment)
              (progn
                (unless (and (numberp (car segment))
                             (numberp (cdr segment)))
                  ;; found +/- INFINITY:
                  (return-from compute-set-cardinality nil))
		;; Needed for combined integer w/ number restrictions.
                (incf sum (1+ (- (floor (upper-bnd segment))
                                 (ceiling (lower-bnd segment))))))
              (when (integerp segment)
		(incf sum))))
      sum)
     ((subconcept-p (defining-concept (base-set self)) (loom-constant NUMBER))
      ;; return cardinality only if all segments are numbers (not ranges):
      (loop for segment in (members self)
	    do
	    (if (consp segment)
              (return-from compute-set-cardinality nil)
              (incf sum)))
      sum)) ))

;;; Patch Loom3-0-110   1/12/99
;;; Fix printing of annotations clause

(defun generate-annotations-clause (self)
  ;; Return a clause containing the keyword :characteristics followed by
  ;;    the attributes of "self";
  (declare (special *dontSuppressNonLegalClausesP*))
  (let ((annotations (generate-annotations-clause-with-objects
		      self :augment-p *dontSuppressNonLegalClausesP*)))
    (when annotations
      (list (first annotations)
	    (substitute-names-or-identifiers (second annotations)))) ))

(defun assert-annotations (self)
  ;; If "self" is a concept or relation, assert any attached annotations;
  ;; If "self" is a role, assert any attached facets;
  (let ((annotations (collect-source-annotations self))
        (facetsP (typep self 'ROLE))
	;; For evaluate-instance-references error messages
	(*conceptBeingConditioned* (if (typep self 'ROLE)
				       (concept self)
				     self))
	(*conceptBeingParsed* (if (typep self 'ROLE)
				       (concept self)
				     self)))
    (declare (special *unannotatedMetaObjects*
		      *conceptBeingConditioned*
		       *conceptBeingParsed*))
    (labels ((annotations-reference-unsealed-relation-p ()
	       (let (relation)
	         (loop for term in annotations
		       thereis
		       (and (consp term)
		            (setq relation (get-relation (car term) :no-error-p t))
		            (null (predicate-symbol relation))))))
             (help-get-concept (conceptName type)
	       (let ((concept
                      (case type
                        (:concept (get-concept conceptName :no-error-p t))
                        (:relation (get-relation conceptName :no-error-p t)))))
	         (when (null concept)
		   (warn "Error in asserting ~:[annotations~;facets~] for ~S:~%  Can't find ~A ~S."
		         facetsP self type conceptName)
		   (throw :no-concept nil))
	         concept))
	     (tell-conjunct (conceptName)
	       (assert-conjunct
                self (help-get-concept conceptName :concept) :assertion))
	     (tell-role (relationName fillers)
	       (let* ((relation (help-get-concept relationName :relation))
		      (*domainOfInstances* (implied-domain relation)))
		 (declare (special *domainOfInstances*))
		 (when (> (arity relation) 2)
		   (warn "Only concepts, properties and BINARY relations are allowed in :annotations.~%~
                          Annotation ~A on ~A has arity ~D.~%Skipping assertion."
			 relation self (arity relation))
		   (return-from tell-role nil))
	         (loop for f in (evaluate-instance-references fillers)
		       do (assert-role-filler
			   self relation f :assertion)))))
      (change-context (context (if facetsP (concept self) self)))
      (when (annotations-reference-unsealed-relation-p)
        ;; if the annotations or facets reference an unsealed concept or relation,
        ;;    place "self" on a queue and retry asserting annotations at the end of
        ;;    the sealing phase:
        (push self *unannotatedMetaObjects*)
        (return-from assert-annotations nil))
      (loop for term in annotations
	  do (catch :no-concept
	       (cond ((atom term) (tell-conjunct term))
		     ((cdr term) (tell-role (car term) (cdr term)))
		     (t (tell-conjunct (car term))))))
      (when annotations
	(setq *match-is-pending-p* t)) )))


;;; Patch Loom3-0-111   1/21/99
;;; Fix printing of asserted restrictions in instances (and elsewhere)

;; patches display-classifier-match-changes below #141

(defmethod feature-to-source-clause ((feature RESTRICTION-FEATURE))
  ;; Return an expression describing the "feature";
  ;; Borrows code from "generate-list-of-restrictions";
  (let* ((relation (relation feature))
	 (relationRef (generate-reference-definition relation))
	 (qual (qualification feature))
	 (qualRef (and qual
		       (list (generate-reference-definition qual)))))
    (ecase (feature-type feature)
      (:value-restriction 
       `(:all ,relationRef 
	      ,(generate-reference-definition (value-restriction feature))
	      ,@qualRef))
      (:min-restriction 
       `(:at-least ,(lower-bound feature) ,relationRef ,@qualRef))
      (:max-restriction 
       `(:at-most ,(upper-bound feature) ,relationRef ,@qualRef))
      (:filled-by
       `(:fillers ,relationRef
		  ,@(loop for i in (role-fillers feature)
			collect (generate-filler i))))
      (:not-filled-by 
       `(:not-filled-by ,relationRef
			,@(loop for i in (non-role-fillers feature)
			      collect (generate-filler i))))) ))

(defmethod generate-asserted-descriptions ((self NEGATION-MIXIN))
  ;; Return a list of descriptions asserted for "self";
  (loop for ftr in (reclassify-instance-features self :asserted)
      collect (feature-to-source-clause ftr)) )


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
		(feature-to-source-clause outputObject))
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


;;; Patch Loom3-0-112   1/26/99
;;; Make more robust;  Fix TMS on complex features.

(defun withdraw-default-forward-inferences (instance)
  ;; Withdraw forward inferences that no longer apply now that the
  ;;    the type of "instance" has been down graded;
  ;; "cumulative-value-restrictions" contains all value restrictions
  ;;    that previously applied to "instance";
  ;; Strategy: Withdraw any cumulative value restrictions not also
  ;;    found in the strict cumulative value restrictions;
  (let ((strictCumulativeValueRestrictions
	  (strict-cumulative-value-restrictions instance))
	concept)
    (loop for res in (cumulative-value-restrictions instance)
	when (and (not (discarded-p res))   ;; How does this happen?? ; TAR 4/21/98
		  (not (member res strictCumulativeValueRestrictions)))
	do (setq concept (value-restriction res))
	   (loop for filler in (collect-all-role-fillers instance (relation res))
	       do (retract-default-conjunct filler concept)))
    (setf (cumulative-value-restrictions instance)
      strictCumulativeValueRestrictions) ))


(defun scan-trigger-role-bombs (instance role assertion/retraction)
  ;; Scan the lists of if-added-bombs and if-removed-bombs and call
  ;;    "post-role-modified-instance" on any role bombs that match
  ;;    "role";
  ;; Delete all entries that are triggered -- these role bombs
  ;;    are reestablished by "analyze-features" or during the match, EXCEPT
  ;;    don't delete strict bombs in default mode;
  (let ((topMostRoleP (eq (first (super-concepts role)) *binary-tuple*))
        (entriesToBeDeleted nil)
	triggerRecord)
    (loop for entry in (case assertion/retraction
		         (:assertion (if-added-bombs instance))
		         (:retraction (if-removed-bombs instance)))
          as triggerRole = (car entry)
	  do
	  (when (if topMostRoleP
                  (eq role triggerRole)
                  (subconcept-p role triggerRole))
	    (setq triggerRecord (cdr entry))
	    (when (trigger-record-strict-features triggerRecord)
	      (post-modified-instance
	       instance (trigger-record-strict-features triggerRecord)
	       t     ;  "wasSatisfiedP" can't be inferred, so be conservative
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
	      (push entry entriesToBeDeleted ))))
    (case assertion/retraction
      (:assertion
       (removef-members (if-added-bombs instance) entriesToBeDeleted))
      (:retraction 
       (removef-members (if-removed-bombs instance) entriesToBeDeleted))) ))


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
      (loop for entry in roleGenerators	      ; role generators
	  do (cond ((eq (car entry) instance) ; trigger instance = "instance"
		    (push (cdr entry) localRoles)) ; push trigger role
		   ((constant-p (car entry))  ; Won't change
		    nil)
		   ((classified-instance-p (car entry)) ; Can monitor.
		    (push entry remoteEntries))
		   (t (grumble "Mixed classified (~S) and other instance (~S)~%~
                                Can't maintain inference ~S" 
			       instance (car entry) feature))))
      (when localRoles
        (loop for role in (fast-remove-duplicates localRoles)
              do (plant-trigger-role-bomb 
                  instance role feature satisfiedP defaultP
                  :if-added-p t :if-removed-p t)))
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

;;; Patch Loom3-0-113   1/28/99
;;; Upgrade Merging Code.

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
  (when (and (null (name mergingConcept)) 
	     (cdr (source-definitions intoConcept))
	     (non-tbox-depend-ons mergingConcept))
    (complain "Warning:  Can't merge the following concept with concept ~S~%~
             because concept ~S has multiple definitions, while the merging~%~
             concept has no name:~%   ~S~%"
	   intoConcept intoConcept (generate-source-definition mergingConcept))
    (throw 'classify-concept-catcher nil))
  (setq intoConcept (follow-merge-concept-pointers intoConcept))  ; TAR 1/28/99
  (cond
    ((and (member :definition-only (system-attributes mergingConcept))
	  (null (dependents mergingConcept))
          (null (non-tbox-dependents mergingConcept)))          ;  TAR 7/12/94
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

;;; Patch Loom3-0-114   2/10/99
;;; Fix bug in relation classification with compositions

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

;;; Patch Loom3-0-115   2/12/99
;;; Clean up some printing issues.  Fix parser to reject :transitive keyword.

(defun generate-set-definition-string (self) ; tar 6/4/93
  ;; Generate a string which uses abbreviated quotes for quoted objects in
  ;;   the set definition of "self";
  (let ((definition (generate-set-definition self)))
    (cond ((consp definition)
	   (if (equal definition '(:one-of ':infinite-set))
	       ""
	     (with-output-to-string (s)	; Use Short Quotes.
	       (format s "(")
	       (loop for form in definition
		   for first = t then nil
		   do (unless first (format s " "))
		      (if (quoted-p form)
			  (format s "'~S" (second form))
			(format s "~S" form)))
	       (format s ")"))))
	  ((quoted-p definition)
	   (format nil "'~S" (second definition)))
	  (t (format nil "~S" definition))) ))


(defmethod generate-definition-clauses ((self UNARY-ENTITY))
  ;; Return a list of concept and feature definitions comprising the TBox
  ;;    definition for "self";
  (declare (special *dontSuppressNonLegalClausesP*))
  (let ((superConceptNames
	  (generate-multiple-reference-definitions
	    (if (and (boundp '*dontSuppressNonLegalClausesP*)
		     *dontSuppressNonLegalClausesP* 
		     (classified-p self)
		     (not (primitive-p self)))
		(super-concepts self)
	      (conjuncts self))))
	setDefinition algebraic-definition)
    (when (defined-as self)
      (setq algebraic-definition (generate-algebraic-definition self))
      (if (equal algebraic-definition '(:one-of ':infinite-set))
	  (return-from generate-definition-clauses
	    superConceptNames)
	  (return-from generate-definition-clauses
	    ;; create a list to make "generate-defining-expression" happy:
	    (bag-append
	     (when (neq (defined-as self) :disjunction)
	       superConceptNames)
	     (list algebraic-definition)))))
      (when (defined-set-feature self)
      (setq setDefinition (generate-set-definition (defined-set-feature self))))
    (append 
      superConceptNames
      (unless (or (null setDefinition)
		  (equal setDefinition '(:one-of ':infinite-set)))
	(list setDefinition))
      (generate-list-of-restrictions (restrictions self))
      ;; For properties:     ; TAR 7/6/99
      (generate-single-reference-clause (defined-domain self) :domain)
      (loop for cmp in (comparisons self)
	   collect (generate-comparison-clause cmp))
      (loop for ftr in (computed-features self)
	   collect (generate-computed-feature-clause ftr))) ))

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

	(VALUE-RESTRICTION C-EXPR (:through)
	 (:interval++) (:interval+-) (:interval-+) (:interval--))

	(R-EXPR :primitive
		R-AND R-OR R-NOT
		(:range C-EXPR) (:domain C-EXPR)
		(:inverse R-EXPR) (:composition R-EXPR)
		; (:transitive-closure R-EXPR)
		(:predicate) (:function) (:satisfies QUERY))
	(R-AND (:and R-EXPR))
	(R-OR (:or R-EXPR))
	(R-NOT (:not R-EXPR))
 
	(INT-EXPR INT-AND INT-OR INT-NOT
	 (:one-of) (:the-ordered-set) (:through)
	 (:interval++) (:interval+-) (:interval-+) (:interval--))
	(QUERY (:and) (:or) (:not) (:fail) (:provable)
	       (:exists) (:forall) (:one-of) (:implies) 
	       (:about) (:filled-by-list)
	       (:set-of) (:collect) (:predcall) (:funcall)
	       (:within-context) (:within-theory) (:within-world)  ; Within-context obsolete!
	       (:previously) (:at-agent-time)
	       (:at-world-time) (:at-world-time+) (:at-world-time-) 
	       (:becomes) (:ceases)  (:persists-forward) (:persists-backward)
	       (:detects) (:undetects) (:changes)
               (:create)
	       (:equivalent-roles)    ; DGB 12/9/93
	       )

	(SYSTEM-ATTRIBUTES
	  (:system-characteristics :definition-only :dont-set-inverse-link
			      :being-classified :system-generated-name
			      :recursive :directly-recursive
			      :temporary))
	))

(setq *loom-parse-graph*
      '((:defconcept (:is C-EXPR) (:is-primitive C-EXPR)
	  (:implies C-EXPR)
	  (:characteristics :base-set :incoherent   ;  :individual
                       :monotonic :perfect
		       :clos-class
		       :predicate-specializes-parents         ; OBSOLETE
		       :closed-world :open-world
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
          (:reifies :defrelation)
          (:class-name) (:existing-class-name)
          (:mixin-slots))
	(:defrelation (:is R-EXPR) (:is-primitive R-EXPR)
	  (:implies R-EXPR)
	  (:characteristics :single-valued :multiple-valued
		       :ordered
		       :symmetric :commutative ; :transitive
                       :total           ; PROLOG
		       :closed-world :open-world :clip-roles
		       :monotonic :perfect :closed-on-constants
		       :predicate-specializes-parents         ; OBSOLETE
                       :cache-computation
		       :read-only :read-write
		       :forward-chaining :backward-chaining
                       :non-exported :hash-on-domains
		       :temporal
		       :system-defined :undefined :reified)
	  (:domain) (:domains) (:range)
	  (:arity) (:inverse)
	  (:antecedents R-EXPR)
	  (:disjoint-covering)
          (:case-roles)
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
        (:fillers     . :filled-by)
;	(:has         . :filled-by)
;	(:has-list-elements . :filled-by-list)
;	(:has-expression . :filled-by-expression)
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

;;; Patch Loom3-0-116   2/16/99
;;; Removed :cached-p t from generate-instances to allow proper updating on
;;;   redefinition of concepts from defined to primitive.

(defun revise-instances-of-parent-concepts (self)
  ;; Called by "UNARY-CONCEPT.help-seal-one-concept";
  ;; Push instances of parents of "self" onto the queue for rematching, since
  ;;    they may now match the new definition of "self", even though they
  ;;    didn't match it previously;
  (let ((definitionOnlyP (member :definition-only (system-attributes self)))
	startingConcept ersatzStartingConcept)
    (when (and (not (backward-chaining-p self))
	       ;; Can't use this test because the previous definition might
	       ;;  have been non-primitive.  --  TAR 2/16/99 
	       ; (not (primitive-p self))
	       )
      ;; Try to find a non backward-chaining generator concept with primitiveness,
      ;;    if possible.
      ;; TO DO:  SEE IF SOME IDEAS FROM THE QUERY OPTIMIZER CAN BE USED TO
      ;;         FIND A GOOD CONCEPT GENERATOR.
      (setq startingConcept
	(or (loop for c in (super-concepts self)
		when (primitive-concepts c)
		do (cond ((not (backward-chaining-p c))
			  (return c))
			 (ersatzStartingConcept nil)
			 (t (setq ersatzStartingConcept c))))
	    ersatzStartingConcept
	    (first (super-concepts self))))
      
      (execute-in-contexts-depth-first
       (loop for i in (generate-instances startingConcept)
	   do (revise-one-instance i :monotonic-p definitionOnlyP)))) ))


(defmethod has-instance-p ((concept UNARY-ENTITY) (instance DB-INSTANCE))
  ;; Return t iff "instance" is an instance of the concept "concept";
  (has-bc-instance-p
   concept 
   instance
   (and (not (backward-chaining-p concept))
	(loop for a in (antecedents concept) never (backward-chaining-p a)))
   nil) )


;;; Patch Loom3-0-117   2/22/99
;;; implied-domain was incorrectly implied-range:

(defun seal-query-indices (concept)
  ;; Create a query index for each entry in "query-index-roles", and attached
  ;;    each index to the referenced roles (binary relations);
  (setf (query-index-roles concept)     ; normalize roles into a list of lists
        (loop for role in (list-of (query-index-roles concept))
              collect (list-of role)))
  (loop for roles in (query-index-roles concept)
        do
        (let ((blanketIndexP nil))
          (loop for r in roles
                do
                (cond
                 ((not (and (primitive-p r)
                            (compute-role-is-single-valued-p r)
                            (null (sub-concepts r))
                            (null (antecedents r))))
                  (complain "~&Illegal index: The role ~S in an index on concept ~S
is not a primitive, single-valued role with no subroles or antecedents."
                            r concept)
		  (push :illegal-role-index (system-attributes r))  ; DGB 7/30/93
                  (setq roles nil))
                 ((eq (implied-domain r) concept)
                  (setq blanketIndexP t))
                 ((subconcept-p (implied-domain r) concept)
                  (complain "~&Illegal index: The domain of the role ~S in an index
on concept ~S properly specializes that concept" r concept)
                  (setq roles nil))))
          (unless (null roles)
            (create-query-index 
             concept roles blanketIndexP
             (loop for key in (keys concept)
		 thereis (set-equal-p key roles)))))) )

;;; Patch Loom3-0-118   2/25/99
;;; Some Y2K inspired changes.

(defvar *format-time-4-digit-year-p* t "t => Force 4 digit year; nil => Allow 2 digit year if w/i 45 years of current year")

(export 'loom::*format-time-4-digit-year-p*)

(defun current-year ()
  ;; Returns the current year.
  (multiple-value-bind (s m h dd mm yy)
      (get-decoded-time)
    (declare (ignore s m h dd mm))
    yy))

(defun format-time (universalTime &optional (stream t)
		    &key (smallest-unit *format-time-smallest-unit*) 
		         (include-date-p *format-time-include-date-p*)
			 (long-date-p *format-time-long-date-p*)
			 (style *format-time-style*))
  ;; Formats "universalTime" on the stream "stream";
  ;; ":smallest-unit" is one of :second, :minute, :hour, :day, :month, :year
  ;;    and controls the smallest unit used in the formated time;
  ;; ":include-date-p" if non-nil means the date is included in the time
  ;;    representation.
  ;; ":long-date-p" if non-nil means to use the long form of the date;
  ;; ":style" is :string for string format, :krsl for KRSL list format, nil
  ;;    for no formatting.
  (unless (and (numberp universalTime)
	       (plusp universalTime)	; Safety valve.
	       (member style '(:string :krsl)))
    (format stream "~S" universalTime)
    (return-from format-time universalTime))
  (labels ((month-name (month)
	     (aref '#("January" "February" "March" "April" "May" "June" "July"
		      "August" "September" "October" "November" "December")
		   (1- month)))
	   (short-month-name (month)
	     (aref '#("Jan" "Feb" "Mar" "Apr" "May" "Jun" "Jul"
		      "Aug" "Sep" "Oct" "Nov" "Dec")
		   (1- month)))
	   (year-not-close-enough-p (year)
	     ;; "year" is not close enough to the current year to abbreviate!
	     (> (abs (- year (current-year))) 45))
	   (format-string-time (second minute hour date month year)
	     (cond ((null long-date-p)
		    (ecase smallest-unit
		      (:second (format stream
				       "~:[~3*~;~2,'0D/~2,'0D/~2,'0D ~]~2,'0D:~2,'0D:~2,'0D"
				       include-date-p month date year hour minute second))
		      (:minute (format stream
				       "~:[~3*~;~2,'0D/~2,'0D/~2,'0D ~]~2,'0D:~2,'0D"
				       include-date-p month date year hour minute))
		      (:hour (format stream "~:[~3*~;~2,'0D/~2,'0D/~2,'0D ~]~2,'0D"
				     include-date-p month date year hour))
		      (:day (format stream "~:[~3*~;~2,'0D/~2,'0D/~2,'0D~]"
				    include-date-p month date year))
		      (:month (format stream "~:[~2*~;~2,'0D/~2,'0D~]"
				      include-date-p month year))
		      (:year (format stream "~:[~*~;~D~]" include-date-p year))))
		   ((eq long-date-p :medium)
		    (ecase smallest-unit
		      (:second (format stream "~:[~3*~;~~D-~A-~D ~]~2,'0D:~2,'0D:~2,'0D"
				       include-date-p date (short-month-name month) year
				       hour minute second))
		      (:minute (format stream "~:[~3*~;~D-~A-~D ~]~2,'0D:~2,'0D"
				       include-date-p date (short-month-name month) year
				       hour minute))
		      (:hour (format stream "~:[~3*~;~D-~A-~D ~]~2,'0D"
				     include-date-p date (short-month-name month) year hour))
		      (:day (format stream "~:[~3*~;~D-~A-~D~]"
				    include-date-p date (short-month-name month) year))
		      (:month (format stream "~:[~2*~;~A-~D~]"
				      include-date-p (short-month-name month) year))
		      (:year (format stream "~:[~*~;~D~]" include-date-p year))))
		    (t 
		     (ecase smallest-unit
		       (:second (format stream "~:[~3*~;~A ~D, ~D ~]~2,'0D:~2,'0D:~2,'0D"
					include-date-p (month-name month) date year
					hour minute second))
		       (:minute (format stream "~:[~3*~;~A ~D, ~D ~]~2,'0D:~2,'0D"
					include-date-p (month-name month) date year
					hour minute))
		       (:hour (format stream "~:[~3*~;~A ~D, ~D ~]~2,'0D"
				      include-date-p (month-name month) date year hour))
		       (:day (format stream "~:[~3*~;~A ~D, ~D~]"
				     include-date-p (month-name month) date year))
		       (:month (format stream "~:[~2*~;~A ~D~]"
				       include-date-p (month-name month) year))
		       (:year (format stream "~:[~*~;~D~]" include-date-p year)))
		     )))
	   (format-krsl-date (second minute hour date month year)
	     (format stream "~S"
		     (ecase smallest-unit
		       (:second (if include-date-p
				    `(:year ,year :month ,month :day ,date
					    :hour ,hour :minute ,minute :second ,second)
				  `(:hour ,hour :minute ,minute :second ,second)))
		       (:minute (if include-date-p
				    `(:year ,year :month ,month :day ,date
					    :hour ,hour :minute ,minute)
				  `(:hour ,hour :minute ,minute)))
		       (:hour (if include-date-p
				  `(:year ,year :month ,month :day ,date :hour ,hour)
				`(:hour ,hour)))
		       (:day (if include-date-p
				 `(:year ,year :month ,month :day ,date)
			       nil))
		       (:month (if include-date-p
				   `(:year ,year :month ,month)
				 nil))
		       (:year (if include-date-p
				  `(:year ,year)
				nil))))))
	   
    (multiple-value-bind (second minute hour date month year)
	(decode-universal-time universalTime)
      (unless (or long-date-p
		  *format-time-4-digit-year-p*
		  (eq smallest-unit :year)
		  (year-not-close-enough-p year))
	(setq year (mod year 100)))
      (case style
	(:string (format-string-time second minute hour date month year))
	(:krsl (format-krsl-date second minute hour date month year))
	(t (format stream "~S" universalTime))) )))


;;; Patch Loom3-0-119   3/11/99
;;; Patched #106's inform note above.


;;; Patch Loom3-0-120   5/3/99
;;; Added qualification support to accessors & tbox.

(defun specializing-restrictions (relation qualification restrictions resType)
  ;; Return the restrictions of type "resType" among "restrictions" that
  ;;    specialize "relation";
  (multiple-value-setq (relation qualification)
    (compute-local-relation&qualification relation qualification))
  (loop for res in restrictions
      when (and (eq (feature-type res) resType)
		(subconcept-p (relation res) relation)
		(or (null qualification)
		    (and (qualification res) ; TAR 11/9/98
			 (subconcept-p (qualification res) qualification))))
      collect res) )

(defun largest-asserted-min (relation qualification restrictions)
  ;; Return the largest minimum asserted in the restrictions 
  ;;    on "role" and its subroles;
  (loop for res 
      in (specializing-restrictions 
	  relation qualification restrictions :min-restriction)
      maximize (lower-bound res)) )

(defun smallest-asserted-max (role qualification restrictions)
  ;; Return the smallest maximum asserted in the restrictions
  ;;    on "role" and its superroles;
  (let ((max (when (relation-is-single-valued-p role) 1)))
    (multiple-value-setq (role qualification)
      (compute-local-relation&qualification role qualification))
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



(defun compute-role-types-for-concept (concept relation qualification rawP)
  ;; Return the type (value-restriction) of the role on "concept" and 
  ;;    "relation";
  ;; Added Qualification test ; TAR 11/9/98
  (let ((types nil))
    (multiple-value-setq (relation qualification)
      (compute-local-relation&qualification relation qualification))
    (loop for res in (implied-restrictions (or (more-specific-consequent concept)
						concept))
          when (and (eq (feature-type res) :value-restriction)
                    (subconcept-p relation (relation res))     ; TAR 3/23/95
		    (or (null (qualification res))
			(and qualification
			     (subconcept-p qualification (qualification res)))))
          do (pushnew (value-restriction res) types))
    (or (if rawP
	    (most-specific-conjuncts (most-specific-concepts types))
	  (find-most-specific-named-super-concepts types))
        (list-of (implied-range relation)))) )          ;  TAR 10/22/96

(defun compute-minimum-role-cardinality-for-concept (concept relation qualification)
  ;; Return the minimum cardinality of the role on "concept" and "relation";
  (largest-asserted-min relation
			qualification
			(implied-restrictions (or (more-specific-consequent concept)
						  concept))) )

(defun compute-maximum-role-cardinality-for-concept (concept relation qualification)
  ;; Return the maximum cardinality of the role on "concept" and "relation";
  (smallest-asserted-max relation
			 qualification
			 (implied-restrictions (or (more-specific-consequent concept)
						   concept))) )

(defun compute-strict-role-members-for-concept (concept relation qualification)
  ;; Return the fillers of the role on "concept" and "relation";
  (let ((fillers nil))    
    (loop for res in (specializing-restrictions
                      relation 
		      qualification
		      (implied-restrictions (or (more-specific-consequent concept)
						  concept))
		      :filled-by)
          do (setq fillers (union fillers (role-fillers res) :test #'equal)))
    fillers ))

(defun compute-default-role-members-for-concept (concept relation qualification)
  ;; Return the fillers of the role on "concept" and "relation";
  (let ((fillers nil))    
    (loop for res in (specializing-restrictions
                      relation 
		      qualification
		      (default-features (or (more-specific-consequent concept)
					    concept))
		      :filled-by)
	  do (setq fillers (union fillers (role-fillers res) :test #'equal)))
    fillers ))
;; End 8/15/96 change


(defun compute-role-types-for-instance (instance relation qualification rawP)
  ;; Return the concept representing the value restriction that
  ;;    applies to "instance" for the binary relation "relation";
  ;; Note: Assumes that the type of "instance" has been computed;
  (let ((computedTypes (nconc (loop for c in (list-of (find-type&residue-features instance))
		       ;; Code commented out doesn't return SET-INTERVALs.  But the substitute
                       ;;   code may break if FIND-TYPE&RESIDUE-FEATURES returns > 1  value!
		       ;                    nconc (compute-value-restriction c relation 
                       ;                                                    :return-a-list-p t)
				  nconc (compute-role-types-for-concept
					 c relation qualification rawP))
			      (compute-local-role-type-for-instance
			       instance relation qualification :return-a-list-p t))))
    (or (if rawP
	    (most-specific-conjuncts (most-specific-concepts computedTypes))
	  (find-most-specific-named-super-concepts computedTypes))
	(list-of qualification)
	(list-of (implied-range relation))) )) ;  TAR 10/22/96


(defun compute-local-role-type-for-instance (instance relation qualification
					     &key return-a-list-p)
  ;; Return the value restriction asserted for the relation "relation"
  ;;    on "instance";
  ;; REWRITE THIS WHEN RESTRICTIONS ARE RE-IMPLEMENTED;
  (let ((valueRestrictions (list (range relation))))
    (when (and qualification
	       (not (subconcept-p (range relation) qualification)))
      (pushnew qualification valueRestrictions))
    (loop for f in (asserted-features instance)
	 when (and (eq (feature-type f) :value-restriction) ; DGB 9/20/90
                   (suBconcept-p relation (relation f))
		   (value-restriction f))
	 do
	 (push (consequent-concept (value-restriction f))
	       valueRestrictions))
    (cond
      (return-a-list-p
       valueRestrictions)
      ((cdr valueRestrictions)
       (consequent-concept (compute-conjunction-concept valueRestrictions)))
      (t					; zero or one restriction found
       (car valueRestrictions))) ))		; DGB 9/21/90

(defun compute-minimum-role-cardinality-for-instance 
       (instance relation qualification &key super-concepts)
  ;; Return the minimum number restriction that applies to "instance" 
  ;;    for the relation "relation";
  ;; If "super-concepts", then use them rather than "(db-type instance)" to
  ;;    locate inherited restrictions;
  ;; Note: In the absence of "super-concepts", assumes that the type of
  ;;    "instance" has been computed;
  (max (largest-asserted-min relation qualification (asserted-features instance))
       (loop for c in (or super-concepts      ; vv TAR 10/20/93
                          (list-of (find-type&residue-features instance)))
	   maximize (largest-asserted-min
		     relation qualification (implied-restrictions c)))) )

(defun compute-maximum-role-cardinality-for-instance
    (instance relation qualification &key super-concepts)
  ;; Return the maximum number restriction that applies to "instance" 
  ;;    for the relation "relation";
  ;; If "super-concepts", then use them rather than "(db-type instance)" to
  ;;    locate inherited restrictions;
  ;; Note: In the absence of "super-concepts", assumes that the type of
  ;;    "instance" has been computed;
  (let ((conjuncts (or super-concepts       ; vv TAR 10/20/93
                       (list-of (find-type&residue-features instance))))
        (lowestMaximum
         (smallest-asserted-max relation qualification (asserted-features instance))))
    (loop for c in conjuncts
          do
          (setq lowestMaximum
                (compute-minimum-upper-bound
                 lowestMaximum
                 (smallest-asserted-max 
		  relation qualification (implied-restrictions c)))))
    lowestMaximum ))

;; Redefined to take a different set of arguments:
(eval-when (:load-toplevel :compile-toplevel :execute)
  (when (fboundp 'get-role-types)
    (fmakunbound 'get-role-types))
  (when (fboundp 'get-role-min-cardinality)
    (fmakunbound 'get-role-min-cardinality))
  (when (fboundp 'get-role-max-cardinality)
    (fmakunbound 'get-role-max-cardinality))
  (when (fboundp 'get-role-values)
    (fmakunbound 'get-role-values))
  )
(CLOS::defgeneric get-role-types (self relation &key qualification raw-p))
(CLOS::defgeneric get-role-min-cardinality (self relation &key qualification))
(CLOS::defgeneric get-role-max-cardinality (self relation &key qualification))
(CLOS::defgeneric get-role-values (self relation &key qualification))

(defmethod get-role-types ((self T) relation &key qualification raw-p)
  (declare (ignore relation qualification raw-p))
  nil)
(defmethod get-role-types ((self LOOM-OBJECT) relation &key qualification raw-p)
  (compute-role-types-for-instance self relation qualification raw-p) )
(defmethod get-role-types ((self CLOS-INSTANCE) relation &key qualification raw-p)
  (compute-role-types-for-instance self relation qualification raw-p) )
(defmethod get-role-types ((self UNARY-CONCEPT) relation &key qualification raw-p)
  (compute-role-types-for-concept self relation qualification raw-p) )


(defmethod get-role-min-cardinality ((self T) relation &key qualification)
  (declare (ignore relation qualification))
  nil)
(defmethod get-role-min-cardinality ((self LOOM-OBJECT) relation &key qualification)
  (compute-minimum-role-cardinality-for-instance self relation qualification) )
(defmethod get-role-min-cardinality ((self CLOS-INSTANCE) relation &key qualification)
  (compute-minimum-role-cardinality-for-instance self relation qualification) )
(defmethod get-role-min-cardinality ((self UNARY-CONCEPT) relation &key qualification)
  (compute-minimum-role-cardinality-for-concept self relation qualification) )


(defmethod get-role-max-cardinality ((self T) relation &key qualification)
  (declare (ignore relation qualification))
  nil)
(defmethod get-role-max-cardinality ((self LOOM-OBJECT) relation &key qualification)
  (compute-maximum-role-cardinality-for-instance self relation qualification) )    ; DGB 9/28/93
(defmethod get-role-max-cardinality ((self CLOS-INSTANCE) relation &key qualification)
  (compute-maximum-role-cardinality-for-instance self relation qualification) )
(defmethod get-role-max-cardinality ((self UNARY-CONCEPT) relation &key qualification)
  (compute-maximum-role-cardinality-for-concept self relation qualification) )     ; DGB 9/28/93
(defun get-role-cardinality (self relation &key qualification)
  (let ((minCard (get-role-min-cardinality self relation :qualification qualification)))
    (when (eql minCard (get-role-max-cardinality self relation :qualification qualification))
      minCard) ))


(defun get-role-strict-values (concept relation &key qualification)
  (compute-strict-role-members-for-concept concept relation qualification) )
(defun get-role-default-values (concept relation &key qualification)                        ; DGB 9/28/93
  (compute-default-role-members-for-concept concept relation qualification) )

;;; These may be hard to do with qualifications!
(defmethod get-role-values ((self T) relation &key qualification)
  (declare (ignore relation qualification))
  nil)
(defmethod get-role-values ((self LOOM-OBJECT) relation &key qualification)
  (if qualification
      (loop for filler in (get-values self relation)
	  when (has-instance-p qualification filler)
	  collect filler)
      (get-values self relation)) )
(defmethod get-role-values ((self CLOS-INSTANCE) relation &key qualification)
  (if qualification
      (loop for filler in (get-values self relation)
	  when (has-instance-p qualification filler)
	  collect filler)
    (get-values self relation)) )
(defmethod get-role-values ((self UNARY-CONCEPT) relation &key qualification)
  (union (get-role-strict-values self relation :qualification qualification)
         (get-role-default-values self relation :qualification qualification)
         :test #'equal))

  ;;
;;;;;; Numeric Min and Max Functions
  ;;

(defmethod min-value ((self UNARY-ENTITY))
  (when (eq (defined-as self) :set)
    (min-value (defined-set-feature self))))

(defmethod max-value ((self UNARY-ENTITY))
  (when (eq (defined-as self) :set)
    (max-value (defined-set-feature self))))

;; TO DO: DETERMINE IF THIS SHOULD RETURN SOMETHING FOR ORDERED SETS:
(defmethod min-value ((self SET-FEATURE))
  nil)

(defmethod max-value ((self SET-FEATURE))
  nil)

(defmethod min-value ((self INTERVAL-FEATURE))
  (let ((members (members self)))
    (when (consp members)
      (values (lower-bnd (first members)) t)) ))

(defmethod max-value ((self INTERVAL-FEATURE))
  (let ((lastMember (and (consp (members self))
			 (first (last (members self))))))
    (when lastMember
      (values (upper-bnd lastMember) t)) ))

(export '(get-role-min-value get-role-max-value))

(defun get-role-min-value (self relation &key qualification)
  ;; Returns the highest Lower bound.
  (flet ((compute-max (v1 v2 e1 e2)
	   (cond ((null v1) (values v2 e2))
		 ((symbolp v1) (values v2 e2))	; V1 is -INFINITY!
		 ((symbolp v2) (values v1 e1))	; V2 is -INFINITY!
		 ((< v1 v2) (values v2 e2))
		 ((= v1 v2) (values v1 (and e1 e2)))
		 (t (values v1 e1)))))
    (let ((types (get-role-types self relation :qualification qualification :raw-p t))
	  (minValue nil)
	  (minExactP nil))
      (ignore-errors			; Handle mismatch in numeric types!
       (loop with thisMin = nil and thisExactP = nil
	   for type in types
	   do (multiple-value-setQ (thisMin ThisExactP) (min-value type))
	   when thisMin
	   do (cond ((null minValue) (setq minValue thisMin minExactP thisExactP))
		    (thisMin (setq minValue
			       (compute-max thisMin minValue thisExactP minExactP)))))
       (values minValue minExactP)) )))

(defun get-role-max-value (self relation &key qualification)
  ;; Returns the lowest Upper bound.
  (flet ((compute-min (v1 v2 e1 e2)
	   (cond ((null v1) (values v2 e2))
		 ((symbolp v1) (values v2 e2))	; V1 is -INFINITY!
		 ((symbolp v2) (values v1 e1))	; V2 is -INFINITY!
		 ((> v1 v2) (values v2 e2))
		 ((= v1 v2) (values v1 (and e1 e2)))
		 (t (values v1 e1)))))
    (let ((types (get-role-types self relation :qualification qualification :raw-p t))
	  (maxValue nil)
	  (maxExactP nil))
      (ignore-errors			; Handle mismatch in numeric types!
       (loop with thisMax = nil and thisExactP = nil
	   for type in types
	   do (multiple-value-setQ (thisMax ThisExactP) (max-value type))
	   when thisMax
	   do (cond ((null maxValue) (setq maxValue thisMax maxExactP thisExactP))
		    (thisMax (setq maxValue
			       (compute-min thisMax maxValue thisExactP maxExactP)))))
       (values maxValue maxExactP)) )))


;;; TBox Changes

(eval-when #+(or :CLTL2 :ANSI)(:load-toplevel :execute :compile-toplevel)
	   #-(or :CLTL2 :ANSI)(:load :eval :compile)
 (let ((savedCxt (current-context))
       (*error-output* (make-string-output-stream)))
   (export '(role-members restriction--qualification))
   (change-context (find-context "BUILT-IN-THEORY"))

   (defrelation built-in-documentation "Lisp built-in documentation"
     :is-primitive documentation
     :domain Meta-Thing
     :function ((c) (typecase c
		      (SYMBOL (documentation c 'variable))
		      (TBOX-RELATION (documentation (name c) 'variable))
		      (TBOX-CONCEPT (documentation (name c) 'type))
		      (t nil))))
   (defrelation restrictions :domain meta-thing
		:function restrictions
		:characteristics :multiple-valued)
   (defconcept sequence :is-primitive collection
	       :existing-class-name SEQUENCE)

   (defrelation max
       :domain Collection :range Number
       :function ((?numbers) (and ?numbers (apply (function max) ?numbers))))
   (defrelation min
       :domain Collection :range Number
       :function ((?numbers) (and ?numbers (apply (function min) ?numbers))))

   (defrelation sum
       :domain Collection  :range Number
       :function ((?numbers) (and ?numbers (loop for i in ?numbers sum i))))


  
   ;;
;;;;;; versions of above with qualified relations
   ;;

   (defrelation qualified-role-values
       "Given an instance or concept, a relation and a qualifier,
 return the fillers of the corresponding role."
     :domains (Thing Relation Concept)
     :characteristics :multiple-valued
     :function ((?concept ?relation ?qualification)
		(get-role-values ?concept ?relation :qualification ?qualification)) )
   (defrelation strict-qualified-role-values
       "Given a concept, a relation and a qualifier,
 return the strict fillers of the corresponding role."
     :domains (Concept Relation Concept)
     :characteristics :multiple-valued
     :function ((?concept ?relation ?qualification)
		(get-role-strict-values ?concept ?relation :qualification ?qualification)))
   (defrelation default-qualified-role-values
       "Given a concept, a relation and a qualifier,
 return the default fillers of the corresponding role."
     :domains (Concept Relation Concept)
     :characteristics :multiple-valued
     :function ((?concept ?relation ?qualification)
		(get-role-default-values ?concept ?relation :qualification ?qualification)))
   (defrelation qualified-role-types
       "Given a concept, a relation and a qualifier,
 return the type restriction for that relation."
     :domains (Concept Relation Concept) :range Concept
     :characteristics :multiple-valued
     :function ((?concept ?relation ?qualification)
		(get-role-types ?concept ?relation :qualification ?qualification)))
   (defrelation qualified-role-cardinality
       "Given a concept, a relation and a qualifier,
 return the cardinality of the corresponding role.
 Note that cardinality only exists if the min and max are the same."
     :domains (Concept Relation Concept) :range Integer
     :is (:and qualified-role-min-cardinality qualified-role-max-cardinality)
     :function ((?concept ?relation ?qualification)
		(get-role-cardinality ?concept ?relation :qualification ?qualification)))
   (defrelation qualified-role-min-cardinality
       "Given a concept, a relation and a qualifier,
 return the minimum cardinality of the corresponding role."
     :domains (Concept Relation Concept) :range Integer
     :function ((?concept ?relation ?qualification) 
		(get-role-min-cardinality ?concept ?relation :qualification ?qualification)) )
   (defrelation qualified-role-max-cardinality
       "Given a concept, a relation and a qualifier,
 return the maximum cardinality of the corresponding role."
     :domains (Concept Relation Concept) :range Integer
     :function ((?concept ?relation ?qualification) 
		(get-role-max-cardinality ?concept ?relation :qualification ?qualification)) )
   (defrelation qualified-role-min-value
       "Given a concept, a relation and a qualifier,
 return the minimum numeric value of the corresponding role."
     :domains (Concept Relation Concept) :range NUMBER
     :function ((?concept ?relation ?qualification)
		(get-role-min-value ?concept ?relation :qualification ?qualification)) )
   (defrelation qualified-role-max-value
       "Given a concept, a relation and a qualifier,
 return the maximum numeric value of the corresponding role."
     :domains (Concept Relation Concept) :range NUMBER
     :function ((?concept ?relation ?qualification)
		(get-role-max-value ?concept ?relation :qualification ?qualification)) )

   (defrelation reification-relation :characteristics :single-valued) ; TAR 10/11/2000
    (defproperty reification-holds :domain reification ; TAR 10/11/2000
		 :predicate reification-holds)

   (finalize-definitions)
   (close *error-output*)
   (change-context savedCxt) ))

(defun load-meta-things ()
  ;; Define meta-things that populate the Loom built-in context; 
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
    :domains (THING INTEGER) :range Meta-Thing
    :function the-relation )
  
  (defrelation the-context
    :domains THING :range Context
    :function the-context )

  (defrelation the-instance
    :domains THING
    :function the-instance )

  ;; TO DO: REDEFINE THIS TO INCLUDE ROLES (BUT THEN THERE WOULD BE NO ASSOCIATED CLOS
  ;;    CLASS, AND THE ROLES DEFINED BELOW WOULD NOT BE APPROPRIATE):
  ;; VERY BAD: DEFINING "name" WITH :function OPTION EFFECTIVELY BARS
  ;;    OTHER CONCEPTS FROM USING THAT ROLE NAME:
  (defconcept Meta-Thing
    :roles (;(name :function name)  ;; RMM 5/2/95
            (concept-name :function name)
            (relation-name :function name)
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
    :is-primitive Meta-Thing
    :roles ((roles :function get-roles)
            (instances :function
	               ((?self)
	                (let ((set (defined-set-feature ?self)))
	                  (if set
		            (typecase set
		              (SYMBOLIC-INTERVAL (symbols set))
		              (SET-FEATURE (members set)))
		            (generate-instances ?self))))))
    :annotations ((archetype THING))
    :existing-class-name UNARY-CONCEPT
    :function (() (let ((result nil)
                        (visibleContexts (context-precedence-list *context*)))
		    (do-concepts (concept) 
                      (when (member (context concept) visibleContexts)          ;  TAR 1/9/95
                        (push concept result)))
		      result)) )

  (defrelation instances :characteristics :multiple-valued) ;; override :single-valued inference

  (defconcept Meta-Concept
    :roles ((archetype :type CONCEPT)))

  (defrelation archetype :domain Meta-Concept :range Concept)

  ;; BUG: (ask (Property Non-Loom-Thing)) RETURNS NIL:
  (defconcept Property
    :is-primitive Meta-Thing
    :roles ((domain :function implied-domain))
    :implies (:the domain Concept)
    :existing-class-name UNARY-RELATION )

  (defconcept Relation
    :is-primitive Meta-Thing
    :roles ((domain :function implied-domain)
            (range :function implied-range)
            (inverse :function ((?self) (when (typep ?self 'BINARY-RELATION)
                                          (inverse ?self)))))
    :implies (:and (:the domain Concept)
                  (:the range Concept))
    :existing-class-name TBOX-RELATION )

   ;; Note:  The direct-{sub/super}relations do not have a predicate form because
   ;;    we would need to check for the named attribute anyway.  Otherwise the predicate
   ;;    would exclude items returned by the function.  For the non-direct cases, the
   ;;    predicate allows more in than would be returned by the function, but that is
   ;;    considered acceptable behavior.
 (defrelation direct-subrelations
    :characteristics (:multiple-valued :read-only)
    :domain Meta-Thing :range Meta-Thing
    :function ((?self) (find-named-subconcepts-of-subs (sub-concepts ?self))))
  (defrelation direct-superrelations
    :is (:inverse direct-subrelations)
    :characteristics (:multiple-valued :read-only)
    :function ((?self) (find-named-superconcepts-of-supers (super-concepts ?self))))
  (defrelation subrelations
    :characteristics (:multiple-valued :read-only)
    :domain Meta-Thing :range Meta-Thing
    :function ((?self) (let ((visibleContexts (context-precedence-list *context*)))
                         (append-transitively 
			  ?self sub-concepts 
			  (lambda (sub) 
			    (unless (or (eq sub ?self)
					(system-defined-name-p sub)
                                        (not (member (context sub)      ;  TAR 1/9/95
                                                     visibleContexts)))
			      (list sub)))
			  :use-pass-counter t)))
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

  (defrelation restrictions :domain meta-thing
    :function restrictions
    :characteristics :multiple-valued)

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
    :predicate ((?instance ?concept) (has-instance-p ?concept ?instance))
 ;; ADD THIS?
 ;  :function  get-types
 ;;   but why does instance--concepts do it this way:
 ;      :function ((?i) (if (symbolp ?i)
 ;			    (get-types `',?i)                    ; TAR 12/22/93
 ;			    (get-types ?i)))
    :characteristics :multiple-valued
    )

  (defrelation isa
    :range Concept
    :predicate ((?object ?concept) 
                (typecase ?object
                  (TBOX-CONCEPT 
                   (subconcept-p ?object ?concept))
                  ((OR DB-INSTANCE CLOS-INSTANCE)       ; TAR 8/12/93
                   (has-instance-p ?concept ?object)))) )

  (defproperty user-defined
    :domain Thing
    :predicate ((?c) (not (system-defined-p ?c))) )
  (defproperty primitive
    :domain Meta-Thing
    :predicate ((?self) (primitive-p ?self)) )
  (defproperty incoherent-concept
    :domain Meta-Thing
    :predicate ((?self) (member :incoherent (attributes ?self))) )
  (defproperty single-valued
    :domain Relation
    :predicate relation-is-single-valued-p
    ;; Was: ((?self) (member :single-valued (attributes ?self)))
    )
  (defproperty closed
    :domain Meta-Thing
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

  (defrelation holds-true-2
    :domain Meta-Thing :range Thing
    :predicate concept-holds-true-p)

  (defrelation holds-true-3
    :arity 3
    :domains (Relation Thing) :range Thing
    :predicate binary-relation-holds-true-p)

  (defrelation holds-true-4
    :arity 4
    :domains (Relation Thing Thing) :range Thing
    :predicate ternary-relation-holds-true-p)

  (defrelation implies
    :function ((?c) (remove-system-named-concepts 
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
                                when (and (meta-thing-p dep)
                                          (member ?self (antecedents dep)))
                                collect dep)))
                      (cons ?self
                            (append (all-super-concepts ?self)
                                    consequentRelations
                                    (loop for rel in consequentRelations
                                         append (all-super-concepts rel)))))))))) )


  ;;
;;;;;; Propositions
  ;;

  (defconcept Proposition
    :existing-class-name Proposition)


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
  (defrelation strict-role-values
    "Given a concept and a relation, return the strict fillers of the
     corresponding role."
    :domains (Concept Relation)
    :characteristics :multiple-valued
    :function ((?concept ?relation) (get-role-strict-values ?concept ?relation)))
  (defrelation default-role-values
    "Given a concept and a relation, return the default fillers of the
     corresponding role."
    :domains (Concept Relation)
    :characteristics :multiple-valued
    :function ((?concept ?relation) (get-role-default-values ?concept ?relation)))
  (defrelation role-types
    :domains (Concept Relation) :range Concept
    :characteristics :multiple-valued
    :function ((?concept ?relation) (get-role-types ?concept ?relation)))
  (defrelation role-cardinality
    :domains (Concept Relation) :range Integer
    :is (:and role-min-cardinality role-max-cardinality)
    :function ((?concept ?relation)
               (let ((min (get-role-min-cardinality ?concept ?relation)))
                 (when (eql min (get-role-max-cardinality ?concept ?relation))
                   min))))
  (defrelation role-min-cardinality
    :domains (Concept Relation) :range Integer
    :function ((?concept ?relation) (get-role-min-cardinality ?concept ?relation)) )
  (defrelation role-max-cardinality
    :domains (Concept Relation) :range Integer
    :function ((?concept ?relation) (get-role-max-cardinality ?concept ?relation)) )


  
  ;;
;;;;;; versions of above with qualified relations
  ;;

  (defrelation qualified-role-values
      "Given an instance or concept, a relation and a qualifier,
 return the fillers of the corresponding role."
    :domains (Thing Relation Concept)
    :characteristics :multiple-valued
    :function ((?concept ?relation ?qualification)
	       (get-role-values ?concept ?relation :qualification ?qualification)) )
  (defrelation strict-qualified-role-values
      "Given a concept, a relation and a qualifier,
 return the strict fillers of the corresponding role."
    :domains (Concept Relation Concept)
    :characteristics :multiple-valued
    :function ((?concept ?relation ?qualification)
	       (get-role-strict-values ?concept ?relation :qualification ?qualification)))
  (defrelation default-qualified-role-values
      "Given a concept, a relation and a qualifier,
 return the default fillers of the corresponding role."
    :domains (Concept Relation Concept)
    :characteristics :multiple-valued
    :function ((?concept ?relation ?qualification)
	       (get-role-default-values ?concept ?relation :qualification ?qualification)))
  (defrelation qualified-role-types
      "Given a concept, a relation and a qualifier,
 return the type restriction for that relation."
    :domains (Concept Relation Concept) :range Concept
    :characteristics :multiple-valued
    :function ((?concept ?relation ?qualification)
	       (get-role-types ?concept ?relation :qualification ?qualification)))
  (defrelation qualified-role-cardinality
      "Given a concept, a relation and a qualifier,
 return the cardinality of the corresponding role.
 Note that cardinality only exists if the min and max are the same."
    :domains (Concept Relation Concept) :range Integer
    :is (:and qualified-role-min-cardinality qualified-role-max-cardinality)
    :function ((?concept ?relation ?qualification)
	       (get-role-cardinality ?concept ?relation :qualification ?qualification)))
  (defrelation qualified-role-min-cardinality
      "Given a concept, a relation and a qualifier,
 return the minimum cardinality of the corresponding role."
    :domains (Concept Relation Concept) :range Integer
    :function ((?concept ?relation ?qualification) 
	       (get-role-min-cardinality ?concept ?relation :qualification ?qualification)) )
  (defrelation qualified-role-max-cardinality
      "Given a concept, a relation and a qualifier,
 return the maximum cardinality of the corresponding role."
    :domains (Concept Relation Concept) :range Integer
    :function ((?concept ?relation ?qualification) 
	       (get-role-max-cardinality ?concept ?relation :qualification ?qualification)) )
  (defrelation qualified-role-min-value
      "Given a concept, a relation and a qualifier,
 return the minimum numeric value of the corresponding role."
    :domains (Concept Relation Concept) :range NUMBER
    :function ((?concept ?relation ?qualification)
	       (get-role-min-value ?concept ?relation :qualification ?qualification)) )
  (defrelation qualified-role-max-value
      "Given a concept, a relation and a qualifier,
 return the maximum numeric value of the corresponding role."
    :domains (Concept Relation Concept) :range NUMBER
    :function ((?concept ?relation ?qualification)
	       (get-role-max-value ?concept ?relation :qualification ?qualification)) )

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

  (defrelation identity 
   :function ((self) self)
   :characteristics (:symmetric :single-valued))

  ;;
;;;;;; Restriction related.
  ;;

  (defconcept Restriction
      :roles ((relation :function relation)
	      (qualification :function qualification)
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
      :predicate ((?self) (typep ?self 'RESTRICTION-FEATURE))
      :characteristics (:non-exported))

  (defrelation minimum 
      :characteristics (:non-exported :single-valued))
  (defrelation maximum
      :characteristics (:non-exported :single-valued))
  (defrelation qualification
      :characteristics (:non-exported :single-valued))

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

  ) ;; end "load-meta-things"


(defun load-built-in-concepts ()
  ;; Define set concepts and operators that populate the Loom built-in
  ;;    context;
  (change-context 'BUILT-IN-THEORY)

  (defrelation name :domain Thing
    :characteristics (:non-exported :single-valued :read-only))
  (defrelation concept-name :domain Meta-Thing
    :characteristics (:non-exported :single-valued :read-only))
  (defrelation relation-name :domain Meta-Thing
     :characteristics (:non-exported :single-valued :read-only))
    (defrelation background-package-name :domain context :range string
		 :characteristics (:single-valued))
  (defrelation parents :characteristics (:non-exported :multiple-valued))
  (defrelation arity :characteristics (:single-valued :read-only))
  (defrelation roles :characteristics (:multiple-valued :read-only))
  (defrelation characteristics :characteristics (:multiple-valued :read-only))
  (defrelation documentation "Documentation string for Loom objects."
	       :domain Thing
	       :range string)
  (defrelation built-in-documentation "Lisp built-in documentation"
	       :is-primitive documentation
	       :domain Meta-Thing
	       :function ((c) (typecase c
				(TBOX-RELATION (documentation (name c) 'variable))
				(TBOX-CONCEPT (documentation (name c) 'type))
				(SYMBOL (documentation c 'variable))
				(t nil))))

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
    :existing-class-name Context
    :function list-contexts)

  (defrelation parent-context :domain context :range context
               :function parent-contexts
	       :characteristics :multiple-valued)
  (defrelation child-context :domain context :range context
               :function ((context) (loop for c in (child-contexts context)
                                          when (ctxt c)         ; Don't return BOTTOM-THEORY!
					collect c))
	       :characteristics :multiple-valued)
  (defrelation ancestor-context :domain context :range context
               :function ((context) (cdr (context-precedence-list context)))
	       :characteristics :multiple-valued)
  (defrelation descendant-context :domain context :range context
               :function generate-context-subtree
	       :characteristics :multiple-valued)
  (defrelation home-context :range Context :function context)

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

  (defconcept sequence :is-primitive collection
    :existing-class-name SEQUENCE)

  (defconcept List
    :is (:and Cons-Or-Null Collection)
    :roles ((members :function identity)
;; CAN'T GENERATE ROLE ACCESSOR HERE:
;            (count :function length)
;            (length :function length) ; Can't make this a method!!
            ;; this is for Loom's use only:
            (cardinality :function length))
    :existing-class-name LIST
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
    :function (() (list-current-local-instances (loom-constant Incoherent)))    ; TAR 8/13/93
    :predicate ((?self) (let ((types (find-type&residue-features ?self)))
                          (and (consp types)
                             (member (loom-constant INCOHERENT) types)) )) )
  ;; Asserted within "update-time-line":
  (defconcept Temporal-Incoherent	; TAR 8/18/93
    :characteristics (:temporal :read-only)) ;Does :read-only do anything here?
  
  (defproperty Badly-Defined            ;  TAR 7/19/94
    :function (() (remove :bad-definition 
                          (generate-instances (loom-constant Meta-Thing))
                          :key #'system-attributes :test-not #'member))
    :predicate bad-definition-p
    :domain Meta-Thing)

  ;; Lattice of Numeric-comparison Operators

;; TO DO: REWRITE THESE TO WORK WITH SYMBOLIC-SCALARS ALSO:
;;        THEN MODIFY THEIR DOMAINS!
  
  (defrelation >= 
    :domain Number :range Number
    :characteristics (:perfect :read-only)
    :predicate >= )
  (defrelation <= :is (:inverse >=)
    :domain Number :range Number
    :predicate <=)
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
  (defrelation < :is (:inverse >)
    :domain Number :range Number
    :predicate <)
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
    :function ((?numbers) (and ?numbers (apply (function max) ?numbers))))
  (defrelation min
    :domain Collection :range Number
    :function ((?numbers) (and ?numbers (apply (function min) ?numbers))))

  (defrelation sum
    :domain Collection  :range Number
    :function ((?numbers) (and ?numbers (loop for i in ?numbers sum i))))
  (defrelation count
    :domain Collection  :range Number
;; REMOVE THIS WHEN WE RESOLVE THE PACKAGE PROBLEM WHEN count ROLES
;;    DEFINE THEIR OWN LOCAL PREDICATES (METHODS):     RMM 8/13/93
    :function ((?set) (first (retrieve ?r (cardinality ?set ?r))))
    )


  ;; Old Style Reified Relations

  (defconcept A-Reified-Relation
     :implies (:and (:at-least 1 domain)
                    (:at-least 1 range)))
  (defrelation domain)
  (defrelation range)

  ;; New Style Reified Relations
  
  (defconcept reification)
  
  (defrelation target-role :characteristics :single-valued)
  (defrelation source-role :characteristics :single-valued)
  (defrelation reification-relation :characteristics :single-valued) ; TAR 10/11/2000
  (defrelation target-case :characteristics (:single-valued :perfect))
  (defrelation source-case :characteristics (:single-valued :perfect))
  
  (defrelation reifies)
  (defrelation reified-by :is (:inverse reifies)
	       :characteristics :single-valued)
  (defrelation link-object :characteristics :non-exported)
  
  (defrelation link :arity 4 :function get-link)
  (defproperty reification-holds :domain reification ; TAR 10/11/2000
	       :predicate reification-holds)
  ) ;; end "load-built-in-concepts"

(defun load-obsolete-concepts ()
  ;; Compatibility function;
  (within-context 'BUILT-IN-THEORY

  (defrelation concept--name
    :function ((?concept) (name ?concept))
    :domain Concept :range Symbol)
  (defrelation relation--name
    :function ((?relation) (name ?relation))
    :domain Relation :range Symbol)

  (defrelation relation--domain :is domain)
  (defrelation relation--range :is range)
  (defrelation concept--instances :is instances)

  (defrelation subconcepts :is subrelations)    
  (defrelation direct-subconcepts :is direct-subrelations)
  (defrelation subconcept* :is subrelations)
  (defrelation superconcepts :is superrelations)
  (defrelation direct-superconcepts :is direct-superrelations) 
  (defrelation superconcept+ :is superrelations)
  (defrelation superconcept*
    :function ((?c) (remove-system-named-concepts 
			  (cons ?c (all-super-concepts ?c))))
    :domain Meta-Thing :range Meta-Thing
    :characteristics (:multiple-valued :read-only))

  (defrelation concept--characteristics :is characteristics)
  (defrelation concept--attributes :is characteristics)
  (defconcept named-p :is user-defined)
  (defrelation instance--type :is instance-of)
   ;; Was:     :function ((?i) (values (find-type&residue-features ?i)))
  (defrelation instance--identifier :is name)
  (defrelation instance--value-restriction :is role-types)
  (defrelation instance--min-restriction :is role-min-cardinality)
  (defrelation instance--max-restriction :is role-max-cardinality)
  (defrelation instance--concepts :is instance-of)
;;    :function ((?i) (if (symbolp ?i)
;;                    	    (get-types `',?i)   ; TAR 12/22/93 (Outwit dwimming)
;;			    (get-types ?i)))
  (defrelation instance--asserted-concepts
    :function ((?i) (get-types ?i :asserted-p t))
    :characteristics :multiple-valued)
  (defrelation instance--cached-concepts
    :function ((?i) (get-types ?i :direct-p t))
    :characteristics :multiple-valued)
  (defrelation instance--forward-chaining-type
    :function ((?i) (and (typep ?i 'LOOM::BASIC-INSTANCE)    ; TAR 9/27/93
                             (find-named-superconcepts-of-supers 
			      (list-of	; DGB 8/13/93
			       (db-type ?i)))))
    :characteristics :multiple-valued)

  ;;
;;;;;; Restriction predicates
  ;; 

  (defrelation direct-dependents :characteristics :multiple-valued) ;; override :single-valued inference

  (defrelation concept--restrictions :is restrictions)
  (defrelation restriction--concepts
    :is (:inverse concept--restrictions)
    :range Concept :domain restriction-p
    :characteristics :multiple-valued
    :function ((res) (loop for dep 
			   in (union (dependents res) (non-tbox-dependents res))
			   when (concept-p dep)
			   collect dep)))
  (defrelation restriction--relation :is relation)
  (defrelation relation--restrictions :is restrictions)
   ;; Was    :is (:inverse restriction--relation)
  (defrelation restriction--value-restriction :is value-type)
  (defrelation restriction--qualification :is qualification)
  (defrelation restriction--min :is minimum)
  (defrelation restriction--max :is maximum)
  (defconcept restriction-p :is restriction)
  (defconcept value-restriction-p :is value-restriction)
  (defconcept min-restriction-p :is min-restriction)
  (defconcept max-restriction-p :is max-restriction)

;; THESE "role" PREDICATES ARE NOW OBSOLETE BECAUSE WE HAVE RE-INVENTED ROLES:
  (defconcept Old-Role
    :is-primitive Meta-Thing
    :implies (:and (:exactly 1 role--relation)
                       (:exactly 1 role--instance)))	; RMM 5/20/92

  (defrelation has-role
    :domain Meta-Thing)
  (defrelation role--relation
    :domain Old-Role :range Relation
    :characteristics :single-valued)
  (defrelation role--instance
    :domain Old-Role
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
;;;;;; More Renaming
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

  )) ;; end "load-obsolete-concepts"


;;; Patch Loom3-0-121   5/4/99
;;; More restriction changes.

(export 'restrictions)

(defmethod restrictions ((self DB-INSTANCE))
  (asserted-features self))
(defmethod restrictions ((self INSTANCE-WITH-NEGATION))
  (asserted-features self))


;;; Patch Loom3-0-122   5/10/99
;;; Fix propagation bug with redundant value restrictions

(defun propagate-between-sub&super-restrictions (subRes superRes)
  ;; Apply the upper-bound restriction on "superRes" to "subRes", apply
  ;;    the lower-bound restriction on "subRes" to "superRes", and
  ;;    append the value restrictions in "superRes" to those in "subRes";
  ;; Optimization:  If a restriction is specialized by another one, set
  ;;    the "classified-xxx" slot to :redundant, so that no classified
  ;;    restriction is generated later for it;
  ;; CAUTION: All propagation that occurs after this function must be
  ;;    careful to maintain validity of :redundant marks;
  (when (>= (local-lower-bound subRes) (local-lower-bound superRes))
    (augment-local-lower-bound superRes (local-lower-bound subRes))
    (setf (classified-min-restriction superRes) :redundant))
  ;; propagate upper bound down:
  (when (and (integerp (local-upper-bound superRes))
	     (or (not (integerp (local-upper-bound subRes)))
		 (< (local-upper-bound superRes) (local-upper-bound subRes))))
    (augment-local-upper-bound subRes (local-upper-bound superRes))
    (setf (classified-max-restriction subRes) :redundant))
  ;; check to see if we might have induced a new role equivalence relation:
  (when (eql (local-lower-bound subRes)
             (local-upper-bound superRes))
    (cond          ; RMM 11/9/92
     ((neq (local-relation subRes) (local-relation superRes))
      (add-restriction-equivalence subRes superRes))
     ((neq (local-qualification subRes) (local-qualification superRes))
      ;; propagate qualification UP into vr if equivalence between superRes
      ;;    and qualified subres:
      (augment-local-value-restriction          ; RMM 11/9/92
       superRes (local-qualification subRes)))))
  (when (and (eql (local-lower-bound subRes)
		  (local-upper-bound superRes))
	     (neq (local-relation subRes) (local-relation superRes)))
    (add-restriction-equivalence subRes superRes))
  ;; propagate role fillers up:
  (when (local-role-fillers subRes)
    (let ((noSuperFillersP (null (local-role-fillers superRes))))
      (loop for filler in (local-role-fillers subRes)
	   do (augment-local-role-fillers superRes filler))
      (when noSuperFillersP
	(setf (classified-filled-by superRes) :redundant))))
  ;; propagate non role fillers down:
  (when (local-non-role-fillers superRes)
    (let ((noSubFillersP (null (local-non-role-fillers subRes))))
      (loop for filler in (local-non-role-fillers superRes)
	   do (augment-local-non-role-fillers subRes filler))
      (when noSubFillersP
	(setf (classified-filled-by subRes) :redundant))))
  ;; propagate value restriction(s) down:
  (when (local-value-restrictions superRes)
    (when (and (classified-value-restriction subRes)
	       (neq (classified-value-restriction subRes) :redundant)
	       (classified-value-restriction superRes))
      (when (subconcept-p (car (local-value-restrictions superRes))
			  (car (local-value-restrictions subRes)))
	(setf (classified-value-restriction subRes) :redundant)
	(return-from propagate-between-sub&super-restrictions nil))
      (when (subconcept-p (car (local-value-restrictions subRes))
			  (car (local-value-restrictions superRes)))
	(return-from propagate-between-sub&super-restrictions nil)))
    (let ((noSubVrP (null (local-value-restrictions subRes))))
      (loop for vr in (local-value-restrictions superRes)
	   do (augment-local-value-restriction subRes vr))
      (when noSubVrP
	(setf (classified-value-restriction subRes) :redundant)))) )

;;; Patch Loom3-0-123   5/13/99
;;; Improved response of role types with :raw-p = t

;;; Patch Loom3-0-124   5/27/99
;;; Make automatic advancement of state controlled by a feature.

(defparameter *possible-features*
    (sort (list :open-world :closed-world :approximate-open-intervals
		:prefer-clos-instances
		:disable-classifier :disable-completion
		:automatically-advance-state
	     ;; *loom-dialogue-features*:
		:emit-classify-dots
		:long-print-names :allow-duplicate-creates
		:ask-for-concept-names :ask-for-names-immediately
		:dont-name-system-defined-concepts :warn-about-syntax-corrections
		:warn-on-nonprimitive-clos-classes :warn-on-redefinition
		:suppress-diehard-output
		:emit-match-stars :warn-on-slot-overflow
	    ;; *loom-features*:
		:automatic-clos-classes
		:push-down-primitive-restrictions
		:domain-implies-role :load-obsolete-concepts
		:dont-dwimmify-keywords :compile-predicates-on-demand
            ;; *loom-match-features*
		:clip-roles :clip-types :display-match-changes
		)
	  #'string< :key #'symbol-name))       ; TAR 10/11/95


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
         (:automatically-advance-state
	  (setq *automatically-advance-state-p* t))
         (:approximate-open-intervals (setq *approximate-open-intervals-p* t))
	 ;; *loom-features*
	 (( :automatic-clos-classes
            :make-roles-single-valued
	   :push-down-primitive-restrictions
	   :domain-implies-role
           :load-obsolete-concepts
           :dont-dwimmify-keywords
           :compile-predicates-on-demand)
	  (pushnew f *loom-features*))
	 ;; *loom-dialogue-features*:
	 ((:emit-classify-dots :ask-about-conjuction-concepts
	   :long-print-names :allow-duplicate-creates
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
         (:prefer-clos-instances (setq *prefer-clos-instances-p* nil))
	 (:closed-world (setq *global-closed-world-p* nil))
	 (:open-world (setq *global-closed-world-p* t))
	 (:automatically-advance-state
	  (setq *automatically-advance-state-p* nil))
         (:approximate-open-intervals (setq *approximate-open-intervals-p* nil))
	 ;; *loom-features*:
	 (( :automatic-clos-classes
            :make-roles-single-valued
            :push-down-primitive-restrictions
	   :domain-implies-role :load-obsolete-concepts :dont-dwimmify-keywords
           :compile-predicates-on-demand)
	  (delf *loom-features* f))
	 ;; *loom-dialogue-features*:
	 (( :emit-classify-dots :ask-about-conjuction-concepts
	   :long-print-names :allow-duplicate-creates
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
  (apply #'unset-features (list-features :dont-display-p t))
  (set-features :open-world :approximate-open-intervals
		:emit-classify-dots
		:warn-about-syntax-corrections
		:automatic-clos-classes :warn-on-nonprimitive-clos-classes
		:automatically-advance-state
		:make-roles-single-valued ; RMM 5/6/95
 ;              :load-obsolete-concepts   ; RMM 5/16/95
		:emit-match-stars :warn-on-slot-overflow :clip-roles
		:display-match-changes)
  (list-features :dont-display-p t) )

(defun list-features (&key dont-display-p return-possible-features-p)
  ;; Display a list of features currently enabled (set), and another
  ;;    list of all possible features;
  ;; Return a list of currently enabled features (and optionally also
  ;;    a list of all possible features);
  (let ((features (sort (nconc
			 (when *prefer-clos-instances-p*
			   (list :prefer-clos-instances)) ;;RMM 8/12/92
			 (if *global-closed-world-p*
			     (list :closed-world)
			     (list :open-world))
			 (when *approximate-open-intervals-p*
			   (list :approximate-open-intervals))
			 (when *automatically-advance-state-p*
			   (list :automatically-advance-state))
			 (copy-list *loom-dialogue-features*)
			 (copy-list *loom-match-features*)
			 (copy-list *loom-features*))
			#'string< :key #'symbol-name)))
    (unless dont-display-p
      (inform "~%Possible features:")
      (pprint *possible-features* *trace-output*)
      (inform "~%Current features:"))
    (if return-possible-features-p
      (values features *possible-features*)       ; 10/11/95  tar
      features) ))

;;; Patch Loom3-0-125   5/27/99
;;; Fix up a problem with some complicated relations and base-relations.

(defun complete-restricted-relation (self)
  ;; Situation: "self" is a binary-relation that is either a pure
  ;;    conjunction, or a relation with a defined domain or range
  ;;    restriction more specific than any inherited domain or range
  ;;    restrictions;
  ;; Condition slots that cache the list of base relations
  ;;    and that note the existence of more restrictive domain or 
  ;;    range definitions;
  (let ((baseRelations (most-specific-concepts
			 (loop for super in (all-super-concepts self)
			     when (or (primitive-p super)
				      (defined-as super)
				      (computed-features super); TAR 5/27/99
				      )
			      collect super)))
	(definedDomain (defined-domain self))
	(definedRange (defined-range self))
	(mostSpecificInheritedDomain *Thing*)
	(mostSpecificInheritedRange *Thing*)
	baseRelDomain baseRelRange)
    (setf (base-relations self) baseRelations)
    ;; compute most specific inherited defined domain and defined range:
    (loop for baseRel in baseRelations
	 do
	 (when (and definedDomain
		    (setq baseRelDomain (defined-domain baseRel))
		    (subconcept-p baseRelDomain mostSpecificInheritedDomain))
	   (setq mostSpecificInheritedDomain baseRelDomain))
	 (when (and definedRange
		    (setq baseRelRange (defined-range baseRel))
		    (subconcept-p baseRelRange mostSpecificInheritedRange))
	   (setq mostSpecificInheritedRange baseRelRange)))
    (when (and definedDomain
	       (neq definedDomain mostSpecificInheritedDomain))
      (setf (more-restrictive-defined-domain self) definedDomain))
    (when (and definedRange
	       (neq definedRange mostSpecificInheritedRange))
      (setf (more-restrictive-defined-range self) definedRange)
      ;; THIS IS A FUNNY PLACE TO PUT THIS CODE.  TRY PUTTING IT INTO
      ;;    "BINARY-RELATION.help-seal-one-concept":
      (when (and (member :closed-world (attributes self))
		 (not (or (concept-is-closed-p definedRange)
			  (compute-concept-is-closed-p definedRange))))
	(delf (attributes self) :closed-world)
	(complain "~%Warning -- removing :closed-world attribute from relation ~S~%   ~
                   because its defined range ~S is an open world concept."
		(generate-external-reference self)
		(generate-external-reference definedRange)))) ))

;;; Patch Loom3-0-126   5/28/99
;;; Make VR retraction only affect classified instances!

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
  (let ((cumulativeValueRestrictions 
         (copy-list (cumulative-value-restrictions instance)))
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
	     when (classified-instance-p filler)
	      do (retract-conjunct filler concept :strict)))
    (setf (cumulative-value-restrictions instance)
	  *survivingValueRestrictions*)
    (setf (strict-cumulative-value-restrictions instance)
	  *survivingValueRestrictions*)
    (setf (strict-max-restrictions instance)
      *survivingMaxRestrictions*) ))

;;; Patch Loom3-0-127   6/4/99
;;; Fix 2 bugs in history mechanism, one triggered by multi-parent contexts.

(defun link-in-new-history-instance (self newHistory oldHistory)
  ;; Do the link and time setup for new history instances;
  (setf (time-point newHistory) (1- *agent-time*))
  (when oldHistory
    (cond ((consp (next-instance oldHistory))
	   ;; remove "self" from "(next-instance oldHistory)"
	   ;;   and put  "newHistory" in its place:
	   ;; Note: CAN'T BE DESTRUCTIVE with contexts!
	   (setf (next-instance oldHistory) ;  TAR 2/9/94
	     (cons newHistory (remove self 
				      (next-instance oldHistory)))))
	  ((typep oldHistory 'NON-EXISTENT-INSTANCE) ;  TAR 6/4/99
	   (setf (next-instance oldHistory) (list newHistory)))
	  (t 
	   (setf (next-instance oldHistory) newHistory)))
    (setf (previous-instance newHistory) oldHistory))
  (setf (next-instance newHistory) self)
  (setf (previous-instance self) newHistory)
  (push newHistory *list-of-*agent-time*-histories*) )

;;; Patch Loom3-0-128   6/8/99
;;; Add guard clause.  Added function THE-ROLE for compatibility with Loom 4.0

(defun eliminate-merging-concept (mergingConcept intoConcept)
  ;; Helping function for "merge-concepts";
  ;; Eliminate all traces of "mergingConcept" -- its dependent
  ;;    and depend-on links get reset, and it gets reclaimed; 
  ;; Optimization: If "mergingConcept" has no dependents, or if it has
  ;;    one dependent which is marked :being-classified, then we don't
  ;;    have to worry about redefining dependents;
  (let* ((dependents (dependents mergingConcept))
	 (nonTBoxDependents (non-tbox-dependents mergingConcept))
	 (firstDependent (car dependents)))
    ;; mark "mergingConcept" as being discarded by a merge;
    ;; The merged-into-concept pointer gets preserved during revision:
    (addf (system-attributes mergingConcept) :discarded-by-merge)
    ;; save pointer to where it merged inside of "mergingConcept":
    (setf (merged-into-concept mergingConcept) intoConcept)
    ;; help concepts pointing to "mergingConcept" know when its time to classify:
    (setf (classified-p mergingConcept) t)
    (cond
      ((or nonTBoxDependents
	   (and dependents
		(or (cdr dependents)
		    (not (member :being-classified (system-attributes firstDependent))))))
       ;; setting merging concept's source definitions to nil, followed by
       ;;    an "initiate-revise-subgraph" call, effectively removes that object
       ;;    from all dependency links
       (setf (source-definitions mergingConcept) nil)
       (setf (name mergingConcept) nil)
       (when (typep mergingConcept 'BINARY-RELATION)	; avoid unclassifying the
	 (setf (inverse mergingConcept) nil))	;    inverse relation
       ;; force revision of all dependents of "mergingConcept", and then
       ;;    revise "mergingConcept" to eliminate all pointers to it
       (unclassify-one-concept mergingConcept)
       (initiate-revise-subgraph mergingConcept)
       ;; force revision of any stragglers not caught by "initiate-revise-subgraph"
       ;;    (only happens if they were previously unclassified);
       (loop for dep in dependents
	    when (typep dep 'TBOX-CONCEPT)	; TAR 6/8/99
	    do (revise-one-concept dep))
       ;; force revision of any stragglers not caught by "initiate-uncomplete-subgraph"
       ;;    (happens if they were previously uncompleted):
       (loop for dep in nonTBoxDependents
	    when (typep dep 'TBOX-CONCEPT)	; DGB 8/10/90
	    do (uncomplete-sublattice dep))
       (reclaim-classifiable-object mergingConcept))
      (t
       ;; REWRITE THIS TO COMPLETELY GARBAGE COLLECT THE DISCARDED CONCEPT:
       ;;    BEFORE CALLING "reclaim-classifiable-object", WE HAVE TO INSURE THAT
       ;;    ALL POINTERS TO "mergingConcept" HAVE BEEN ELIMINATED, SINCE WE DIDN'T
       ;;    DO ANY REVISION;
       ;; QUESTION: I FORGET WHY WE DON'T CALL RECLAIM HERE???:
       ;; remove dependent pointers of depend-ons of mergingConcept
       (loop for dep in (depend-ons mergingConcept)
	    do (delf (dependents dep) mergingConcept))
       ;; ELIMINATE THESE CALLS WHEN THIS GETS REWRITTEN:
       (delf *top-level-unclassified-concepts* mergingConcept)
       (delf *top-level-uncompleted-concepts* mergingConcept)
       (delf *top-level-unsealed-concepts* mergingConcept)    
       ))
    ;; pull "mergingConcept" off before it merges with THING:
    (delf (system-attributes intoConcept) :merge-target)) )

(defun the-role (concept relation)
  (get-role concept relation))

(export 'the-role)


;;; Patch Loom3-0-129   6/8/99
;;; Fix longstanding partition bug with redefinitions.

(defun undefine-partition-memberships (self)
  ;; Remove the links between "self" and the partitions of which it
  ;;    is a member;
  (loop for (partition . nil) in (partition-memberships self)
        do (delf (partition-members partition) self))
  (setf (partition-memberships self) nil) )

(defun undefine-partition-memberships-new (self partition)
  ;; Remove the links between "self" and the "partition"
  (remove-partition-membership self partition)
  ;; Then undo the inheritance of the partition memberships!
  (loop for sc in (sub-concepts self)
      do (undefine-partition-memberships-new sc partition)) )

(defun undefine-one-partition (self partition)
  ;; Remove "partition" from "*partition-table*", and clear the
  ;;    hash entry for the partition's name if there are no other
  ;;    partitions having the same name (in other knowledge bases);
  (loop for mem in (partition-members partition)
       do (undefine-partition-memberships-new mem partition))
  (let* ((partitionName (partition-name partition))
	 (entry (gethash partitionName *partition-table*)))
    (if (cddr entry)
	(setf (gethash partitionName *partition-table*) 
	      (delf entry partition))
	(remhash partitionName *partition-table*)))
  (delf (partitions self) partition)
  (discard-partition partition) )

(defun remove-partition-membership (self partition)
  ;; If "self" has a local membership in "partition", remove it.
  (let ((matchingMembership (assoc partition (partition-memberships self))))
    (when matchingMembership
      (delf (partition-memberships self) matchingMembership)) ))


(defun condition-one-computed-feature (sourceFeature context)
  ;; Helping function for "condition-computed-features";
  ;; Perform validation on the definition in "sourceFeature";
  ;; Return an object representing the computed feature "sourceFeature";
  ;; Note: Creation of a compilable query must be deferred until the
  ;;    network is sealed, so that relations referenced within the
  ;;    query will already have been sealed;
  ;; I DON'T THINK THIS NEXT NOTE IS TRUE:
  ;; Note: The slots "source-function" and "source-predicate" are used
  ;;    only for features attached to unary concepts;
  ;; TO DO: WE DON'T YET LINK THE SLOT "consequent-concept" TO ANYTHING;
  (when (atom sourceFeature)            ; must be a :satisfies feature  RMM 1/28/94
    (return-from condition-one-computed-feature sourceFeature))
  (let* ((featureType (car sourceFeature))
	 (parameters&body (cdr sourceFeature))
	 (newFeature
	   (make-loom-instance
	     'COMPUTED-FEATURE
	     :parameters&body (if (listp (car parameters&body))
				  parameters&body
				  `((,(car parameters&body))
				    ,@(cdr parameters&body)))
	     :context-of-feature (or context *context*)))
	 conceptReferences)
    (setf (feature-type newFeature) featureType)
    (case featureType
      (:satisfies 
       (setq conceptReferences
	     (collect-concepts-referenced-in-query 
	       (cadr parameters&body)
	       (context-of-feature newFeature)
	       :predicate-p t
	       ))
       ;; note: the new feature is a TBox 
       (setf (concept-references newFeature) conceptReferences)
       (loop for ref in conceptReferences
	    do (addf (dependents ref) newFeature)))
      (:function
       (when (null (cdr (first parameters&body)))
	 (setf (source-function newFeature) `(lambda ,@parameters&body))))
      (:predicate
       (when (null (cddr (first parameters&body)))
	 (setf (source-predicate newFeature) `(lambda ,@parameters&body)))))
    newFeature ))


;;; Patch Loom3-0-130   6/16/99
;;; Make copy-instance requeue instances and also potentially advance time.
;;; Make context definitions advance time in parents.
;;; Patch Loom3-0-131   6/18/99
;;; Improved patch 131

(defun copy-instance (instance &key identifier copy-into join-worlds-p context kb add-suffix-p)
  "Create an (unmatched) instance containing assertions equivalent to those
   found in the instance `instance'.  The identifier of the new instance
   will be system-generated unless it is indicated by `identifier'."
  ;; "join-worlds-p" indicates that the "join-worlds" function is performing
  ;;    a copy into, and that special parameters are to be passed to
  ;;    "copy-role-fillers";
  ;; TO DO:  MAKE THIS WORK FOR LITE AND CLOS INSTANCES AS WELL;
  (obsolete-argument copy-instance kb context #'get-context-from-kb)
  (unless (classified-instance-p instance)         ; TAR 9/9/93
    (grumble "Copy-instance only works for CLASSIFIED-INSTANCES.~%~
              The instance ~A is not of that type." instance)
    (return-from copy-instance nil))
  (when (and copy-into (not (classified-instance-p copy-into)))	; TAR 9/9/93
    (grumble "Copy-instance only works for CLASSIFIED-INSTANCES.~%~
              The target instance ~A is not of that type." copy-into)
    (return-from copy-instance nil))
  (let* ((assertedType 
	   (loop for entry in (conjuncts-table instance)
		when (assertion-p (cdr entry))
		collect (car entry)))
	 ;; TO DO: REWORK LOGIC HERE AFTER PRIMARY CONCEPTS HAVE
	 ;;    BEEN IMPLEMENTED:
	 (copy (or copy-into
		   (create identifier (intrinsic-concept)
                           :creation-policy :classified-instance        ; TAR 9/9/93
			   :context context :add-suffix-p add-suffix-p))))
    (loop for c in assertedType
	 do (assert-conjunct copy c :assertion))
    
    (if join-worlds-p
	(copy-role-fillers instance copy t :phantoms)
	(copy-role-fillers instance copy nil nil))
    ;; DOES THIS CODE WORK BOTH FOR COPYING CLASSIFIED AND LOCAL RESTRICTIONS???:
    (loop for f in (asserted-features instance)
	 do (push f (asserted-features copy)))
    (post-non-analyzable-modified-instance copy :assertion (default-mode-p))
    (when *automatically-advance-state-p*
      (new-time-point))
    copy ))

(defun define-context (name typeOfContext parentContexts 
                            &key creation-policy
                                 open-closed-mode
                                 monotonic-p)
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
  (when (null typeOfContext)
    (setq typeOfContext :workspace))
  (let (newCxt				; TAR 3/10/97  Moved value setting down.
	(allParentsClosedP t)
	preexistingContextP)
    (setq parentContexts                ;  TAR 3/1/94
          (loop for parentName in parentContexts
                as parent = (find-context parentName)
                when parent
                  collect parent
                  and do (when (eq (open-closed-mode parent) :open)
                           (setq allParentsClosedP nil))
		      (within-context parent
			(new-time-point))
                  else do 
                  (grumble "Can't inherit context ~S while defining context ~S~%~
                             because ~S is undefined.  Abandoning definition of ~S."
                            parentName name parentName name)
                  (return-from define-context nil)))
    (setq newCxt (or (find-preexisting-but-compatible-context
                      name typeOfContext parentContexts)
                     (make-instance 
		      (case typeOfContext
			(:theory 'THEORY-CONTEXT)
			(:island 'ISLAND-CONTEXT)
			(otherwise 'WORKSPACE-CONTEXT)))))
    (cond
     ((eq newCxt :exit)
      (return-from define-context nil))
     ((not (symbolp name))
      (grumble "Illegal context name ~A.  Context names must be symbols." name)
      (return-from define-context nil)))
    (cond ((null open-closed-mode)
           (setq open-closed-mode
                 (if parentContexts
                   (if allParentsClosedP :closed :open)
                   (if *global-closed-world-p* :closed :open))))
          ((not (or (eq open-closed-mode :closed) (eq open-closed-mode :open)))
           (complain "OPEN-CLOSED-MODE should be one of NIL, :OPEN or :CLOSED.~%~
                      Setting it to ~A in context ~A"
                     name (setq open-closed-mode 
                                (if parentContexts
                                  (if allParentsClosedP :closed :open)
                                  (if *global-closed-world-p* :closed :open))))))

    (setq preexistingContextP (type-of-context newCxt))
    (setf (type-of-context newCxt) typeOfContext)
    ;; assign parameters common to defining and REdefining a context:
    (setf (instantiation-class newCxt)
          (compute-instantiation-class newCxt creation-policy))
    (setf (open-closed-mode newCxt) open-closed-mode)
    (setf (monotonic-mode-p newCxt) monotonic-p)
    ;; exit if its a preexisting context:
    (when preexistingContextP
      (return-from define-context newCxt))
    (setf (name newCxt) name)
    ;; assign its parents (which have been turned into contexts at this point)
    (setf (parent-contexts newCxt) parentContexts)
    ;; THIS IS MESSED UP -- IT APPARENTLY WAS NEVER EXECUTED IN 2.0:
    ;    (when (eval-concept-id 'CONTEXT)       ; add to the extension of "Context";
    ;      ;; note: conditionalized here to assist bootstrapping
    ;      (add-to-local-instances (eval-concept-id 'CONTEXT) newCxt))       
    ;; finish the initialization
    (unless (initialize-context newCxt)
      (destroy-context newCxt)
      (return-from define-context nil))
    (when (theory-p newCxt)
      (relink-bottom-theory))
    newCxt ))

;;; Patch Loom3-0-132  6/21/99
;;; Property Lossage.


(defun condition-implied-property-domain (property)
  ;; Conjoin all local and inherited implied-domain constraints
  ;;     to produce the implied-domain implied by all of them;
  ;; Assign the new implied-domain to "(implied-domain property)"
  (declare (special *definitionHasChanged*))
  (let ((impliedDomain (implied-domain property))
	domainConcepts sourceConcepts conjunctionConcept)
    (setq domainConcepts
	  (loop for super in (conjuncts property)
	      when (property-p super)	; TAR 6/21/99
	      collect (implied-domain super)))
    (if (consp impliedDomain)
	(push impliedDomain sourceConcepts)
	(pushnew impliedDomain domainConcepts))
    (delf domainConcepts nil) 
    (setq conjunctionConcept
	  (touch-conjunction-concept
	    domainConcepts :source-terms sourceConcepts))
    ;; point implied-domain at conjunctionConcept, or the concept it implies
    (let ((newDomain (consequent-concept conjunctionConcept)))
      (setf (implied-domain property) newDomain)
      (when (neq newDomain impliedDomain)
	(addf (non-tbox-dependents newDomain) property))
      newDomain) ))


;;; Patch Loom3-0-133  6/22/99
;;; Fix some set printing and definition problems

(defun generate-set-feature-description (setFeature)
  (if (eq (members setFeature) :infinite-set)
    (case (name (defining-concept setFeature))
      (THING "AllThings")
      (CONSTANT "AllConstants")
      (NUMBER "AllNumbers")
      (INTEGER "AllIntegers")
      (SYMBOL "AllSymbols")
      (STRING "AllStrings")
      ((NIL) "All???")
      (otherwise
       (format nil "All~:(~A~)" (name (defining-concept setFeature)))))
    (generate-set-definition-string setFeature)) )


(defun find-base-set-in-source-feature (feature)
  ;; Helping function for "compute-base-set";
  ;; Return a base set for "feature" if one exists;
   (flet ((concept--base-set (concept)          	; tar 10/30/96
            (let ((definedSetFeature (defined-set-feature concept)))
	      (and definedSetFeature (base-set definedSetFeature)))))
    (let (baseSet)
      (if (atom feature)
	  (typecase feature
	    (NUMBER (concept--base-set (loom-constant NUMBER)))
	    #+:measures
	    (MS:DIM-NUMBER
	     (concept--base-set (loom-constant MEASURE)))
	    (SET-FEATURE (base-set feature))
	    (UNARY-CONCEPT (concept--base-set feature))
	    (otherwise (concept--base-set (intrinsic-concept feature))))
	  (case (first feature)
	    ((:through :interval++ :interval+- :interval-+ :interval--)
	     (cond ((or (numberp (second feature))
			(numberp (third feature)))
		    (concept--base-set (loom-constant NUMBER)))
		   #+:measures
		   ((or (ms:dim-number-p (second feature))
			(ms:dim-number-p (third feature)))
		    (concept--base-set (loom-constant MEASURE)))
		   (t nil)))
	    (:one-of
	     (let ((lcg (least-common-generalization 
			 (loop for item in (rest feature)
			     collect (intrinsic-concept item)))))
	       (when lcg
		 (concept--base-set lcg))))   ; Was: NIL  ; TAR 4/16/98
	    (:and
	     (loop for ftr in (rest feature)
		  while (null baseSet)
		  do (setq baseSet (find-base-set-in-source-feature ftr)))
	     baseSet)
	    (:or (least-common-generalization 
		  (loop for item in (rest feature)
		      when (find-base-set-in-source-feature item)
		      collect it)))
	    (:not
	     (find-base-set-in-source-feature (second feature))))) )))

(defun compute-value-restriction-from-comparator (predicateName range constant)
  ;; Helping function for "convert-comparison-to-local-restriction";
  ;; Compute the value restriction corresponding to "predicateName"
  ;;    and "constant";
  ;; "range" is used to locate the base set that defines the meaning of
  ;;    "constant";
  (when (or (null range)
	    (eq range *Thing*)
	    (not (subconcept-p range (loom-constant NUMBER))))
    (setq range (loom-constant NUMBER)))
  (when (not (defined-set-feature range))
    (conditioning-error "The predicate ~S can only be applied to members of~
                           sets or intervals,~%   while ~S has type ~S"
			predicateName constant (name range)))
  (let ((baseSet (base-set (defined-set-feature range))))
    (ecase predicateName
      (= `(:one-of ,constant))
      (>= `(:through ,constant
		     ,(compute-interval-maximum baseSet nil)))
      (> `(:through ,(compute-successor-in-interval baseSet constant)
		    ,(compute-interval-maximum baseSet nil)))
      (<= `(:through ,(compute-interval-minimum baseSet nil)
		     ,constant))
      (< `(:through ,(compute-interval-minimum baseSet nil)
		    ,(compute-predecessor-in-interval baseSet constant)))
      (/= `(:or ,(compute-value-restriction-from-comparator
		   '< range constant)
		,(compute-value-restriction-from-comparator
                  '> range constant)))) ))


;;; Patch Loom3-0-134  6/28/99
;;; Update patch 97 for more property issues.  Make forward references to
;;;    properties work.

(defun redefine-concept (newDefinition conceptOrRelation &key restoring-previous-defn)
  ;; Create a new concept, or redefine an old one;
  ;; If the classifier is enabled, classify it as well.
  ;; If the parse was bad and an old definition of the concept
  ;;    exists, restore that definition.
  ;; Note: We push the symbol "CHOKE-ON-THIS" onto the list of unclassified
  ;;    concepts to disable completion;
  (setq newDefinition
	(extract-documentation-string newDefinition conceptOrRelation))
  (let (oldConcept)  ; DGB 6/15/94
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
         (delf *top-level-unclassified-concepts* 'CHOKE-ON-THIS :count 1)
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
         (delf *top-level-unclassified-concepts* 'CHOKE-ON-THIS :count 1)
	 (return-from redefine-concept nil))
       (if (and (undefined-p concept)
		(not (classified-p concept)))
	   (progn
	     (empty-concept concept :conjuncts :primitive 
			    :characteristics :system-characteristics)
	     (when (and (eq conceptOrRelation :property); TAR 6/28/99
			(not (property-p concept)))
	       ;; We encountered a forward reference and incorrectly guessed that
	       ;;  this should have been a concept.  Change it to a property:
	       (change-class concept 'UNARY-RELATION))
	     (setf (source-definitions concept) (list newDefinition))
	     (setf (parsed-expressions concept) nil)
	     (parse-source-definitions concept)) 
	   (setq concept
		 (redefine-concept-with-old-definition
		   concept newDefinition conceptOrRelation restoring-previous-defn)))))
       ;; record source file:                   ; moved from above DGB 11/9/92
       (let ((name (name concept)))
	 (when name
           (record-definition-file name conceptOrRelation)))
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


;;; Patch Loom3-0-135  6/29/99
;;; Make this work with non-classified instances as fillers.

(defun copy-inverses-of-phantom-fillers (phantomFillerPairs fromInstance intoInstance)
  ;; Helping function for "copy-role-fillers";
  ;; For each entry in "phantomFillerPairs", when a corresponding filler
  ;;    points to "fromInstance" (in the current world), assert that
  ;;    "intoInstance" is a filler of the inverse role;
  ;; Called by "replace-skolem-by-constant" and "copy-role-fillers";
  (loop for (phantomInverse . fillers) in phantomFillerPairs
      as mainRole = (inverse-of-phantom phantomInverse)
      do (loop for filler in fillers
	     as supportRec = (when (classified-instance-p filler)
			       (cdr (assoc mainRole (role-fillers-table filler))))
	     when supportRec
	     do (when (member fromInstance (asserted-fillers supportRec))
		  (assert-role-filler filler mainRole intoInstance :assertion))
		(when (member fromInstance (strict-fillers supportRec))
		  (assert-role-filler filler mainRole intoInstance :strict))
		(when (member fromInstance (default-fillers supportRec))
		  (assert-role-filler filler mainRole intoInstance :default))
	     else
	     do (assert-role-filler filler mainRole intoInstance :assertion))) )

;;; Patch Loom3-0-136  7/6/99
;;; Fix gratuitous creation of subconcepts of INCOHERENT during vR propagation


(defun propagate-value-restriction-to-qualification (localRestriction)
  ;; Called by "propagate-using-value-restrictions";
  ;; The qualification on "localRestriction" is null, or does not specialize
  ;;    its value restriction;
  ;; Find or create a new restriction with a more specific qualification,
  ;;    and propagate the lower bound and non-fillers to the more
  ;;    specific local restriction;
  ;; Optimization: Qualifications must be concepts, not set features.  If
  ;;    we generate a new concept for a set feature, replace the value
  ;;    restriction with the new concept (otherwise LOOM thrashes for a while);
  (let* ((qualification (local-qualification localRestriction))
	 (vR (local-value-restrictions localRestriction))
	 newQualification otherRestriction)
    (when (typep vR 'SET-FEATURE)
      (setq vR (touch-set-concept vR))
      (setf (local-value-restrictions localRestriction) vR))
    ;; If the value restriction is incoherent, just set the qualification to
    ;;   be the same, instead of creating a new subconcept of INCOHERENT. ; TAR 7/6/99
    (setq newQualification
	  (if (and qualification (neq vR (loom-constant INCOHERENT))) ; TAR 7/6/99
	      (touch-conjunction-concept 
		(list qualification vR))
	      vR))
    (setq otherRestriction
	  (find-or-create-during-restriction-propagation
	    (local-relation localRestriction) newQualification))
    (augment-local-lower-bound
      otherRestriction
      (local-lower-bound localRestriction))
    (loop for f in (local-non-role-fillers localRestriction)
	 do (augment-local-non-role-fillers
	      otherRestriction f)) ))


;;; Patch Loom3-0-137  7/6/99
;;; More property-related fixes.  This time to the classification of properties.

;; Allows asking non-Property supers of a property for their domain:
(defmethod defined-domain ((self UNARY-ENTITY)) nil)		; TAR 7/6/99

(defclass UNARY-RELATION (UNARY-ENTITY)
  ((concept-or-relation :allocation :class :initform :property)	;was :concept TAR 7/6/99
   (implied-domain :range UNARY-ENTITY)
   (defined-domain :range UNARY-ENTITY :allocation :dynamic)    ; TAR 7/6/99
   (more-restrictive-defined-domain :range UNARY-ENTITY :allocation :dynamic); TAR 7/6/99
   ))

(defun complete-restricted-unary-relation (self)                ; TAR 7/6/99
  ;; Situation: "self" is a unary-relation that is either a pure
  ;;    conjunction, or a relation with a defined domain
  ;;    restriction more specific than any inherited domain
  ;;    restrictions;
  ;; Condition slot that notes the existence of more restrictive
  ;;     domain definition;
  (let ((baseRelations (most-specific-concepts
			 (loop for super in (all-super-concepts self)
			     when (and (property-p super)
				       (or (primitive-p super)
					   (defined-as super)
					   (computed-features super) ; TAR 5/27/99
					   ))
			     collect super)))
	(definedDomain (defined-domain self))
	(mostSpecificInheritedDomain *Thing*)
	baseRelDomain)
    ;; compute most specific inherited defined domain and defined range:
    (loop for baseRel in baseRelations
	 do
	 (when (and definedDomain
		    (setq baseRelDomain (defined-domain baseRel))
		    (subconcept-p baseRelDomain mostSpecificInheritedDomain))
	   (setq mostSpecificInheritedDomain baseRelDomain)))
    (when (and definedDomain
	       (neq definedDomain mostSpecificInheritedDomain))
      (setf (more-restrictive-defined-domain self) definedDomain)) ))

(defun generate-annotations-clause-with-objects (self &key augment-p)
  ;; Called by "generate-annotations-clause" and "generate-frame-definition";
  ;; Return a list containing an :annotations clause for "self" that contains
  ;;    concept objects rather than their names;
  (let ((assertedConjuncts nil)
        (assertedRoleClauses nil)
        (sourceClauses nil))
    (if augment-p
      ;; generate from currently asserted or matched roles and conjuncts:
      (progn
        (setq assertedConjuncts 
              (remove-members '(CONCEPT RELATION PROPERTY META-THING) ; TAR 7/6/99
			      (dynamically-asserted-conjuncts self)
			      :key #'name))
        (setq assertedRoleClauses
              (generate-asserted-role-names&values self)))
      ;; generate from original source definition:
      (setq sourceClauses (collect-source-annotations self)))
    (when (or assertedConjuncts assertedRoleClauses sourceClauses)
      `(:annotations (,@assertedConjuncts
		      ,@assertedRoleClauses
                      ,@sourceClauses))) ))

;; Generate-definition-clause (UNARY-ENTITY) patched above #115

(defmethod incorporate-feature ((self UNARY-ENTITY) oldFeature context)
  ;; Possibly transform "oldFeature", and then add it to "self" as
  ;;    determined by "context";
  (flet ((evaluate-instance-refs-in-feature (oldFeature)
	   ;; kludge to detect coersion when instances must be quoted:
	   (if (loop for c in (conjuncts self)
		   thereis (subconcept-p c (loom-constant CONSTANT)))
	       (let ((*domainOfInstances* (loom-constant CONSTANT)))
		 (declare (special *domainOfInstances*))
		 (evaluate-instance-references-in-set-expression oldFeature))
	     (evaluate-instance-references-in-set-expression oldFeature)))
	 (term-or-conjunction-of-terms (newDomain oldDomains)
	   (cond
            ((null oldDomains)
             newDomain)
            ((atom oldDomains)
             (if (eq oldDomains *thing*) newDomain `(:and ,newDomain ,oldDomains)))
	    ((eq (first oldDomains) :and)
	     `(:and ,newDomain ,@(rest oldDomains)))
            (t ;; "oldDomains" is an :and'ed list of domains
	     `(:and ,newDomain ,oldDomains)))) )
  (let (newFeature)
    (case (first oldFeature)
      ((:relates :not-relates :exists :not-exists)
       (setq newFeature (evaluate-comparison-subexpressions oldFeature self context))
       (ecase context
	 (:definition
	  (addf (comparisons self) newFeature))
	 (:implies
	  (addf (implied-comparisons self) newFeature))
	 (:defaults
	  (addf (default-features self) newFeature))))
      ((:satisfies :predicate)
       (setq newFeature oldFeature)
       (ecase context
	 (:definition
	  (addf (computed-features self) newFeature))
	 (:implies
	  (addf (implied-computed-features self) newFeature))))
      (:function
       (conditioning-error "Concept expression may not contain :function clause~%   ~
                            Use a set expression instead"))
      ((:one-of :through :or :not)
       (setq newFeature (evaluate-instance-refs-in-feature oldFeature))
       (ecase context
	 (:definition
	  (push newFeature (defined-set-feature self)))
	 (:implies
	  (push newFeature (implied-set-feature self)))))
      (:the-ordered-set
       (setq newFeature (evaluate-instance-refs-in-feature oldFeature))
       (setq newFeature `(:one-of ,@(cdr newFeature)))
       (ecase context 
	 (:definition
	  (pushnew :ordered (attributes self))
          (pushnew :base-set (attributes self))         ; RMM 4/5/93
	  (push newFeature (defined-set-feature self)))
	 (:implies
	  (parsing-warning 
	    "Changing keyword :the-ordered-set to :one-of because~%   ~
                the :the-ordered-set keyword can only appear within a definition")
	  (push newFeature (implied-set-feature self)))))
      (:domain                          ; "self" is a property
       (when (rest (rest oldFeature))
         (conditioning-error "A :domain clause can have only one argument"))
       (when (concept-p self)
         (conditioning-error "A concept cannot have a :domain clause"))
       (case context
	 (:definition			; TAR 7/6/99
	     (setf (defined-domain self) 
	       (term-or-conjunction-of-terms (second oldFeature)
					     (defined-domain self))))
	 (:implies 
	  (setf (implied-domain self) 
	    (term-or-conjunction-of-terms (second oldFeature)
					  (defined-domain self))))))
      (t  ;; "feature" is a restriction
       (setq newFeature (evaluate-restriction-subexpressions oldFeature self context))
       (ecase context
	 (:definition
	  (addf (restrictions self) newFeature))
	 (:implies
	  (addf (implied-restrictions self) newFeature))
	 (:defaults                                   
	  (addf (default-features self) newFeature))
	 ))) )))


(defmethod parent-is-identical-p ((self UNARY-ENTITY) parent dontExpandP)
  ;; Helping function for "classify-below";
  ;; Return "parent" iff "self", which is known to specialize "parent", is
  ;;    identical to it;
  (let ((result
	  (case (defined-as self)
	    (:disjunction
	     (or (set-equal-p (disjuncts self) (disjuncts parent))
		 ;; does a throw or returns nil:
		 (and (not dontExpandP)
		      (expanded-parent-is-identical-p self parent))))
	    (otherwise
	     (and
	       (= (length (primitive-concepts self))
		  (length (primitive-concepts parent)))
	       (set-equal-p (restrictions self) (restrictions parent))
	       (set-equal-p (comparisons self) (comparisons parent))
	       (set-equal-p (computed-features self) (computed-features parent))
	       (eql (defined-set-feature self) (defined-set-feature parent))
               (set-equal-p (negated-concepts self) (negated-concepts parent))
	       (set-equal-p (disjunctive-features self)
			    (disjunctive-features parent))
	       (eql (defined-domain self) (defined-domain parent)) ;  TAR 7/6/99
	       )))))
 #L:trace-spec (trace-values "parent-is-identical-p" self parent result)
    (when result
      parent) ))


;;; Patch Loom3-0-138  7/8/99
;;; Additional property classification patch.

(defmethod specializes-classified-concept-p
    ((concept1 UNARY-ENTITY) concept2 checkForEqualityFlag dontCheckPrimsFlag)
  ;; Perform a subsumption test on unary concepts "concept1" and "concept2";
  ;; Returns t or :equal if "concept1" specializes or is equivalent to
  ;;    "concept2";
  ;; The algorithm depends on prior placement of "feature-is-below" flags 
  ;;    on restrictions and structure-predicates inherited by "concept1"
  ;; REDUNDANCY: CODE HERE AND IN "parent-is-identical-p"
  #L:trace-spec (trace-values "specializes-classified-concept-p:" concept1 concept2)
  (let ((passCounter *concept-is-below-pass-counter*)
	definedSetFeature1)
    ;; Test to see if each of the primitive concepts, restrictions and
    ;;    comparisons inherited by "concept2" is flagged, indicating it
    ;;    is also inherited by "concept1"
    (integrity-check (if (eq dontCheckPrimsFlag 'unclassified)
			 (not (classified-p concept2))
		       (not (classified-p concept1))))
    (when (and (or dontCheckPrimsFlag 
		   (subconcept-wrt-primitiveness-p concept2))
	       (loop for res2 in (restrictions concept2)
		   always (= (feature-is-below-counter res2) passCounter))
	       (loop for cmp2 in (comparisons concept2)
		   always (= (feature-is-below-counter cmp2) passCounter))
	       (loop for ftr2 in (computed-features concept2)
		   always
		     (or (= (feature-is-below-counter ftr2) passCounter)
			 (and (setq definedSetFeature1 (defined-set-feature concept1))
			      (consp definedSetFeature1) ; not :infinite-set
			      (loop for m in (members definedSetFeature1)
				  always (feature-is-satisfied-p ftr2 m)))))
               (loop for neg2 in (negated-concepts concept2)
		   always (disjoint-concepts-p concept1 neg2))
               (or (null (defined-set-feature concept2))
		   (= (feature-is-below-counter
		       (defined-set-feature concept2))
		      passCounter))
	       (cond
		((disjunctive-features concept2)
		 (or (subconcept-wrt-defined-concepts-p concept1 concept2)
		     ;; Check whether expansion to DNF is necessary
		     ;;(when (neq dontCheckPrimsFlag 'unclassified)...)
		     ;; Don't expand if this is really a "specializes-unclassified-concept-p" test
		     (expanded-specializes-concept-p
		      concept1 concept2
		      :unclassified (eq dontCheckPrimsFlag 'unclassified))))
		((defined-as concept1)
		 (ecase (defined-as concept1)
		   (:disjunction
		    (loop for d1 in (disjuncts concept1)
			always		;  (subconcept-p d1 concept2)  ; Can't use this here! ;  TAR 6/17/96
			  (specializes-classified-concept-p
			   d1 concept2 checkForEqualityFlag dontCheckPrimsFlag)))
		   (:set t)))
		(t t))
               ;; Test only really used for properties:   ; TAR 7/6/99
	       (or (null (defined-domain concept2))
		   (and (defined-domain concept1)
			(subconcept-p (defined-domain concept1)
				      (defined-domain concept2)))))
      
      ;; "concept1" specializes "concept2"; now, check for equivalence
      ;; TO DO: DETERMINE WHETHER EXPANSION TO DNF IS EVER NECESSARY TO FIND EQUIVALENCE.
      ;;        IT SEEMS THAT CONDITIONING ALWAYS FINDS A UNIQUE PARENT WHEN
      ;;        THERE MIGHT BE AN EQUIVALENT CONCEPT, AND THAT CASE IS HANDLED
      ;;        BY "parent-is-identical-p"
      (or (not checkForEqualityFlag)
	  (case (defined-as concept1)
	    (:disjunction
	     (return-t-or-equal
	      (set-equal-p (disjuncts concept1) (disjuncts concept2))))
	    (otherwise
	     (return-t-or-equal
	      (= (length (primitive-concepts concept1))
		 (length (primitive-concepts concept2)))
	      (set-equal-p (restrictions concept1) (restrictions concept2))
	      (set-equal-p (comparisons concept1) (comparisons concept2))
	      (set-equal-p (computed-features concept1)
			   (computed-features concept2))
	      (eql (defined-set-feature concept1) (defined-set-feature concept2))
	      (loop for neg1 in (negated-concepts concept1)
		  always (disjoint-concepts-p concept2 neg1))
	      (set-equal-p (disjunctive-features concept1)
			   (disjunctive-features concept2))))))) ))

;;; Patch Loom3-0-139  7/12/99
;;; Update change-class reactions.  In patch #51

;;; Patch Loom3-0-140  7/13/99
;;;  Add :domain inferences for PROPERTIES on Classified instances

(defmethod local-assert-conjunct ((instance DB-INSTANCE) conjunct justification)
  ;; The assertion of a unary predicate translates into the entry 
  ;;    of the concept "conjunct" into "(conjuncts-table instance)";
  ;; Record the assertion, and test for posting on the queue of
  ;;    modified db-instances;
  ;; TO DO: ADD INCOHERENCE DETECTION CODE;
  (let ((mergedInstance (womp-merge-pointers instance)))
    (when (neq mergedInstance instance)
      (setq instance mergedInstance)
      (when (not (classified-instance-p instance))
        (assert-conjunct instance conjunct justification)
        (return-from local-assert-conjunct nil))))
  (when (add-to-conjuncts-table-p instance conjunct justification)
;    (when (member justification '(:assertion :domain/range))
;      (add-to-local-instances conjunct instance))
    (add-to-local-instances conjunct instance)          ;  TAR 2/14/95
    (when (member :clip-types *loom-match-features*)
      (retract-not-in instance conjunct))    ;  TAR 3/29/94
    (post-non-analyzable-modified-instance instance :assertion (default-mode-p))
    ;; SEE IF WE CAN ELIMINATE THIS NOW THAT WE HAVE HISTORY INSTANCES:
    (push conjunct
          (newly-asserted-conjuncts (modification-summary instance)))
    (when (and (property-p conjunct)	; TAR 7/13/99
	       (neq (implied-domain conjunct) *Thing*))
      (if (eq (implied-domain conjunct) (loom-constant INCOHERENT))
	  (post-incoherent-instance instance)
	(local-assert-conjunct instance (implied-domain conjunct) :domain/range)))
    ))

(defmethod local-retract-conjunct ((instance DB-INSTANCE) conjunct justification)
  ;; The assertion of a unary predicate translates into the entry 
  ;;    of the concept "conjunct" into "(conjuncts-table instance)";
  ;; Record the retraction, and test for posting on the queue of
  ;;    modified db-instances;
  (let ((mergedInstance (womp-merge-pointers instance)))
    (when (neq mergedInstance instance)
      (setq instance mergedInstance)
      (when (not (classified-instance-p instance))
        (retract-conjunct instance conjunct justification)
        (return-from local-retract-conjunct nil))))
  (when (delete-from-conjuncts-table-p instance conjunct justification)
    (post-non-analyzable-modified-instance 
     instance :retraction (default-mode-p))
    (when (and (property-p conjunct)	; TAR 7/13/99
	       (neq (implied-domain conjunct) *Thing*))
      (if (eq (implied-domain conjunct) (loom-constant INCOHERENT))
	  (post-incoherent-instance instance)
	(local-retract-conjunct instance (implied-domain conjunct) :domain/range))))
  )

;;; Patch Loom3-0-141  7/14/99
;;; More properties patches. 

(defmethod post-classify-concept ((self UNARY-RELATION) selfWasMerged); TAR 7/6/99
  ;; Call next method
  ;; Compute slot that notes the existence of more restrictive 
  ;;   domain definitions;
  (declare (ignorable selfWasMerged))
  (call-next-method)
  (when (not (or (primitive-p self)
		 (defined-as self)))
    (complete-restricted-unary-relation self))
  ;; Insure a non-nil value for "(implied-domain self)"
  (when (null (implied-domain self))				; TAR 7/14/99
    (setf (implied-domain self)
      (or (defined-domain self) *Thing*))))

(defun display-classifier-match-changes (instance oldType newType)
  ;; Print the concepts that have entered and exited the type of "instance";
  (let ((visibleContexts (context-precedence-list *context*)))
    (labels ((suppress-concept-printing-p (c)
	       (or (system-defined-name-p c)
		   (null (name c))
		   (eq c (loom-constant UNARY-TUPLE))
		   (not (member (context c) visibleContexts))))
	     (collect-ancestors (type)
	       (let (result)
		 (if (consp type)
		     (loop for c in type
			 do (unless (suppress-concept-printing-p c)
			      (pushnew c result))
			    (loop for super in (all-super-concepts c)
				unless (suppress-concept-printing-p super)
				do (pushnew super result)))
		   (progn
		     (unless (suppress-concept-printing-p type)
		       (pushnew type result))
		     (loop for super in (all-super-concepts type)
			 unless (suppress-concept-printing-p super)
			 do (pushnew super result))))
		 result)))
      (let* ((oldConcepts (collect-ancestors oldType))
	     (newConcepts (collect-ancestors newType))
	     (exitConcepts (set-difference oldConcepts newConcepts))
	     (entryConcepts (set-difference newConcepts oldConcepts)))
	(when (or exitConcepts entryConcepts)
	  (reset-dot-counter)
	  (inform "~%Recognition changes for state ~D in context ~A:~%"
		  *agent-time* (name *context*))
	  (loop for exitConcept in exitConcepts
	      as firstTimeP = t then nil
	      do (inform "   ~:[     ~;exit:~]  ~S~20,5T~S~%"
			 firstTimeP (identifier instance) exitConcept))
	  (loop for entryConcept in entryConcepts
	      as firstTimeP = t then nil
	      do (inform "   ~:[      ~;entry:~]  ~S~20,5T~S~%"
			 firstTimeP (identifier instance) entryConcept))) ))))



;;; Patch Loom3-0-142  8/13/99
;;; Properties Patches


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
                         (property-p sub)
			 (member sub alreadyVisitedSubs))
                 (return-from visit-subconcepts nil))
               (when (user-defined-concept-p sub)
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


;;; Patch Loom3-0-143  10/1/99
;;; Patches to make Loom handle redefinition of concepts and instances better.


;; We can't truly reinitialize this object because that process can happen
;;  as a result of concept redefinition, but subsequent instance revision
;;  needs the values (stored in cumulative-value-restrictions et al.)
;; TAR 10/1/1999
(defmethod reinitialize-classifiable-object ((self RESTRICTION-FEATURE))
  ;; Remove links between "self" and other network objects;
  ;; Detach from (tbox) dependents (who will soon be revising themselves);
  ;; Note: We assume that 
  (let (value)
   ;(empty-concept self :relation :qualification)
    (when (setq value (relation self))
      (delf (dependents value) self))
    (when (setq value (qualification self))
      (delf (dependents value) self))
    
    (when (eq (feature-type self) :value-restriction)
     ;(empty-concept self :value-restriction)
      (when (setq value (compute-defining-concept (value-restriction self)))
	(delf (dependents value) self))
      )
  ;(setf (feature-type self) nil)
    (loop for dep in (dependents self)
	do (delf (restrictions dep) self))
    (setf (dependents self) nil) 
   ;(help-reinit-CLASSIFIABLE-OBJECT self)
    ;; Only use the following one item:
    (setf (search-nodes self) nil)
    ))


(defun collect-surviving-restrictions (restrictions cumulativeValueRestrictions)
  ;; Helping function for "withdraw-unsupported-forward-inferences";
  ;; Note: "cumulativeValueRestrictions" gets modified destructively here;
  (declare (special *survivingValueRestrictions* *survivingMaxRestrictions*))
  (loop for res in restrictions
      unless (discarded-p res)		; TAR 10/1/1999
      do (case (feature-type res)
	   (:value-restriction
	    (loop for tail on cumulativeValueRestrictions
		as vr = (first tail)
		when (and vr
			  (subconcept-p res vr))
		do
		  (push vr *survivingValueRestrictions*)
		  (setf (car tail) nil)))
	   (:max-restriction (push res *survivingMaxRestrictions*)))) )


;;; Patch Loom3-0-144  10/7/99
;;; Patched assert-annotations in #110 for robustness in face of errors.

;;; Patch Loom3-0-145  11/22/99
;;; Make this work with :abandoned-by-merge instances

(defmethod current-local-instance-of-p
           ((instance DB-INSTANCE) concept)    ; TAR 11/22/99
  ;; Helping function for "do-time-sensitive-local-instances" tests
  ;;    *agent-time* membership of "instance" in "concept";
  ;; TO DO: IF WE DECIDE TO KEEP THIS LOGIC, DEFINE "in-current-context-p"
  ;;    REPLACE THE CODE BELOW WITH A CALL TO THAT TEST FUNCTION:
  (when (subctxt-p (ctxt *context*) (home-ctxt instance))
    (setq instance (get-agent-time-offset-instance instance))
    (and (not (discarded-p instance))
	 (neq (db-type instance) :abandoned-by-merge)
	 (loop for c in (get-cached-types instance)
	     thereis (subconcept-p c concept)))) )

;;; Patch Loom3-0-146  11/22/99
;;; Make this work with qualified restrictions.

(defmethod propagate-forward-inferences-to-filler (filler instance role)
  ;; Don't propagate inferences, since "filler" is not a DB-INSTANCE;
  ;; However, we test that "filler" satisfies forward constraints attached to
  ;;    "instance";
  ;; If not, post "instance", so that it will be flagged as incoherent;
  ;; Clumsy:  "cumulative-value-restrictions" eliminates restrictions on
  ;;    set features to simplify forward propogation, but this means that
  ;;    we need an extra loop here to test for incoherence;
  (let* ((relevantCumulativeValueRestrictions 
	  (specializing-restrictions	; TAR 11/22/99
	   role nil (cumulative-value-restrictions instance) :value-restriction))
         (violatedRes
          (or (loop for res in relevantCumulativeValueRestrictions
		  when (not-has-instance-p (value-restriction res) filler)
		  return res)
              (and (not (consp (db-type instance)))  ; TAR 6/27/00
                   (loop for res in (specializing-restrictions  ; TAR 11/22/99
				     role 
				     nil
				     (implied-restrictions
				      (find-type&residue-features instance))
				     :value-restriction)
		       when (and (not (member res relevantCumulativeValueRestrictions))
				 (not-has-instance-p (value-restriction res)
						     filler))
		       return res)))))
    (when violatedRes
      (pushnew violatedRes (violated-features instance))
      (post-incoherent-instance instance)) ))

;;; Patch Loom3-0-147  11/30/99
;;; Improve error message.

(defun incorporate-non-tbox-expressions (concept)
  ;; Called by "complete-one-concept";
  ;; Incorporate constraints, attributes, defaults, etc.;
  (cond
    ((loop for dep in (non-tbox-depend-ons concept)
	   always (classified-p dep))
     (loop for tail on (parsed-expressions concept) by #'cddr
	   do
	  (let ((context (first tail))
		(expression (second tail)))
	    (case context
	      (:definition nil)			; definition is already incorporated
	      (:antecedents
	       (incorporate-antecedents-expression concept expression))
	      (otherwise
	       (incorporate-expression concept expression :context context)))))
     (delf (system-attributes concept) :non-tbox-unincorporated))
    (t
     (warn "~&incorporate-non-tbox-expressions (~s):~%~
             some expression not classified:~%~{   ~S~%~}"
	   concept (loop for dep in (non-tbox-depend-ons concept)
		       unless (classified-p dep) collect dep))
     (pushnew :non-tbox-unincorporated (system-attributes concept)))) )

;;; Patch Loom3-0-148  1/4/00
;;; Update for changed storage of role information in dynamic variables.

(defun why-filling-domain/range-implies-instance-isa-concept (instance concept conjunct)
  ;; Called by "why-conjuncts-table-implies-instance-isa-concept";
  ;; Return a list of premises that explain the existence of
  ;;    a role of "instance" such that a domain or range constraint
  ;;    on that role implies that "instance" isa "concept";
  ;; "conjunct" names a concept known to be the domain or range of
  ;;    a role that originates a constraint such as just described;
  (let (role roleFiller domain/range)
    (labels ((find-simple-filler-of-range-of-role
	       ;; Find a filler of "role" of "instance" whose support is as
	       ;;    direct as possible;
	       ()
	       (let ((roleRecord
		       (assoc role (role-fillers-table instance))))
		 (cond
		   (roleRecord
		    (setq roleRecord (cdr roleRecord))
		    (or (car (asserted-fillers roleRecord))
			(car (strict-fillers roleRecord))
			(car (default-fillers roleRecord))))	    
		   (t
		    (car (get-slot-values instance role))))))
	     (find-role-filled-by-instance-with-domain/range
	       ()
	       (loop for entry in (dynamic-variables instance)
		    do
		    (if (symbolp (car entry))
			(progn			; ordinary role
			  (setq role (get-relation (car entry) :no-error-p t))
			  (when (and role (eq (implied-domain role) conjunct))
			    (setq roleFiller
				  (find-simple-filler-of-range-of-role))
			    (return-from find-role-filled-by-instance-with-domain/range
			      :domain)))
			(progn			; phantom inverse
			  (setq role (inverse-of-phantom (car entry)))
			  (setq roleFiller (cadr entry))
			  (return-from find-role-filled-by-instance-with-domain/range
			    :range))))))
      (setq domain/range
	    (find-role-filled-by-instance-with-domain/range))
      `((,(case domain/range
	    (:domain :fills-role-domain)
	    (:range :fills-role-range))
	 ,instance ,role ,roleFiller)
	(,(case domain/range
	    (:domain :has-domain)
	    (:range :has-range))
	 ,role ,conjunct)
	,@(when (neq concept conjunct)
	    `((:specializes ,conjunct ,concept)))) )))


;;; Patch Loom3-0-149  1/24/00
;;; More robustness patches for assert-annotations in (see code in #110.)

;;; Patch Loom3-0-150  2/16/00
;;; Make multiple default fillers respect cardinality restrictions.

;; abox/predicates.lisp

(defun wrap-with-inherited-fillers-query
       (listOfRelations inputParameter roleFillersQuery topRelation)
  ;; Called by "form-primitive-generator-code";
  ;; If some of the relations in "listOfRelations" can inherit strict or default
  ;;    fillers, wrap "roleFillersQuery" with code to perform the inheritance;
  ;; The code is designed so that all inherited strict fillers get pushed onto
  ;;    the list of fillers, but for the case of single-valued roles, inherited
  ;;    default fillers are added only if there were no strict fillers;
  ;; Tricky:  "roleFillersQuery" is code that produces a single value for
  ;;    single-valued roles, but the inheritance code requires a list of
  ;;    values to work correctly.  In this case, the value is converted to
  ;;    a list and then converted back at the end, possibly generating a
  ;;    a warning message;
  (labels ((form-push-fillers (relation collectorFunction)
	     `(setq fillers
		    (,collectorFunction 
                     ,inputParameter
                     ,(predicate-symbol relation)
		     fillers))))
    (multiple-value-bind (pushStrictFillersForms pushDefaultFillersForms)
            (loop for relation in listOfRelations
                  when (strict-fillers-table relation)
                  collect (form-push-fillers relation 'append-strict-fillers)
                      into strictForms
                  when (default-fillers-table relation)
                  collect (form-push-fillers relation
                                             'append-most-specific-default-fillers)
                      into defaultForms
                  finally (return (values strictForms defaultForms)))
      (unless (or pushStrictFillersForms pushDefaultFillersForms)
	(return-from wrap-with-inherited-fillers-query roleFillersQuery))
      `(let ((fillers ,roleFillersQuery))
         ,@(when (role-is-single-valued-p topRelation)          ; TAR 8/10/93
             '((when fillers            ; Don't make a list of NIL!!
                 (setq fillers (list fillers)))))
	 ;; first inherit strict fillers
	 ,@pushStrictFillersForms
	 ;; next, optionally inherit default role fillers:
	 ,@(when pushDefaultFillersForms
	     `((when (and (default-mode-p)
                          (not (instance-caches-default-fillers-p ,inputParameter)))
		 ,(if (role-is-single-valued-p topRelation)
		      `(when (null fillers)
			 ,@pushDefaultFillersForms
			 ;; If more than one default filler is inherited
			 ;;  for a SV-Relation, don't inherit any!
			 (when (rest fillers)           ; TAR 2/16/00
			   (setq fillers nil)))
		      `(progn
			 ,@pushDefaultFillersForms)))))
         ,(if (role-is-single-valued-p topRelation)     ; TAR 8/10/93
            `(progn
               (when (rest fillers)
                 (complain-about-too-many-fillers       ; RMM 2/7/94
                  ,inputParameter ',(name topRelation) fillers))
              (first fillers))
	    'fillers) ) )))



;; abox/defaults.lisp

(defun filter-default-fillers-for-number-restrictions 
    (concept defaults maxCardinalityFunction strictFillersFunction)
  (let ((role-fillers-alist nil))
    (flet ((add-filler-to-alist (role filler)
	     (let ((entry (assoc role role-fillers-alist)))
	       (cond ((null entry)
		      (push (list role filler) role-fillers-alist))
		     ((member filler (cdr entry) :test #'equal)
		      nil)
		     (t
		      (setf (cdr entry) (cons filler (cdr entry))))))))
      (loop for default in defaults
	  when (typep default 'FILLED-BY-FEATURE)
	  do (loop for filler in (role-fillers default)
		 do (add-filler-to-alist (relation default) filler)))
      (when role-fillers-alist
	(loop for (role . fillers) in role-fillers-alist
	    as max-fillers = (funcall maxCardinalityFunction concept role)
	    as strict-fillers = (funcall strictFillersFunction concept role)
	    when (and max-fillers
		      (> (length (union fillers strict-fillers :test #'equal))
			 max-fillers))
	    do (setq defaults (delete-if #'(lambda (def)
					     (and (typep def 'FILLED-BY-FEATURE)
						  (eq role (relation def))))
					 defaults))))
      defaults )))

(defun filter-concept-default-fillers-for-number-restrictions (concept defaults)
  (flet ((fillers-function (concept role)
	   (compute-strict-role-members-for-concept concept role nil))
	 (role-max-fillers (concept role)
	   ;; Need to add this SINGLE-VALUED-P test because ROLES are not
	   ;;   relations are not necessarily sealed when this code is
	   ;;   run, so compute-maximum-role-cardinality-for-concept
	   ;;   will not reflect that source of restrictions.
	   (let ((computedMax (compute-maximum-role-cardinality-for-concept 
			       concept role nil)))
	     (cond ((not (single-valued-p role))
		    computedMax)
		   ((null computedMax)
		    1)
		   (t (min 1 computedMax))) )) )
    (filter-default-fillers-for-number-restrictions 
     concept defaults #'role-max-fillers #'fillers-function) ))

(defun filter-instance-default-fillers-for-number-restrictions (instance defaults)
  (let ((supers (list-of (db-type instance))))
    (flet ((fillers-function (instance role)
	     (collect-all-role-fillers instance role))
	   (role-max-fillers (instance role)
	     (compute-maximum-role-cardinality-for-instance 
	      instance role nil :super-concepts supers)) )
      (filter-default-fillers-for-number-restrictions 
       instance defaults #'role-max-fillers #'fillers-function) )))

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
	       (integrity-check (atom type))                ; TAR 2/7/95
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
	 (cond
	   ((incoherent-instance-p instance)
	    (abandon-recognizing-incoherent-instance instance))
	   ((not (or (features-analyzed-p modificationSummary)
		     (analyze-features-p instance $DEFAULT-ASSERTION-Q$)))
	    ;; "instance" is skipping rematch at all queue levels:
	    (unpost-instance instance))
	   (t (when (setq defaults (collect-default-rules instance))
		(setq defaults (filter-instance-default-fillers-for-number-restrictions 
				instance defaults))
		(loop for default in defaults
		     do (apply-default default instance)))
	      (setq repostToSameQueueP
		    (recompute-asserted-instance-type-p instance))
	       ;; Could have become incoherent during recomputation of type.
	      (when (incoherent-instance-p instance)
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

(defun condition-defaults (self)
  ;; Compute a list of defaults for the concept "self";
  ;; First condition the defaults directly attached to "self";
  ;; Next, determine the set of inherited defaults that are
  ;;    not overriden by locally-defined defaults, and condition those;
  ;; Finally, merge the two sets together to form the complete list of defaults;
  (when (member :temporary (system-attributes self))
    (return-from condition-defaults nil))
  (when (condition-defaults-cheaply-p self)
    (return-from condition-defaults nil))
  (let ((strictConjunct (consequent-concept self))
	strictRestrictions localClassifiedRestrictions survivingRestrictions)
    (multiple-value-bind (localLocalRestrictions localComparisons localPrimitives)
	                 (extract-local-defaults self)
      (multiple-value-bind (inheritedRestrictions
                            inheritedPrimitives inheritedComparisons)
                           (extract-inherited-defaults
                            self localLocalRestrictions localPrimitives)
	;; classify the local local restrictions:
	(let ((*listOfLocalRestrictions* localLocalRestrictions))
	  (declare (special *listOfLocalRestrictions*))
	  (setq localClassifiedRestrictions (classify-restrictions nil :dbox)))
        (setq strictRestrictions
              (possibly-colliding-strict-restrictions
               self localClassifiedRestrictions inheritedRestrictions))
	;; clip out any default :FILLED-BY features that are known to violate
	;;  number restrictions:
	(setq survivingRestrictions
	  (filter-concept-default-fillers-for-number-restrictions 
	   self (append ;; BUG: local local restrictions marked as :redundant
		           ;;    get eliminated during the classification
		        localClassifiedRestrictions
			inheritedRestrictions
			)))
	;; clip out any default features that conflict with strict features
	(setq survivingRestrictions	; TAR 2/17/00
	      (loop for defaultRes in survivingRestrictions
		  unless (default-feature-collides-with-strict-feature-p
			     defaultRes strictRestrictions)
		  do (addf (non-tbox-dependents defaultRes) self)
		  and collect defaultRes))
	(setf (default-features self)
	      (bag-append
               survivingRestrictions
               (compute-surviving-comparisons localComparisons inheritedComparisons)))
	(setf (default-concepts self)
	      (most-specific-concepts
               (loop for prim in (append localPrimitives inheritedPrimitives)
                    unless (or (disjoint-concepts-p strictConjunct prim)
                               (subconcept-p strictConjunct prim))
		   collect prim))) ))))


;;; Patch Loom3-0-151  2/18/00
;;; Suppress error meassage for temporary concepts.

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
;; This is redundant code and never gets executed.  An earlier error aborts
;;  the processing:
;      (when (ecase type
;              ((:concept :property) (find-new-concept-conflict name))
;              (:relation (find-new-relation-conflict name)))
;        (warn "Cannot create a new ~(~A~) named ~A because that name~%~
;               is used for a ~(~A~) in some context below ~A." 
;              type name *context* type)
;        (return-from define-concept--internal nil))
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
    (setq *reseal-network-p* t)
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
	    (unless (member :temporary (getf options :system-characteristics))
	      (parsing-error "Can't immediately classify concept ~S" newConcept)))))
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

;;; Patch Loom3-0-152  2/24/00
;;; Change compute-role-relations to include defaults, ignore :max 0

;; Patched #99 above.

;;; Patch Loom3-0-153  3/21/00
;;; Enhancement.  Expose this behavior to users.

(defun get-applicable-methods (action arguments &key (filter-p t))
  "Returns all methods of `action' that are applicable to `arguments'.  If `:filter-p' is non-NIL,
then the action's filtering rules will be applied.  If NIL, then all methods whose situation matches
will be returned without regard to the filtering rules."
  (declare (inline get-action))
  (setq action (loom:get-action action :no-error-p nil))
  (let* ((parameters (parameters action))
	 (numberOfOrdinaryParameters (position '&key parameters))
	 (ordinaryArguments
	  (if numberOfOrdinaryParameters
	      (subseq arguments 0 numberOfOrdinaryParameters)
	    arguments))
	 (methods
	  ;; find all methods which satisfy their situation conditions 
	  (loop for m in (methods action)
	      when (apply (compiled-situation-test m) ordinaryArguments)
	      collect m)))
    (if (and filter-p (rest methods))
	;; situation: two or more candidate methods found; apply filters
	(filter-methods action methods ordinaryArguments)
      methods) ))

(export 'get-applicable-methods)

;;; Patch Loom3-0-154  3/28/00
;;;  Make this reject :not for relations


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
      (:domains
       `(:domains ,@(parse-list-of-expressions arguments :concept)))
      (:inverse					; INVERSES MAY BE REDONE 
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
       (integrity-check (not (keywordp keyword)))	; >,<,=, etc.
       (parse-relates :relates keyword arguments))) )


;;; Patch Loom3-0-155  4/24/00
;;; Improved error message for lack of primitiveness (above #67)

;;; Patch Loom3-0-156  5/26/00
;;; Reclaim context storage.

(defun destroy-all-contexts ()
  ;; Wipe out top-level access to contexts;
  ;; Note: This is only called during reloading of the "coda.lisp" file;
  (let ((*destroyAllContexts* t))
    (declare (special *destroyAllContexts*))
    (loop for entry in *context-table*
        do (destroy-context (cdr entry))))
  ;; eliminate BUILT-IN-THEORY, which is hard to kill:
  (setq *context-table* nil) )

(defmacro remove-if-from-mutable-heap-index (testfunction heapPlace)
  ;; Expand to a form that removes items satisfying "testfunction" from the heap index
  ;;    stored at "heapPlace";
  `(let ((heap ,heapPlace))
     (if (listp heap)
	 (setf ,heapPlace (delete-if ,testfunction heap))
       (maphash #'(lambda (k v)
		    (declare (ignore v))
		    (when (funcall ,testfunction k)
		      (remhash k heap)))
		heap)) ))

(defun clean-up-context-storage ()
  ;; Helping function that reclaims storage that would otherwise be
  ;;   held onto because of live pointers to items in discarded contexts
  ;; UNDER DEVELOPMENT.
  ;; Step 1.  Map down all concepts (ugh) and remove instances defined in
  ;;     discarded contexts from local instances slot.  Needs to do this
  ;;     globally because we don't maintain backpointers to all the places
  ;;     the information is kept in.
  (flet ((instance-in-discarded-context-p (i)
	   (let ((home-ctxt (home-ctxt i)))
	     (and home-ctxt (ctxt-discarded-p home-ctxt)))))
    (do-concepts (c)
      (remove-if-from-mutable-heap-index
       #'instance-in-discarded-context-p (local-instances c)))))

(defun destroy-context (contextOrName)
  "Destroy the context `context' and all contexts below it."
  (labels ((destroy-recursively (c)
	     (loop for child in (child-contexts c)
		 do (destroy-recursively child))
	     (destroy-one-context c))) ;  TAR 5/17/96
    (let ((context (find-context contextOrName)))
      (when (null context)
	(complain "~%Can't destroy non-existent context ~S" contextOrName)
	(return-from destroy-context nil))
      (when (eq (name context) 'BUILT-IN-THEORY)
	(return-from destroy-context nil))
      (destroy-recursively context)
      (unless (boundp '*destroyAllContexts*)
	(clean-up-context-storage))
      (relink-bottom-theory)
      context )))


;;; Patch Loom3-0-157  6/20/00
;;; Make this handle merged instances properly.

(defmethod get-instance-at-time-point ((self DB-INSTANCE) timePoint)
  ;; Return "self" or a history version of it that corresponds to time
  ;;    "timePoint";
  (declare (inline get-instance-with-histories-at-time-point))
  (setq self (womp-merge-pointers self))  ; TAR 6/20/2000
  (get-instance-with-histories-at-time-point self timePoint) )

;;; Patch Loom3-0-158  6/22/00
;;; Make this detect too many values for single-valued roles.

;; Patched below #18

;;; Patch Loom3-0-159  6/27/00
;;; Robustness for incoherence from merges

;; Patched propagate-forward-inferences-to-filler above #146

;;; Patch Loom3-0-160  6/27/00
;;; make merges work with two skolems & inverse relations

(defun replace-or-merge-skolem-filler (instance role filler oldFiller justification)
  ;; Helping function for "assert-half-role-filler";
  ;; One of filler or oldValue is a skolem;
  ;; Merge or replace the skolem with another filler;
  ;; Return the possibly new filler;
  (let ((fillerIsMergeableP (classified-instance-p filler)))
    (if (and fillerIsMergeableP
	     (member :instance-being-merged (db-attributes filler)))
	;; Just substitute "filler" for "oldFiller"
	(progn
	  ;; note: setting justification to :all eliminates all derived role fillers:
	  (retract-role-filler instance role oldFiller :all
			       :dont-retract-domain-conjunct-p t)
	  (add-to-role-fillers-table instance role filler nil justification))
	;; Filler is not being merged:
	(cond
	  ((not fillerIsMergeableP)
	   (unless (replace-skolem-by-constant oldFiller filler)
	     ;; Remove oldFiller, if it is already being replaced
	     (retract-role-filler instance role oldFiller :all
				  :dont-retract-domain-conjunct-p t))
	   ;; Make sure proper support is recorded
	   (add-to-role-fillers-table instance role filler nil justification))
	  ((not (classified-instance-p oldFiller))
	   (replace-skolem-by-constant filler oldFiller)
	   (setq filler oldFiller))
	  ;; If oldFiller is being merged, then do nothing.  ; TAR 6/27/00
	  ((member :instance-being-merged (db-attributes oldFiller))
	   nil)
	  (t  ;; if both are instances, merge the role-fillers
	   (setq filler (merge-instances
			  (identifier filler)
			  (identifier oldFiller)
			  justification))
	   ;; Make sure proper support is recorded
	   (add-to-role-fillers-table instance role filler nil justification))))
    filler ))


;;; Patch Loom3-0-161  7/12/00
;;; Make this work with merged instances.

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
              :needs-header))
	previousInstance oldTypes newTypes)
    (declare (special *displayReteChangesP*))
    (loop for i in *list-of-modified-rete-instances*
	when (discarded-p i)  ; RMM 1/20/95
	do  (retract-discard-from-rete-network i t)
	else do
	     (when (classified-instance-p i)
	       (setq i (womp-merge-pointers i)))
	     (when (setq previousInstance (previous-instance i)) ; Do pathological case via change-class
	       (setq oldTypes (list-of (db-type previousInstance)))
	       ;; DOES THIS ALREADY FIND THE CONSEQUENT CONCEPT:???
	       (setq newTypes (values (get-cached-types i)))
	       (when (not (set-equal-p oldTypes newTypes))
		 (update-type-modified-rete-instance i oldTypes newTypes t))
	       (when (rete-role-bombs i)
		 (detonate-rete-role-bombs i previousInstance))))
    (setq *list-of-modified-rete-instances* nil) ))

;;; Patch Loom3-0-162  7/25/00
;;; Make this also check inverse links for inheritance relations

;; Patched added above, #49


;;; Patch Loom3-0-163  7/27/00
;;; Add missing method, make these methods actually do something.
;;; Make parsing more robust.

(defmethod feature-is-contradicted-p ((feature FILLED-BY-FEATURE) instance)
  ;; Return T if instance cannot have fillers of the type requested.
  (probe-not-filled-by-p 
   instance (relation feature)
   (role-fillers feature) (qualification feature)) )

(defmethod feature-is-contradicted-p ((feature NOT-FILLED-BY-FEATURE) instance)
  ;; Return T is instance has fillers in prohibited set.
  (probe-filled-by-p 
   instance (relation feature) (non-role-fillers feature)) )



(defun parse-expression (expression metaType)
  ;; Parse "expression" and return an expression wherein concept references
  ;;    have been replaced by classifiable objects;
  ;; Validate the syntax of "expression", and de-alias keywords;
  ;; Abort parsing if "expression" is found to be illegal;
  (declare (special *conceptBeingParsed*))
  (let (keyword)
    (cond
     ((consp expression)
      (if (quoted-p expression)        ; RMM 3/12/93
	  (if (eq metaType :concept)
	      `(:one-of ,expression)	; quoted constant
	    (parsing-error "Illegal relation expression: ~S" expression))
        (progn
          (setq keyword (validate-keyword (car expression)
                                          :non-keywords '(= < <= > >= /=)))
          (push-parser-context keyword)
          (setq expression (parse-clause keyword (cdr expression) metaType))
          (pop-parser-context)
          expression)))
     ((keywordp expression)
      (validate-keyword expression))
     ((symbolp expression)			; assumed to be a conjunct
      (evaluate-symbolic-reference expression metaType))
     ((or (typep expression 'TBOX-CONCEPT)
          (typep expression 'FEATURE))          ; RMM 1/28/94
      expression)
     (t					; constant, e.g., integer
      (if (eq metaType :concept)
	  `(:one-of ,expression)
	(parsing-error "Illegal relation expression: ~S" expression)))) ))

;;; Patch Loom3-0-164  9/6/00
;;; Made form-existential-query work with n-ary tuples that have functional terms

;; Patched at #16 above.

;;; Patch Loom3-0-165  9/26/00
;;; Improve efficiency of this routine.

(defun permute (list)
  ;; Returns permutations of "list" without accounting for duplicate values;
  (if (cdr list)
    (if (cddr list)
      (let ((first (first list))
	    (result nil)
	    (len (length list)))
	(loop for sl in (permute (rest list))
              do (loop for i from 0 below len
	               as tail on sl by #'cdr
	               do (push (nconc (subseq sl 0 i) (cons first tail))
				result)
		       finally (push (append sl (list first)) result)))
	result)
      ;; Special case for length 2 lists:
      (list list (reverse list)))
    (list list)) )

;;; Patch Loom3-0-166  10/11/00
;;; Added quotes to names of relations in THE-RELATION forms

(defun generate-relation-reification-annotations (reificationConcept)
  ;; Returns: (1) Annotations for the relation clause
  ;;          (2) Annotations for the inverse relation clause
  ;; TO DO:  SHOULD CASE-ROLE NAMES INHERIT FROM SUPERS?
  (let* ((reifiesClause (getf (rest (first (source-definitions reificationConcept)))
                              :reifies))
         (caseRoles (or (and (consp reifiesClause)
                             (getf (rest reifiesClause) :case-roles))
                        '(source-case target-case)))
         (inverseClause (and (consp reifiesClause) 
                             (getf (rest reifiesClause) :inverse)))
         (inverseCaseRoles (and inverseClause
                                (or (and (consp inverseClause)
                                         (getf (rest inverseClause) :case-roles))
                                    '(target-case source-case))))
         (*conceptBeingParsed* reificationConcept))
    (declare (special *conceptBeingParsed*))

    (when (and inverseClause
               (or (neq (first caseRoles) (second inverseCaseRoles))
                   (neq (second caseRoles) (first inverseCaseRoles))))
      (parsing-error   ;; ZZZ IS THIS A DIFFERENT KIND OF ERROR?
       "Inverse :CASE-ROLES must be the opposite of forward relation :CASE-ROLES"))
    (values `((reified-by (the-relation ',(name reificationConcept) 1))
              (source-role (the-relation ',(first caseRoles) 2))
              (target-role (the-relation ',(second caseRoles) 2)))
            (and inverseClause
                 `((reified-by (the-relation ',(name reificationConcept) 1))
                   (source-role (the-relation ',(first inverseCaseRoles) 2))
                   (target-role (the-relation ',(second inverseCaseRoles) 2))))
            ) ))

;;; Patch Loom3-0-167  10/11/00
;;; Extend Reification Support

;; New relation & property definition added in patch #4 above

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
    (labels ((find-or-create-system-defined-instance (name)
	       (or (get-instance name)
		   (get-concept name :no-error-p t)
		   (get-relation name :no-error-p t)
		   (if (extended-identifier-p name)
		       (parsing-error "Can't find set member named ~S" name)
		     (let ((i (create-instance name nil *context* nil)))
		       (mark-instance-as-system-defined i t)
		       i))))
	     (evaluate-instance-reference (ref)
	       (cond
		((quoted-p ref) (second ref))
		((keywordp ref) ref)
		((symbolp ref)
		 ;; TRANSPOSED FIRST TWO CLAUSES TO PREVENT WARNING ABOUT "+INFINITY"
		 ;;    WHEN PARSING SYSTEM-GENERATED SET EXPRESSIONS  ; DGB 3/25/92
		 (cond ((member ref '(+INFINITY -INFINITY))
			ref)
		       (constantP
			(conditioning-warning 
			 "Coercing unquoted symbol ~S to a quoted symbol" ref)
			ref)
		       (t
			(setq instance (find-or-create-system-defined-instance ref))
		       ;; insure that the reference instance can't be deleted:
		       ;; NOW THAT CONSTANTS CAN BE LITE-INSTANCES, WE NEED AN
		       ;;    ALTERNATIVE MEANS FOR MARKING THIS:
;	       (pushnew :tbox-constant (db-attributes instance))
			instance)))
		((consp ref)
		 (case (first ref)
		   ((the-instance the-relation the-context)
		    (let ((name (second ref))
			  arity)
		      (if (quoted-p name)
			  (setq name (second name))
			(conditioning-warning
			 "Coercing unquoted name ~S to a quoted name in ~S"
			 (second ref) ref))
		      (ecase (first ref)
			(the-instance
			 (evaluate-instance-reference name))
			(the-context
			 (or (get-context name)
			     (define-context name :theory nil)))
			(the-relation
			 (setq arity (third ref))
			 (when (null arity)
			   (conditioning-error "~S form requires a third arity argument"
					       ref))
			 (if (eql arity 1)
			     (or (get-concept name :no-error-p t)
				 (define-concept name :characteristics :system-defined))
			   (or (get-relation name :no-error-p t)
			       (define-relation name :arity arity
						:characteristics :system-defined))))) ))
		   (otherwise
		    (conditioning-warning
		       "Coercing unquoted list ~S to a quoted list" ref)
		      ref)))
		(t ref)) ))
      (loop for ref in instanceReferences
	  collect (evaluate-instance-reference ref)) )))

(defun condition-conjuncts (self)
  ;; Replace "(conjuncts self)" by only the most specific
  ;;    of them;
  ;; Next, set "(super-concepts self)" to the most-specific
  ;;    conjuncts that we can find in the network (this represents
  ;;    a "pre-classify" step)
  ;; This also conditions disjunctive-features of "self",
  ;;    which may result in replacing some conjuncts by more specific concepts;
  ;; Also, detect presence of a purely conjunctive concept (to be used by
  ;;    "most-specific-conjuncts")
  ;; TO DO: CONSIDER REMOVING THE REMARKED-ABOUT CODE;
  (declare (special *definitionHasChanged*))
  (let* ((newConjuncts (conjuncts self))
	 (oldLength (length newConjuncts))
	 invokedCancellationP)
    (when (concept-is-new-style-reification-p self)   ;  TAR 10/11/2000
      (pushnew (loom-constant REIFICATION) newConjuncts))
    (setq newConjuncts
	  (most-specific-concepts newConjuncts))
    (setf (conjuncts self) newConjuncts)
    ;; CONSIDER OMITTING THIS:
    (when (not (= (length newConjuncts) oldLength))	; this is a heuristic detection
      (setq *definitionHasChanged* t))
    (setq newConjuncts (most-specific-conjuncts newConjuncts))
    ;; inherit disjunctive-features
    (setf (disjunctive-features self)
          (compute-disjunctive-features self newConjuncts))
    (when (and (cdr newConjuncts)
	       (disjunctive-features self)
	       (not (defined-as self))
	       (not (member :temporary (system-attributes self))))
      ;; cancel-disjuncts may not be necessary,
      ;; and is not reliable when self is a disjunction
      ;; cancel-disjuncts may modify (disjunctive-features self)
      (setq newConjuncts (cancel-disjuncts self newConjuncts))
      (setq invokedCancellationP t))
    #L:trace-cond (trace-values "condition-conjuncts" self newConjuncts)
    (setf (super-concepts self) newConjuncts)
    ;; add dependency links for more specific conjuncts:
    (loop for super in newConjuncts
	 do (add-link depend-ons self super))
    ;; take this opportunity to inherit negated concepts:
    (inherit-negated-concepts self)
    ;; follow merge pointers for any previous pure-conjunction-p values:
    (when (pure-conjunction-p self)
      (follow-pure-conjunction-pointers self))
    (when (concept-is-a-pure-conjunction self)
      (when (and (null (cdr newConjuncts))
		 (not (member :being-reclassified-copy (system-attributes self))))
	;; self should merge with single conjunct,
	;; bypassing the remainder of conditioning and classification
	(when invokedCancellationP
	  ;; tricky: "most-specific-conjuncts" failed to find a unique conjunction, but
	  ;;    "cancel-disjuncts" DID find a unique conjunction, so we need to update
	  ;;    the "pure-conjunction-p" index before merging:
	  (pushnew (conjuncts self) (pure-conjunction-p self) :test #'set-equal-p))
	(merge-with-classified-concept self (car newConjuncts))
	(post-classify-concept (car newConjuncts) t)
	(throw 'condition-concept-catcher :already-classified))
      (pushnew (conjuncts self) (pure-conjunction-p self) :test #'set-equal-p)) ))


(defun find-reification-relation (concept inverseP)
  ;; Returns the name of the reification relation on "concept".
  ;; If "inverseP" is non-NIL, then the inverse relation is returned.
  ;; Helping function for 'filter-new-reified-expression' and
  ;;   'condition-restrictions'.
  (if (eq concept :primitive)
      nil
    (let ((reifiesClause (getf (rest (first (source-definitions concept)))
			       :reifies))
	  inverseClause)
      (if inverseP
	  (progn 
	    (setq inverseClause (and (consp reifiesClause)
				     (getf (rest reifiesClause) :inverse)))
	    (if (atom inverseClause)
		inverseClause		; NIL or a name
	      (first inverseClause)))                     
	(if (atom reifiesClause)
	    reifiesClause
	  (first reifiesClause)))) ))

(defun condition-restrictions (concept comparisons tbox/cbox)
  ;; Return two values:
  ;;    (1) a list of classified restrictions
  ;;    (2) a list of (possibly augmented) classified comparisons;
  (let (*relation/restrictionsTable* *listOfLocalRestrictions*
	*restrictionEquivalenceSets* *newEquivalences*)
    (declare (special *relation/restrictionsTable* *listOfLocalRestrictions*
		      *restrictionEquivalenceSets* *newEquivalences*))
    (when (and (eq tbox/cbox :tbox)	;  TAR 10/11/2000
	       (concept-is-new-style-reification-p concept))
      (pushnew `(:filled-by ,(loom-constant REIFICATION-RELATION)
			    ,(evaluate-symbolic-reference 
			      (find-reification-relation concept nil)
			      :relation))
		 (restrictions concept)))

    ;; quick exit if no local restrictions and only one parent:
    (multiple-value-bind (cheapP result)
                         (condition-restrictions-cheaply-p
                          concept comparisons tbox/cbox)
      (when cheapP
        (return-from condition-restrictions result)))
    (form-restriction-equivalence-sets comparisons)
   (loop for sourceRes
	 in (ecase tbox/cbox 
	      (:tbox (restrictions concept))
	      (:cbox (implied-restrictions concept)))
       do (condition-one-source-restriction sourceRes tbox/cbox))
    ;; inherit classified restrictions from super concepts:
    (flet ((form-local-restrictions (restrictions)
	     (loop for classifiedRes in restrictions
		  do (form-local-restriction-from-classified-restriction
                      classifiedRes))))
      (ecase tbox/cbox
	(:tbox
	 (loop for super in (super-concepts concept)
	      do (form-local-restrictions (restrictions super))))
	(:cbox
	 (form-local-restrictions (restrictions concept))
	 (loop for super in (super-concepts concept)
	      do (form-local-restrictions (implied-restrictions super))))))
    (form-vaccuous-local-restrictions tbox/cbox)
    (form-linked-list-of-restrictions)
    (form-local-restriction-hierarchy)
    (propagate-restrictions tbox/cbox)
    (when *newEquivalences*
      (let ((newCmps (classify-comparisons *newEquivalences*)))
		 ;; new equivalences were induced by condition-restrictions
		 ;; replace the old equivalences in mostSpecificCMPs
	(setq comparisons
	      (most-specific-concepts
		(nconc newCmps comparisons)))))
    (values
     (structure-shared-most-specific-classified-restrictions concept tbox/cbox)
      comparisons) ))

(defun create-reification (relation source target)
  "Returns a reification for (RELATION SOURCE TARGET) if a reification concept
has been defined for RELATION.  If such a reification already exists, it is returned,
otherwise a new one is created."
  (let ((?reification (get-value relation 'reified-by)))
    (flet ((create-link (?relation ?source ?target)
	     (let* ((?sourceCase (fget-value ?relation 'source-role))
		    (?targetCase (fget-value ?relation 'target-role))
		    (?aLink (create nil ?reification :creation-policy :lite-instance)))
	       (tell (?targetCase ?aLink ?target)
		     (?sourceCase ?aLink ?source)
		     (reification-relation ?aLink ?relation)  ;; TAR 10/11/2000
		     )
	       (store-link ?relation ?source ?target ?aLink)
	       ?aLink)))
      (when ?reification
	(or (lookup-link relation source target)
	    (create-link relation source target))) )))

(export 'create-reification)

(defun get-link (relation source sink)
  (declare (special *InsideQueryP*))
  (if *InsideQueryP*
      (lookup-link relation source sink)    ; Queries don't create links!
    (create-reification relation source sink)) )

(defun reification-holds (?link-object)	; TAR 10/11/2000
  (let* ((?relation (runtime-fget-value ?link-object 'reification-relation))
	 (?source   (runtime-fget-value ?relation 'source-role))
	 (?sink     (runtime-fget-value ?relation 'target-role)))
    (and ?relation
	 ?source
	 ?sink
	 (ask (?relation (?source ?link-object) (?sink ?link-object)))) ))

;;; Patch Loom3-0-168  1/4/01
;;; Fixed this to be able to find consequents of relations

;; Patched added above in #89

;;; Patch Loom3-0-169 2/16/01
;;; Fix obscure problem with incoherence detection when :clip-roles is
;;;   disabled and :single-valued roles are used

(defun collect-all-role-fillers (instance role &optional qualification)
  ;; Return the set of fillers of "role" and its "subOrSuper" roles
  ;;    in "instance", with duplicates removed;
  ;; TO DO: TRY TO PLACE THE "list-of" CALL INSIDE OF "form-n-ary-generator";
  ;; QUESTION: SHOULD THIS FUNCTION CALL "get-set-in-*world*"???;
  (let ((fillers (if (default-mode-p)                  ; RMM 3/9/93
                   (get-temporally-offset-set-of-instances
                    (run-time-call-role role instance t))
                   (execute-query
                    (run-time-call-role role instance t))))
	slotFillers)
    ;; Icky, but necessary to handle the pathological case of
    ;;  :single-valued roles with role clipping disabled which
    ;;  have multiple asserted fillers.
    (when (and (role-is-single-valued-p role)  ; TAR 2/16/01
	       (rest (setq slotFillers (get-slot-values instance role))))
      (loop for direct-filler in slotFillers
	  do (pushnew direct-filler fillers :test #'equal)))
    (if qualification
      (loop for f in fillers
            when (has-instance-p qualification f)
            collect f)
      fillers) ))

(defun collect-all-role-fillers-with-duplicates (instance role)
  ;; Return the set of fillers of "role" and its "subOrSuper" roles
  ;;    in "instance", WITHOUT removing duplicates;
  ;; QUESTION: SHOULD THIS FUNCTION CALL "get-set-in-*world*"???
  (let ((fillers (if (default-mode-p)	; RMM 3/9/93
		     (get-temporally-offset-set-of-instances
		      (run-time-call-role role instance nil))
		   (execute-query
		    (run-time-call-role role instance nil))))
	slotFillers)
    (if (and (role-is-single-valued-p role) ; TAR 2/16/01
	       (rest (setq slotFillers (get-slot-values instance role))))
	(append slotFillers fillers)
      fillers) ))

(defun feature-is-really-violated-p (feature instance)
  ;; The slot violated features was created to detect "implicit" 
  ;;    features missed by regular incoherence checking;
  ;; Currently, we only log max-1 violations and value restrictions;
  ;; Here, we double check that the implicit max-1 restriction is 
  ;;    still in force, or that the violated feature hasn't disappeared
  ;;    from the instance's type;
  (ecase (feature-type feature)
    (:max-restriction
     (or (role-is-single-valued-p (relation feature))
         (role-has-upper-bound-restriction-p
          instance (relation feature) (upper-bound feature))))
    (:value-restriction
     (multiple-value-bind (type residueFeatures)
                          (find-type&residue-features instance)

       (or (if (consp type)		; TAR 2/16/01
	       (loop for c in type
		   thereis (member feature (implied-restrictions c)))
	     (member feature (implied-restrictions type)))
           (member feature residueFeatures))))) )

;;; Patch Loom3-0-170 3/20/01
;;;  Remove unused and misspelled feature

;; See 124 above

;;; Patch Loom3-0-171 3/27/01
;;; Make this be resizable by user.

(defvar *default-relation-hashtable-size* 5000 
  "Default size for n-ary relation hashtables created in response to :hash-on-domains")

(export '(loom::*default-relation-hashtable-size*))

(defmethod seal-relation ((self N-ARY-RELATION))
  ;; Called by "help-seal-one-concept";
  ;; "self" is a non-binary computed relation;
  ;; Insure that its predicate function gets sealed;
  ;; Create tuple index if necessary;
  (declare (special *unsealedRelationPredicates*))
  (push self *unsealedRelationPredicates*)
  (pushnew :unsealed-predicate (system-attributes self))
  (if (hashed-relation-p self)
      (progn
	(when (null (tuple-index self))
	  (setf (tuple-index self)
             (make-hash-table :test #'equal
			      :size *default-relation-hashtable-size*)))
	(setf (key-matches-tuple-p-fn self) #'equal))
       (setf (key-matches-tuple-p-fn self)
	 (if (and (single-valued-p self)
		  (not (hashed-relation-p self)))
	     (let ((keyLength (1- (arity self))))
	       (case keyLength
		 (2 #'equal-places-1&2-p)
		 (3 #'equal-places-1&2&3-p)
		 (otherwise (find-or-create-key-matches-tuple-fn keyLength))))
	   #'equal))) )

;;; Patch Loom3-0-172 3/28/01
;;; Performance tuning for large systems.

;; Redefined to take a different set of arguments:
(eval-when (:load-toplevel :compile-toplevel :execute)
  (when (fboundp 'discard-index)
    (fmakunbound 'discard-index)))
(CLOS::defgeneric discard-index (self delete-p))

(defmethod discard-index ((self HISTORY-INDEX) delete-p)
  ;; Clear slots in "self" and recycle it;
  ;; Assumes that "(previous-index self)" is nil;
  ;; The 'delete-p' flag is set to NIL in the most common case
  ;;   where discard-index is called from advance-history-queues
  ;;   and the *list-of-*agent-time-1*-indices* is about to be
  ;;   reset anyway.
  (setf (previous-index (next-index self)) nil)
  (setf (next-index self) nil)
;  (setf (added-next-time-quantum self) nil)   ; TAR 4/15/94 - contexts!
;  (setf (removed-next-time-quantum self) nil)
;  (setf (time-point self) :discarded)
  (when (and delete-p
	     (eql (time-point self) (1- *agent-time*)))
    (delf *list-of-*agent-time-1*-indices* self))
  )

(defun unset-history-limit ()
  "Turn off history maintenance."
  ;; For each history instance, either place it in one of the lists
  ;;    *list-of-*agent-time-1*-histories* or *list-of-*agent-time*-histories*
  ;;    or else discard it;
  (when (null *generating-histories-p*)
    (return-from unset-history-limit nil))
  (let ((now *agent-time*)
	(now-1 (1- *agent-time*))
	timePoint)
    (loop for h in *list-of-oldest-histories*
	 do
	 (setq timePoint (time-point h))
	 (cond
	   ((= timePoint now)
	    (push h *list-of-*agent-time*-histories*))
	   ((= timePoint now-1)
	    (push h *list-of-*agent-time-1*-histories*))
	   (t
	    (discard-instance h))))
    (loop for ix in *list-of-oldest-indices*
	 do
	 (setq timePoint (time-point ix))
	 (cond
	   ((= timePoint now)
	    (push ix *list-of-*agent-time*-indices*))
	   ((= timePoint now-1)
	    (push ix *list-of-*agent-time-1*-indices*))
	   (t
	    (discard-index ix t))))
    (setq *generating-histories-p* nil) ))


(defun advance-history-queues ()
  ;; Discard previous instances that are now two time quanta removed from
  ;;    *agent-time*;
  ;; Reset the lists that record previous and about-to-be previous instances.
  ;; Called by "new-time-point" at the end of a match cycle;
  ;; All of this logic except for creation of non-existent instances could
  ;;    have happend simultaneously with "advance-time-clock".  However,
  ;;    creation of a new non existent instance must be deferred until after
  ;;    the recognition phase to allow newly created instances to link to
  ;;    the old non existent instance;
  (create-non-existent-instance)		; <= create before advancing queues
  (when (not *generating-histories-p*)
    ;; discard histories more than two quata old: 
    (loop for i in *list-of-*agent-time-1*-histories*
	 do (discard-instance i))
    ;; save list of histories that are one quantum old:
    (setq *list-of-*agent-time-1*-histories* *list-of-*agent-time*-histories*)
    ;; same thing for indices:
    (loop for ix in *list-of-*agent-time-1*-indices*
	 do (discard-index ix nil))
    (setq *list-of-*agent-time-1*-indices* *list-of-*agent-time*-indices*)
    (setq *list-of-*agent-time*-indices* nil))
      ;; prepare to record histories that are zero quanta old:
  (setq *list-of-*agent-time*-histories* nil) )


(defun recompute-list-of-oldest-indices (limitPoint)
  ;; Called by "set-history-limit";
  ;; If histories are already turned on, then, starting from
  ;;    *list-of-oldest-histories*, calculate a new list by running
  ;;    forwards in time from members of the old list;
  ;; Otherwise, combine members of *list-of-*agent-time*-histories* and
  ;;    *list-of-*agent-time-1*-histories* to generate a new list;
  (let (newIndexList)
    (flet ((push-newer-index (index)
	     (loop
	       (when (>= (time-point index) limitPoint)
		 (when (typep index 'HISTORY-INDEX)
		   (push index newIndexList))
		 (return nil))			; exit loop
	       (discard-index index t)
	       (setq index (next-index index)))))
      (cond
	(*list-of-oldest-indices*
	 (loop for ix in *list-of-oldest-indices*
	      do (push-newer-index ix)))
	((= limitPoint *agent-time*)
	 (loop for ix in *list-of-oldest-indices*
	      when (< (time-point ix) limitPoint)
	      do (discard-index ix t))
	 (setq newIndexList *list-of-*agent-time*-indices*))
	(t					; limitPoint <= *agent-time* - 1
	 (setq newIndexList *list-of-*agent-time-1*-indices*)
	 (loop for ix in *list-of-*agent-time*-indices*
	      unless (previous-index ix)
	      do (push ix newIndexList))))
      (setq *list-of-*agent-time*-indices* nil)
      (setq *list-of-*agent-time-1*-indices* nil)
      (setq *list-of-oldest-indices* newIndexList) )))


;;; Patch Loom3-0-173 4/30/01
;;; Fix misnamed function make-reification (inside get-link) in patch 167.

;;; Patch Loom3-0-174 5/17/01
;;; Added more error checking to assert-annotations (Patch #110)

;;; Patch Loom3-0-175 10/11/01
;;; Make this work properly if not all fillers are present

(defun apply-one-relationship (instance feature)
  ;; Helping function for "apply-strict-comparisons";
  ;; Assert a relation between role chain fillers as indicated by
  ;;    "feature", except when the indicated relationship is not
  ;;    primitive or when one or more role chains are not single-valued;
  (flet ((collect-filler (role)
	   (let ((fillers (collect-all-role-fillers instance role)))
	     (when (or (null fillers) (rest fillers))
	       (return-from apply-one-relationship nil))
	     (first fillers))))
    (let ((relationship (relationship feature))
	  (roles (roles feature)))
      (unless (primitive-p relationship)
	(return-from apply-one-relationship nil))
      (if (binary-p relationship)
	  (assert-role-filler
	    (collect-filler (first roles))
	    relationship
	    (collect-filler (second roles))
	    :strict)
	  (assert-tuple
	    (loop for r in roles collect (collect-filler r))
	    relationship)) )))

;;; Patch Loom3-0-176 11/15/01
;;; 

(defun find-all-visible-items (startContext alreadyVisited)
  (let ((visibleInstances nil)
        (visibleConcepts nil)
        (visibleRelations nil)
        (visibleBehaviors nil))
    (labels ((visible-item-p (item) (declare (ignore item)) t) ;; <== ** FIX THIS **
             (find-all-visible-items-helper (c)
               (when (member c alreadyVisited)
                 (return-from find-all-visible-items-helper nil))
               (push c alreadyVisited)
               (do-context-partition (nil instance (find-partition 
                                                    :instances
                                                    (context-partitions c)))
                 (when (and (not (meta-thing-p instance))
                            (visible-item-p instance))
                   (push instance visibleInstances)))
               (do-context-partition (nil concept (find-partition
                                                    :concepts
                                                    (context-partitions c)))
                 (when (and (user-defined-concept-p concept)
                            (visible-item-p concept))
                   (push concept visibleConcepts)))
               (do-context-partition (nil relation (find-partition
                                                    :relations
                                                    (context-partitions c)))
                 (when (and (user-defined-concept-p relation)
                            (visible-item-p relation))
                   (push relation visibleRelations)))
               (do-context-partition (nil behavior (find-partition
                                                    :behaviors
                                                    (context-partitions c)))
                 (when (visible-item-p behavior)
                   (push behavior visibleBehaviors)))
               (loop for parent in (parent-contexts c)
                     do (find-all-visible-items-helper parent))))
      (find-all-visible-items-helper startContext)
      ;; TO DO: FIGURE OUT IF THE ANSWERS ARE GUARANTEED TO BE DUPLICATE FREE!
      (values  visibleInstances
               visibleConcepts 
               visibleRelations
               visibleBehaviors
               alreadyVisited) )))

;;; Patch Loom3-0-177 11/16/01
;;; Fix bug in rewrite of FIND-NAME-CONFLICTS.

(defun find-name-conflicts (rawList)
  ;; Situation: "rawList" is an assumed DUPLICATE-FREE list of objects;
  ;; Detects multiple items in the "rawList" with the same name and returns
  ;;   a list of the names of the duplicates;
  ;; Tricky:  Since non-named objects get NIL as the value of the 
  ;;     unique-identifier function, we need to make sure ID is non-NIL
  ;;     before storing into the hash table;
  (flet ((unique-identifier (object)
           ;; The unique identifier is a name for named objects, otherwise
           ;;   NIL.
           (typecase object
             (BASIC-INSTANCE (identifier object))
	     (LOOM-OBJECT (name object))
             (CLOS-INSTANCE (let ((id (identifier object)))
                              (if (listp id)
                                nil
                                id) ))
             (T (name object))) ))
    (let ((ht (make-hash-table :size (length rawList)))
	  (result nil))
      (loop for item in rawList
	  as id = (unique-identifier item)
	  as seen = (gethash id ht)
	  when (and seen (not (eq seen item)))
	  do (pushnew id result)
	  else when id
	  do (setf (gethash id ht) item))
      result)))

;;; Patch Loom3-0-178 11/26/01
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

;;; Patch Loom3-0-179 1/16/02
;;; Fixup get-cached-types for incoherent instances

;; See #59 above.

;;; Patch Loom3-0-180 1/30/02
;;; Missing methods

(defun non-filler-conflicts-with-restriction-p
       (nonFiller role listOfRestrictions)
  ;; Helping function for "NOT-FILLED-BY-FEATURE.detect-default-conflict-p" and
  ;;    "NOT-FILLED-BY-FEATURE.default-feature-collides-with-strict-feature-p";
  ;; Return t if "nonFiller" conflicts with one of the implied
  ;;    filled-by restrictions attached to "instance";
  (loop for res in listOfRestrictions
        thereis (and (eq role (relation res))
		     (case (feature-type res)
		       (:filled-by
			(member nonFiller (role-fillers res) :test #'equal))
		       (otherwise nil)))) )

(defmethod default-feature-collides-with-strict-feature-p
	   ((self NOT-FILLED-BY-FEATURE) strictFeatures)
  ;; Return t if the feature "self" is incompatible with some feature in
  ;;    "strictFeatures";
  ;; A conflict will occur if
  ;;    (i) filler conflicts with a filled-by restriction.
  (let ((role (relation self)))
    (loop for nonFiller in (non-role-fillers self)
	thereis (non-filler-conflicts-with-restriction-p 
		 nonFiller role strictFeatures)) ))

(defmethod detect-default-conflict-p ((self NOT-FILLED-BY-FEATURE) instance)
  ;; Determine whether removing the default fillers specified by "self"
  ;;    on "instance" would cause a contradiction;
  ;; A conflict will occur if
  ;;    (i)  there is a strict filled-by assertion
  ;;    (ii) the fillers were strictly asserted to the instance
  (let ((role (relation self))
	(defaultNonFillers (non-role-fillers self))
	(strictRestrictions
	  (bag-append
	    (asserted-features instance)
	    (implied-restrictions (strict-db-type instance))))
	assertedFillers)
    (setq assertedFillers (get-asserted-role-fillers instance role))
    (loop for nonFiller in defaultNonFillers
	thereis (or (non-filler-conflicts-with-restriction-p
		     nonFiller role strictRestrictions)
		    (member nonFiller assertedFillers :test #'equal))) ))

;; Fix oversight
(defun compute-strict&default-fillers-tables (relation)
  ;; Called by "recompute-inherit-fillers-tables";
  ;; Recompute the indices for "relation" used in inheriting
  ;;    strict and default role fillers;
  (flet ((get-default-fillers (concept relation)
	   (loop for ftr in (default-features concept)
	       when (and (eq (feature-type ftr) :filled-by)
			 (eq (relation ftr) relation))
	       return (role-fillers ftr))))
    (parents-first-do-subconcepts (concept (implied-domain relation))
       ;; Safety test:  There could be unprocessed concepts that get
       ;;   picked up by the subconcept walk.  This skips them.  If they
       ;;   are relevant, then they will cause this function to be invoked
       ;;   again once they seal.
       (when (completed-p concept)
	 (loop for ftr in (implied-restrictions concept)
	     do (when (eq (relation ftr) relation)
		  (case (feature-type ftr)
		    (:filled-by 
		     (augment-strict-fillers-table
		      relation concept (role-fillers ftr)))
		    (:not-filled-by
		     (augment-default-fillers-table
		      relation concept (get-default-fillers concept relation))))))
	 (loop for ftr in (default-features concept)
	     when (and (eq (feature-type ftr) :filled-by)
		       (eq (relation ftr) relation))
	     do (augment-default-fillers-table
		 relation concept (role-fillers ftr))))) ))


;;; Patch Loom3-0-181 2/19/02
;;; Fix bug with feature monitoring when fillers are not classified instances.

(defun destroy-one-context (context)
  ;; Called by "destroy-context";
  ;; Destroy all links to "context";
  (loop for parent in (parent-contexts context)
        do (delf (child-contexts parent) context))
  ;; delete the entry for "context" from *context-table*:
  ;; Note: For speed, we avoid using "delete", which would always scan the 
  ;;   entire list.  Tricky: assumes BUILT-IN-THEORY is at the tail end of the 
  ;;   list.
  (loop for tail on *context-table*
        as entry = (first tail)
        when (eq (cdr entry) context)
        do
        (setf (first tail) (first (rest tail)))
        (setf (rest tail) (rest (rest tail))))
  ;; remove "context" from kb-to-context index:
  (when (eq (type-of-context context) :theory)
    (loop for kb in (list-knowledge-bases)
          when (member context (contexts kb))
          do (delf (contexts kb) context)))
  ;; remove "context" from all positions within the stack:
  (setq *context-stack*
        (delete context *context-stack*))
  ;; if "context" was the current context, push it on the stack
  ;;    just long enough to pop it off:
  (when (eq *context* context)
    (push context *context-stack*)
    (if (rest *context-stack*)
      (pop-context)
      (change-context
       (let ((parentContext (first (parent-contexts context))))
         (if (and parentContext
                  (not (discarded-p parentContext)))
           parentContext
           (get-context 'BUILT-IN-THEORY)))))
    (inform "~&Destroying current context, resetting current context to ~A.~%"
            (name *context*)))
  (when (ctxt context)
    (destroy-ctxt (ctxt context))) )

(CLOS::defmethod monitor-simple-feature 
	   ((feature COMPARISON-FEATURE) instance satisfiedP defaultP triggerInstances)
  ;; Plant role bombs to monitor support for the comparison "feature" on "instance";
  (declare (ignore triggerInstances))
  (let ((relationship (relationship feature))
	bomb)
    (if satisfiedP
	(progn
	  ;; place bombs on roles:
	  (loop for r in (roles feature)
	       when (relation-p r)
	       do (plant-trigger-role-bomb 
		    instance r feature satisfiedP defaultP :if-removed-p t))
	  ;; place bomb(s) on relationship:
	  (when (not (monotonic-p relationship))	; implies not :perfect
	    (multiple-value-bind (dummy fillers)
		(apply-rolechain-role-to-instance (first (roles feature)) instance)
	      (declare (ignore dummy))
	      (setq bomb (create-remote-bomb
			  instance feature satisfiedP defaultP))
	      (loop for f in fillers
		  when (classified-instance-p f)
		   do (plant-remote-role-bomb f relationship bomb :if-removed-p t)) )))
	(progn
	  ;; place bombs on roles:
	  (loop for r in (roles feature)
	       when (relation-p r)
	       do (plant-trigger-role-bomb 
		    instance r feature satisfiedP defaultP :if-added-p t))
	  ;; place bomb(s) on relationship:
	  (when (not (perfect-p relationship))
	    (multiple-value-bind (dummy fillers)
		(apply-rolechain-role-to-instance (first (roles feature)) instance)
	      (declare (ignore dummy))
	      (setq bomb (create-remote-bomb
			  instance feature satisfiedP defaultP))
	      (loop for f in fillers
		  when (classified-instance-p f)
		  do (plant-remote-role-bomb f relationship bomb :if-added-p t)) )))) ))

;;; Patch Loom3-0-182 2/*/02
;;; Fix more error conditions in conditioning.

(defun evaluate-expression (expression type &key disjunct-p)
  ;; Return a concept or relation (indicated by "type") defined by
  ;;    "expression";
  ;; "type" belongs to '(:concept :relation);
  ;; TO DO: TRY TO AVOID REPARSING ALREADY-PARSED EXPRESSIONS;
  (declare (special *conceptBeingConditioned*))
  (cond
    ((symbolp expression)
     (evaluate-symbolic-reference expression type))
    ((atom expression)                  ; literal or object blows through
     expression)
    ((let ((conjuncts (rest expression)))       ; RMM 6/24/94
       (and (eq (first expression) :and)
            (member *thing* conjuncts)
            (= (length conjuncts) 2)
            (evaluate-expression 
             (if (eq (second conjuncts) *thing*)
               (first conjuncts)
               (second conjuncts))
             type))))
    (t
 #L:trace-parse (trace-values "evaluate-expression" expression type)
     (let* ((newConcept (create-concept nil type nil))
	    (*parserContextStack* (list *loom-parse-graph*))
	    (*conceptBeingParsed*
	      (if (boundp '*conceptBeingConditioned*)
		  *conceptBeingConditioned*
		  newConcept)))
       (declare (special *parserContextStack* *conceptBeingParsed*))
       (parse-top-level-expression newConcept expression :definition)
       (setf (attributes newConcept) '(:system-defined))
       (setf (system-attributes newConcept) '(:definition-only))
       (when disjunct-p
	 (push :disjunct (system-attributes newConcept)))
       ;; Need to fill in "(source-definitions newConcept)"
       ;;    pin case it gets revised during classification
       (setq newConcept (condition&classify-subgraph newConcept))
       (unless (classified-p newConcept)
	 (if (boundp '*conceptBeingConditioned*)
	   (conditioning-error "Couldn't condition and classify concept ~A"
			       expression)
	   (integrity-check (classified-p newConcept))))
       (post-uncompleted-concept newConcept)
       newConcept))) )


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
		 (completed-p self) 	             ; TAR 2/19/2002
                 (consp (members (defined-set-feature self))))          ;  TAR 3/11/96
        (loop for m in (members (defined-set-feature self))
              for cxt = (context m)
              when cxt do (pushnew cxt contexts)))
      (highest-encompassing-context contexts) )))


;;; Patch Loom3-0-183 9/11/02
;;; Make this record productions for reintroduction.

(defun uncompile-one-cohort (cohort)
  ;; Eliminate "cohort" and post its corresponding production on the
  ;;    list of uncompiled productions;
  (when (primary-production cohort)
    (uncompile-production (primary-production cohort))
    (pushnew (primary-production cohort) *list-of-uncompiled-productions*)) )


;;; Patch Loom3-0-184 10/21/02
;;; Fix this to detect conflicts that occur with non-classified fillers.

(defmethod detect-default-conflict-p ((self VALUE-RESTRICTION) instance)
  ;; Helping method for "process-default-assertion-queue";
  ;; Return t if "self" conflicts with some asserted or strictly inherited
  ;;    restriction of "instance", or with the fillers of the corresponding role;
  (let ((role (relation self))
	(valueRestriction (value-restriction self)))
    (flet ((conflicting-value-restriction-p
	     (restrictions)
	     (loop for res in restrictions
		  thereis (and (eq (feature-type res) :VALUE-RESTRICTION)
			       (let ((relation (relation res)))
				 (or (subconcept-p role relation)
				     (subconcept-p relation role)))
			       (disjoint-concepts-p
				valueRestriction (value-restriction res))))))
      (or (conflicting-value-restriction-p 
	   (implied-restrictions (strict-db-type instance)))
	  (conflicting-value-restriction-p (asserted-features instance))
	  (loop for filler in (collect-all-role-fillers instance role)
	       when (not-has-instance-p valueRestriction filler)
	       do (when (classified-instance-p filler)
		    (plant-conflict-bomb
		     instance self :type-propagation t valueRestriction t filler))
		  (return t))) )))

;;; Patch Loom3-0-185  3/5/03
;;; Patch Loom3-0-186  3/6/03
;;; Simple patch to skolem-instance-p

(defmethod print-object ((self DB-INSTANCE) stream)
  #+:CLTL2(when *print-readably* (print-readably-error 'DB-INSTANCE self))
  (if *html-print-p*
    (format stream "~A" (html-reference self))
    (let* ((dbType (db-type self))
	   (printedType
	    (cond
	     ((not (member :long-print-names *loom-dialogue-features*))
	      nil)
	     ((or (discarded-p self)
		  (eq dbType :abandoned-by-merge))
	      `(,(object-name self) :discarded))
	     (dbType
	      (loop for conjunct 
		  in (find-named-superconcepts-of-supers (list-of dbType))
		  collect (name conjunct)))
	     (t
	      '(:UNTYPED)))))
      (format stream "|~:[I~;SK~]|~A~@[~A~]" 
	      (if (member *current-ctxt* 
			  (ctxt-inheritancelist (home-ctxt self)))
		(find :skolem (db-attributes self))
		(let ((*current-ctxt* (home-ctxt self)))
		  (find :skolem (db-attributes self))))
	      (identifier self) printedType))) )

;;; Patch Loom3-0-187  3/11/03
;;; 

(defun collect-previous-role-fillers (?instance ?role)
  ;; Retrieve the fillers of "?role" for "?instance" at time
  ;;    *previously*;
  (setq ?instance (womp-merge-pointers ?instance))
  (retrieve ?f (:previously (?role ?instance ?f))) )

;;; These two functions are called from code in "productions.lisp":
(defun detects-instance-of-p (?instance ?concept)
  ;; Helping function for "apply-cohort-to-binding-sets";
  ;; Return t if ?instance has just begun satisfing ?concept;
  (setq ?instance (womp-merge-pointers ?instance))
  (ask (:detects (?concept ?instance))) )

(defun undetects-instance-of-p (?instance ?concept)
  ;; Helping function for "apply-cohort-to-binding-sets";
  ;; Return t if ?instance has just ceased to satisfy ?concept;
  (setq ?instance (womp-merge-pointers ?instance))
  (ask (:undetects (?concept ?instance))) )

(defmethod has-instance-p ((concept UNARY-ENTITY) (instance DB-INSTANCE))
  ;; Return t iff "instance" is an instance of the concept "concept";
  (has-bc-instance-p
   concept
   (womp-merge-pointers instance)
   (and (not (backward-chaining-p concept))
	(loop for a in (antecedents concept) never (backward-chaining-p a)))
   nil) )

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
	(womp-merge-pointers *get-instance-cached-value*)
        (progn
          (setq *get-instance-cached-instance* self)
          (setq *get-instance-cached-value* (womp-merge-pointers (help-get-instance)))))
      (womp-merge-pointers (help-get-instance))) ))

;;; Patch Loom3-0-188  3/31/03
;;; More merge fixes.

(defmacro evaluate-tweak-value-filler (tweakFn &key skip-type-check-p)
  ;; Specialized macro called by "set-value", etc. to detect a reference
  ;;    to a non-existent filler, or to a filler that clashs with the range of
  ;;    the role being filled.  Also, a symbol or quoted symbol may be
  ;;    coerced to an instance;
  `(progn
     (setq filler
           (cond
            ((and (symbolp fillerOrId)
                  (not (constant-concept-p (implied-range role))))
             (or (get-instance fillerOrId)
                 (return-from ,tweakFn
                   (signal-tweak-value-error
                    :missing-instance no-error-p
                    fillerOrId role ',tweakFn))))
            ((and (quoted-p fillerOrId)
                  (symbolp (second fillerOrId)))
             (second fillerOrId))
            (t (womp-merge-pointers fillerOrId))))
     (when (and (not ,skip-type-check-p)
                (not-has-instance-p (implied-range role) filler))
       (return-from ,tweakFn
         (signal-tweak-value-error
          :type-clash no-error-p fillerOrId role ',tweakFn)))
     (when (member :read-only (attributes role))
       (return-from ,tweakFn
         (signal-tweak-value-error
          :read-only-assertion no-error-p instance role ',tweakFn)))
     ) )

(defun set-value (instanceOrId roleOrName fillerOrId &key context kb no-error-p)
  "Replace the current value of the single-valued role `roleOrName' on the
instance `instanceOrId' by `fillerOrId'.  If the new value clashes with the
role's type (range), abort the update and signal an error."
  (obsolete-argument set-value kb)
  (obsolete-argument set-value context)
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
role's type (range), or maximum cardinality restirctions, abort the update and signal an error
unless :no-error-p is non-NIL."
  (obsolete-argument set-values kb)
  (obsolete-argument set-values context)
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
            (pushnew filler fillers :test #'equal)))
    (setq max-cardinality
      (compute-maximum-role-cardinality-for-instance instance role nil))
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

(defun add-value (instanceOrId roleOrName fillerOrId &key context kb no-error-p)
  "Add the filler `fillerOrId' to the role `roleOrName' on the instance
`instanceOrId'.  If the role is single-valued and already has a filler,
or if the new value clashes with the role's type (range), abort the update
and signal an error."
  (obsolete-argument add-value kb)
  (obsolete-argument add-value context)
  (let (instance role filler)
    (evaluate-tweak-value-inputs add-value)
    (evaluate-tweak-value-filler add-value)
    (when (and (role-is-single-valued-p role)
	       (get-slot-value instance role)
	       (not (eql (get-slot-value instance role) filler)))
      (return-from add-value 
	(signal-tweak-value-error
	  :too-many-fillers no-error-p nil role 'add-value)))
    (help-add-value instance role filler)
    filler ))

(defun remove-value (instanceOrId roleOrName fillerOrId &key context kb no-error-p)
  "Remove the filler `fillerOrId' from the role `roleOrName' on the instance
`instanceOrId'."
  (obsolete-argument remove-value kb)
  (obsolete-argument remove-value context)
  (let (instance role filler)
    (evaluate-tweak-value-inputs remove-value)
    (evaluate-tweak-value-filler remove-value :skip-type-check-p t)
    (retract-role-filler instance role filler :retraction)
    filler ))


;;; Patch Loom3-0-188  3/31/03
;;; Added (tm) note.

(defvar *copyright-notice*
    "Loom Software Copyright (c) 1996 University of Southern California.  All rights reserved.")

(defun get-version-string ()
  "Returns a string identifying the current LOOM implementation."
  (flet ((return-only-one-line (string)
	   (subseq string 0 (or (position #\Return string :test #'char=)
				(position #\Newline string :test #'char=)))))
    (let ((softwareVersion (return-only-one-line
			     (software-version #+TI nil)))
          (softwareType (software-type))
	  (lispVersion (return-only-one-line
			 (lisp-implementation-version #+TI nil))))
      (when (string= softwareVersion "") (setq softwareVersion "??"))
      (when (string= lispVersion "") (setq lispVersion "??"))
      (when (string= softwareType softwareVersion) (setq softwareType "")) ; Mac
      (format nil "LOOM(tm) ~A (~A), patch ~D (~A) ~D ~A~:[~; Safe~]~%~
                ~A ~:[version ~;~]~A~%~A ~:[version ~;~]~A~%~A~%~
                Loom is a trademark of the University of Southern California."
	      *release-version*
	      *release-date*
	      *patch-level*
	      *patch-date*
              (vectorize-features)
              (power-level)
              (safe-mode)
	      (lisp-implementation-type)
	      (search "version" lispVersion :test #'char-equal)
	      lispVersion
	      softwareType
	      (search "version" softwareVersion :test #'char-equal)
	      softwareVersion
	      *copyright-notice*
	      ) )))

;;; Patch Loom3-0-190 4/1/03
;;; Some merge patches for reflexive relations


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
          (setq intoInstance (create-classified-instance intoId nil nil))
          (setf (multiple-identifiers intoInstance) (list intoID)))))
      ;; Now, there is an instance for intoInstance, but none for fromInstance
      ;; Save source definitions of instances before anything is merged
      (push fromId (multiple-identifiers intoInstance))
      ;; Result cannot be a skolem, since a new designator has been introduced
      (when (skolem-instance-p intoInstance)
        (removef (db-attributes intoInstance) :skolem)
        (setf (identifier intoInstance) fromId))
      ;; Change symbol table entries for fromInstance
      (intern-object fromid intoInstance :instances nil))
     ((eq fromInstance intoInstance)) ;; no action needed
     (t
      #L:trace-modify (trace-values "merge-instances" fromInstance "into" intoInstance)
      
      ;; Look for conflicting types before actually merging:
      (when (and (boundp '*exitIncoherentWorldP*)
                 ;; one of the instances may not have been matched yet:
                 (and (strict-db-type fromInstance)
                      (strict-db-type intoInstance))
                 (disjoint-concepts-p (strict-db-type fromInstance)
                                      (strict-db-type intoInstance)))
        #L:trace-merge (trace-values "merge instances: type conflict"
                                     fromInstance intoInstance)
        ;	   #L:trace-merge (break "merge-instances")
        (setq *exitIncoherentWorldP* (list fromInstance intoInstance))
        (throw 'incoherent-world-catcher :incoherent))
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
      (push :instance-being-merged (db-attributes intoInstance))
      (setf (merged-into-instance fromInstance) intoInstance)   ; TAR 03/17/2003
      (copy-role-fillers fromInstance intoInstance t :inverses-of-phantoms)
      ;; Conjuncts
      (loop for conjunct-support in (conjuncts-table fromInstance) do
	    (when (assertion-p (cdr conjunct-support))
	      (assert-conjunct intoInstance (car conjunct-support) :assertion)))
      ;; Features
      (loop for feature in (asserted-features fromInstance) do
	    (assert-feature intoInstance feature))
      (setf (merged-into-instance fromInstance) nil)    ; TAR 03/17/2003
      (removef (db-attributes intoInstance) :instance-being-merged)
      ;; Reactivate bombs that point at intoInstance
      (loop for bomb in (equivalence-memberships intoInstance) do
	    (reactivate-equivalence-bomb bomb))
      (loop for bomb in (equivalence-bombs intoInstance) do
	    (reactivate-equivalence-bomb bomb))
      ;; Redirect all pointers to fromInstance
      (eliminate-merging-instance fromInstance intoInstance)
      ;; Change symbol table entries for fromInstance:
      (let ((ids (or (multiple-identifiers fromInstance)
                     (list-of (identifier fromInstance)))))
        (loop for id in ids do
              (intern-object id intoInstance :instances nil)))
      ;; Result should not be a skolem, if a rigid designator has been introduced
      (when (and (skolem-instance-p intoInstance)
                 (not (skolem-instance-p fromInstance)))
        (removef (db-attributes intoInstance) :skolem)
        (setf (identifier intoInstance) fromId))
      ;; tell matcher to recompute derived knowledge for this instance
      (post-non-analyzable-modified-instance intoInstance :assertion (default-mode-p))
      (setf *last-merged-instance-agent-time* *agent-time*)))          ;  TAR 1/3/94
    intoInstance ))

(defmethod assert-phantom-inverse-role-filler 
           ((filler DB-INSTANCE) realRole instance)
  ;; Assert that "instance" is a filler of the phantom role on "filler";
  ;; TO DO: FIGURE OUT IF WE *ALWAYS* RECORD HISTORY OF PHANTOMS, OR JUST
  ;;    RECORD IF "justification" = :assertion;
  (let* ((phantomInverseRole (phantom-inverse-relation realRole))
	 (oldInstances (get-slot-values filler phantomInverseRole)))
    ;; record value of old phantom inverse fillers: 
    ;; add new phantom role filler:
    (setq instance (womp-merge-pointers instance))
    (unless (member instance oldInstances)        ;  TAR 11/28/94
      (set-slot-values 
       filler phantomInverseRole (cons instance oldInstances))) ))

(defmethod assert-inverse-half-role-filler
           ((filler DB-INSTANCE) role instance justification)
  ;; Assert the inverse role relationship, if one exists, that "instance" is
  ;;    a filler of the inverse of "role" in the instance "filler".
  (let ((inverseRole (inverse role)))
    (if (inverse role)
      (assert-half-role-filler
       filler inverseRole instance
       (get-slot-value filler inverseRole) justification)
      (progn
        (setq filler (womp-merge-pointers filler))
        (assert-phantom-inverse-role-filler filler role instance)
        ;;  If there is no inverse role, assert implied range to be a conjunct of
        ;;     "filler":
	(cond ((eq (implied-range role) *Thing*) nil)
	      ((eq (implied-range role) (loom-constant INCOHERENT))
	       (mark-instance-incoherent filler
		   (format nil "~S was asserted to be the filler of ~S on ~S and the range of ~S is INCOHERENT." filler role instance role)))
	      (t (assert-conjunct filler (implied-range role) :domain/range))))) ))

;;; Patch Loom3-0-191  7/23/03
;;; Fix this up to handle odd characters.

#-:lucid
(defun htmlify-string (string)
  ;; Do appropriate substitution of escape characters for HTML!
  (if (or (position #\< string)
          (position #\> string)
          (position #\& string)
          (position #\" string))
    (coerce (loop for char across string
                  when (eql char #\<)
                  append '(#\& #\l #\t #\;)
                  else when (eql char #\>)
                  append '(#\& #\g #\t #\;)
                  else when (eql char #\&)
                  append '(#\& #\a #\m #\p #\;)
                  else when (eql char #\")
                  append '(#\& #\q #\u #\o #\t #\;)
                  else collect char)
            'string)
    string))

;; Lucid's loop doesn't support "across"
#+:lucid
(defun htmlify-string (string)
  ;; Do appropriate substitution of escape characters for HTML!
  (if (or (position #\< string)
          (position #\> string)
          (position #\& string)
          (position #\" string))
    (coerce (loop for char in (coerce string 'list)
                  when (eql char #\<)
                  append '(#\& #\l #\t #\;)
                  else when (eql char #\>)
                  append '(#\& #\g #\t #\;)
                  else when (eql char #\&)
                  append '(#\& #\a #\m #\p #\;)
                  else when (eql char #\")
                  append '(#\& #\q #\u #\o #\t #\;)
                  else collect char)
            'string)
    string))

(defmethod html-print-object ((self T) stream)
  (format stream "~A<P>" (htmlify-string (prin1-to-string self))))

(defmethod html-print-object ((self TBOX-CONCEPT) stream)
  (labels ((html-format-object (object stream breakP indent)
	     (format stream "~:[~*~;~%~vT~]" breakP indent)
	     (typecase object
	       ((or CLOS-INSTANCE BASIC-INSTANCE)
		(prin1 object stream))
	       (CONS
		(format-list? object stream :breakP breakP :indent indent))
	       (otherwise
		(write-string (htmlify-string (prin1-to-string object)) stream))))
	   (format-list? (list stream &key breakP (indent 10))
             (if (consp list)
		 (cond ((eq (first list) 'quote)
			(format stream "~:[~*~;~%~vT~]'"  breakP indent)
			(format-list? (second list) stream :indent (+ indent 1)))
		       ((member (first list)
			    '(:satisfies :exists :for-all :for-some :collect :set-of))
			(format stream "~:[~*~;~%~vT~](~S ~S" 
				breakP indent (first list) (second list))
			(format-list? (if (eq (first list) :satisfies)  ; :collect, etc. as well?
					  (normalize-query (third list))
					(third list))
				      stream :breakp t :indent (+ indent 2))
			(format stream ")"))
		       ((member (first list) '(:at-least :at-most :exactly))
			(format stream "~:[~*~;~%~vT~](~9S ~D " 
				breakP indent (first list) (second list))
			(format-list? (third list) stream :indent (+ indent 12))
			(format stream ")"))
		       ((and (eq (first list) :relates)
			     (member (name (second list)) '(< > <> /= >= <= =)))
			(format stream "~:[~*~;~%~vT~](~{~2S ~S ~S~})" 
				breakP indent (rest list)))
		       ((member (first list)
				'(:through :through++ :through+- :through-+ :through--
				  :interval++ :interval+- :interval-+ :interval--))
			(format stream "~:[~*~;~%~vT~](~{~S ~A ~A~})" 
				breakP indent list))
		       (t (let* ((firstItem (first list))
				 (firstAtomP (atom firstItem))
				 (subIndent 
				  (if firstAtomP
				      (+ indent 
					 (min (+ 2 (length (format nil "~S"
							      (or (name firstItem) 
								  firstItem))))
					      12))
				    (+ indent 1))))
			    (loop for item in (if firstAtomP (rest list) list)
				 as break? = nil then t
				 initially (format stream "~:[~*~;~%~vT~](" breakP indent)
					   (when firstAtomP
					     (html-format-object firstItem stream nil indent)
					     (write-char #\Space stream))
				 do (format-list? item stream :breakp break?
						  :indent subIndent)
				 finally (format stream ")")))))
	       ;; CHANGE THIS: ??  USE BREAKP TO DETERMINE LINE BREAKS?
  	       ;(format stream "~<~%~20T~:;~S ~>" list)
		 (html-format-object list stream breakP indent)))
           (format-roles-clause (rolesClause stream)
             (format-list? 
              (loop for item in rolesClause
                    when (atom item)
                    collect (let ((role (get-relation item)))
                              (if (system-defined-concept-p role) item role))
                    else 
                    collect (cons (let ((role (get-relation (first item))))
                                    (if (system-defined-concept-p role) (first item) role))
				  ;; DO WE NEED TO WORRY ABOUT INSTANCES IN :value?
                                  (loop for (key value) on (rest item) by #'cddr
                                        collect key
                                        collect (if (eq key :type)
                                                  (get-concept value)
                                                  value))))
              stream))
           (dwim-filled-by-instances (definition)
             (cond ((atom definition)
                    definition)
                   ((not (search-tree-list-p '(:filled-by :one-of) definition))
                    definition)
                   ((eql (first definition) :filled-by)
                    `(:filled-by ,(second definition)
                         ,@(loop for i in (cddr definition)
                                 when (symbolp i)
                                 collect (or (get-instance i :error-p nil) i)
                                 else collect (dwim-filled-by-instances i))))
                   ((eql (first definition) :one-of)
                    `(:one-of
                      ,@(loop for i in (cdr definition)
                              when (symbolp i)
                              collect (or (get-instance i :error-p nil) i)
                              else collect (dwim-filled-by-instances i))))
                   (t (loop for form in definition
                            collect (dwim-filled-by-instances form))))) )
    (let (print-value)
      (loop for (defName . clauses) in (source-definitions self)
            do (format stream "(~A ~A" 
                       (typecase self 
                         (UNARY-CONCEPT "defconcept")
                         (TBOX-RELATION "defrelation")
                         (UNARY-RELATION "defproperty")
                         (t "defSOMETHING**"))
                       (if (eq defName (name self))       ;  TAR 3/8/96
                         (html-label self)
                         (html-label defName)))
	       (loop for (keywd value) on clauses by #'cddr
		 do (case keywd
		      ((:is :is-primitive) ;  TAR 3/11/96
		       (cond ((and (symbolp value)
				   (eql self
					(setq print-value
					  (typecase self
					    (UNARY-CONCEPT
					     (find-concept value
							   :no-warning-p t))
					    (TBOX-RELATION
					     (find-relation value
							    :no-warning-p t))
					    (UNARY-RELATION
					     (find-concept value
							   :no-warning-p t))))))
			      (format stream " ~S ~S" keywd
				      (or print-value value)))
			     ((and (consp value)
				   (member (first value) '(and :and or :or))
				   (symbolp (second value))
				   (null (cddr value))
				   (eql self
					(setq print-value
					  (typecase self
					    (UNARY-CONCEPT
					     (find-concept (second value)
							   :no-warning-p t))
					    (TBOX-RELATION
					     (find-relation (second value)
							    :no-warning-p t))
					    (UNARY-RELATION
					     (find-concept (second value)
							   :no-warning-p t))))))
			      (format stream " ~S (~S ~S)"
				      keywd (first value)
				      (or print-value (second value))))
			     (t (format stream "~%   ~:[:IS~;:IS-PRIMITIVE~] "
					(primitive-p self))
				(format-list?
				 (dwim-filled-by-instances
				  (getf (parsed-expressions self)
					:definition))
				 stream
				 :indent (if (primitive-p self) 17 7)))))
		      ((:antecedents :constraints :implies :defaults)
		       (format stream "~%   ~S " keywd)
		       (format-list? (dwim-filled-by-instances
				      (getf (parsed-expressions self)
					    (if (eql keywd :constraints)
						:implies
					      keywd)))
				     stream :indent (+ (length (symbol-name keywd)) 5)))
		      (:roles
		       (format stream "~%   ~S " keywd)
		       (format-roles-clause value stream))
		      ((:domain :range)
		       (format stream "~%   ~S " keywd)
		       (cond ((setq print-value (find-concept value :no-warning-p t))
			      (format stream "~A" print-value))
			     ((consp value)
			      (format-list? (mapcar #'(lambda (x) (or (find-concept x :no-warning-p t) x))
						    value)
					    stream 
					    :breakP nil
					    :indent (if (eq keywd :domain) 11 10)))
			     (t (format stream "~A" value))))
		      ((:domains)
		       (format stream "~%   ~S " keywd)
		       (format-list?
			(mapcar #'(lambda (x) (or (find-concept x :no-warning-p t) x))
				value)
			stream))
		      ((:function :predicate)
		       (format stream "~%   ~S " keywd)
		       (format stream "~A"
			       (with-output-to-string (s)
				 (format-list? value s
					       :indent (if (eq keywd :function) 13 14)))))
		      (:annotations
		       (format stream "~%   ~S " keywd)
		       (format-list? 
			(loop for v in value
			    when (atom v)
			    collect (or (find-concept v :no-warning-p t) v)
			    else collect (cons (or (find-relation
						    (first v) :no-warning-p t) 
						   (first v))
					       (mapcar #'(lambda (x) 
							   (or (find-instance 
								x :no-warning-p t)
							       x))
						       (rest v))))
			stream :indent 16))
		      (t (format stream "~%   ~S " keywd)
			 (format-list? value stream))))
	     (format stream ")<P>~%")) )))



;;; Patch Loom3-0-192  10/*/03
;;; 

;;; END OF LOOM 3.0 PATCHES ----------------------------------------------- ;

(in-package "LOOM")

(setf *patch-level* 191)
(setf *patch-date* "23-Jul-2003")


#+:TI(eval-when (load eval compile)
        (setq TICL::inhibit-fdefine-warnings inhibitRedefinitionWarningsP))
#+:LUCID(eval-when (load eval compile)
           (setq USER::*redefinition-action* inhibitRedefinitionWarningsP))
#+:EXCL(eval-when #-:allegro-v4.1(eval load compile)
                  #+:allegro-v4.1(:execute :load-toplevel :compile-toplevel)
          (setq EXCL::*redefinition-warnings* inhibitRedefinitionWarningsP))
#+:MCL(eval-when (:execute :load-toplevel :compile-toplevel)
	(setq CCL::*warn-if-redefine*  inhibitRedefinitionWarningsP))
