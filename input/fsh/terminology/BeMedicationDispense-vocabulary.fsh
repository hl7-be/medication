Alias: $hcparty = https://www.ehealth.fgov.be/standards/fhir/core/CodeSystem/cd-hcparty


Instance: be-ns-cnk-codes
InstanceOf: NamingSystem
Usage: #definition
Description: "Naming System - CNK Product Codes"
* status = #active
* name = "BeNSCNK"
* date = "2020-07-24"
* kind = #codesystem
* description = "Naming System - CNK Product Codes"
* uniqueId[0].type = #uri
* uniqueId[0].value = "https://www.ehealth.fgov.be/standards/fhir/medication/NamingSystem/cnk-codes"
* uniqueId[0].preferred = true
* jurisdiction = http://unstats.un.org/unsd/methods/m49/m49.htm#056



Instance: be-ns-prescription-id
InstanceOf: NamingSystem
Usage: #definition
Description: "Naming System - Prescription identifiers (Recip-e)"
* extension[0].url = "http://hl7.org/fhir/5.0/StructureDefinition/extension-NamingSystem.url"
* extension[=].valueUri = "https://www.ehealth.fgov.be/standards/fhir/terminology/NamingSystem/be-ns-prescription-id"
* status = #active
* name = "BeNSPrescriptionId"
* date = "2026-12-16"
* kind = #identifier
* description = "Naming System - Prescription identifiers (Recip-e). Decided by the medication WG on 2026-10-27 and 2026-12-08 (#360, #373). Hosted in this IG with the terminology canonical until the terminology IG publishes it."
* uniqueId[0].type = #uri
* uniqueId[0].value = "https://www.ehealth.fgov.be/standards/fhir/medication/NamingSystem/be-ns-prescription-id"
* uniqueId[0].preferred = true
* uniqueId[0].comment = "The value BeMedicationPrescription requires (identifier recip-e)."
* uniqueId[1].type = #uri
* uniqueId[1].value = "http://ehealth.fgov.be/standards/fhir/medication/NamingSystem/be-ns-prescription"
* uniqueId[1].preferred = false
* uniqueId[1].comment = "Value required by BeMedicationPrescription up to medication 1.1.x. Legacy, not to be used for new data."
* uniqueId[2].type = #uri
* uniqueId[2].value = "https://www.ehealth.fgov.be/standards/fhir/NamingSystem/prescription-id"
* uniqueId[2].preferred = false
* uniqueId[2].comment = "Preferred uniqueId of the NamingSystem be-ns-prescription-ids published up to medication 1.1.1. Legacy, not to be used for new data."
* jurisdiction = http://unstats.un.org/unsd/methods/m49/m49.htm#056


Instance: be-ns-medicationline-id
InstanceOf: NamingSystem
Usage: #definition
Description: "Naming System - Medication line identifiers (VIDIS)"
* extension[0].url = "http://hl7.org/fhir/5.0/StructureDefinition/extension-NamingSystem.url"
* extension[=].valueUri = "https://www.ehealth.fgov.be/standards/fhir/terminology/NamingSystem/be-ns-medicationline-id"
* status = #active
* name = "BeNSMedicationLineId"
* date = "2026-12-16"
* kind = #identifier
* description = "Naming System - Medication line identifiers (VIDIS). Decided by the medication WG on 2026-12-08 (#360, #373). Hosted in this IG with the terminology canonical until the terminology IG publishes it."
* uniqueId[0].type = #uri
* uniqueId[0].value = "https://www.ehealth.fgov.be/standards/fhir/medication/NamingSystem/be-ns-medicationline-id"
* uniqueId[0].preferred = true
* uniqueId[0].comment = "The value BeMedicationLine requires (identifier vidis)."
* uniqueId[1].type = #uri
* uniqueId[1].value = "http://ehealth.fgov.be/standards/fhir/medication/NamingSystem/be-ns-medicationline"
* uniqueId[1].preferred = false
* uniqueId[1].comment = "Value required by BeMedicationLine up to medication 1.1.x. Legacy, not to be used for new data."
* jurisdiction = http://unstats.un.org/unsd/methods/m49/m49.htm#056




Instance: be-ns-product-package-type
InstanceOf: NamingSystem
Usage: #definition
Description: "Naming System - Prescription IDs"
* status = #active
* name = "BeNSProductPackage"
* date = "2020-07-24"
* kind = #codesystem
* description = "Naming System - Product Package Types"
* uniqueId[0].type = #uri
* uniqueId[0].value = "https://www.ehealth.fgov.be/standards/fhir/NamingSystem/product-package-type"
* uniqueId[0].preferred = true
* jurisdiction = http://unstats.un.org/unsd/methods/m49/m49.htm#056



ValueSet: DispenserTypes
Id: be-vs-dispenser-types
Title: "Dispenser Types"
Description: "Dispenser Types - from hcparty"
* ^status = #draft
* ^experimental = false
* ^extension[http://hl7.org/fhir/StructureDefinition/structuredefinition-fmm].valueInteger = 1
* $hcparty#deptpharmacy
* $hcparty#perspharmacist
* $hcparty#orgpharmacy
* $hcparty#perspharmacyassistant
* $hcparty#perspharmacistclinicalbiologist
* $hcparty#persdentist
* $hcparty#deptdentistry



