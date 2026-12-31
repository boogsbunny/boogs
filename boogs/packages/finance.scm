(define-module (boogs packages finance)
  #:use-module (guix packages)
  #:use-module (guix download)
  #:use-module (guix gexp)
  #:use-module (guix build-system copy)
  #:use-module ((guix licenses) #:prefix license:))

;; fin needs hledger 2.  The Guix commit of channels-lock.scm,
;; 732d2f37 of 2026-12-23, has hledger 1.52.4, built from source.
;; hledger 1 cannot do what fin uses:
;; - Lots: the "lots: FIFO" commodity tag, lot cost basis {...} (hledger 1
;;   ignores it) and the gain posting that hledger infers at each sale.
;;   fin-tax-gains, fin-holdings-show and the Vorabpauschale need them.
;; - The holdings report, with JSON output.
;; - "hledger get", which runs prices/getprices.
;; - The import of several rules files at once with source rules: with
;;   hledger 1.52.4 the demo import finds no transactions.
;; Drop this package when Guix has hledger 2.  A source build of 2.0.3
;; on that Guix commit needs ghc-hledger-lib and ghc-hledger at 2.0.3 and
;; a new package ghc-blaze-svg; GHC 9.10 meets its base bound.  Until
;; then, this package installs the static binary that upstream releases
;; for x86_64 Linux, with its manual and its Bash completion.
;; hledger-ui and hledger-web are in the same tarball; fin does not use
;; them.
(define-public hledger-bin
  (package
    (name "hledger-bin")
    (version "2.0.3")
    (source
     (origin
       (method url-fetch)
       (uri (string-append "https://github.com/hledgerorg/hledger/releases/download/"
                           version "/hledger-linux-x64.tar.gz"))
       (file-name (string-append "hledger-" version "-linux-x64.tar.gz"))
       (sha256
        (base32 "1nmyp9i1d9l3ydiz09l8dblyai7rw9sckm4n1ng34yr1zjlp9w9b"))))
    (build-system copy-build-system)
    (arguments
     (list
      #:install-plan
      #~'(("hledger" "bin/")
          ("hledger.1" "share/man/man1/")
          ("hledger.info" "share/info/")
          ("hledger-completion.bash" "share/bash-completion/completions/hledger"))
      ;; The binary is static.  Strip would change the upstream file.
      #:strip-binaries? #f
      #:phases
      #~(modify-phases %standard-phases
          ;; The tarball has no top directory.
          (replace 'unpack
            (lambda* (#:key source #:allow-other-keys)
              (invoke "tar" "xzf" source)))
          (add-after 'install 'make-executable
            (lambda _
              (chmod (string-append #$output "/bin/hledger") #o555))))))
    (supported-systems '("x86_64-linux"))
    (home-page "https://hledger.org")
    (synopsis "Plain text double-entry accounting")
    (description
     "hledger reads journal files of transactions and shows balances,
registers, income statements and lot gains.  It imports CSV files with
rules files.  This package installs the static binary that upstream
releases for x86_64 Linux.")
    (license license:gpl3+)))
