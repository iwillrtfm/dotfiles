;; -*- lexical-binding: t; -*-
(setq gc-cons-threshold 100000000)

;; Improve performance with language servers.
(setq read-process-output-max (* 1024 1024)) ;; 1 M

(setq
inhibit-splash-screen t
inhibit-startup-screen t
inhibit-startup-message t
inhibit-startup-buffer-menu t)

(setq initial-major-mode 'fundamental-mode)

(setq
 make-backup-files nil
 auto-save-default nil
 create-lockfiles nil)

(unless (eq system-type 'darwin)
  (setq command-line-ns-option-alist nil))
(unless (memq initial-window-system '(x pgtk))
  (setq command-line-x-option-alist nil))

(unless noninteractive
  ;; In PGTK, this timeout introduces latency. Reducing it from the default 0.1
  ;; improves responsiveness of childframes and related packages.
  (when (boundp 'pgtk-wait-for-event-timeout)
    (setq pgtk-wait-for-event-timeout 0.001)))

(tool-bar-mode -1)
(menu-bar-mode -1)

(setq package-enable-at-startup nil)

(custom-set-faces
 ;; Default font for all text
 '(default ((t (:family "Liberation Mono" :height 140))))
 '(fixed-pitch ((t (:family "Liberation Mono" :height 130))))

 ;; Current line number
 '(line-number-current-line ((t (:foreground "yellow" :inherit line-number))))
 '(mode-line ((t (:family "Liberation Mono" :weight Bold))))

 ;; Comments italic
 '(font-lock-function-name-face ((t (:family "Liberation Mono":slant italic))))
 '(font-lock-variable-name-face ((t (:family "Liberation Mono":weight bold)))))
