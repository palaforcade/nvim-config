; extends

; dbt models are SQL with Jinja sprinkled in: parse the non-Jinja spans as one
; combined SQL tree so statements split by {{ ... }} still highlight.
((content) @injection.content
  (#set! injection.language "sql")
  (#set! injection.combined))
