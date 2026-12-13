(deftemplate MAIN::person
   (multislot name)
   (slot age (type INTEGER))
   (slot gender (allowed-values male female)))

(deffacts MAIN::people
   (person (name Svitlana Ivanenko) (age 25) (gender female))
   (person (name Petro Petrenko) (age 30) (gender male))
   (person (name Olga Kovalenko) (age 22) (gender female)))

(defrule MAIN::find-men
   (person (name $?name) (gender male))
   =>
   (printout t "Man: " (implode$ $?name) crlf))

(defrule MAIN::find-woman
   (person (name $?name) (gender female))
   =>
   (printout t "Woman: " (implode$ $?name) crlf))

(defrule MAIN::find-name
   (person (name Svitlana $?surname) (age ?age) (gender ?gender))
   =>
   (printout t "Name: Svitlana " (implode$ $?surname) ", Age: " ?age ", Gender: " ?gender crlf))

(defrule MAIN::find-age
   (person (name $?name) (age 30) (gender ?gender))
   =>
   (printout t "Name: " (implode$ $?name) ", Age: 30" ", Gender: " ?gender crlf))

