(define-module (boogs packages ghostel)
  #:use-module (guix packages)
  #:use-module (guix download)
  #:use-module (guix git-download)
  #:use-module (guix gexp)
  #:use-module (guix build-system emacs)
  #:use-module (guix build-system zig)
  #:use-module ((guix licenses) #:prefix license:)
  #:use-module (gnu packages emacs-build)
  #:use-module (gnu packages emacs-xyz)
  #:use-module (gnu packages zig)
  #:use-module (ice-9 match))

;;; Ghostel 0.60 and later need Zig 0.17.  Guix has Zig 0.16, so this file
;;; pins Ghostel 0.59.0, the last release that builds with Zig 0.16.  It has
;;; every setting that init-term.el uses.

(define ghostel-version "0.59.0")

(define ghostel-source
  (origin
    (method git-fetch)
    (uri (git-reference
          (url "https://github.com/dakra/ghostel")
          (commit (string-append "v" ghostel-version))))
    (file-name (git-file-name "ghostel" ghostel-version))
    (sha256
     (base32 "1rfs5jd2xgpilh9xv9mpjpqn7b71iixkgbnpmqi3nwzb8dz0rqnm"))))

(define (zig-dependency zig-hash url guix-hash)
  "Return ZIG-HASH and an origin for the tarball at URL with GUIX-HASH."
  (list zig-hash
        (origin
          (method url-fetch)
          (uri url)
          (sha256 (base32 guix-hash)))))

;;; The Zig packages that "zig build" reads for the module.  The last five
;;; are lazy dependencies of ghostty that this build also uses.
(define ghostel-zig-dependencies
  (list
   (zig-dependency
    "ghostty-1.3.2-dev-5UdBC_qIewUDn1YOAhdr9LRbORjQ_zcsVMd8EygTzjWq"
    "https://github.com/ghostty-org/ghostty/archive/a2e440396403385680008e456a741a7776091412.tar.gz"
    "1h99v4agc1451ynf2f1kb3hk4yw2h6lmngig1pg9cqigpdvs86c1")
   (zig-dependency
    "uucode-0.2.0-ZZjBPuuFVgC8YZ8eld4fOKsZANLIhTFMzULQxhkLi1C7"
    "https://github.com/jacobsandlund/uucode/archive/9d55524551411b493cca41ca06363625d90aff1e.tar.gz"
    "0cjisajgfffidgh2rdszbhm42v8cbqvki2zkppymsv1crd1kblk8")
   (zig-dependency
    "translate_c-0.0.0-Q_BUWhVNBwDOEcIqub4VFPJPB6D9dgwzUMHTX5KWr8Xr"
    "https://codeberg.org/vancluever/translate-c/archive/4e879eb8aba615de112eabd1231ea6e01920cead.tar.gz"
    "01ysbvxc4zkl3xzlcqpizpqzdg1h2ay3lp926l7bzcz8lg3gbc4g")
   (zig-dependency
    "aro-0.0.0-JSD1Qk6lNgDdcDV4Vh7Sfy-34m2TluIVOdPzMmj_0BjX"
    "https://github.com/vancluever/arocc/archive/f97cdfc3779aec4b242299e2fc9a1c828c3547c6.tar.gz"
    "113pkbzbfbsgfzbqxjmdcfw7hp053x35xp7pda7524jv2fwwmj22")
   (zig-dependency
    "N-V-__8AAB0eQwD-0MdOEBmz7intriBReIsIDNlukNVoNu6o"
    "https://deps.files.ghostty.org/zlib-1220fed0c74e1019b3ee29edae2051788b080cd96e90d56836eea857b0b966742efb.tar.gz"
    "0p6h2i9ajdp46lckdpibfqy4vz5nh5r22bqq96mp41k0ydiqis0p")
   (zig-dependency
    "N-V-__8AADNBBQDD4MFOa3Y7R_A8PHIeWQ1IZdOiBFZS3nZ7"
    "https://deps.files.ghostty.org/ghostty-themes-release-20261005-151109-31756e7.tgz"
    "1w73s6wshhahi3lqrwcs1p5f677qhmgvz53qkxlr5n5x4g0h6i2p")
   (zig-dependency
    "N-V-__8AADYiAAB_80AWnH1AxXC0tql9thT-R-DYO1gBqTLc"
    "https://deps.files.ghostty.org/pixels-12207ff340169c7d40c570b4b6a97db614fe47e0d83b5801a932dcd44917424c8806.tar.gz"
    "06pi3f3lhyxfzczhwrc2b4n0jhhzydbz96qlpw12a24is0b3ps2m")
   (zig-dependency
    "N-V-__8AAGmZhABbsPJLfbqrh6JTHsXhY6qCaLAQyx25e0XE"
    "https://deps.files.ghostty.org/highway-66486a10623fa0d72fe91260f96c892e41aceb06.tar.gz"
    "04m21b46h6c4x099r9qb720ql9llpzz8yq3k94i8zq7l7s4zim47")
   (zig-dependency
    "N-V-__8AAP5JWgCGP_AD0teWpa4krRvE9VPZzvviGdbmN4jI"
    "https://deps.files.ghostty.org/wuffs-7411f488fe2e2c205c3d3b3d28638b7356522930.tar.gz"
    "074sf6lv4x13c4s5wb24lq4nij057cp5pr32dhfnb23rdws7v1qp")))

(define-public ghostel-module
  (package
    (name "ghostel-module")
    (version ghostel-version)
    (source ghostel-source)
    (build-system zig-build-system)
    (arguments
     (list
      #:zig zig-0.16
      #:install-source? #f
      #:zig-release-type "fast"
      ;; Zig 0.16 reads each dependency from zig-pkg/HASH and fetches only
      ;; the missing ones.  With "--system", Zig 0.16 does not stop.  The
      ;; module uses its own copy of emacs-module.h.
      #:modules
      '((guix build zig-build-system)
        (guix build utils)
        (ice-9 ftw)
        (ice-9 match)
        (srfi srfi-26))
      #:phases
      #~(modify-phases %standard-phases
          ;; "zig translate-c -lc" reads the include folders from the libc
          ;; file that the configure phase writes.  Both folders are the
          ;; folder of glibc, so <linux/errno.h> of the kernel headers is
          ;; not found.  Make the kernel headers the system include folder.
          (add-after 'configure 'add-kernel-headers
            (lambda* (#:key inputs #:allow-other-keys)
              (substitute* (getenv "ZIG_LIBC")
                (("^sys_include_dir=.*")
                 (string-append "sys_include_dir="
                                (dirname (search-input-directory
                                          inputs "include/linux"))
                                "\n")))))
          ;; Unpack each dependency into zig-pkg/HASH.  Like "zig fetch",
          ;; drop a top directory that holds everything.
          (replace 'unpack-dependencies
            (lambda _
              (define (unpack-tarball file directory)
                (mkdir "zig-unpack")
                (invoke "tar" "-xf" file "-C" "zig-unpack")
                (match (map (cut string-append "zig-unpack/" <>)
                            (scandir "zig-unpack"
                                     (negate (cut member <> '("." "..")))))
                  (((? file-is-directory? top))
                   (rename-file top directory)
                   (rmdir "zig-unpack"))
                  (_
                   (rename-file "zig-unpack" directory))))

              (mkdir "zig-pkg")
              (for-each
               (match-lambda
                 ((hash source)
                  (unpack-tarball source (string-append "zig-pkg/" hash))))
               (list #$@(map (match-lambda
                               ((hash source)
                                #~(list #$hash #$source)))
                             ghostel-zig-dependencies))))))))
    (home-page "https://github.com/dakra/ghostel")
    (synopsis "Native module of the Ghostel terminal for Emacs")
    (description
     "This package has the native module of Ghostel.  The module puts the
terminal engine of Ghostty, libghostty-vt, into Emacs.  The emacs-ghostel
package loads it.")
    (license license:gpl3+)))

(define-public emacs-ghostel
  (package
    (name "emacs-ghostel")
    (version ghostel-version)
    (source ghostel-source)
    (build-system emacs-build-system)
    (arguments
     (list
      #:lisp-directory "lisp"
      ;; The tests need a pseudo terminal and a shell.
      #:tests? #f
      #:phases
      #~(modify-phases %standard-phases
          ;; This phase puts store paths in place of the "/bin/sh" strings.
          ;; Ghostel also runs "/bin/sh" on remote hosts through TRAMP, and
          ;; its docstrings have escaped "/bin/sh" strings that the phase
          ;; cannot find.  Keep /bin/sh, which every target system has.
          (delete 'patch-el-files)
          ;; Ghostel looks for its module, the module version file and the
          ;; shell integration files in the directory of ghostel.el.
          (add-after 'install 'install-module-and-resources
            (lambda* (#:key inputs #:allow-other-keys)
              (let ((lisp (elpa-directory #$output))
                    (module #$(this-package-input "ghostel-module")))
                (for-each (lambda (file)
                            (symlink (string-append module "/" file)
                                     (string-append lisp "/" file)))
                          '("ghostel-module.so" "ghostel-module.version"))
                (copy-recursively "../etc" (string-append lisp "/etc"))))))))
    (inputs (list ghostel-module))
    (propagated-inputs (list emacs-compat))
    (home-page "https://github.com/dakra/ghostel")
    (synopsis "Terminal emulator for Emacs that uses libghostty-vt")
    (description
     "Ghostel is a terminal emulator inside Emacs.  It uses the terminal
engine of Ghostty through a native module.  It has the Kitty keyboard and
graphics protocols, OSC 8 links, OSC 52 copy and OSC 133 prompt marks.")
    (license license:gpl3+)))

(define-public emacs-evil-ghostel
  (package
    (name "emacs-evil-ghostel")
    (version ghostel-version)
    (source ghostel-source)
    (build-system emacs-build-system)
    (arguments
     (list #:lisp-directory "extensions/evil-ghostel"
           #:tests? #f))
    (propagated-inputs (list emacs-evil emacs-ghostel))
    (home-page "https://github.com/dakra/ghostel")
    (synopsis "Evil states for the Ghostel terminal")
    (description
     "This package makes Evil work in Ghostel buffers.  Normal state moves
the terminal cursor, and insert state sends the keys to the program.")
    (license license:gpl3+)))
