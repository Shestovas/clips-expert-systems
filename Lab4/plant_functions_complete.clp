(deffunction MAIN::nutrient-name (?p0))

(deffunction MAIN::deficiency-message (?p0))

(deffunction MAIN::report-deficiency (?p0))

(deftemplate MAIN::plant-symptom
   (slot symptom (allowed-values green stunted-growth pale-yellow reddish-brown-leaf-edges stunted-root-growth spindly-stalk purplish delayed-maturing scorched-leaf-edges weakened-stems shriveled-seeds-or-fruits)))

(deftemplate MAIN::deficiency
   (slot nutrient (allowed-values nitrogen phosphorus potassium)))

(deffacts MAIN::plant-facts
   (plant-symptom (symptom stunted-root-growth))
   (plant-symptom (symptom purplish)))

(deffunction MAIN::nutrient-name
   (?nutrient)
   (return (str-cat ?nutrient)))

(deffunction MAIN::deficiency-message
   (?nutrient)
   (return (str-cat "The plant may have a " (nutrient-name ?nutrient) " deficiency.")))

(deffunction MAIN::report-deficiency
   (?nutrient)
   (assert (deficiency (nutrient ?nutrient)))
   (printout t (deficiency-message ?nutrient) crlf))

(defrule MAIN::nitrogen-stunted-growth
   (plant-symptom (symptom stunted-growth))
   (not (deficiency (nutrient nitrogen)))
   =>
   (report-deficiency nitrogen))

(defrule MAIN::nitrogen-pale-yellow
   (plant-symptom (symptom pale-yellow))
   (not (deficiency (nutrient nitrogen)))
   =>
   (report-deficiency nitrogen))

(defrule MAIN::nitrogen-reddish-brown
   (plant-symptom (symptom reddish-brown-leaf-edges))
   (not (deficiency (nutrient nitrogen)))
   =>
   (report-deficiency nitrogen))

(defrule MAIN::phosphorus-stunted-root
   (plant-symptom (symptom stunted-root-growth))
   (not (deficiency (nutrient phosphorus)))
   =>
   (report-deficiency phosphorus))

(defrule MAIN::phosphorus-spindly-stalk
   (plant-symptom (symptom spindly-stalk))
   (not (deficiency (nutrient phosphorus)))
   =>
   (report-deficiency phosphorus))

(defrule MAIN::phosphorus-purplish
   (plant-symptom (symptom purplish))
   (not (deficiency (nutrient phosphorus)))
   =>
   (report-deficiency phosphorus))

(defrule MAIN::phosphorus-delayed-maturing
   (plant-symptom (symptom delayed-maturing))
   (not (deficiency (nutrient phosphorus)))
   =>
   (report-deficiency phosphorus))

(defrule MAIN::potassium-scorched-edges
   (plant-symptom (symptom scorched-leaf-edges))
   (not (deficiency (nutrient potassium)))
   =>
   (report-deficiency potassium))

(defrule MAIN::potassium-weakened-stems
   (plant-symptom (symptom weakened-stems))
   (not (deficiency (nutrient potassium)))
   =>
   (report-deficiency potassium))

(defrule MAIN::potassium-shriveled
   (plant-symptom (symptom shriveled-seeds-or-fruits))
   (not (deficiency (nutrient potassium)))
   =>
   (report-deficiency potassium))

