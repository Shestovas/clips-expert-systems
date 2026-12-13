
(deftemplate set-info
    (slot name)
    (multislot elements)
    (slot is-subset (allowed-values yes no))
    (multislot subset-of)
)

(deffacts sets

    (set-info
        (name A)
        (elements 1 2 3)
        (is-subset yes)
        (subset-of B)
    )

    (set-info
        (name B)
        (elements 1 2 3 red green)
        (is-subset no)
        (subset-of)
    )

    (set-info
        (name C)
        (elements red green yellow blue)
        (is-subset no)
        (subset-of)
    )
)
