(define-module (boogs packages terminals)
  #:use-module (guix packages)
  #:use-module (guix download)
  #:use-module (guix git-download)
  #:use-module (guix gexp)
  #:use-module (guix build-system zig)
  #:use-module ((guix licenses) #:prefix license:)
  #:use-module (gnu packages compression)
  #:use-module (gnu packages fontutils)
  #:use-module (gnu packages gettext)
  #:use-module (gnu packages glib)
  #:use-module (gnu packages gnome)
  #:use-module (gnu packages gtk)
  #:use-module (gnu packages haskell-xyz)
  #:use-module (gnu packages image)
  #:use-module (gnu packages ncurses)
  #:use-module (gnu packages pkg-config)
  #:use-module (gnu packages xorg)
  #:use-module (gnu packages zig)
  #:use-module (ice-9 match))

(define (ghostty-dependency zig-hash guix-hash file)
  "Return ZIG-HASH and the origin of FILE, with GUIX-HASH, on Ghostty's
dependency mirror."
  (list zig-hash
        (origin
          (method url-fetch)
          (uri (string-append "https://deps.files.ghostty.org/" file))
          (sha256 (base32 guix-hash)))))

(define ghostty-zig-dependencies
  ;; Every package in Ghostty's build.zig.zon.json, keyed by its Zig hash.
  (list
   (ghostty-dependency
    "N-V-__8AANT61wB--nJ95Gj_ctmzAtcjloZ__hRqNw5lC1Kr"
    "18xsf0zisr9q8xqa8g3kh4qkqb9rrikkvqiyhmwzc9h9w00cbzlb"
    "DearBindings_v0.17_ImGui_v1.92.5-docking.tar.gz")
   (ghostty-dependency
    "N-V-__8AALw2uwF_03u4JRkZwRLc3Y9hakkYV7NKRR9-RIZJ"
    "1nbadlml3r982bz1wyp17w33hngzkb07f47nrrk0g68s7na9ijkc"
    "breakpad-b99f444ba5f6b98cac261cbb391d8766b34a5918.tar.gz")
   (ghostty-dependency
    "N-V-__8AAIrfdwARSa-zMmxWwFuwpXf1T3asIN7s5jqi9c1v"
    "0mcarq6v9k7k9a8is23vq9as0niv0hbagwdabknaq6472n9dv8iv"
    "fontconfig-2.14.2.tar.gz")
   (ghostty-dependency
    "N-V-__8AAKLKpwC4H27Ps_0iL3bPkQb-z6ZVSrB-x_3EEkub"
    "035r5bypzapa1x7za7lpvpkz58fxynz4anqzbk8705hmspsh2wj2"
    (string-append
     "freetype-"
     "1220b81f6ecfb3fd222f76cf9106fecfa6554ab07ec7fdc4124b9bb063ae2adf969d"
     ".tar.gz"))
   (ghostty-dependency
    "N-V-__8AADcZkgn4cMhTUpIz6mShCKyqqB-NBtf_S2bHaTC-"
    "1dqq2ln01mfwr4gblvy0cyvarbqnv09ml5sdhksdlw1xb4ym0669"
    "gettext-0.24.tar.gz")
   (ghostty-dependency
    "N-V-__8AABzkUgISeKGgXAzgtutgJsZc0-kkeqBBscJgMkvy"
    "1dcpm70fhxk07vk37f5l0hb9gxfv6pjgbqskk8dfbcwwa2xyv8hl"
    (string-append
     "glslang-"
     "12201278a1a05c0ce0b6eb6026c65cd3e9247aa041b1c260324bf29cee559dd23ba1"
     ".tar.gz"))
   (ghostty-dependency
    "gobject-0.3.0-Skun7ANLnwDvEfIpVmohcppXgOvg_I6YOJFmPIsKfXk-"
    "0j0csvsyvp0193mpkdp25s14kargppmdyslbhi5qw788y0347gfr"
    "gobject-2025-11-08-23-1.tar.zst")
   (ghostty-dependency
    "N-V-__8AALiNBAA-_0gprYr92CjrMj1I5bqNu0TSJOnjFNSr"
    "12396gx723ybgq1xp9i02257hsmzqhb5z9b39xdyypha4s0l4a4q"
    "gtk4-layer-shell-1.1.0.tar.gz")
   (ghostty-dependency
    "N-V-__8AAG02ugUcWec-Ndp-i7JTsJ0dgF8nnJRUInkGLG7G"
    "16rb7aazy36pj3xrjy149dd90j9yv7q5jnqx5kz2air1zsx52qzi"
    "harfbuzz-11.0.0.tar.xz")
   (ghostty-dependency
    "N-V-__8AAGmZhABbsPJLfbqrh6JTHsXhY6qCaLAQyx25e0XE"
    "04m21b46h6c4x099r9qb720ql9llpzz8yq3k94i8zq7l7s4zim47"
    "highway-66486a10623fa0d72fe91260f96c892e41aceb06.tar.gz")
   (list "N-V-__8AAEbOfQBnvcFcCX2W5z7tDaN8vaNZGamEQtNOe0UI"
         (origin
           (method url-fetch)
           (uri (string-append
                 "https://github.com/ocornut/imgui/archive/refs/tags/"
                 "v1.92.5-docking.tar.gz"))
           (sha256
            (base32
             "1jzr65gpx4mqfcdbnf2rm2kd20jmj9whwdb7x1df3wvmih7c45n8"))))
   (ghostty-dependency
    "N-V-__8AABVbAwBwDRyZONfx553tvMW8_A2OKUoLzPUSRiLF"
    "1zd81af7hjnyfq3dypl3xg9bd5mkh2r01m89jsv4m08cdaw0n80l"
    "ghostty-themes-release-20260216-151611-fc73ce3.tgz")
   (ghostty-dependency
    "N-V-__8AAIC5lwAVPJJzxnCAahSvZTIlG-HhtOvnM1uh-66x"
    "1i2w213919avi0apgbw720wqy0z46a89bwv3b65hkbc2icg6jyn5"
    "JetBrainsMono-2.304.tar.gz")
   (ghostty-dependency
    "N-V-__8AAJrvXQCqAT8Mg9o_tk6m0yf5Fz-gCNEOKLyTSerD"
    "0fm0y7543w2gx5sz3zg9i46x1am51c77a554r0zqwpphdjs9bk7y"
    (string-append
     "libpng-"
     "1220aa013f0c83da3fb64ea6d327f9173fa008d10e28bc9349eac3463457723b1c66"
     ".tar.gz"))
   (ghostty-dependency
    "libxev-0.0.0-86vtc4IcEwCqEYxEYoN_3KXmc6A9VLcm22aVImfvecYs"
    "1mvx91wn7499xfx76fxijq4x66x1g5yk4cpr52hii9g4jrmyl0v0"
    "libxev-34fa50878aec6e5fa8f532867001ab3c36fae23e.tar.gz")
   (ghostty-dependency
    "N-V-__8AAG3RoQEyRC2Vw7Qoro5SYBf62IHn3HjqtNVY6aWK"
    "05b2kbccbkb5pkizwx2s170lcqvaj7iqjr5injsl5sry5sg0aa3c"
    "libxml2-2.11.5.tar.gz")
   (ghostty-dependency
    "N-V-__8AAMVLTABmYkLqhZPLXnMl-KyN38R8UVYqGrxqO26s"
    "010d7gkv359qg555d89i4hhgb56c8f69kw5jsx4f5gflaswx2r0i"
    "NerdFontsSymbolsOnly-3.4.0.tar.gz")
   (ghostty-dependency
    "N-V-__8AAHjwMQDBXnLq3Q2QhaivE0kE2aD138vtX2Bq1g7c"
    "187jk4fxdkzc0wrcx4kdy4v6p1snwmv8r97i1d68yi3q5qha26h0"
    (string-append
     "oniguruma-"
     "1220c15e72eadd0d9085a8af134904d9a0f5dfcbed5f606ad60edc60ebeccd9706bb"
     ".tar.gz"))
   (ghostty-dependency
    "N-V-__8AADYiAAB_80AWnH1AxXC0tql9thT-R-DYO1gBqTLc"
    "06pi3f3lhyxfzczhwrc2b4n0jhhzydbz96qlpw12a24is0b3ps2m"
    (string-append
     "pixels-"
     "12207ff340169c7d40c570b4b6a97db614fe47e0d83b5801a932dcd44917424c8806"
     ".tar.gz"))
   (ghostty-dependency
    "N-V-__8AAKYZBAB-CFHBKs3u4JkeiT4BMvyHu3Y5aaWF3Bbs"
    "0hgl1p173pxs50z1p6mjjzcqssn44aq0ip166k56p3nd98hvln2w"
    (string-append
     "plasma_wayland_protocols-"
     "12207e0851c12acdeee0991e893e0132fc87bb763969a585dc16ecca33e88334c566"
     ".tar.gz"))
   (ghostty-dependency
    "N-V-__8AAPlZGwBEa-gxrcypGBZ2R8Bse4JYSfo_ul8i2jlG"
    "1pqqqcin8nw398rvn187dfqlab4vikdssiry14qqs6nnr1y4kiia"
    (string-append
     "sentry-"
     "1220446be831adcca918167647c06c7b825849fa3fba5f22da394667974537a9c77e"
     ".tar.gz"))
   (ghostty-dependency
    "N-V-__8AANb6pwD7O1WG6L5nvD_rNMvnSc9Cpg1ijSlTYywv"
    "1qspcsx56v0mddarb6f05i748wsl2ln3d8863ydsczsyqk7nyaxm"
    (string-append
     "spirv_cross-"
     "1220fb3b5586e8be67bc3feb34cbe749cf42a60d628d2953632c2f8141302748c8da"
     ".tar.gz"))
   (ghostty-dependency
    "N-V-__8AAHffAgDU0YQmynL8K35WzkcnMUmBVQHQ0jlcKpjH"
    "1ksrdf7dy4csazhddi64xahks8jzf4r8phgkjg9hfxp722iniipz"
    (string-append
     "utfcpp-"
     "1220d4d18426ca72fc2b7e56ce47273149815501d0d2395c2a98c726b31ba931e641"
     ".tar.gz"))
   (list "uucode-0.1.0-ZZjBPj96QADXyt5sqwBJUnhaDYs_qBeeKijZvlRa0eqM"
         (origin
           (method git-fetch)
           (uri (git-reference
                 (url "https://github.com/jacobsandlund/uucode")
                 (commit "5f05f8f83a75caea201f12cc8ea32a2d82ea9732")))
           (file-name (git-file-name "uucode" "0.1.0"))
           (sha256
            (base32
             "1zrdyhnqs0v46qasxb2kwd7694j8r8z6w4zlnfp42x8j6kwy2wxh"))))
   (ghostty-dependency
    "uucode-0.2.0-ZZjBPqZVVABQepOqZHR7vV_NcaN-wats0IB6o-Exj6m9"
    "15az8qzp0rg5qj8ma0dam9j8jbf4wwb7wxsiq3iymmlb9w7yxayh"
    "uucode-0.2.0-ZZjBPqZVVABQepOqZHR7vV_NcaN-wats0IB6o-Exj6m9.tar.gz")
   (ghostty-dependency
    "vaxis-0.5.1-BWNV_LosCQAGmCCNOLljCIw6j6-yt53tji6n6rwJ2BhS"
    "1xlf12dlzda0z4d3svq0qibvfgqzkrv4igg6qqg58nwwr0mk6wif"
    "vaxis-7dbb9fd3122e4ffad262dd7c151d80d863b68558.tar.gz")
   (ghostty-dependency
    "N-V-__8AAKrHGAAs2shYq8UkE6bGcR1QJtLTyOE_lcosMn6t"
    "03f574n5w0y6glr7lf8xjd71844qh8kxxb1s3zjpfxj3ivb92hga"
    "wayland-9cb3d7aa9dc995ffafdbdef7ab86a949d0fb0e7d.tar.gz")
   (ghostty-dependency
    "N-V-__8AAKw-DAAaV8bOAAGqA0-oD7o-HNIlPFYKRXSPT03S"
    "1y1h0pmql53x6ixbsycgkzxlxsxqs9fkps754c7ycx8vx3fwmvaw"
    "wayland-protocols-258d8f88f2c8c25a830c6316f87d23ce1a0f12d9.tar.gz")
   (ghostty-dependency
    "N-V-__8AAAzZywE3s51XfsLbP9eyEw57ae9swYB9aGB6fCMs"
    "04qwpr8c4xjla4skwb1fpvkjc0c611qhbhz9xp3c9rlnpq5d4k4y"
    (string-append
     "wuffs-"
     "122037b39d577ec2db3fd7b2130e7b69ef6cc1807d68607a7c232c958315d381b5cd"
     ".tar.gz"))
   (ghostty-dependency
    "z2d-0.10.0-j5P_Hu-6FgBsZNgwphIqh17jDnj8_yPtD8yzjO6PpHRQ"
    "1xwpcw2awxf2r1kz27m0j4pzpi5g92gd1i2mzqvhkvnmxyi1vwk9"
    "z2d-0.10.0-j5P_Hu-6FgBsZNgwphIqh17jDnj8_yPtD8yzjO6PpHRQ.tar.gz")
   (ghostty-dependency
    "zf-0.10.3-OIRy8RuJAACKA3Lohoumrt85nRbHwbpMcUaLES8vxDnh"
    "0s25gjvp7rns1l52jvgbd7aakndlvfs5xh9b4wk9wkphia95s09v"
    "zf-3c52637b7e937c5ae61fd679717da3e276765b23.tar.gz")
   (ghostty-dependency
    "zig_js-0.0.0-rjCAV-6GAADxFug7rDmPH-uM_XcnJ5NmuAMJCAscMjhi"
    "18vkzib7xgvk4g1xk18070w3yfg9kjnqc0q9p029blqmc3jih82c"
    "zig_js-04db83c617da1956ac5adc1cb9ba1e434c1cb6fd.tar.gz")
   (ghostty-dependency
    "zig_objc-0.0.0-Ir_Sp5gTAQCvxxR7oVIrPXxXwsfKgVP7_wqoOQrZjFeK"
    "1k4fq05brsm799qpkxbwcq1dgs5jyc4hkcrcfb6nyd95frrsz16x"
    "zig_objc-f356ed02833f0f1b8e84d50bed9e807bf7cdc0ae.tar.gz")
   (ghostty-dependency
    "wayland-0.5.0-dev-lQa1khrMAQDJDwYFKpdH3HizherB7sHo5dKMECfvxQHe"
    "0khjg5q1z1d4sgnyhfjqzb8c6wizx79p3gz343sjgmfhbrrnn52g"
    "zig_wayland-1b5c038ec10da20ed3a15b0b2a6db1c21383e8ea.tar.gz")
   (list "zigimg-0.1.0-8_eo2vHnEwCIVW34Q14Ec-xUlzIoVg86-7FU2ypPtxms"
         (origin
           (method url-fetch)
           (uri (string-append
                 "https://github.com/ivanstepanovftw/zigimg/archive/"
                 "d7b7ab0ba0899643831ef042bd73289510b39906.tar.gz"))
           (sha256
            (base32
             "0ly53dd3pj8hl3kkf3h8x4dw79yb7riwj9qc9da18mdkl9mxf7ic"))))
   (ghostty-dependency
    "N-V-__8AAB0eQwD-0MdOEBmz7intriBReIsIDNlukNVoNu6o"
    "0p6h2i9ajdp46lckdpibfqy4vz5nh5r22bqq96mp41k0ydiqis0p"
    (string-append
     "zlib-"
     "1220fed0c74e1019b3ee29edae2051788b080cd96e90d56836eea857b0b966742efb"
     ".tar.gz"))))

(define-public ghostty
  (package
    (name "ghostty")
    (version "1.3.1")
    (source
     (origin
       (method git-fetch)
       (uri (git-reference
              (url "https://github.com/ghostty-org/ghostty")
              (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "0d064l17drqcf6bc27jmjxak0n2xqp2mpalakwp3j9mx8yclrmzr"))))
    (build-system zig-build-system)
    (arguments
     (list
      ;; Ghostty 1.3 requires Zig 0.15.
      #:zig zig-0.15
      ;; The tests need /bin/sh and a fontconfig cache.
      #:tests? #f
      #:install-source? #f
      #:zig-release-type "fast"
      #:zig-build-flags
      #~(list (string-append "-Dversion-string="
                             #$(package-version this-package))
              "-fno-sys=oniguruma"
              "--system"
              (string-append (getenv "TMPDIR") "/source/zig-cache")
              "--search-prefix" #$(this-package-input "libadwaita")
              "--search-prefix" #$(this-package-input "gtk4-layer-shell")
              "--search-prefix"
              (string-append (getenv "TMPDIR") "/source/bzip2"))
      #:modules
      '((guix build zig-build-system)
        (guix build utils)
        (ice-9 ftw)
        (ice-9 match)
        (srfi srfi-26))
      #:phases
      #~(modify-phases %standard-phases
          ;; FreeType links "bzip2", which has no pkg-config file in Guix, so
          ;; Zig looks for libbzip2.so instead of libbz2.so.
          (add-after 'unpack 'add-libbzip2
            (lambda* (#:key inputs #:allow-other-keys)
              (mkdir-p "bzip2/lib")
              (symlink (search-input-file inputs "lib/libbz2.so")
                       "bzip2/lib/libbzip2.so")))
          ;; Unpack each dependency into zig-cache/HASH for "--system".
          (replace 'unpack-dependencies
            (lambda _
              (define (unpack-tarball file directory)
                ;; Like "zig fetch", drop a top directory holding everything.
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

              (mkdir "zig-cache")
              (for-each
               (match-lambda
                 ((hash source)
                  (let ((directory (string-append "zig-cache/" hash)))
                    (if (file-is-directory? source)
                        (copy-recursively source directory)
                        (unpack-tarball source directory)))))
               (list #$@(map (match-lambda
                               ((hash source)
                                #~(list #$hash #$source)))
                             ghostty-zig-dependencies))))))))
    (native-inputs
     (list blueprint-compiler
           gettext-minimal
           `(,glib "bin")
           gobject-introspection
           ncurses
           pandoc
           pkg-config
           ;; For the gobject dependency, a .tar.zst archive.
           zstd))
    (inputs
     (list bzip2
           fontconfig
           freetype
           gtk4-layer-shell
           harfbuzz
           libadwaita
           libpng
           libx11
           zlib))
    (native-search-paths
     ;; FIXME: This should only be located in 'ncurses'.  Nonetheless it is
     ;; provided for usability reasons.  See <https://bugs.gnu.org/22138>.
     (list (search-path-specification
            (variable "TERMINFO_DIRS")
            (files '("share/terminfo")))))
    (home-page "https://ghostty.org/")
    (synopsis "Fast, feature-rich terminal emulator with a native interface")
    (description
     "Ghostty is a terminal emulator that renders with the GPU and uses a
native GTK interface on Linux.  It supports modern terminal features such as
the Kitty graphics and keyboard protocols, ligatures, and themes.")
    (license license:expat)))
