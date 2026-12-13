
(deftemplate parent
    (slot child)
    (slot parent-name)
    (slot relation (allowed-values father mother))
)

(deftemplate parents
    (slot child)
    (multislot names)
)

(deftemplate family-role
    (slot name)
    (slot role (allowed-values father mother son))
)

(deftemplate person-gender
    (slot name)
    (slot gender (allowed-values male female))
)

(deffacts family-facts

    (parent (child John)
            (parent-name Tom)
            (relation father))

    (parent (child John)
            (parent-name Susan)
            (relation mother))

    (parents (child John)
             (names Tom Susan))

    (family-role (name Tom) (role father))
    (family-role (name Susan) (role mother))
    (family-role (name John) (role son))

    (person-gender (name Tom) (gender male))
    (person-gender (name Susan) (gender female))
    (person-gender (name John) (gender male))
)
