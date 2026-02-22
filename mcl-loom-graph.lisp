;;-*- Mode: Lisp; Package: (GRAPHER (COMMON-LISP CCL)) -*-
(eval-when (load eval compile)
  (ccl:require :grapher))
(in-package  "GRAPHER")

(defclass object-node (node) 
  ((my-object  :initarg :object :accessor my-object :initform (loom:find-concept 'loom:thing))
   (my-parents  :initarg :parents :accessor node-parents :initform nil)
   (my-children :accessor node-children)))

(defmethod initialize-instance ((self object-node) &key raw-p)
  (call-next-method)
  (setf (node-children self) (mapcar #'(lambda(object)
                                       (make-instance 'object-node
                                                      :object object
                                                      :parents (list self)
                                                      :raw-p raw-p))
                                     (if raw-p
                                       (loom::sub-concepts (my-object self))
				       (loom::get-subrelations (my-object self)
							       :direct-p t)))))

#-:ccl-4.2
(eval-when (:compile-toplevel :load-toplevel :execute)

(defmacro with-clip-rect-intersect (rect &rest body)
    (let ((old (gensym))
          (new (gensym)))
      `(let ((,old (#_NewRgn))
             (,new (#_NewRgn)))
         (#_getclip ,old)
         (#_rectrgn ,new ,rect)
         (#_SectRgn ,old ,new ,new)
         (#_SetClip ,new)
         (unwind-protect
           (progn ,@body)
           (#_SetClip ,old)
           (#_DisposeRgn ,old)
           (#_DisposeRgn ,new)))))

) ;end eval-when

(defmethod node-draw ((self object-node))
  (when (call-next-method)
    (let* ((topleft (node-position self))
           (left (point-h topleft))
           (bottomright (add-points topleft (node-size self)))
           (bottom (point-v bottomright)))
      (rlet ((r :rect
                :topleft topleft
                :bottomright bottomright))
        (#_eraserect r)
        (#_framerect r)
        (#_moveto (+ left 3) (- bottom 5))
        (#_insetrect :ptr r :long #@(2 2))
        (without-interrupts
         (with-clip-rect-intersect r
           (with-pstrs ((str (object-name-string self)))
             (#_drawstring str))))))))

(defmethod object-name-string ((self object-node))
        (string (loom::name (my-object self))))

(defmethod node-click-event-handler ((object-node object-node) where)
  (declare (ignore where))
  (if (and (option-key-p)
           (or (control-key-p) (command-key-p)))
    (inspect (my-object object-node))
    (when (double-click-p)
      (loom::print-concept-definition 
       (loom::generate-object-definition (my-object object-node))))))

(defmethod node-size ((self object-node))
  (make-point (+ 10 (string-width (object-name-string self)))
              20))
#|
(make-instance 'grapher-window
       :root-node (make-instance 'object-node)
       :window-title "Object Graph")
              
|#
(export '(graph-concept graph-relation))

(defun graph-concept (&optional (concept-name 'loom::thing) &key raw-p)
  "Create and return a Macintosh window showing the subsumption graph below
`concept-name'.  The default value is THING.
C-M-Click prints the concept in the Listener.
Double Click calls the inspector."
  (make-instance 'grapher-window
       :root-node (make-instance 'object-node :object (loom:find-concept concept-name)
                                 :raw-p raw-p)
       :window-title "Loom Concept Graph"))

(defun graph-relation (&optional (relation-name 'loom::binary-tuple))
  "Create and return a Macintosh window showing the subsumption graph below
`relation-name'.  The default value is BINARY-TUPLE.
C-M-Click prints the relation in the Listener.
Double Click calls the inspector."
  (make-instance 'grapher-window
       :root-node (make-instance 'object-node :object (loom:find-relation relation-name))
       :window-title "Loom Relation Graph"))
