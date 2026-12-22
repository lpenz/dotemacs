;; early-init.el -*- lexical-binding: t; -*-

(setq-default native-comp-speed 2
              native-comp-async-report-warnings-errors nil
              native-comp-async-query-on-exit t
              native-comp-jit-compilation-deny-list '("\\(?:[/\\\\]\\.dir-locals\\.el$\\)"))
(setq load-prefer-newer t)
;; Emacs 31 prepares `user-lisp-directory' before init.el loads straight.el
;; and general.el.  Load the use-package keyword shims here and in native
;; compilation subprocesses, which otherwise macroexpand the same sources in
;; a pristine environment and produce incompatible .eln files.
(load (expand-file-name "use-package-shims.el" user-emacs-directory) nil t)
(defvar native-comp-async-env-modifier-form nil)
(setq native-comp-async-env-modifier-form
      `(progn
         ,native-comp-async-env-modifier-form
         (load ,(expand-file-name "use-package-shims.el" user-emacs-directory)
               nil t)))
(when (fboundp 'scroll-bar-mode) (scroll-bar-mode -1))
(when (fboundp 'tool-bar-mode) (tool-bar-mode -1))
(when (fboundp 'tooltip-mode) (tooltip-mode -1))
(when (fboundp 'menu-bar-mode) (menu-bar-mode -1))
(when (fboundp 'set-fringe-mode) (set-fringe-mode 10))
(setq visible-bell nil)
(setq-default inhibit-startup-screen t
              inhibit-startup-message t
              inhibit-splash-screen t
              initial-scratch-message nil
              inhibit-startup-buffer-menu t
              inhibit-startup-echo-area-message user-login-name)
(setq initial-major-mode 'fundamental-mode)
(setq package-enable-at-startup nil) ;; ensure package doesn't interfere
;; some things that are useful for lsp-mode and also during startup
(setq gc-cons-threshold 134217728
      read-process-output-max (* 1024 1024))

(provide 'early-init)
