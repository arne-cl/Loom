(in-package "CL-USER")

(defvar *http-home-dir* 
    (namestring 
     (truename (make-pathname :directory (pathname-directory *load-truename*)))))

(load (merge-pathnames "defsys-loom" *http-home-dir*))

(with-compilation-unit () (make:oos 'loom-ontosaurus :compile))

(load (merge-pathnames (make-pathname :directory '(:relative "translators")
				      :name "defsys")
		       *http-home-dir*))

(with-compilation-unit () (make:oos 'loom-translators :compile))
