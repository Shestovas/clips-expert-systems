(deftemplate MAIN::father-of
   (slot father)
   (slot child))

(deftemplate MAIN::mother-of
   (slot mother)
   (slot child))

(deftemplate MAIN::male
   (slot person))

(deftemplate MAIN::female
   (slot person))

(deftemplate MAIN::wife-of
   (slot wife)
   (slot husband))

(deftemplate MAIN::husband-of
   (slot husband)
   (slot wife))

(deftemplate MAIN::parent-of
   (slot parent)
   (slot child))

(deftemplate MAIN::sibling
   (slot person)
   (slot relative))

(deftemplate MAIN::uncle
   (slot uncle)
   (slot person))

(deftemplate MAIN::aunt
   (slot aunt)
   (slot person))

(deftemplate MAIN::cousin
   (slot person)
   (slot relative))

(deftemplate MAIN::grandparent
   (slot grandparent)
   (slot grandchild))

(deftemplate MAIN::grandfather
   (slot grandfather)
   (slot grandchild))

(deftemplate MAIN::grandmother
   (slot grandmother)
   (slot grandchild))

(deftemplate MAIN::sister
   (slot sister)
   (slot person))

(deftemplate MAIN::brother
   (slot brother)
   (slot person))

(deftemplate MAIN::ancestor
   (slot ancestor)
   (slot descendant))

(deffacts MAIN::family-facts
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
   (husband-of (husband Andrii) (wife Oksana)))

(defrule MAIN::father-to-parent
   (father-of (father ?p) (child ?c))
   =>
   (assert (parent-of (parent ?p) (child ?c))))

(defrule MAIN::mother-to-parent
   (mother-of (mother ?p) (child ?c))
   =>
   (assert (parent-of (parent ?p) (child ?c))))

(defrule MAIN::find-sibling
   (parent-of (parent ?p) (child ?a))
   (parent-of (parent ?p) (child ?b))
   (test (neq ?a ?b))
   (not (sibling (person ?a) (relative ?b)))
   =>
   (assert (sibling (person ?a) (relative ?b))))

(defrule MAIN::find-brother
   (sibling (person ?p) (relative ?b))
   (male (person ?b))
   =>
   (assert (brother (brother ?b) (person ?p)))
   (printout t ?b " is a brother of " ?p "." crlf))

(defrule MAIN::find-sister
   (sibling (person ?p) (relative ?s))
   (female (person ?s))
   =>
   (assert (sister (sister ?s) (person ?p)))
   (printout t ?s " is a sister of " ?p "." crlf))

(defrule MAIN::find-uncle
   (parent-of (parent ?p) (child ?c))
   (sibling (person ?p) (relative ?u))
   (male (person ?u))
   (not (uncle (uncle ?u) (person ?c)))
   =>
   (assert (uncle (uncle ?u) (person ?c)))
   (printout t ?u " is an uncle of " ?c "." crlf))

(defrule MAIN::find-aunt
   (parent-of (parent ?p) (child ?c))
   (sibling (person ?p) (relative ?a))
   (female (person ?a))
   (not (aunt (aunt ?a) (person ?c)))
   =>
   (assert (aunt (aunt ?a) (person ?c)))
   (printout t ?a " is an aunt of " ?c "." crlf))

(defrule MAIN::find-uncle-by-marriage
   (parent-of (parent ?p) (child ?c))
   (sibling (person ?p) (relative ?s))
   (female (person ?s))
   (husband-of (husband ?u) (wife ?s))
   (not (uncle (uncle ?u) (person ?c)))
   =>
   (assert (uncle (uncle ?u) (person ?c)))
   (printout t ?u " is an uncle of " ?c "." crlf))

(defrule MAIN::find-aunt-by-marriage
   (parent-of (parent ?p) (child ?c))
   (sibling (person ?p) (relative ?b))
   (male (person ?b))
   (wife-of (wife ?a) (husband ?b))
   (not (aunt (aunt ?a) (person ?c)))
   =>
   (assert (aunt (aunt ?a) (person ?c)))
   (printout t ?a " is an aunt of " ?c "." crlf))

(defrule MAIN::find-cousin
   (parent-of (parent ?p1) (child ?c1))
   (parent-of (parent ?p2) (child ?c2))
   (sibling (person ?p1) (relative ?p2))
   (test (neq ?c1 ?c2))
   (not (sibling (person ?c1) (relative ?c2)))
   (not (cousin (person ?c1) (relative ?c2)))
   =>
   (assert (cousin (person ?c1) (relative ?c2)))
   (printout t ?c1 " is a cousin of " ?c2 "." crlf))

(defrule MAIN::find-grandparent
   (parent-of (parent ?g) (child ?p))
   (parent-of (parent ?p) (child ?c))
   (not (grandparent (grandparent ?g) (grandchild ?c)))
   =>
   (assert (grandparent (grandparent ?g) (grandchild ?c)))
   (printout t ?g " is a grandparent of " ?c "." crlf))

(defrule MAIN::find-grandfather
   (grandparent (grandparent ?g) (grandchild ?c))
   (male (person ?g))
   =>
   (assert (grandfather (grandfather ?g) (grandchild ?c)))
   (printout t ?g " is a grandfather of " ?c "." crlf))

(defrule MAIN::find-grandmother
   (grandparent (grandparent ?g) (grandchild ?c))
   (female (person ?g))
   =>
   (assert (grandmother (grandmother ?g) (grandchild ?c)))
   (printout t ?g " is a grandmother of " ?c "." crlf))

(defrule MAIN::find-direct-ancestor
   (parent-of (parent ?p) (child ?c))
   (not (ancestor (ancestor ?p) (descendant ?c)))
   =>
   (assert (ancestor (ancestor ?p) (descendant ?c)))
   (printout t ?p " is an ancestor of " ?c "." crlf))

(defrule MAIN::find-indirect-ancestor
   (ancestor (ancestor ?a) (descendant ?p))
   (parent-of (parent ?p) (child ?c))
   (test (neq ?a ?c))
   (not (ancestor (ancestor ?a) (descendant ?c)))
   =>
   (assert (ancestor (ancestor ?a) (descendant ?c)))
   (printout t ?a " is an ancestor of " ?c "." crlf))

