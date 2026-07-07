;; ==========================================
;; 1. 极致纯净的 UI 视觉与基础性能设置
;; ==========================================
(setq inhibit-startup-screen t)
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(setq ring-bell-function 'ignore)

;; 优化垃圾回收，大幅提升文本渲染流畅度
(setq gc-cons-threshold (* 50 1024 1024)) 

;; 备份文件规范化管理
(setq backup-directory-alist `(("." . "~/.emacs.d/var/backups")))
(setq default-directory "~/")

;; ==========================================
;; 2. 专属文本守护：优雅的字体设置（Fira Code + 微软雅黑）
;; ==========================================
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

;; ==========================================
;; 3. 极其舒适的现代日常写作设置
;; ==========================================
;; 写作使用直观、清爽的普通行号
(setq display-line-numbers-type t)
(global-display-line-numbers-mode t)

;; 缩进与间距
(setq-default tab-width 4)
(setq-default indent-tab-mode nil)

;; 丝滑平稳的平滑滚动（非常适合长文阅读）
(setq scroll-margin 5)
(setq scroll-conservatively 101)
(setq mouse-wheel-scroll-amount '(1 ((shift) . 1)))

;; ==========================================
;; 4. 彻底安全的轻量包管理器
;; ==========================================
(require 'package)
(setq package-archives '(("gnu"   . "https://elpa.gnu.org/packages/")
                         ("melpa" . "https://melpa.org/packages/")))
(package-initialize)

;; 安全保险：仅在本地无缓存时刷新，平时启动绝不联网
(unless package-archive-contents
  (package-refresh-contents))

(require 'use-package)
(setq use-package-always-ensure t)

;; ==========================================
;; 5. 主题与视觉样式（全面守护视网膜）
;; ==========================================
(use-package doom-themes
  :ensure t
  :config
  ;; 使用 Solarized Dark（科学墨绿蓝，极度护眼）
  (load-theme 'doom-solarized-dark t)
  ;; 让 org-mode 的标题有更漂亮的背景底色和层级视觉
  (doom-themes-org-config))

;; ==========================================
;; 6. 殿堂级 Org-mode 专属体验优化
;; ==========================================
(defun my-org-mode-setup ()
  "让 Org-mode 变得像现代专业写作软件一样舒服"
  (visual-line-mode 1)      ; 开启软换行，长文排版绝不超出屏幕宽度
  (org-indent-mode 1)       ; 开启层级自动缩进，大纲树形结构一目了然
  (setq comment-anti-proportional-font-design t)) ; 防止中英文混排时标题字号撕裂

(add-hook 'org-mode-hook #'my-org-mode-setup)

;; ==========================================
;; 7. Emacs 自动生成的配置预留块（保持干净）
;; ==========================================
(custom-set-variables)
(custom-set-faces)
