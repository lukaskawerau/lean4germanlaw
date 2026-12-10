import GermanLegalLean.Statutes.BGB.InnkeeperLiability

/-! Independent verification theorems and counterexamples from §§ 701–704 BGB
(`bgb-gii-xml-20261202-215508`). Each theorem exercises exact statutory boundaries
independently of `InnkeeperLiabilityCases`. -/

namespace GermanLegalLean.Verification.IndependentInnkeeperLiability

open GermanLegalLean GermanLegalLean.BGB
open InnkeeperLiability Obligations PerformanceBreach

private def openIssue (g : Guard) : Bool := !g.established && !g.established false

private def standardEvent : Occurrence := ⟨"Schadenfall G-1", 40, .yes⟩

private def fixtureCase : LodgingCase := {
  caseId := "IND-GAST-701"
  innkeeper := "Gasthof Adler OHG"
  guest := "Martin Becker"
  item := "Fotorucksack"
  commercialInnkeeper := .yes
  guestAdmittedInBusiness := .yes
  lossDestructionOrDamageOccurred := .yes
  damageEvent := standardEvent
  damageCents := .found 180000
  dailyLodgingRateCents := .found 1800
  category := .ordinary
  introduction := .designatedOutsideDuringStay (.staff ⟨"Gepäckhelfer K", .yes, .no⟩)
  cause := .innkeeperOrOperationalSphere
  faultByInnkeeperOrStaff := .none
  safekeeping := .notRequested
  waiver := none
  guestLearnedOfDamage := .yes
  noticeWithoutUndueDelayGiven := .yes
  asOf := 50
}

theorem statutory_cap_bounds_clamp_floor_regular_and_valuables_exactly :
    statutoryCapCents 400 .regular = 60000 ∧
    statutoryCapCents 400 .moneySecuritiesOrValuables = 60000 ∧
    statutoryCapCents 2000 .regular = 200000 ∧
    statutoryCapCents 2000 .moneySecuritiesOrValuables = 80000 ∧
    statutoryCapCents 5000 .regular = 350000 ∧
    statutoryCapCents 5000 .moneySecuritiesOrValuables = 80000 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide

theorem statutory_exclusions_and_unappointed_staff_prevent_strict_liability :
    ({ fixtureCase with introduction := .designatedOutsideDuringStay (.staff ⟨"Hausmeister", .no, .no⟩) }.strictLiabilityBasis.established false) ∧
    ({ fixtureCase with category := .leftInVehicle }.strictLiabilityBasis.established false) ∧
    ({ fixtureCase with category := .liveAnimal }.strictLiabilityBasis.established false) ∧
    ({ fixtureCase with cause := .guestOrCompanionOrGuestVisitor }.strictLiabilityBasis.established false) ∧
    ({ fixtureCase with cause := .natureOfItem }.strictLiabilityBasis.established false) ∧
    openIssue ({ fixtureCase with introduction := .custodyAdjacentToStay true none .unknown }.strictLiabilityBasis) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide

theorem wrongful_refusal_of_valuables_beats_excessive_and_cap_waivers :
    ({ fixtureCase with
        category := .cashOrSecuritiesOrValuables
        damageCents := .found 400000
        safekeeping := .refused .no .no true .yes }.wrongfulRefusalOfSafekeeping.established) ∧
    ({ fixtureCase with
        category := .cashOrSecuritiesOrValuables
        damageCents := .found 400000
        safekeeping := .refused .yes .no false .no }.wrongfulRefusalOfSafekeeping.established false) ∧
    ({ fixtureCase with
        category := .cashOrSecuritiesOrValuables
        damageCents := .found 400000
        safekeeping := .refused .no .yes false .no }.wrongfulRefusalOfSafekeeping.established false) ∧
    ({ fixtureCase with
        faultByInnkeeperOrStaff := .slightNegligence
        damageCents := .found 400000
        waiver := some ⟨.yes, .fullLiabilityIncludingStatutoryCap, .yes, .yes⟩ }.effectiveExcessWaiver.established false) ∧
    ({ fixtureCase with
        category := .cashOrSecuritiesOrValuables
        damageCents := .found 400000
        safekeeping := .refused .no .no false .no
        waiver := some ⟨.yes, .onlyAboveStatutoryCap, .yes, .yes⟩ }.effectiveExcessWaiver.established false) ∧
    ({ fixtureCase with
        faultByInnkeeperOrStaff := .slightNegligence
        damageCents := .found 400000
        waiver := some ⟨.yes, .onlyAboveStatutoryCap, .yes, .yes⟩ }.recoverableLimitCents.2 = some 180000) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide

theorem notice_extinction_requires_neither_fault_nor_safekeeping_and_lien_obeys_562a_to_562d :
    ({ fixtureCase with
        faultByInnkeeperOrStaff := .slightNegligence
        noticeWithoutUndueDelayGiven := .no }.claimPreservedUnder703Sentence2.established) ∧
    ({ fixtureCase with
        faultByInnkeeperOrStaff := .none
        safekeeping := .notRequested
        noticeWithoutUndueDelayGiven := .no }.claimExtinguishedByLateNotice.established) ∧
    let lien : InnkeeperLien := {
      caseId := "IND-LIEN"
      innkeeper := "Gasthof Adler OHG"
      guest := "Martin Becker"
      item := "Werkzeugkoffer"
      commercialInnkeeper := .yes
      guestAdmittedInBusiness := .yes
      claimKind := .guestNeedsService
      claimOutstanding := .yes
      introduced := .yes
      belongsToGuest := .yes
      attachableInThisState := .yes
      removedFromPremises := .yes
      unawareAtRemoval := .yes
      validObjectionRaised := .no
      removalConsistentWithOrdinaryLife := .no
      remainingItemsPlainlySuffice := .no
      oneMonthExpiredAfterKnowledgeWithoutSuit := .no
      sufficientSecurityPosted := .no
      leviedByThirdPartyCreditor := .yes
      claimOlderThanOneYearBeforeLevy := .no
    }
    lien.preservedDespiteRemoval.established ∧
    lien.activeAndEnforceable.established ∧
    lien.blockedAgainstThirdPartyLevy.established false ∧
    ({ lien with oneMonthExpiredAfterKnowledgeWithoutSuit := .yes }.activeAndEnforceable.established false) ∧
    ({ lien with belongsToGuest := .no }.arose.established false) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide

#print axioms statutory_cap_bounds_clamp_floor_regular_and_valuables_exactly
#print axioms statutory_exclusions_and_unappointed_staff_prevent_strict_liability
#print axioms wrongful_refusal_of_valuables_beats_excessive_and_cap_waivers
#print axioms notice_extinction_requires_neither_fault_nor_safekeeping_and_lien_obeys_562a_to_562d

end GermanLegalLean.Verification.IndependentInnkeeperLiability
