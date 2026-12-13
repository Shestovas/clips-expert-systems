(deftemplate person
    (slot name)
    (slot age)
    (slot gender)
)

(deffacts people
    (person (name Svitlana) (age 25) (gender female))
    (person (name Petro) (age 30) (gender male))
    (person (name Olga) (age 22) (gender female))
)