(defrule find-name
    (person (name Svitlana $?surname)
            (age ?age)
            (gender ?gender))
    =>
    (printout t "Name: Svitlana "
        (implode$ $?surname)
        ", Age: " ?age
        ", Gender: " ?gender crlf)
)
