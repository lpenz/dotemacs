;;; my-pkgmgmt.el --- My pkgmgmt configuration -*- lexical-binding: t; -*-

;;; Commentary:
;; My pkgmgmt configuration.

;;; Code:

(defvar bootstrap-version)

(setq-default straight-repository-branch "develop")

(let ((bootstrap-file
       (expand-file-name "straight/repos/straight.el/bootstrap.el" user-emacs-directory))
      (bootstrap-version 6))
  (unless (file-exists-p bootstrap-file)
    (with-current-buffer
        (url-retrieve-synchronously
         "https://raw.githubusercontent.com/radian-software/straight.el/develop/install.el"
         'silent 'inhibit-cookies)
      (goto-char (point-max))
      (eval-print-last-sexp)))
  (load bootstrap-file nil 'nomessage))

(declare-function straight-use-package "ext:straight.el")

;; `use-package' is built-in since Emacs 29; no need to install it via straight.
(require 'use-package)

(setq straight-use-package-by-default t)
(setq use-package-always-defer t)

(provide 'my-pkgmgmt)
;;; my-pkgmgmt.el ends here
