; LABORATORY WORK 4
; Plant nutrient deficiency expert system
; User-defined functions

; ==============================
; Templates
; ==============================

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

; ==============================
; Initial facts
; ==============================

(deffacts plant-facts
    (plant-symptom (symptom stunted-root-growth))
    (plant-symptom (symptom purplish))
)

; ==============================
; User-defined functions
; ==============================

(deffunction nutrient-name (?nutrient)
    (return (str-cat ?nutrient))
)

(deffunction deficiency-message (?nutrient)
    (return
        (str-cat
            "The plant may have a "
            (nutrient-name ?nutrient)
            " deficiency."
        )
    )
)

(deffunction report-deficiency (?nutrient)
    (assert (deficiency (nutrient ?nutrient)))
    (printout t
        (deficiency-message ?nutrient)
        crlf
    )
)

; ==============================
; Nitrogen deficiency
; ==============================

(defrule nitrogen-stunted-growth
    (plant-symptom (symptom stunted-growth))
    (not (deficiency (nutrient nitrogen)))
    =>
    (report-deficiency nitrogen)
)

(defrule nitrogen-pale-yellow
    (plant-symptom (symptom pale-yellow))
    (not (deficiency (nutrient nitrogen)))
    =>
    (report-deficiency nitrogen)
)

(defrule nitrogen-reddish-brown
    (plant-symptom (symptom reddish-brown-leaf-edges))
    (not (deficiency (nutrient nitrogen)))
    =>
    (report-deficiency nitrogen)
)

; ==============================
; Phosphorus deficiency
; ==============================

(defrule phosphorus-stunted-root
    (plant-symptom (symptom stunted-root-growth))
    (not (deficiency (nutrient phosphorus)))
    =>
    (report-deficiency phosphorus)
)

(defrule phosphorus-spindly-stalk
    (plant-symptom (symptom spindly-stalk))
    (not (deficiency (nutrient phosphorus)))
    =>
    (report-deficiency phosphorus)
)

(defrule phosphorus-purplish
    (plant-symptom (symptom purplish))
    (not (deficiency (nutrient phosphorus)))
    =>
    (report-deficiency phosphorus)
)

(defrule phosphorus-delayed-maturing
    (plant-symptom (symptom delayed-maturing))
    (not (deficiency (nutrient phosphorus)))
    =>
    (report-deficiency phosphorus)
)

; ==============================
; Potassium deficiency
; ==============================

(defrule potassium-scorched-edges
    (plant-symptom (symptom scorched-leaf-edges))
    (not (deficiency (nutrient potassium)))
    =>
    (report-deficiency potassium)
)

(defrule potassium-weakened-stems
    (plant-symptom (symptom weakened-stems))
    (not (deficiency (nutrient potassium)))
    =>
    (report-deficiency potassium)
)

(defrule potassium-shriveled
    (plant-symptom (symptom shriveled-seeds-or-fruits))
    (not (deficiency (nutrient potassium)))
    =>
    (report-deficiency potassium)
)
