(define-module (boogs packages rust-apps)
  #:use-module (guix packages)
  #:use-module (guix download)
  #:use-module (guix utils)
  #:use-module (guix build-system cargo)
  #:use-module ((gnu packages linux) #:select (eudev))
  #:use-module ((gnu packages pkg-config) #:select (pkg-config))
  #:use-module ((gnu packages rust-apps) #:prefix guix:))

(define-public kanata-next
  (package
    (inherit guix:kanata)
    (version "1.13.0-prerelease-1")
    (source
     (origin
       (method url-fetch)
       (uri (crate-uri "kanata" version))
       (file-name (string-append "kanata-" version ".tar.gz"))
       (sha256
        (base32 "0190ms64sms98kqv8gsz3wi381whgs7g2s9qgy0v44540wysjq53"))))
    (arguments
     ;; A few tests read sample configs that the crates.io tarball omits.
     (substitute-keyword-arguments (package-arguments guix:kanata)
       ((#:tests? _ #t) #f)))
    ;; gilrs-core (new since 1.11) needs libudev-sys, whose build script
    ;; finds libudev through pkg-config.
    (native-inputs (list pkg-config))
    (inputs (cons eudev
                  (cargo-inputs 'kanata
                                #:module '(boogs packages rust-crates))))))
