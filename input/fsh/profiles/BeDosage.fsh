
Profile:        BeDosage
Parent:         Dosage
Id:             BeDosage
Title:          "Medication Dosage"
Description: "Specifications for a medication dosage for use in Belgian profiles."

* timing
  * event MS
  * code MS
* doseAndRate
  * doseRange MS
  * doseRange.low from http://hl7.org/fhir/ValueSet/ucum-units (required)
  * doseRange.low.system 1..1
  * doseRange.low.code 1..1
  * doseRange.high from http://hl7.org/fhir/ValueSet/ucum-units (required)
  * doseRange.high.system 1..1
  * doseRange.high.code 1..1
  * doseRange ^short = "Amount of medication per dose, as a range, with UCUM units"
  * doseRange ^comment = "Units of measure are UCUM codes (system http://unitsofmeasure.org). Administration units that are not units of measure, such as tablet, capsule, drop or package, use a UCUM annotation, e.g. {tablet}, with the readable name in unit. Annotations are valid UCUM but their text is not validated."
  * doseQuantity MS
  * doseQuantity from http://hl7.org/fhir/ValueSet/ucum-units (required)
  * doseQuantity.system 1..1
  * doseQuantity.code 1..1
  * doseQuantity ^short = "Amount of medication per dose, with a UCUM unit"
  * doseQuantity ^comment = "Units of measure are UCUM codes (system http://unitsofmeasure.org). Administration units that are not units of measure, such as tablet, capsule, drop or package, use a UCUM annotation, e.g. {tablet}, with the readable name in unit. Annotations are valid UCUM but their text is not validated."
* route from BeRouteOfAdministrationVS
* patientInstruction MS
* text MS