(org-babel-load-file
 (expand-file-name
  "config.org"
  user-emacs-directory))
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(custom-safe-themes
   '("3613617b9953c22fe46ef2b593a2e5bc79ef3cc88770602e7e569bbd71de113b"
     default))
 '(package-selected-packages
   '(consult corfu counsel doom-themes ess evil-collection
	     exec-path-from-shell general leuven-theme lsp-pyright
	     lsp-ui mindre-theme mood-line org-appear org-superstar
	     treesit-auto vertico vterm-toggle))
 '(package-vc-selected-packages
   '((mindre-theme :url "https://github.com/erikbackman/mindre-theme")
     (mood-line :url "https://github.com/jessiehildebrandt/mood-line"))))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
