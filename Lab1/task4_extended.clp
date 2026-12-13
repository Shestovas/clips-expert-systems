(deftemplate person
    (multislot name)
    (slot age (type INTEGER))
    (slot gender (allowed-values male female))
)

(deffacts people
    (person (name Svitlana Ivanenko) (age 25) (gender female))
    (person (name Petro Petrenko) (age 30) (gender male))
    (person (name Olga Kovalenko) (age 22) (gender female))
)
