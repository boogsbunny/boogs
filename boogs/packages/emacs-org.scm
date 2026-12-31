(define-module (boogs packages emacs-org)
  #:use-module (guix packages)
  #:use-module (guix git-download)
  #:use-module (gnu packages emacs-xyz))

;; Guix has emacs-org-wild-notifier 0.7.0.  Master after 0.7.0 gives
;; each notification the file, position and ID of its entry, so a
;; click can open the entry.  The package name stays the same, and the
;; version 0.7.0-1.95815c7 is higher, so a manifest that names
;; emacs-org-wild-notifier takes this package.  Commit 95815c7 is the
;; tip of master, from 2026-01-27.

(define-public emacs-org-wild-notifier-next
  (let ((commit "95815c7f024ecc0dcad483cab5b8d941e172661d")
        (revision "1"))
    (package
      (inherit emacs-org-wild-notifier)
      (version (git-version "0.7.0" revision commit))
      (source
       (origin
         (method git-fetch)
         (uri (git-reference
               (url "https://github.com/emacsorphanage/org-wild-notifier")
               (commit commit)))
         (file-name (git-file-name "emacs-org-wild-notifier" version))
         (sha256
          (base32 "0nl0g4j06qc1qm6xlbw9yfkn2m5qkmhqcin8w743anl1hs5z3wf2"))))
      (home-page "https://github.com/emacsorphanage/org-wild-notifier"))))
