#!/bin/bash

set -e -x

# The config uses `default-directory' as `user-emacs-directory', so the
# script has to run from the directory that contains init.el, regardless of
# where it was invoked from.
cd "$(dirname "$0")"

find user-lisp -name '*.elc' -delete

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
                 (load-file user-init-file)
                 (run-hooks (quote after-init-hook))))'
