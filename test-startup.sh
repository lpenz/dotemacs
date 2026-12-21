#!/bin/bash

set -e -x

# The config uses `default-directory' as `user-emacs-directory', so the
# script has to run from the directory that contains init.el, regardless of
# where it was invoked from.
cd "$(dirname "$0")"

find user-lisp -name '*.elc' -delete
rm -f user-lisp/.user-lisp-autoloads.el

emacs --version
emacs --batch \
    --eval '(progn
              (defvar url-show-status)
              (let
                 ((debug-on-error t)
                  (url-show-status nil)
                  (user-emacs-directory default-directory)
                  (user-init-file (expand-file-name "init.el"))
                  (load-path (delq default-directory load-path)))
                 ;; Emacs 31 prepares user-lisp before the init file; do
                 ;; the same here so that this path is actually tested.
                 (load-file (expand-file-name "early-init.el"))
                 (when (fboundp (quote prepare-user-lisp))
                   (setq user-lisp-directory
                         (expand-file-name "user-lisp" user-emacs-directory))
                   ;; use-package probes packages while compiling; those
                   ;; demoted errors are expected before straight is loaded.
                   (let ((debug-on-error nil))
                     (prepare-user-lisp)))
                 (load-file user-init-file)
                 (run-hooks (quote after-init-hook))))'
