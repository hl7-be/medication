Extension: BeExtBusinessVersion
Id: be-ext-business-version
Title: "BeExtBusinessVersion"
Description: "The business version of a record, such as a medication line. The business version changes when the content update is considered relevant by the business, which is not necessarily every technical update of the resource (meta.versionId)."
Context: MedicationStatement
* ^url = "https://www.ehealth.fgov.be/standards/fhir/core/StructureDefinition/be-ext-business-version"
* . ^comment = "Replaces the HL7 artifact-version extension, which since Extensions Pack 5.3.0 is only allowed on definitional resources such as Medication or MedicationKnowledge, not on MedicationStatement. The extension has the core canonical and is published in the medication IG until the next core release includes it (WG 2026-12-08)."
* value[x] only string
