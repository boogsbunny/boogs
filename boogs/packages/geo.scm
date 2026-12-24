(define-module (boogs packages geo)
  #:use-module (guix packages)
  #:use-module (guix download)
  #:use-module (guix build-system gnu)
  #:use-module ((guix licenses) #:prefix license:)
  #:use-module (gnu packages databases)
  #:use-module ((gnu packages geo) #:select (gdal geos proj))
  #:use-module (gnu packages image)
  #:use-module (gnu packages pcre)
  #:use-module (gnu packages perl)
  #:use-module (gnu packages pkg-config)
  #:use-module (gnu packages protobuf)
  #:use-module (gnu packages tls)
  #:use-module (gnu packages web)
  #:use-module (gnu packages xml))

(define-public postgis
  (package
    (name "postgis")
    (version "3.4.0")
    (source (origin
              (method url-fetch)
              (uri (string-append "https://download.osgeo.org/postgis/source/postgis-"
                                  version ".tar.gz"))
              (sha256
               (base32
                "17dgk2bqjpg03jfqazv0hr0la97kax36q2dkci0kakc8dh5bdsdf"))))
    (build-system gnu-build-system)
    (arguments
     `(#:tests? #f
       #:configure-flags
       (list (string-append "PG_CONFIG="
                            (assoc-ref %build-inputs "postgresql")
                            "/bin/pg_config"))
       #:make-flags
       (list (string-append "datadir=" (assoc-ref %outputs "out") "/share")
             (string-append "docdir="(assoc-ref %outputs "out") "/share/doc")
             (string-append "pkglibdir="(assoc-ref %outputs "out") "/lib")
             (string-append "bindir=" (assoc-ref %outputs "out") "/bin"))
       #:phases
       (modify-phases %standard-phases
         (add-before 'build 'fix-install-path
           (lambda* (#:key outputs #:allow-other-keys)
             (substitute* '("raster/loader/Makefile" "raster/scripts/python/Makefile")
               (("\\$\\(DESTDIR\\)\\$\\(PGSQL_BINDIR\\)")
                (string-append (assoc-ref outputs "out") "/bin")))))
         (add-before 'install 'fix-extension-upgrades-path
           (lambda* (#:key outputs #:allow-other-keys)
             (substitute* "loader/postgis.pl"
               (("\\$pg_sharedir/extension")
                (string-append (assoc-ref outputs "out") "/share/postgresql/extension")))
             #t)))))
    (inputs
     (list gdal
           geos
           giflib
           json-c
           libjpeg-turbo
           libxml2
           openssl
           pcre
           postgresql-16
           protobuf-c
           proj))
    (native-inputs
     (list perl pkg-config))
    (home-page "https://postgis.net")
    (synopsis "Spatial database extender for PostgreSQL")
    (description "PostGIS is a spatial database extender for PostgreSQL
object-relational database.  It adds support for geographic objects allowing
location queries to be run in SQL.  This package provides a PostgreSQL
extension.")
    (license (list
              ;; General license
              license:gpl2+
              ;; loader/dbfopen, safileio.*, shapefil.h, shpopen.c
              license:expat
              ;; loader/getopt.*
              license:public-domain
              ;; doc/xsl
              license:bsd-3 ; files only say "BSD"
              ;; doc
              license:cc-by-sa3.0))))
