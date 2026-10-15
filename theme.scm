(define-module (theme)
  #:use-module (haunt builder blog)
  #:use-module (haunt html)
  #:use-module (haunt artifact)
  #:use-module (haunt post)
  #:use-module (haunt site)
  #:use-module (ice-9 match)
  #:use-module (srfi srfi-1)
  #:use-module (srfi srfi-19)
  #:use-module (utils)
  #:export (tassos-layout
            tassos-projects-theme
            tassos-wiki-theme
            static-page
            publications-section))

;; general layout elements

(define header
  '(header
    (nav
     (a (@ (href "index.html") (class "nav-left"))
        "Anastasios Manganaris")
     ;; (a (@ (href "complete-projects.html"))
     ;;    "Projects")
     (a (@ (href "wiki.html"))
        "Wiki")
     (a (@ (href "https://github.com/Tass0sm"))
        "GitHub"))))

(define %version "0.3.1")

(define footer
  `(footer
    (p "This website was created using org-mode and haunt. The complete source can be found "
       (a (@ (href "https://github.com/Tass0sm/Tass0sm.github.io")) "here") ".")
    (p "Version " ,%version)))

(define (tassos-layout site title body)
  `((doctype "html")
    (html
     (head
      (meta (@ (charset "utf-8")))
      (meta (@ (name "viewport")
	       (content "width=device-width, initial-scale=1")))
      (title ,(string-append title " | " (site-title site)))

      ;; CSS
      ,(stylesheet "style"))
     (body
      ,header
      (div (@ (class "main-column"))
           ,body
           ,footer)))))

;; post layout elements

(define (compact-project-metadata post)
  `(ul
    (li ,(string-append
          (or (post-ref post 'status) "Null")
          " - "
          (date->string
           (post-date post) "~B ~d, ~Y")))
    (li ,(string-append
          "Purpose: "
          (or (post-ref post 'purpose) "Null")))))

(define (project-post-layout post)
  `(div
    (h1 ,(post-ref post 'title))
    ,(compact-project-metadata post)
    (div (@ (class "post"))
         ,(post-sxml post))))

(define (wiki-post-layout post)
  `(div
    (h1 ,(post-ref post 'title))
    (div (@ (class "post"))
         ,(post-sxml post))))

;; collection layout elements

(define (collection-layout site title posts prefix)
  (define (post-uri post)
    (string-append "/" (if (eq? prefix "")
                           (string-append prefix "/")
                           "")
                   (site-post-slug site post) ".html"))

  `(div
    (h1 ,title)
    (ul
     ,(map (lambda (post)
             (let ((uri (post-uri post)))
               `(li (a (@ (href ,uri))
                       ,(post-ref post 'title)))))
           posts))))

(define tassos-wiki-theme
  (theme #:name "tassos"
         #:layout
         tassos-layout
         #:post-template
         wiki-post-layout
         #:collection-template
         collection-layout))

(define tassos-projects-theme
  (theme #:name "tassos"
         #:layout
         tassos-layout
         #:post-template
         project-post-layout
         #:collection-template
         collection-layout))

;; Returns a builder for one "serialized artifact" with TITLE, FILE-NAME, and
;; BODY.
(define (static-page title file-name body)
  (lambda (site posts)
    (serialized-artifact file-name
                         (tassos-layout site title body)
                         sxml->html)))

;; publication list elements

(define %me "A. Manganaris")

(define (join-sxml items separator)
  "Interleave SEPARATOR between the SXML nodes in ITEMS."
  (if (null? items)
      '()
      (cons (car items)
            (append-map (lambda (item) (list separator item)) (cdr items)))))

(define (author->sxml author)
  (if (string=? author %me)
      `(span (@ (class "pub-me")) ,author)
      author))

(define (publication-thumb pub)
  (match (list (assq-ref pub 'video) (assq-ref pub 'image))
    ((#f #f) '(div (@ (class "pub-thumb pub-thumb-placeholder"))))
    ((#f src) `(img (@ (class "pub-thumb")
                       (src ,src)
                       (alt ,(assq-ref pub 'title)))))
    ((src _) `(video (@ (class "pub-thumb")
                        (src ,src)
                        (autoplay "")
                        (loop "")
                        (muted "")
                        (playsinline "")
                        (preload "auto")
                        (aria-label ,(assq-ref pub 'title)))))))

(define (publication->sxml pub)
  (define (field key) (assq-ref pub key))
  `(li (@ (class "pub"))
       ,(publication-thumb pub)
       (div (@ (class "pub-body"))
            (span (@ (class "pub-authors"))
                  ,@(join-sxml (map author->sxml (field 'authors)) ", "))
            ". "
            (span (@ (class "pub-title")) ,(field 'title))
            ", "
            (span (@ (class "pub-venue")) ,(field 'venue))
            "."
            ,@(if (field 'note)
                  `(" " (span (@ (class "pub-note")) ,(field 'note)))
                  '())
            ,@(match (or (field 'links) '())
                (() '())
                (links
                 `((span (@ (class "pub-links"))
                         ,@(map (match-lambda
                                  ((label . url) `(a (@ (href ,url)) ,label)))
                                links))))))))

;; Returns SXML for CATEGORIES, a list of (NAME PUB ...) where each PUB is an
;; alist as described in publications.scm.
(define (publications-section categories)
  `(section (@ (id "publications"))
            (h2 "Publications")
            ,@(map (match-lambda
                     ((name . pubs)
                      `(div (@ (class "pub-category"))
                            (h3 ,name)
                            (ul (@ (class "pubs"))
                                ,@(map publication->sxml pubs)))))
                   categories)))
