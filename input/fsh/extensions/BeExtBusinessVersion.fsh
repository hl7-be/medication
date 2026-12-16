Extension: BeExtBusinessVersion
Title: "BeExtBusinessVersion"
Description: "The business version of a record, such as a medication line. The business version changes when the content update is considered relevant by the business, which is not necessarily every technical update of the resource (meta.versionId)."
Context: MedicationStatement
* . ^comment = "Replaces the HL7 artifact-version extension, which since Extensions Pack 5.3.0 is only allowed on definitional resources such as Medication or MedicationKnowledge, not on MedicationStatement."
* value[x] only string
