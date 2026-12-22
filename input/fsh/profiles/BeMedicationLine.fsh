Profile: BeMedicationLine
Id: BeMedicationLine
Title: "BeMedicationLine"
Parent: MedicationStatement
Description: "Medication Line profile - contains the overview information for a single medication item"

* identifier 1.. MS

* identifier ^slicing.discriminator.type = #pattern
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier ^slicing.description = "Slice based on the identifier system"

// slice VIDIS
* identifier contains vidis 0..1 MS
* identifier[vidis] ^short = "VIDIS identifier"
* identifier[vidis] ^definition = "The national identifier for medication lines."
* identifier[vidis].system = "https://www.ehealth.fgov.be/standards/fhir/medication/NamingSystem/be-ns-medicationline-id"
* identifier[vidis].value MS

* medication[x]
  * extension contains BeExtMedicationType named medicationType 0..1 MS
  * extension[medicationType] ^short = "Type of medication"

* extension contains 
    BeExtRecordedDate named recordedDate 1..1 MS and
    BeExtRecorder named recorder 1..1 MS and
//    BeExtOffLabel named offLabel 0..1 MS and
    BeMedicationExposureCategory named exposure-category 0..1 MS and 
//    DispenseRequestNeededCategory named dispense-request-needed 0..1 MS and 
    //VisibilityFlag named visibility-flag 0..1 MS and 
    BeExtBusinessVersion named businessVersion 1..1 MS and

    http://hl7.org/fhir/5.0/StructureDefinition/extension-MedicationStatement.adherence named adherence 1..1 MS
//    BeExtAdherenceStatus named adherenceStatus 1..1 MS


* extension[adherence].extension[code] MS
* extension[recorder].value[x] only Reference(BePractitioner or BePractitionerRole or BePatient)
* extension[recorder] ^short = "The person who recorded the medication line"


* extension[exposure-category] ^short = "Exposure category"
//* extension[dispense-request-needed] ^short = "Indication of whether a dispense request is needed for delivering the medication"
//* extension[visibility-flag] ^short = "Coded preference or assertion about the visibility of the medication line"
* extension[businessVersion] ^short = "The business version of the medication line - this version changes when the content update is considered clinically relevant"
* extension[businessVersion] ^comment = "This is the business version, not the technical version in meta.versionId. A reference to a specific version of a medication line uses the technical version."
* extension[adherence].extension[code] ^short = "Indicates whether the medication is or is not being consumed or administered"
* extension[adherence].extension[code] ^comment = """This is a FHIR R5 element, preadopted as an extension in this FHIR R4 specification. 
For the full definition see here: [http://hl7.org/fhir/R5/medicationstatement-definitions.html#MedicationStatement.adherence](http://hl7.org/fhir/R5/medicationstatement-definitions.html#MedicationStatement.adherence)"""

* extension[adherence].extension[code].valueCodeableConcept from BeMedicationLineAdherenceStatusVS

//* extension[adherenceStatus].valueCodeableConcept from BeMedicationLineAdherenceStatusVS
* status MS
* status ^short = "R4 status of the statement - the registration status of the line is carried by the registrationStatus extension"
* status ^comment = """The R4 status conflates the record lifecycle with whether the medication is taken. In this profile the record lifecycle is expressed with the `registrationStatus` extension (pre-adopting the R5 `MedicationStatement.status` values `draft`, `recorded`, `entered-in-error`) and whether the medication is taken is expressed with the `adherence` extension.
The R4 status is therefore not constrained. Suggested correspondence: `recorded` -> `active`, `entered-in-error` -> `entered-in-error`, `draft` -> `unknown` (R4 has no draft state). A line whose treatment period has ended may use `completed`."""
* extension contains BeExtMedicationLineRegistrationStatus named registrationStatus 1..1 MS
* extension[registrationStatus] ^short = "The registration status of the medication line - preadopting the values in R5"
* extension[registrationStatus] ^definition = "The registration status of the medication line, indicating whether it is draft, recorded, or entered-in-error."


* statusReason MS
* statusReason from BeMedicationLineAdherenceStatusReasonVS (example)
* dateAsserted MS
* informationSource 1..1 MS

* subject 1..1 MS
* category MS
* category ^short = "Type of medication usage"
* category from BeMedicationLineOriginTypeVS
// why is this 0..1?
* medication[x] MS

* dateAsserted 1..1
* reasonReference 0..1 MS
* reasonCode MS
* reasonReference MS
* dosage only BeDosage
* dosage MS
* extension contains 
   BeExtOffLabel named offLabel 0..1 MS
      
* extension[offLabel].extension[reason] ^short = "The reason why the recommended dosage was overridden"


* effective[x] 1..1 MS
* effectivePeriod 1..1 MS
* effectivePeriod.start 1.. MS
* effectivePeriod.end 0.. MS

* note MS

* subject only Reference (BePatient)
* informationSource only Reference (BePatient or BePractitioner or BePractitionerRole or RelatedPerson or BeOrganization)

