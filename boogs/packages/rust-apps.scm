(define-module (boogs packages rust-apps)
  #:use-module (guix packages)
  #:use-module (guix download)
  #:use-module (guix utils)
  #:use-module (guix gexp)
  #:use-module (guix build-system cargo)
  #:use-module (guix build-system copy)
  #:use-module ((guix licenses) #:prefix license:)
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

;; Biome's npm package starts a prebuilt binary that needs the glibc
;; loader, and Guix System has no loader there.  Upstream also releases a
;; static musl binary, which runs without a loader.  This package installs
;; that binary.  Set BIOME_BINARY to its path, and the npm wrapper in
;; each project runs it.
(define-public biome-bin
  (package
    (name "biome-bin")
    (version "2.5.10")
    (source
     (origin
       (method url-fetch)
       (uri (string-append "https://github.com/biomejs/biome/releases/download/"
                           "%40biomejs%2Fbiome%40" version
                           "/biome-linux-x64-musl"))
       (file-name (string-append "biome-" version "-linux-x64-musl"))
       (sha256
        (base32 "1y3dhf3xln7jp6abwypc6nwlhz1r0mv36axyja57dizirp745phj"))))
    (build-system copy-build-system)
    (arguments
     (list
      #:install-plan
      #~'((#$(string-append "biome-" (package-version this-package)
                            "-linux-x64-musl")
           "bin/biome"))
      ;; The binary is static.  Strip would change the upstream file.
      #:strip-binaries? #f
      #:phases
      #~(modify-phases %standard-phases
          (add-after 'install 'make-executable
            (lambda _
              (chmod (string-append #$output "/bin/biome") #o555))))))
    (supported-systems '("x86_64-linux"))
    (home-page "https://biomejs.dev")
    (synopsis "Formatter and linter for JavaScript, TypeScript, JSON and CSS")
    (description
     "Biome formats and lints JavaScript, TypeScript, JSX, JSON, CSS and
GraphQL files.  This package installs the static binary that upstream
releases for x86_64 Linux with musl.")
    (license (list license:expat license:asl2.0))))
