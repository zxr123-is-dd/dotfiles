(setq inhibit-startup-screen t)
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(setq ring-bell-function 'ignore)

(setq gc-cons-threshold (* 50 1024 1024)) 

(setq backup-directory-alist `(("." . "~/.emacs.d/var/backups")))
(setq default-directory "~/")

(defun my-setup-fira-and-yahei ()
  (interactive)
  (when (display-graphic-p)
    (set-face-attribute 'default nil :font "Fira Code" :height 140)
    (set-fontset-font t 'han (font-spec :family "微软雅黑" :style "Regular"))
    (setq face-font-rescale-alist '(("微软雅黑" . 1.00)))))

(add-hook 'window-setup-hook #'my-setup-fira-and-yahei)
(add-hook 'after-make-frame-functions
          (lambda (frame)
            (with-selected-frame frame (my-setup-fira-and-yahei))))

(setq display-line-numbers-type t)
(global-display-line-numbers-mode t)

(setq-default tab-width 4)
(setq-default indent-tab-mode nil)

(setq scroll-margin 5)
(setq scroll-conservatively 101)
(setq mouse-wheel-scroll-amount '(1 ((shift) . 1)))

(require 'package)
(setq package-archives '(("gnu"   . "https://elpa.gnu.org/packages/")
                         ("melpa" . "https://melpa.org/packages/")))
(package-initialize)

(unless package-archive-contents
  (package-refresh-contents))

(require 'use-package)
(setq use-package-always-ensure t)

(use-package doom-themes
  :ensure t
  :config
  (load-theme 'doom-solarized-dark t)
  (doom-themes-org-config))

(defun my-org-mode-setup ()
  (visual-line-mode 1)
  (org-indent-mode 1)
  (setq comment-anti-proportional-font-design t))

(add-hook 'org-mode-hook #'my-org-mode-setup)

(custom-set-variables)
(custom-set-faces)
