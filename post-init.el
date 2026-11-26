(setq debug-on-error t)
(load-file "~/.emacs.d/local.el")
(set-frame-font "personal iosevka 14" t)
(with-eval-after-load 'eglot
  (fset #'eglot--snippet-expansion-fn #'ignore))
;; (setq-default display-line-numbers-type 'absolute)
;; (dolist (hook '(prog-mode-hook text-mode-hook conf-mode-hook))
;;   (add-hook hook #'display-line-numbers-mode))
(add-hook 'elpaca-after-init-hook #'show-paren-mode)
(setq make-backup-files t)
(setq vc-make-backup-files t)
(setq kept-old-versions 10)
(setq kept-new-versions 10)
(with-eval-after-load 'cc-mode
  (define-key c-mode-base-map (kbd "TAB") #'indent-for-tab-command))
;; (eldoc-add-command 'c-electric-paren)
(advice-add #'magit-version :override #'ignore)
(setq scroll-conservatively 0)
(setq c-ts-indent-offset 4)
(setq go-ts-indent-offset 4)
(add-to-list 'default-frame-alist '(fullscreen . maximized))
(setq select-enable-clipboard t)
(setq select-enable-primary t)
(setq save-interprogram-paste-before-kill t)
;; (global-whitespace-mode 1)
(setq eglot-ignored-server-capabilities
   '(:documentHighlightProvider :documentSymbolProvider :workspaceSymbolProvider
                                :codeActionProvider :codeLensProvider
                                :documentFormattingProvider
                                :documentRangeFormattingProvider
                                :documentOnTypeFormattingProvider
                                :documentLinkProvider :colorProvider
                                :foldingRangeProvider :executeCommandProvider
                                :inlayHintProvider :semanticTokensProvider
                                :typeHierarchyProvider :callHierarchyProvider
                                :diagnosticProvider))
(setq menu-bar-mode nil)
;; (global-visual-line-mode t)
(menu-bar-mode -1)
(setq scroll-preserve-screen-position nil)
(setq org-preview-latex-default-process 'dvisvgm)

;; (straight-use-package '(project :type built-in))
;; (straight-use-package '(xref :type built-in))

(setq c-default-style "stroustrup")
(add-to-list 'auto-mode-alist '("\\.h\\'" . c++-ts-mode))
(add-hook 'c-ts-mode-hook
          (lambda ()
            (setq c-ts-mode-indent-offset 4)))

(setq image-use-external-converter t)
(setq imagemagick-enabled-types t)

(require 'ffap)
;; (ffap-bindings)
(add-to-list 'ffap-c-path "/opt/homebrew/include/")
(add-to-list 'ffap-c++-path "/opt/homebrew/include/")
(keymap-global-set "C-x o" 'ffap)

(defun to-projects () "Go to projects folder" (interactive) (find-file "~/projects/"))

(use-package diminish
  :ensure t)

(add-hook 'prog-mode-hook (lambda () (interactive) (hs-minor-mode) (diminish 'hs-minor-mode "")))
(add-hook 'elpaca-after-init-hook (lambda () (interactive) (diminish 'whitespace-mode "")))
;; (add-hook 'elpaca-after-init-hook (lambda () (interactive) (diminish 'visual-line-mode "")))
(add-hook 'prog-mode-hook (lambda () (interactive) (diminish 'eldoc-mode "")))
(add-hook 'prog-mode-hook (lambda () (interactive) (diminish 'abbrev-mode "")))
(add-hook 'org-mode-hook (lambda () (interactive) (visual-line-mode 1) (diminish 'visual-line-mode "")))

(use-package ef-themes
  :ensure t)

(add-hook 'elpaca-after-init-hook
          (lambda ()
            (mapc (lambda (face)
                    (set-face-attribute face nil :underline nil :slant 'normal))
                  (face-list))))

(use-package doric-themes
  :ensure t
  :config
  (set-face-attribute 'default nil :family "personal iosevka" :height 140)
  (set-face-attribute 'variable-pitch nil :family "personal iosevka" :height 1.0)
  (set-face-attribute 'fixed-pitch nil :family "personal iosevka" :height 1.0)
  (let ((inhibit-redisplay t))
    (mapc #'disable-theme custom-enabled-themes)
    (load-theme 'doric-plum t)))

(use-package projectile
  :ensure t
  :diminish projectile-mode
  :bind-keymap ("C-c p" . projectile-command-map)
  :init
  (setq projectile-completion-system 'default)
  :config
  (projectile-mode t)
  (setq projectile-switch-project-action #'projectile-dired))

(use-package doom-themes
  :ensure t
  :custom
  ;; Global settings (defaults)
  (doom-themes-enable-bold nil)   ; if nil, bold is universally disabled
  (doom-themes-enable-italic nil)) ; if nil, italics is universally disabled

(use-package magit
  :ensure t)
;; (use-package nano-theme
;;   goofy ahh plugin setting global font faces despite not being used
;;   :ensure t)
;; (require 'view)
;; (keymap-global-set "C-v" (lambda () (interactive) (View-scroll-half-page-forward) (move-to-window-line nil)))
;; (keymap-global-set "M-v" (lambda () (interactive) (View-scroll-half-page-backward) (move-to-window-line nil)))

(setq whitespace-style '(face trailing tabs spaces space-mark tab-mark))

(when (native-comp-available-p)
  (use-package compile-angel
    :ensure t
    :demand t
    :config
    ;; The following disables compilation of packages during installation;
    ;; compile-angel will handle it.
    (setq package-native-compile nil)

    ;; Set `compile-angel-verbose' to nil to disable compile-angel messages.
    ;; (When set to nil, compile-angel won't show which file is being compiled.)
    (setq compile-angel-verbose t)

    ;; The following directive prevents compile-angel from compiling your init
    ;; files. If you choose to remove this push to `compile-angel-excluded-files'
    ;; and compile your pre/post-init files, ensure you understand the
    ;; implications and thoroughly test your code. For example, if you're using
    ;; the `use-package' macro, you'll need to explicitly add:
    ;; (eval-when-compile (require 'use-package))
    ;; at the top of your init file.
    (push "/init.el" compile-angel-excluded-files)
    (push "/early-init.el" compile-angel-excluded-files)
    (push "/pre-init.el" compile-angel-excluded-files)
    (push "/post-init.el" compile-angel-excluded-files)
    (push "/pre-early-init.el" compile-angel-excluded-files)
    (push "/post-early-init.el" compile-angel-excluded-files)
    (push "/custom.el" compile-angel-excluded-files)
    (push "/local.el" compile-angel-excluded-files)

    ;; A local mode that compiles .el files whenever the user saves them.
    ;; (add-hook 'emacs-lisp-mode-hook #'compile-angel-on-save-local-mode)

    ;; A global mode that compiles .el files prior to loading them via `load' or
    ;; `require'. Additionally, it compiles all packages that were loaded before
    ;; the mode `compile-angel-on-load-mode' was activated.
    (compile-angel-on-load-mode 1)
    :diminish compile-angel-on-load-mode))

(use-package exec-path-from-shell
  :if (and (or (display-graphic-p) (daemonp))
           (eq system-type 'darwin)) ; macOS only
  :demand t
  :functions exec-path-from-shell-initialize
  :config
  (dolist (var '("TMPDIR"
                 "LLDB_DAP"
                 "SSH_AUTH_SOCK" "SSH_AGENT_PID"
                 "GPG_AGENT_INFO"
                 ;; "FZF_DEFAULT_COMMAND" "FZF_DEFAULT_OPTS" ; fzf
                 "VIRTUAL_ENV" ; Python
                 "GOPATH" "GOROOT" "GOBIN" ; Go
                 ;; "CARGO_HOME" "RUSTUP_HOME" ; Rust
                 "NVM_DIR" "NODE_PATH" ; Node/JS
                 "LANG" "LC_CTYPE"))
    (add-to-list 'exec-path-from-shell-variables var))
  ;; Initialize
  (exec-path-from-shell-initialize))

;; Auto-revert in Emacs is a feature that automatically updates the
;; contents of a buffer to reflect changes made to the underlying file
;; on disk.
(use-package autorevert
  :ensure nil
  :commands (auto-revert-mode global-auto-revert-mode)
  :hook
  (elpaca-after-init . global-auto-revert-mode)
  :init
  (setq auto-revert-verbose nil)
  (setq auto-revert-interval 3)
  (setq auto-revert-remote-files nil)
  (setq auto-revert-use-notify t)
  (setq auto-revert-avoid-polling nil))

;; Recentf is an Emacs package that maintains a list of recently
;; accessed files, making it easier to reopen files you have worked on
;; recently.
(use-package recentf
  :ensure nil
  :commands (recentf-mode recentf-cleanup)
  :hook
  (elpaca-after-init . recentf-mode)

  :init
  (setq recentf-auto-cleanup (if (daemonp) 300 'never))
  (setq recentf-exclude
        (list "\\.tar$" "\\.tbz2$" "\\.tbz$" "\\.tgz$" "\\.bz2$"
              "\\.bz$" "\\.gz$" "\\.gzip$" "\\.xz$" "\\.zip$"
              "\\.7z$" "\\.rar$"
              "COMMIT_EDITMSG\\'"
              "\\.\\(?:gz\\|gif\\|svg\\|png\\|jpe?g\\|bmp\\|xpm\\)$"
              "-autoloads\\.el$" "autoload\\.el$"))

  :config
  ;; A cleanup depth of -90 ensures that `recentf-cleanup' runs before
  ;; `recentf-save-list', allowing stale entries to be removed before the list
  ;; is saved by `recentf-save-list', which is automatically added to
  ;; `kill-emacs-hook' by `recentf-mode'.
  (add-hook 'kill-emacs-hook #'recentf-cleanup -90))

;; savehist is an Emacs feature that preserves the minibuffer history between
;; sessions. It saves the history of inputs in the minibuffer, such as commands,
;; search strings, and other prompts, to a file. This allows users to retain
;; their minibuffer history across Emacs restarts.
(use-package savehist
  :ensure nil
  :commands (savehist-mode savehist-save)
  :hook
  (elpaca-after-init . savehist-mode)
  :init
  (setq history-length 300)
  (setq savehist-autosave-interval 600))

;; save-place-mode enables Emacs to remember the last location within a file
;; upon reopening. This feature is particularly beneficial for resuming work at
;; the precise point where you previously left off.
(use-package saveplace
  :ensure nil
  :commands (save-place-mode save-place-local-mode)
  :hook
  (elpaca-after-init . save-place-mode)
  :init
  (setq save-place-limit 400))

;; Enable `auto-save-mode' to prevent data loss. Use `recover-file' or
;; `recover-session' to restore unsaved changes.
(setq auto-save-default t)

;; Trigger an auto-save after 300 keystrokes
(setq auto-save-interval 300)

;; Trigger an auto-save 30 seconds of idle time.
(setq auto-save-timeout 30)

;; (use-package company
;;   :straight (company :type git :host nil :repo "https://github.com/fogusawogus/company-mode")
;;   ;; see company childframe frontend
;;   ;; make sure to change company-tng in ./var/straight/build/company/company-tng.el
;;   ;; right now dont need to do ^ bc have own custom repo with that change
  ;; :ensure t)
;;   :config
;;   (add-hook 'elpaca-after-init-hook 'company-tng-mode)
;;   (add-hook 'elpaca-after-init-hook 'global-company-mode)
;;   (setq completion-ignore-case t)
;;   (setq company-minimum-prefix-length 2)
;;   (setq company-idle-delay nil)
;;   (setq company-inhibit-inside-symbols t)
;;   (setq company-dabbrev-other-buffers t)
;;   (setq company-dabbrev-code-other-buffers t)
;;   (setq company-backends '((company-dabbrev-code company-capf company-files company-yasnippet)))
;;   (setq company-dabbrev-code-ignore-case nil)
;;   (setq company-files-exclusions '(".git/" ".DS_Store" "makefile"))
;;   (setq company-dabbrev-downcase nil)
;;   (setq company-dabbrev-ignore-case t)
;;   ;; (setq company-transformers '(delete-consecutive-dups
;;   ;;                              company-sort-by-occurrence
;;   ;;                              company-sort-prefer-same-case-prefix))
;;   (define-key company-active-map (kbd "C-n") nil)
;;   (define-key company-active-map (kbd "C-p") nil)
;;   (setq company-tooltip-align-annotations t))

(use-package corfu
  :ensure t
  :hook ((prog-mode . corfu-mode)
         (shell-mode . corfu-mode)
         (eshell-mode . corfu-mode))
  :custom
  (read-extended-command-predicate #'command-completion-default-include-p)
  (text-mode-ispell-word-completion nil)
  (tab-always-indent 'complete)
  (enable-recursive-minibuffers t)
  (context-menu-mode t)
  (dabbrev-case-replace nil)
  ;; (dabbrev-select-buffers-function #'projectile-project-buffers)
  (completion-ignore-case t)
  (corfu-auto nil)
  (corfu-auto-delay 0)
  ;; (corfu-cycle t)
  (corfu-preselect 'prompt)
  :bind
  (:map corfu-map
        ;; ("C-SPC" . corfu-info-documentation)
        ("TAB" . corfu-next)
        ([tab] . corfu-next)
        ("S-TAB" . corfu-previous)
        ([backtab] . corfu-previous)
        ([remap next-line] . nil)
        ([remap previous-line] . nil)
        ([remap scroll-up-command] . nil)
        ([remap scroll-down-command] . nil)
        ("C-<return>" . corfu-insert)
        ([remap move-end-of-line] . nil)
        )
  :config
  (keymap-set corfu-map "RET" `(menu-item "" nil :filer
                                          ,(lambda (&optional _)
                                             (and (derived-mode-p 'eshell-mode 'comint-mode)
                                                  #'corfu-send))))
  :init
  (corfu-history-mode t)
  (global-corfu-mode))

(use-package cape
  :ensure t
  ;; Bind prefix keymap providing all Cape commands under a mnemonic key.
  ;; Press C-c p ? to for help.
  :commands (cape-dabbrev cape-file cape-elisp-block )
  ;; :bind ("C-c p" . cape-prefix-map) ;; Alternative key: M-<tab>, M-p, M-+
  ;; Alternatively bind Cape commands individually.
  ;; :bind (("C-c p d" . cape-dabbrev)
  ;;        ("C-c p h" . cape-history)
  ;;        ("C-c p f" . cape-file)
  ;;        ...)
  :config
  (setq company-dabbrev-code-ignore-case nil)
  :init
  ;; Add to the global default value of `completion-at-point-functions' which is
  ;; used by `completion-at-point'.  The order of the functions matters, the
  ;; first function returning a result wins.  Note that the list of buffer-local
  ;; completion functions takes precedence over the global list.
  ;; (add-hook 'completion-at-point-functions (cape-capf-super #'cape-dabbrev #'cape-history #'cape-elisp-block #'cape-history #'cape-dict))
  (add-hook 'completion-at-point-functions (cape-capf-super #'cape-dabbrev #'cape-elisp-block #'cape-history #'yasnippet-capf))
  ;; (add-hook 'completion-at-point-functions #'cape-dabbrev)
  (add-hook 'completion-at-point-functions #'cape-file)
  ;; (add-hook 'completion-at-point-functions #'cape-history)
  ;; (add-hook 'completion-at-point-functions #'cape-dict)
  ;; (add-hook 'completion-at-point-functions #'cape-elisp-block)
  )

(use-package vertico
  :ensure t
  :init
  (vertico-mode))

(use-package orderless
  :ensure t
  :custom
  ;; (orderless-style-dispatchers '(orderless-affix-dispatch))
  ;; (orderless-component-separator #'orderless-escapable-split-on-space)
  (completion-styles '(orderless basic))
  (completion-category-overrides '((file (styles partial-completion))))
  (completion-category-defaults nil)) ;; Disable defaults, use our settings

(use-package marginalia
  :ensure t
  :hook
  (elpaca-after-init . marginalia-mode))

(use-package embark
  :ensure t
  ;; Embark is an Emacs package that acts like a context menu, allowing
  ;; users to perform context-sensitive actions on selected items
  ;; directly from the completion interface.
  :commands (embark-act
             embark-dwim
             embark-export
             embark-collect
             embark-bindings
             embark-prefix-help-command)
  :bind
  (("C-." . embark-act)         ;; pick some comfortable binding
   ("C-;" . embark-dwim)        ;; good alternative: M-.
   ("C-h B" . embark-bindings)) ;; alternative for `describe-bindings'

  :init
  (setq prefix-help-command #'embark-prefix-help-command)

  :config
  (embark-auto-prefix-help-mode t)
  ;; Hide the mode line of the Embark live/completions buffers
  (add-to-list 'display-buffer-alist
               '("\\`\\*Embark Collect \\(Live\\|Completions\\)\\*"
                 nil
                 (window-parameters (mode-line-format . none))))
  :diminish embark-auto-prefix-help-mode)

(use-package embark-consult
  :ensure t
  :hook
  (embark-collect-mode . consult-preview-at-point-mode))

(use-package consult
  :ensure t
  :bind (;; C-c bindings in `mode-specific-map'
         ("C-c M-x" . consult-mode-command)
         ("C-c h" . consult-history)
         ("C-c k" . consult-kmacro)
         ("C-c m" . consult-man)
         ("C-c i" . consult-info)
         ([remap Info-search] . consult-info)
         ;; C-x bindings in `ctl-x-map'
         ("C-x M-:" . consult-complex-command)
         ("C-x b" . consult-buffer)
         ("C-x 4 b" . consult-buffer-other-window)
         ("C-x 5 b" . consult-buffer-other-frame)
         ("C-x t b" . consult-buffer-other-tab)
         ("C-x r b" . consult-bookmark)
         ("C-x p b" . consult-project-buffer)
         ;; Custom M-# bindings for fast register access
         ("M-#" . consult-register-load)
         ("M-'" . consult-register-store)
         ("C-M-#" . consult-register)
         ;; Other custom bindings
         ("M-y" . consult-yank-pop)
         ;; M-g bindings in `goto-map'
         ("M-g e" . consult-compile-error)
         ("M-g f" . consult-flymake)
         ("M-g g" . consult-goto-line)
         ("M-g M-g" . consult-goto-line)
         ("M-g o" . consult-outline)
         ("M-g m" . consult-mark)
         ("M-g k" . consult-global-mark)
         ("M-g i" . consult-imenu)
         ("M-g I" . consult-imenu-multi)
         ;; M-s bindings in `search-map'
         ("M-s d" . consult-find)
         ("M-s c" . consult-locate)
         ("M-s g" . consult-grep)
         ("M-s G" . consult-git-grep)
         ("M-s r" . consult-ripgrep)
         ("M-s l" . consult-line)
         ("M-s L" . consult-line-multi)
         ("M-s k" . consult-keep-lines)
         ("M-s u" . consult-focus-lines)
         ;; Isearch integration
         ("M-s e" . consult-isearch-history)
         :map isearch-mode-map
         ("M-e" . consult-isearch-history)
         ("M-s e" . consult-isearch-history)
         ("M-s l" . consult-line)
         ("M-s L" . consult-line-multi)
         ;; Minibuffer history
         :map minibuffer-local-map
         ("M-s" . consult-history)
         ("M-r" . consult-history))

  ;; Enable automatic preview at point in the *Completions* buffer.
  :hook (completion-list-mode . consult-preview-at-point-mode)

  :init
  ;; Optionally configure the register formatting. This improves the register
  (setq register-preview-delay 0.5
        register-preview-function #'consult-register-format)

  ;; Optionally tweak the register preview window.
  (advice-add #'register-preview :override #'consult-register-window)

  ;; Use Consult to select xref locations with preview
  (setq xref-show-xrefs-function #'consult-xref
        xref-show-definitions-function #'consult-xref)

  ;; Aggressive asynchronous that yield instantaneous results. (suitable for
  ;; high-performance systems.) Note: Minad, the author of Consult, does not
  ;; recommend aggressive values.
  ;; Read: https://github.com/minad/consult/discussions/951
  ;;
  ;; However, the author of minimal-emacs.d uses these parameters to achieve
  ;; immediate feedback from Consult.
  (setq consult-async-input-debounce 0.02
        consult-async-input-throttle 0.05
        consult-async-refresh-delay 0.02)

  :config
  (consult-customize
   consult-theme :preview-key '(:debounce 0.2 any)
   consult-ripgrep consult-git-grep consult-grep
   consult-bookmark consult-recent-file consult-xref
   consult-source-bookmark consult-source-file-register
   consult-source-recent-file consult-source-project-recent-file
   ;; :preview-key "M-."
   :preview-key '(:debounce 0.4 any))
  (setq consult-narrow-key "<"))

(use-package vundo
  :bind ("C-c v" . vundo)
  :ensure t)


(use-package kirigami
  :ensure t
  :commands (kirigami-open-fold
             kirigami-open-fold-rec
             kirigami-close-fold
             kirigami-toggle-fold
             kirigami-open-folds
             kirigami-close-folds-except-current
             kirigami-close-folds))

(use-package dumb-jump
  ;; bruh windows needs to use command prompt
  :ensure t
  :init
  ;; Register `dumb-jump' as an xref backend so it integrates with
  ;; `xref-find-definitions'. A priority of 90 ensures it is used only when no
  ;; more specific backend is available.
  (add-hook 'xref-backend-functions #'dumb-jump-xref-activate 90)

  (setq dumb-jump-aggressive nil)
  ;; (setq dumb-jump-quiet t)

  ;; Number of seconds a rg/grep/find command can take before being warned to
  ;; use ag and config.
  (setq dumb-jump-max-find-time 3)

  ;; Use `completing-read' so that selection of jump targets integrates with the
  ;; active completion framework (e.g., Vertico, Ivy, Helm, Icomplete),
  ;; providing a consistent minibuffer-based interface whenever multiple
  ;; definitions are found.
  (setq xref-show-definitions-function #'consult-xref)
  (setq dumb-jump-selector 'completing-read)
  (setq dumb-jump-rg-search-args "--pcre2 --follow")

  ;; If ripgrep is available, force `dumb-jump' to use it because it is
  ;; significantly faster and more accurate than the default searchers (grep,
  ;; ag, etc.).
  (when (executable-find "rg")
    (setq dumb-jump-force-searcher 'rg)
    (setq dumb-jump-prefer-searcher 'rg)))

(use-package yasnippet
  :ensure t
  :diminish yas-minor-mode
  :commands (yas-minor-mode
             yas-global-mode)

  :hook
  (elpaca-after-init . yas-global-mode)

  :custom
  (yas-also-auto-indent-first-line t)  ; Indent first line of snippet
  (yas-also-indent-empty-lines t)
  (yas-snippet-revival nil)  ; Setting this to t causes issues with undo
  (yas-wrap-around-region nil) ; Do not wrap region when expanding snippets
  ;; (yas-triggers-in-field nil)  ; Disable nested snippet expansion
  ;; (yas-indent-line 'fixed) ; Do not auto-indent snippet content
  ;; (yas-prompt-functions '(yas-no-prompt))  ; No prompt for snippet choices

  :init
  ;; Suppress verbose messages
  (setq yas-verbosity 0))

(use-package stripspace
  :ensure t
  :commands stripspace-local-mode

  ;; Enable for prog-mode-hook, text-mode-hook, conf-mode-hook
  :hook ((prog-mode . stripspace-local-mode)
         (text-mode . stripspace-local-mode)
         (conf-mode . stripspace-local-mode))

  :custom
  ;; The `stripspace-only-if-initially-clean' option:
  ;; - nil to always delete trailing whitespace.
  ;; - Non-nil to only delete whitespace when the buffer is clean initially.
  ;; (The initial cleanliness check is performed when `stripspace-local-mode'
  ;; is enabled.)
  (stripspace-only-if-initially-clean nil)

  ;; Enabling `stripspace-restore-column' preserves the cursor's column position
  ;; even after stripping spaces. This is useful in scenarios where you add
  ;; extra spaces and then save the file. Although the spaces are removed in the
  ;; saved file, the cursor remains in the same position, ensuring a consistent
  ;; editing experience without affecting cursor placement.
  (stripspace-restore-column t)
  :diminish stripspace-local-mode)

;; (use-package diff-hl
;;   :ensure t
;;   :commands (diff-hl-mode
;;              global-diff-hl-mode)
;;   :hook (prog-mode . diff-hl-mode)
;;   :init
;;   (diff-hl-flydiff-mode t)
;;   (setq diff-hl-flydiff-delay 0.4)  ; Faster
;;   (setq diff-hl-show-staged-changes nil)  ; Realtime feedback
;;   (setq diff-hl-update-async t))  ; Do not block Emacs

(use-package org
  :commands (org-mode org-version)
  :mode
  ("\\.org\\'" . org-mode)
  :custom
  (org-hide-leading-stars t)
  (org-startup-indented t)
  (org-adapt-indentation nil)
  (org-edit-src-content-indentation 0)
  (org-log-done 'time)
  (org-hide-emphasis-markers t)
  (org-return-follows-link t)
  ;; (org-fontify-done-headline t)
  ;; (org-fontify-todo-headline t)
  ;; (org-fontify-whole-heading-line t)
  ;; (org-fontify-quote-and-verse-blocks t)
  (org-startup-truncated t)
  :config

  (setq org-directory "~/org/")
  (defun org-home () "Go to org home directory" (interactive) (find-file "~/org/main.org"))
  (setq org-agenda-files '("~/org"))
  (global-set-key (kbd "C-c c a") 'org-capture)
  (global-set-key (kbd "C-c a g") 'org-agenda)
  (global-set-key (kbd "C-c l i") 'org-store-link)
  (defvar my/org-inbox-file  (expand-file-name "inbox.org"  org-directory))
  (defvar my/org-todo-file   (expand-file-name "todo.org"   org-directory))
  (defvar my/org-work-file   (expand-file-name "work.org"   org-directory))
  (defvar my/org-notes-file  (expand-file-name "notes.org"  org-directory))
  (defvar my/org-cbrgel-file (expand-file-name "cbrgel.org" org-directory))

  (setq org-todo-keywords
        '((sequence "TODO(t)" "NEXT(n)" "WAITING(w@/!)" "|" "DONE(d!)" "CANCELLED(c@)")))
  (when (fboundp 'doric-themes-with-colors)
    (doric-themes-with-colors
      (setq org-todo-keyword-faces
            `(("TODO"      . (:foreground ,fg-red            :weight bold))
              ("NEXT"      . (:foreground ,fg-accent          :weight bold))
              ("WAITING"   . (:foreground ,fg-yellow          :weight bold))
              ("DONE"      . (:foreground ,fg-green           :weight bold))
              ("CANCELLED" . (:foreground ,fg-shadow-subtle   :weight bold))))))
  (setq org-log-into-drawer t)
  (setq org-deadline-warning-days 7)
  (setq org-agenda-skip-deadline-prewarning-if-scheduled t)
  (setq org-agenda-time-grid
        '((daily today require-timed)
          (800 1000 1200 1400 1600 1800 2000)
          "......" "----------------"))
  (setq org-agenda-start-with-log-mode t)
  (setq org-capture-templates
        `(("g" "General Capture" entry
           (file+headline my/org-inbox-file "Inbox")
           "* %?\n:PROPERTIES:\n:CREATED: %U\n:END:\n%i"
           :empty-lines 1)

          ("p" "Cbrgel pncgher" entry
           (file+headline my/org-cbrgel-file "Cbrgel")
           "* %?\n:PROPERTIES:\n:CREATED: %U\n:END:\n%i"
           :empty-lines 1)

          ("t" "TODO (no date)" entry
           (file+headline my/org-todo-file "Todos")
           "* TODO %?\n:PROPERTIES:\n:CREATED: %U\n:END:\n%i"
           :empty-lines 1)

          ("d" "TODO with deadline" entry
           (file+headline my/org-todo-file "Todos")
           "* TODO %?\nDEADLINE: %^{Deadline}t\n:PROPERTIES:\n:CREATED: %U\n:END:\n%i"
           :empty-lines 1)

          ("s" "TODO scheduled" entry
           (file+headline my/org-todo-file "Todos")
           "* TODO %?\nSCHEDULED: %^{Scheduled}t\n:PROPERTIES:\n:CREATED: %U\n:END:\n%i"
           :empty-lines 1)

          ("b" "TODO scheduled + deadline" entry
           (file+headline my/org-todo-file "Todos")
           "* TODO %?\nSCHEDULED: %^{Start}t DEADLINE: %^{Due}t\n:PROPERTIES:\n:CREATED: %U\n:END:\n%i"
           :empty-lines 1)

          ("T" "TODO with timestamp/appointment" entry
           (file+headline my/org-todo-file "Todos")
           "* TODO %?\n%^T\n:PROPERTIES:\n:CREATED: %U\n:END:\n%i"
           :empty-lines 1)

          ("m" "Meeting" entry
           (file+headline my/org-work-file "Meetings")
           "* MEETING with %^{Who} :meeting:\n%^T\n:PROPERTIES:\n:CREATED: %U\n:END:\n%?"
           :empty-lines 1)

          ("n" "Quick note" entry
           (file+headline my/org-notes-file "Notes")
           "* %?\n:PROPERTIES:\n:CREATED: %U\n:END:\n\n%i"
           :empty-lines 1)

          ("j" "Journal entry" entry
           (file+olp+datetree ,(expand-file-name "journal.org" org-directory))
           "* %U %?\n%i"
           :empty-lines 1)))

  (setq org-refile-targets
        '((org-agenda-files :maxlevel . 3)))
  (setq org-refile-use-outline-path 'file)
  (setq org-outline-path-complete-in-steps nil)
  (setq org-agenda-tags-column 'auto)
  (setq org-tags-column -80))


(use-package org-appear
  :ensure t
  :commands org-appear-mode
  :hook (org-mode . org-appear-mode))

(use-package eglot
  :ensure nil
  :commands (eglot-ensure
             eglot-rename
             eglot-format-buffer)
  :config
  (add-to-list 'eglot-stay-out-of 'flymake)
  (setq mode-line-misc-info
      (assq-delete-all 'eglot--managed-mode mode-line-misc-info)))

;; (use-package elec-pair
;;   :ensure nil
;;   :commands (electric-pair-mode
;;              electric-pair-local-mode
;;              electric-pair-delete-pair)
;;   :hook (elpaca-after-init . electric-pair-mode))

(use-package prescient
  :ensure t
  :config
  (prescient-persist-mode 1))

;; (use-package company-prescient
;;   :ensure t
;;   :config
;;   (setq company-prescient-sort-length-enable nil)
;;   (company-prescient-mode 1))

(use-package corfu-prescient
  :ensure t
  :after corfu prescient
  :custom
  (corfu-prescient-enable-sorting t)
  (corfu-prescient-override-sorting nil)
  (corfu-prescient-enable-filtering nil)
  :config
  (corfu-prescient-mode 1))

;; (use-package flycheck
;;   :ensure t
;;   :config
;;   (setq flycheck-check-syntax-automatically '(save))
;;   (setq flycheck-highlighting-mode nil))

;; apparently new emacs json parsers are fast enough
;; (use-package eglot-booster
;;   :straight (eglot-booster :type git :host nil :repo "https://github.com/jdtsmith/eglot-booster")
;;   :after eglot
;;   :config (eglot-booster-mode))

;; (use-package flycheck-eglot
;;   :ensure t
;;   :after (flycheck eglot)
;;   :config
;;   (global-flycheck-eglot-mode 1))

(use-package surround
  :ensure t
  :bind (("C-c s i" . surround-insert)
         ("C-c s d" . surround-delete)
         ("C-c s y" . surround-kill)
         ("C-c s c" . surround-change)))

(defun to-config ()
  "Go to configuration file"
  (interactive)
  (find-file "~/.emacs.d/post-init.el"))

(use-package vertico-prescient
  :ensure t
  :after vertico prescient
  :custom
  (vertico-prescient-enable-sorting t)
  (vertico-prescient-override-sorting nil)
  (vertico-prescient-enable-filtering nil)
  :config
  (vertico-prescient-mode 1))

(use-package elfeed
  :ensure t)

(setq elfeed-feeds
      '("https://nesslabs.com/feed"
        "https://feeds.feedburner.com/scotthyoung/HAHx"
        "https://feeds.feedburner.com/bigthink/main"
        "http://steveblank.com/feed/"
        "http://ben-evans.com/benedictevans?format=rss"
        "https://lethain.com/feeds/"
        "https://hnrss.org/launches"
        "https://blog.pragmaticengineer.com/rss/"
        "https://medium.com/feed/paypal-engineering"
        "http://engineering.grab.com/feed.xml"
        "https://slack.engineering/feed"
        "http://githubengineering.com/atom.xml"
        "https://code.facebook.com/posts/rss"
        "http://labs.spotify.com/feed/"
        "https://instagram-engineering.com/feed"
        "https://blog.cloudflare.com/rss/"
        "https://medium.com/feed/airbnb-engineering"
        "https://dropbox.tech/feed"
        "https://browser.engineering/rss.xml"
        "https://engineering.atspotify.com/feed/"
        "https://engineering.fb.com/feed/"
        "https://jvns.ca/atom.xml"
        "https://sophiebits.com/atom.xml"
        "https://amasad.me/rss"
        "https://developer.nvidia.com/blog/feed"
        "https://blog.ml.cmu.edu/feed/"
        "http://news.mit.edu/rss/topic/artificial-intelligence2"
        "http://bair.berkeley.edu/blog/feed.xml"
        "https://thegradient.pub/rss/"
        "http://googleresearch.blogspot.com/atom.xml"
        "https://pytorch.org/feed"
        "https://interaction-design.org/rss/site_news.xml"
        "https://news.mit.edu/rss/topic/science-technology-and-society"
        "https://news.mit.edu/rss/research"
        ("https://news.illinois.edu/feed/" uiuc)
        "https://xkcd.com/rss.xml"
        "https://www.pff.com/feed/teams/6"
        ("https://feeds.npr.org/1001/rss.xml")))

(use-package meson-mode
  :ensure t)

(setq eglot-booster-io-only t)

(use-package odin-mode
  :ensure (:type git :host nil :repo "https://github.com/mattt-b/odin-mode"))

(use-package markdown-mode
  :ensure t)

(use-package avy
  :ensure t
  :bind
  ("C-c a c" . avy-goto-char)
  ("C-c a w" . avy-goto-char-2)
  ("C-c a l" . avy-goto-line))

(use-package go-mode
  :ensure t)

(use-package dape
  :ensure t
  :preface
  (setq dape-key-prefix "\C-cd")

  :custom
  (dape-breakpoint-global-mode t))

(use-package hydra
  :ensure t
  :demand t
  :config
  (defhydra hydra-dape (:color pink :foreign-keys run)
            "Dape"
            ("q" dape-quit "Quit" :column "Exit" :color blue)
            ("d" dape "Start" :column "Dape")
            ("n" dape-next "Next")
            ("p" dape-previous "Previous")
            ("b" dape-breakpoint-toggle "Breakpoint at line")
            ("s" dape-step-in "Step in")
            ("o" dape-step-out "Step out")
            ("r" dape-restart "Restart")
            ("w" dape-watch-dwim "Watch variable"))

  (defhydra hydra-kirigami (:color pink :foreign-keys run)
            "Kirigami"
            ("q" nil "Exit" :column "Quit" :color blue)
            ("a" kirigami-toggle-fold "Toggle fold" :column "Kirigami")
            ("r" kirigami-open-folds "Open all folds")
            ("m" kirigami-close-folds "Close all folds"))

  ;; (defhydra hydra-avy (:color blue)
  ;;   "Avy"
  ;;   ("q" nil "Exit" :column "Quit" :color blue)
  ;;   ("w" avy-goto-word-1 "Go to word" :column "Avy")
  ;;   ("l" avy-goto-line "Go to line")
  ;;   ("c" avy-goto-char "Go to char"))

  ;; (defhydra hydra-consult (:color blue)
  ;;   "Consult"
  ;;   ("q" nil "Exit" :column "Quit")
  ;;   ("g" consult-ripgrep "Ripgrep" :column "Consult")
  ;;   ("f" consult-find "Find files")
  ;;   ("b" consult-buffer "Buffers")
  ;;   ("l" consult-focus-lines "Lines")
  ;;   ("d" consult-imenu "Definitions")
  ;;   ("o" consult-outline "Outline"))

  ;; (defhydra hydra-surround (:color blue)
  ;;   "Surround"
  ;;   ("q" nil "Exit" :column "Quit")
  ;;   ("i" surround-insert "Insert pair" :column "Surround")
  ;;   ("y" surround-kill "Kill in pair")
  ;;   ("c" surround-change "Change pair")
  ;;   ("d" surround-delete "Delete pair"))
  :bind (("C-c d" . hydra-dape/body)
         ("C-c z" . hydra-kirigami/body)))
         ;; ("C-c a" . hydra-avy/body)
         ;; ("C-c f" . hydra-consult/body)
         ;; ("C-c s" . hydra-surround/body)))



(use-package multiple-cursors
  :ensure t
  :bind (("<f1>" . mc/mark-next-like-this)))

(use-package which-key
  :diminish
  :ensure nil
  :commands which-key-mode
  :hook (elpaca-after-init . which-key-mode)
  :custom
  (which-key-idle-delay 1.5)
  (which-key-idle-secondary-delay 0.25)
  (which-key-add-column-padding 1)
  (which-key-max-description-length 40))

(use-package ace-window
  :ensure t
  :bind (("M-o" . ace-window)))

;; (use-package reader
;;   :ensure (:type git :host codeberg :repo "MonadicSheep/emacs-reader"
;;      		         :files ("*.el" "render-core.dylib")
;;      		         :pre-build ("make" "all")))

(use-package org-fragtog
  :ensure t
  :config
  (add-hook 'org-mode-hook 'org-fragtog-mode))

(use-package eat
  :ensure (:type git
  :host codeberg
  :repo "akib/emacs-eat"
  :files ("*.el" ("term" "term/*.el") "*.texi"
          "*.ti" ("terminfo/e" "terminfo/e/*")
          ("terminfo/65" "terminfo/65/*")
          ("integration" "integration/*")
          (:exclude ".dir-locals.el" "*-tests.el"))))

(use-package yasnippet-capf
  :after cape
  :ensure t)

(use-package yasnippet-snippets
  :ensure t)

(setq major-mode-remap-alist
      '((bash-mode . bash-ts-mode)
        (c-mode . c-ts-mode)
        (c++-mode . c++-ts-mode)
        (cmake-mode . cmake-ts-mode)
        (css-mode . css-ts-mode)
        (go-mode . go-ts-mode)
        (js-mode . js-ts-mode)
        (json-mode . json-ts-mode)
        (python-mode . python-ts-mode)
        (rust-mode . rust-ts-mode)
        (typescript-mode . typescript-ts-mode)
        (yaml-mode . yaml-ts-mode)))

(use-package devdocs
  :ensure t
  :bind (("C-h D" . 'devdocs-peruse)))
