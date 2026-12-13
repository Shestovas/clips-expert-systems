(defrule find-age
    (person (name $?name)
            (age 30)
            (gender ?gender))
    =>
    (printout t "Name: " (implode$ $?name)
        ", Age: 30"
        ", Gender: " ?gender crlf)
)
