(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)
(tooltip-mode -1)

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/"))
(package-initialize)

;; Bootstrap use-package
(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))
(require 'use-package)
(setq use-package-always-ensure t)

(use-package evil
  :ensure t
  :init
  (setq evil-want-integration t) ;; required by evil-collection
  (setq evil-want-keybinding nil)
  (setq evil-want-C-u-scroll t)
  (setq evil-want-C-i-jump nil)
  :config
  (evil-mode 1))

(use-package evil-collection
  :after evil
  :ensure t
  :config
  (evil-collection-init))

;; Headings
(dolist (face '((org-level-1 . 1.35)
                (org-level-2 . 1.30)
                (org-level-3 . 1.20)
                (org-level-4 . 1.10)
                (org-level-5 . 1.10)
                (org-level-6 . 1.10)
                (org-level-7 . 1.10)
                (org-level-8 . 1.10)))
  (set-face-attribute (car face) nil
                      :font "Iosevka Nerd Font Mono"
                      :weight 'bold
                      :height (cdr face)))

;; Fixed-pitch Org elements
(set-face-attribute 'org-block nil :inherit 'fixed-pitch)
(set-face-attribute 'org-code nil :inherit '(shadow fixed-pitch))
(set-face-attribute 'org-verbatim nil :inherit '(shadow fixed-pitch))
(set-face-attribute 'org-special-keyword nil :inherit '(font-lock-comment-face fixed-pitch))
(set-face-attribute 'org-meta-line nil :inherit '(font-lock-comment-face fixed-pitch))
(set-face-attribute 'org-checkbox nil :inherit 'fixed-pitch)

(require 'org-indent)
(set-face-attribute 'org-indent nil :inherit '(org-hide fixed-pitch))

(use-package org
  :ensure t
  :config
  (add-hook 'org-mode-hook 'visual-line-mode)

  (require 'org-tempo))

(org-babel-do-load-languages
 'org-babel-load-languages
 '((python . t)
   (R . t)))  ;; add other languages here if needed

(use-package org-appear
  :commands (org-appear-mode)
  :hook     (org-mode . org-appear-mode)
  :config
  (setq org-hide-emphasis-markers t)  ; Must be activated for org-appear to work
  (setq org-appear-autoemphasis   t   ; Show bold, italics, verbatim, etc.
        org-appear-autolinks      t   ; Show links
		org-appear-autosubmarkers t)) ; Show sub- and superscripts

(use-package org-superstar
  :ensure t
  :hook (org-mode . org-superstar-mode)
  :config
  (setq org-superstar-remove-leading-stars t
        org-superstar-leading-bullet ?\s
        org-superstar-headline-bullets-list '("◉" "○" "✸" "✿" "▶")
        org-superstar-item-bullet-alist '((?+ . ?➤)
                                          (?- . ?•)
                                          (?* . ?◦))))

(defun my/prettify-symbols-setup ()
  ;; Checkboxes
  (push '("[ ]" . "") prettify-symbols-alist)
  (push '("[X]" . "") prettify-symbols-alist)
  (push '("[-]" . "" ) prettify-symbols-alist)

  ;; org-abel
  (push '("#+BEGIN_SRC" . ?≫) prettify-symbols-alist)
  (push '("#+END_SRC" . ?≫) prettify-symbols-alist)
  (push '("#+begin_src" . ?≫) prettify-symbols-alist)
  (push '("#+end_src" . ?≫) prettify-symbols-alist)

  (push '("#+BEGIN_QUOTE" . ?❝) prettify-symbols-alist)
  (push '("#+END_QUOTE" . ?❞) prettify-symbols-alist)

  ;; Drawers
  (push '(":PROPERTIES:" . "") prettify-symbols-alist)

  ;; Tags
  (push '(":projects:" . "") prettify-symbols-alist)
  (push '(":work:"     . "") prettify-symbols-alist)
  (push '(":inbox:"    . "") prettify-symbols-alist)
  (push '(":task:"     . "") prettify-symbols-alist)
  (push '(":thesis:"   . "") prettify-symbols-alist)
  (push '(":uio:"      . "") prettify-symbols-alist)
  (push '(":emacs:"    . "") prettify-symbols-alist)
  (push '(":learn:"    . "") prettify-symbols-alist)
  (push '(":code:"     . "") prettify-symbols-alist)

  (prettify-symbols-mode))

(add-hook 'org-mode-hook        #'my/prettify-symbols-setup)
(add-hook 'org-agenda-mode-hook #'my/prettify-symbols-setup)

(use-package general
  :ensure t
  :config
  (general-evil-setup t))

(general-create-definer my/leader
  :states '(normal visual motion)
  :keymaps 'override
  :prefix "SPC"
  :global-prefix "C-SPC")

(my/leader
  "f"  '(:ignore t :which-key "files")
  "ff" '(find-file :which-key "find file")
  "fr" '(recentf-open-files :which-key "recent files")
  "SPC" '(consult-buffer :which-key "buffers")
  "fs" '(save-buffer :which-key "save file"))

;; LSP keybinds
(my/leader
  "l"  '(:ignore t :which-key "lsp")
  "ld" '(lsp-find-definition :which-key "definition")
  "lr" '(lsp-find-references :which-key "references")
  "lh" '(lsp-describe-thing-at-point :which-key "help")
  "lf" '(lsp-format-buffer :which-key "format"))

(use-package which-key
  :ensure t
  :config
  (which-key-mode 1)
  (setq which-key-idle-delay 0.3))

(use-package vertico
  :ensure t
  :init
  (vertico-mode))

(use-package consult
  :ensure t
  :bind
  (;; C-x bindings
   ("C-x b" . consult-buffer)
   ("C-x C-r" . consult-recent-file)

   ;; Search
   ("C-s" . consult-line)
   ("M-y" . consult-yank-pop)))

(use-package lsp-mode
  :ensure t
  :commands (lsp lsp-deferred)
  :init
  (setq lsp-keymap-prefix "C-c l")
  :config
  (setq lsp-enable-snippet t
        lsp-enable-symbol-highlighting t
        lsp-headerline-breadcrumb-enable t))

(use-package lsp-ui
  :ensure t
  :after lsp-mode
  :config
  (setq lsp-ui-doc-enable t
        lsp-ui-doc-position 'at-point
        lsp-ui-sideline-enable t))

(use-package ess
  :ensure t
  :mode ("\\.R\\'" . ess-r-mode))

(setq lsp-enable-file-watchers t
	lsp-enable-folding t
	lsp-allow-single-file t)

(use-package python
  :hook (python-mode . lsp-deferred))
(use-package lsp-mode
  :config
  ;; Prefer ruff-lsp over pylsp
  (setq lsp-pylsp-server-command nil))

(with-eval-after-load 'lsp-mode
  (add-to-list 'lsp-language-id-configuration '(python-mode . "python"))

  (lsp-register-client
   (make-lsp-client
    :new-connection (lsp-stdio-connection '("ruff-lsp"))
    :activation-fn (lsp-activate-on "python")
    :server-id 'ruff-lsp)))
(add-hook 'python-mode-hook
   	  (lambda ()
   	    (add-hook 'before-save-hook #'lsp-format-buffer nil t)))

(use-package lsp-pyright
  :ensure t
  :after lsp-mode
  :hook (python-mode . (lambda ()
                         (require 'lsp-pyright))))

(use-package corfu
  :ensure t
  :init
  (global-corfu-mode))

(global-display-line-numbers-mode 1)
(setq display-line-numbers-type 'relative)

(use-package mood-line
  :ensure t
  :init
  (mood-line-mode))

(use-package vterm
  :ensure t
  :commands vterm
  :config
  ;; Don't let vterm fight Evil
  (setq vterm-shell "/bin/bash")
  (evil-set-initial-state 'vterm-mode 'emacs))

(defun my/vterm-bottom ()
  "Open or switch to vterm in the bottom half of the frame."
  (interactive)
  (let ((buf (get-buffer "*vterm*")))
    (if buf
	(display-buffer-in-side-window
	   buf '((side . bottom) (window-height . 0.5)))
	(progn
	(vterm)
	(display-buffer-in-side-window
	   (current-buffer)
	   '((side . bottom) (window-height . 0.5)))))))

(my/leader
  "t"  '(:ignore t :which-key "toggle")
  "vt" '(my/vterm-bottom :which-key "vterm (bottom)")
  "tt" '(vterm :which-key "vterm"))

(use-package doom-themes
  :ensure t
  :config
  ;; Enable doom-nord
  (load-theme 'doom-nord t)

  ;; Optional but recommended extras
  (doom-themes-visual-bell-config)
  (doom-themes-org-config))
