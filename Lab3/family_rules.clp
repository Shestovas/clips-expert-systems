
(deffacts family-facts
    (father John Tom)
    (mother John Susan)
    (family-role Tom father)
    (family-role Susan mother)
    (family-role John son)
    (gender Tom male)
    (gender Susan female)
    (gender John male)
)

(defrule print-father
    (declare (salience 90))
    (father ?child ?father)
    =>
    (printout t "The father of " ?child
                " is " ?father "." crlf)
)

(defrule print-mother
    (declare (salience 80))
    (mother ?child ?mother)
    =>
    (printout t "The mother of " ?child
                " is " ?mother "." crlf)
)

(defrule print-parents
    (declare (salience 70))
    (father ?child ?father)
    (mother ?child ?mother)
    =>
    (printout t "The parents of " ?child
                " are " ?father
                " and " ?mother "." crlf)
)

(defrule print-father-role
    (declare (salience 60))
    (family-role ?name father)
    =>
    (printout t ?name " is a father." crlf)
)

(defrule print-mother-role
    (declare (salience 50))
    (family-role ?name mother)
    =>
    (printout t ?name " is a mother." crlf)
)

(defrule print-son-role
    (declare (salience 40))
    (family-role ?name son)
    =>
    (printout t ?name " is a son." crlf)
)

(defrule print-father-gender
    (declare (salience 30))
    (father ?child ?name)
    (gender ?name ?gender)
    =>
    (printout t ?name " is a " ?gender "." crlf)
)

(defrule print-mother-gender
    (declare (salience 20))
    (mother ?child ?name)
    (gender ?name ?gender)
    =>
    (printout t ?name " is a " ?gender "." crlf)
)

(defrule print-son-gender
    (declare (salience 10))
    (family-role ?name son)
    (gender ?name ?gender)
    =>
    (printout t ?name " is a " ?gender "." crlf)
)
