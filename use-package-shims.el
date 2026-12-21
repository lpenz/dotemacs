;;; use-package-shims.el --- use-package keyword shims for early preparation -*- lexical-binding: t; -*-

;;; Commentary:
;; Emacs 31 prepares `user-lisp-directory' before straight.el and general.el
;; are available.  This file teaches that pass about their use-package
;; keywords.  It is loaded both by early-init.el and by native compilation
;; subprocesses, which otherwise macroexpand the same sources without these
;; definitions.

;;; Code:

(require 'use-package)

(defvar use-package-keywords)
(defvar use-package-defaults)

;; Match the setting my-pkgmgmt installs before the modules are loaded at
;; runtime, so their compiled expansions keep the same defer semantics.
(setq use-package-always-defer t)

;; `:general' comes from general.el.  Emit plain `general-define-key' calls,
;; which are function calls and therefore byte-compile cleanly.  general.el
;; installs its real handler when it is loaded later.
(unless (memq :general use-package-keywords)
  (setq use-package-keywords
        (let (result)
          (dolist (keyword use-package-keywords (nreverse result))
            (push keyword result)
            (when (eq keyword :bind-keymap*)
              (push :general result))))))
(defun use-package-normalize/:general (_name _keyword args)
  "Return the general key definitions in ARGS."
  args)
(defun use-package-handler/:general (name _keyword args rest state)
  "Emit runtime `general-define-key' calls for NAME from ARGS.
Process the remaining keywords REST using STATE."
  (use-package-concat
   (use-package-process-keywords name rest state)
   (mapcar (lambda (arglist)
             `(funcall 'general-define-key ,@arglist :package ',name))
           args)))

;; `:straight' comes from straight.el.  With
;; `straight-use-package-by-default' the init file effectively adds this
;; keyword to every use-package form; reproduce that here so the compiled
;; files still arrange for straight to make their packages available.
(unless (memq :straight use-package-keywords)
  (setq use-package-keywords (cons :straight use-package-keywords)))
(unless (assq :straight use-package-defaults)
  (setq use-package-defaults
        (append use-package-defaults '((:straight '(t) t)))))
(defun use-package-normalize/:straight (name _keyword args)
  "Return the straight package names/recipes for NAME in ARGS."
  (mapcar (lambda (arg)
            (cond ((eq arg t) name)
                  ((and (consp arg) (memq (car arg) '(quote \`)))
                   (cadr arg))
                  (t arg)))
          args))
(defun use-package-handler/:straight (name _keyword args rest state)
  "Emit runtime `straight-use-package' calls for NAME from ARGS.
Process the remaining keywords REST using STATE."
  (append (mapcar (lambda (arg)
                    `(straight-use-package ',(if (eq arg t) name arg)))
                  args)
          (use-package-process-keywords name rest state)))

(provide 'use-package-shims)
;;; use-package-shims.el ends here
