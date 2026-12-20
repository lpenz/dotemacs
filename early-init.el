;; early-init.el -*- lexical-binding: t; -*-

(setq-default native-comp-speed 2
              native-comp-async-report-warnings-errors nil
              native-comp-async-query-on-exit t
              native-comp-jit-compilation-deny-list '("\\(?:[/\\\\]\\.dir-locals\\.el$\\)"))
(setq load-prefer-newer t)
;; Emacs 31+ byte-compiles and scrapes `user-lisp-directory' before
;; init.el loads straight.el and its packages, so use-package forms in
;; user-lisp fail during that pass.  Let init.el load the modules after
;; straight is ready instead.
(when (boundp 'user-lisp-auto-scrape)
  (setq user-lisp-auto-scrape nil))
(scroll-bar-mode -1)
(tool-bar-mode -1)
(tooltip-mode -1)
(menu-bar-mode -1)
(set-fringe-mode 10)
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
