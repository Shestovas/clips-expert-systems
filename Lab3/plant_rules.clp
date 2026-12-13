
(deftemplate plant-symptom
    (slot symptom
        (allowed-values
            green
            stunted-growth
            pale-yellow
            reddish-brown-leaf-edges
            stunted-root-growth
            spindly-stalk
            purplish
            delayed-maturing
            scorched-leaf-edges
            weakened-stems
            shriveled-seeds-or-fruits
        )
    )
)

(deftemplate deficiency
    (slot nutrient
        (allowed-values nitrogen phosphorus potassium)
    )
)

(deffacts plant-facts
    (plant-symptom (symptom stunted-root-growth))
    (plant-symptom (symptom purplish))
)

; Nitrogen deficiency

(defrule nitrogen-stunted-growth
    (plant-symptom (symptom stunted-growth))
    (not (deficiency (nutrient nitrogen)))
    =>
    (assert (deficiency (nutrient nitrogen)))
    (printout t "The plant may have a nitrogen deficiency." crlf)
)

(defrule nitrogen-pale-yellow
    (plant-symptom (symptom pale-yellow))
    (not (deficiency (nutrient nitrogen)))
    =>
    (assert (deficiency (nutrient nitrogen)))
    (printout t "The plant may have a nitrogen deficiency." crlf)
)

(defrule nitrogen-reddish-brown
    (plant-symptom (symptom reddish-brown-leaf-edges))
    (not (deficiency (nutrient nitrogen)))
    =>
    (assert (deficiency (nutrient nitrogen)))
    (printout t "The plant may have a nitrogen deficiency." crlf)
)

; Phosphorus deficiency

(defrule phosphorus-stunted-root
    (plant-symptom (symptom stunted-root-growth))
    (not (deficiency (nutrient phosphorus)))
    =>
    (assert (deficiency (nutrient phosphorus)))
    (printout t "The plant may have a phosphorus deficiency." crlf)
)

(defrule phosphorus-spindly-stalk
    (plant-symptom (symptom spindly-stalk))
    (not (deficiency (nutrient phosphorus)))
    =>
    (assert (deficiency (nutrient phosphorus)))
    (printout t "The plant may have a phosphorus deficiency." crlf)
)

(defrule phosphorus-purplish
    (plant-symptom (symptom purplish))
    (not (deficiency (nutrient phosphorus)))
    =>
    (assert (deficiency (nutrient phosphorus)))
    (printout t "The plant may have a phosphorus deficiency." crlf)
)

(defrule phosphorus-delayed-maturing
    (plant-symptom (symptom delayed-maturing))
    (not (deficiency (nutrient phosphorus)))
    =>
    (assert (deficiency (nutrient phosphorus)))
    (printout t "The plant may have a phosphorus deficiency." crlf)
)

; Potassium deficiency

(defrule potassium-scorched-edges
    (plant-symptom (symptom scorched-leaf-edges))
    (not (deficiency (nutrient potassium)))
    =>
    (assert (deficiency (nutrient potassium)))
    (printout t "The plant may have a potassium deficiency." crlf)
)

(defrule potassium-weakened-stems
    (plant-symptom (symptom weakened-stems))
    (not (deficiency (nutrient potassium)))
    =>
    (assert (deficiency (nutrient potassium)))
    (printout t "The plant may have a potassium deficiency." crlf)
)

(defrule potassium-shriveled
    (plant-symptom (symptom shriveled-seeds-or-fruits))
    (not (deficiency (nutrient potassium)))
    =>
    (assert (deficiency (nutrient potassium)))
    (printout t "The plant may have a potassium deficiency." crlf)
)
