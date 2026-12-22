Invariant: dosage-override-reason-required
Description: "If isOffLabelUse is true, reason must be provided"
Severity: #error
Expression: "extension.where(url = 'https://www.ehealth.fgov.be/standards/fhir/medication/StructureDefinition/offLabel').hasValue() implies extension.where(url = 'https://www.ehealth.fgov.be/standards/fhir/medication/StructureDefinition/offlabel').exists()"

Invariant: be-inv-prescription-based-on-medication-line
Description: "A prescription SHOULD refer to the medication line it is based on (extension basedOnMedicationLine)."
Severity: #warning
Expression: "extension.where(url = 'https://www.ehealth.fgov.be/standards/fhir/medication/StructureDefinition/BasedOnMedicationLine').exists()"


Profile: BeMedicationPrescription
Title: "BeMedicationPrescription"
Parent: MedicationRequest
Id: BeMedicationPrescription
Description: "Medication Request profile - The common structure for medication request"

* identifier 1.. 
* identifier MS

* identifier ^slicing.discriminator.type = #pattern
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier ^slicing.description = "Slice based on the identifier system"

// slice Recip-E
* identifier contains recip-e 0..1 MS
* identifier[recip-e] ^short = "Recip-E identifier"
* identifier[recip-e] ^definition = "The national identifier for medication requests."
* identifier[recip-e].system = "https://www.ehealth.fgov.be/standards/fhir/medication/NamingSystem/be-ns-prescription-id"
* identifier[recip-e].value MS
* groupIdentifier MS

* extension contains
  BeExtOffLabel named offLabel 0..1 MS and
  BasedOnMedicationLine named basedOnMedicationLine 0..1 MS and
  //OrganizationOfRequester named organization 0..1 MS and
  BeExtInstructionsForReimbursement named instructionsForReimbursement 0..1 MS and
  http://hl7.org/fhir/5.0/StructureDefinition/extension-MedicationRequest.statusChanged named statusChanged 0..1 MS

* obeys dosage-override-reason-required
* obeys be-inv-prescription-based-on-medication-line
* dosageInstruction only BeDosage

* extension[basedOnMedicationLine] ^short = "Medication Line where this prescription is based upon"
* extension[basedOnMedicationLine] ^comment = "A prescription SHOULD be based on a medication line. The element is optional because some prescriptions have no medication line, for example products that are not part of the medication schema; a missing value gives a warning (be-inv-prescription-based-on-medication-line)."
* basedOn MS
* basedOn only Reference(BePlannedLine)
* basedOn ^short = "Planned Line (declaration of intent) this prescription is based upon"
//* extension[organization] ^short = "The organization where the requester is operating, e.g. an hospital"
* extension[instructionsForReimbursement] ^short = "Instructions for reimbursement"
* extension[statusChanged] ^short = "Indicates when the status of the medication request was last changed."
* extension[statusChanged] ^comment = """This is a FHIR R5 element, preadopted as an extension in this FHIR R4 specification.
For the full definition see here: [http://hl7.org/fhir/R5/medicationrequest-definitions.html#MedicationRequest.statusChanged](http://hl7.org/fhir/R5/medicationrequest-definitions.html#MedicationRequest.statusChanged)"""

* status MS
* status ^short = "Status of the medication prescription"
* status from BeMedicationPrescriptionStatusVS
* statusReason MS
* statusReason from BeMedicationPrescriptionStatusReasonVS (extensible)
* statusReason ^short = "Reason for the current status, e.g. expired, cancelled after a clarification, stopped because of an interaction"
* priority MS
* intent MS
* medication[x] MS
* medication[x] ^short = "The prescribed product, coded with the Belgian authentic source SAM v2"
* medication[x] ^binding.strength = #example
* medication[x] ^binding.description = "The medication is identified with a code from the Belgian authentic source SAM v2 (CTI-extended, CNK, VMP group, or ATC), or by a magistral formula. The FHIR example value set of SNOMED CT medication codes is not used in Belgium."
* medication[x].extension contains BeExtMedicationType named medicationType 0..1 MS
* medication[x].extension[medicationType] ^short = "Type of medication - magistral, medicinal product, non-medicinal product"
* reasonCode MS // only if reason/indication is allowed?
* reasonReference MS // only if reason/indication is allowed?
* supportingInformation MS
* subject MS
* subject only Reference (BePatient)
* authoredOn 1.. MS
* requester 1.. MS
* requester only Reference (BePractitioner or BePractitionerRole)
//* recorder MS
//* recorder only Reference (BePractitioner or BePractitionerRole)
* dosageInstruction 1.. MS
* dosageInstruction

* extension[offLabel].extension[isOffLabelUse] ^short = "Indicates that the recommended dosage was overridden"
* extension[offLabel].extension[reason] ^short = "The reason why the recommended dosage was overridden"

* dispenseRequest MS
* dispenseRequest.validityPeriod MS
* dispenseRequest.validityPeriod ^comment = "The period of time that the prescription is valid for dispensing. The validity of the prescription for administration (i.e. whether the prescription can be administered after a given date) is conveyed in the dosage information."

* dispenseRequest.validityPeriod.start 1.. MS
* dispenseRequest.validityPeriod.end 0.. MS
* dispenseRequest.quantity MS
* dispenseRequest.dispenseInterval MS
* dispenseRequest.dispenseInterval ^short = "Minimum period of time between dispenses"
* dispenseRequest.dispenseInterval ^comment = "The dispense pattern is expressed as a quantity per dispense and a minimum interval between dispenses, together with the validity period. numberOfRepeatsAllowed is not used."
* dispenseRequest.numberOfRepeatsAllowed ^comment = "Not used in Belgian prescriptions; use dispenseInterval, quantity and validityPeriod instead."

* note MS
* substitution MS
* substitution.allowed[x] MS
* substitution.allowed[x] only boolean
* substitution.reason MS
* substitution.reason ^short = "The main reason why substitution is allowed or not allowed"
* substitution.reason ^definition = "The main reason for the substitution instruction, coded or as text. When several reasons apply, this is the principal one."
* substitution.reason ^comment = "The base resource carries an example binding to v3-SubstanceAdminSubstitutionReason. A profile cannot remove a binding; an example binding does not constrain the content, so any code or text may be used. No Belgian value set is imposed."


