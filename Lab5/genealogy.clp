; Initial templates

(deftemplate father-of
    (slot father)
    (slot child)
)

(deftemplate mother-of
    (slot mother)
    (slot child)
)

(deftemplate male
    (slot person)
)

(deftemplate female
    (slot person)
)

(deftemplate wife-of
    (slot wife)
    (slot husband)
)

(deftemplate husband-of
    (slot husband)
    (slot wife)
)
; Auxiliary templates

(deftemplate parent-of
    (slot parent)
    (slot child)
)

(deftemplate sibling
    (slot person)
    (slot relative)
)

; Result templates

(deftemplate uncle
    (slot uncle)
    (slot person)
)

(deftemplate aunt
    (slot aunt)
    (slot person)
)

(deftemplate cousin
    (slot person)
    (slot relative)
)

(deftemplate grandparent
    (slot grandparent)
    (slot grandchild)
)

(deftemplate grandfather
    (slot grandfather)
    (slot grandchild)
)

(deftemplate grandmother
    (slot grandmother)
    (slot grandchild)
)

(deftemplate sister
    (slot sister)
    (slot person)
)

(deftemplate brother
    (slot brother)
    (slot person)
)

(deftemplate ancestor
    (slot ancestor)
    (slot descendant)
)
; Initial facts

(deffacts family-facts

    (male (person Mykola))
    (male (person Oleksandr))
    (male (person Andrii))
    (male (person Maksym))
    (male (person Dmytro))

    (female (person Halyna))
    (female (person Svitlana))
    (female (person Olena))
    (female (person Oksana))
    (female (person Sofiia))

    (father-of (father Mykola) (child Oleksandr))
    (father-of (father Mykola) (child Andrii))
    (father-of (father Mykola) (child Olena))

    (mother-of (mother Halyna) (child Oleksandr))
    (mother-of (mother Halyna) (child Andrii))
    (mother-of (mother Halyna) (child Olena))

    (father-of (father Oleksandr) (child Maksym))
    (father-of (father Oleksandr) (child Sofiia))

    (mother-of (mother Svitlana) (child Maksym))
    (mother-of (mother Svitlana) (child Sofiia))

    (father-of (father Andrii) (child Dmytro))
    (mother-of (mother Oksana) (child Dmytro))

    (wife-of (wife Halyna) (husband Mykola))
    (wife-of (wife Svitlana) (husband Oleksandr))
    (wife-of (wife Oksana) (husband Andrii))

    (husband-of (husband Mykola) (wife Halyna))
    (husband-of (husband Oleksandr) (wife Svitlana))
    (husband-of (husband Andrii) (wife Oksana))
)
; Father is a parent

(defrule father-to-parent
    (father-of (father ?p) (child ?c))
    =>
    (assert (parent-of (parent ?p) (child ?c)))
)

; Mother is a parent

(defrule mother-to-parent
    (mother-of (mother ?p) (child ?c))
    =>
    (assert (parent-of (parent ?p) (child ?c)))
)

; Siblings have a common parent

(defrule find-sibling
    (parent-of (parent ?p) (child ?a))
    (parent-of (parent ?p) (child ?b))
    (test (neq ?a ?b))
    (not (sibling (person ?a) (relative ?b)))
    =>
    (assert (sibling (person ?a) (relative ?b)))
)
; Brother

(defrule find-brother
    (sibling (person ?p) (relative ?b))
    (male (person ?b))
    =>
    (assert (brother (brother ?b) (person ?p)))
    (printout t ?b " is a brother of " ?p "." crlf)
)

; Sister

(defrule find-sister
    (sibling (person ?p) (relative ?s))
    (female (person ?s))
    =>
    (assert (sister (sister ?s) (person ?p)))
    (printout t ?s " is a sister of " ?p "." crlf)
)
; Uncle by blood

(defrule find-uncle
    (parent-of (parent ?p) (child ?c))
    (sibling (person ?p) (relative ?u))
    (male (person ?u))
    (not (uncle (uncle ?u) (person ?c)))
    =>
    (assert (uncle (uncle ?u) (person ?c)))
    (printout t ?u " is an uncle of " ?c "." crlf)
)

; Aunt by blood

(defrule find-aunt
    (parent-of (parent ?p) (child ?c))
    (sibling (person ?p) (relative ?a))
    (female (person ?a))
    (not (aunt (aunt ?a) (person ?c)))
    =>
    (assert (aunt (aunt ?a) (person ?c)))
    (printout t ?a " is an aunt of " ?c "." crlf)
)

; Uncle by marriage

(defrule find-uncle-by-marriage
    (parent-of (parent ?p) (child ?c))
    (sibling (person ?p) (relative ?s))
    (female (person ?s))
    (husband-of (husband ?u) (wife ?s))
    (not (uncle (uncle ?u) (person ?c)))
    =>
    (assert (uncle (uncle ?u) (person ?c)))
    (printout t ?u " is an uncle of " ?c "." crlf)
)

; Aunt by marriage

(defrule find-aunt-by-marriage
    (parent-of (parent ?p) (child ?c))
    (sibling (person ?p) (relative ?b))
    (male (person ?b))
    (wife-of (wife ?a) (husband ?b))
    (not (aunt (aunt ?a) (person ?c)))
    =>
    (assert (aunt (aunt ?a) (person ?c)))
    (printout t ?a " is an aunt of " ?c "." crlf)
)
; Cousins

(defrule find-cousin
    (parent-of (parent ?p1) (child ?c1))
    (parent-of (parent ?p2) (child ?c2))
    (sibling (person ?p1) (relative ?p2))
    (test (neq ?c1 ?c2))
    (not (sibling (person ?c1) (relative ?c2)))
    (not (cousin (person ?c1) (relative ?c2)))
    =>
    (assert (cousin (person ?c1) (relative ?c2)))
    (printout t ?c1 " is a cousin of " ?c2 "." crlf)
)
; Grandparent

(defrule find-grandparent
    (parent-of (parent ?g) (child ?p))
    (parent-of (parent ?p) (child ?c))
    (not (grandparent (grandparent ?g) (grandchild ?c)))
    =>
    (assert (grandparent (grandparent ?g) (grandchild ?c)))
    (printout t ?g " is a grandparent of " ?c "." crlf)
)

; Grandfather

(defrule find-grandfather
    (grandparent (grandparent ?g) (grandchild ?c))
    (male (person ?g))
    =>
    (assert (grandfather (grandfather ?g) (grandchild ?c)))
    (printout t ?g " is a grandfather of " ?c "." crlf)
)

; Grandmother

(defrule find-grandmother
    (grandparent (grandparent ?g) (grandchild ?c))
    (female (person ?g))
    =>
    (assert (grandmother (grandmother ?g) (grandchild ?c)))
    (printout t ?g " is a grandmother of " ?c "." crlf)
)
; Direct ancestor

(defrule find-direct-ancestor
    (parent-of (parent ?p) (child ?c))
    (not (ancestor (ancestor ?p) (descendant ?c)))
    =>
    (assert (ancestor (ancestor ?p) (descendant ?c)))
    (printout t ?p " is an ancestor of " ?c "." crlf)
)

; Indirect ancestor

(defrule find-indirect-ancestor
    (ancestor (ancestor ?a) (descendant ?p))
    (parent-of (parent ?p) (child ?c))
    (test (neq ?a ?c))
    (not (ancestor (ancestor ?a) (descendant ?c)))
    =>
    (assert (ancestor (ancestor ?a) (descendant ?c)))
    (printout t ?a " is an ancestor of " ?c "." crlf)
)
