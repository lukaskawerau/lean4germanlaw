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

theorem statutory_cap_exact_thresholds_and_damage_cap_boundaries :
    statutoryCapCents 599 .regular = 60000 ∧
    statutoryCapCents 600 .regular = 60000 ∧
    statutoryCapCents 601 .regular = 60100 ∧
    statutoryCapCents 799 .regular = 79900 ∧
    statutoryCapCents 800 .regular = 80000 ∧
    statutoryCapCents 801 .regular = 80100 ∧
    statutoryCapCents 3499 .regular = 349900 ∧
    statutoryCapCents 3500 .regular = 350000 ∧
    statutoryCapCents 3501 .regular = 350000 ∧
    statutoryCapCents 599 .moneySecuritiesOrValuables = 60000 ∧
    statutoryCapCents 600 .moneySecuritiesOrValuables = 60000 ∧
    statutoryCapCents 601 .moneySecuritiesOrValuables = 60100 ∧
    statutoryCapCents 799 .moneySecuritiesOrValuables = 79900 ∧
    statutoryCapCents 800 .moneySecuritiesOrValuables = 80000 ∧
    statutoryCapCents 801 .moneySecuritiesOrValuables = 80000 ∧
    statutoryCapCents 3499 .moneySecuritiesOrValuables = 80000 ∧
    statutoryCapCents 3500 .moneySecuritiesOrValuables = 80000 ∧
    statutoryCapCents 3501 .moneySecuritiesOrValuables = 80000 ∧
    ({ fixtureCase with dailyLodgingRateCents := .found 2000, damageCents := .found 200000 }.recoverableLimitCents.2 = some 200000) ∧
    ({ fixtureCase with dailyLodgingRateCents := .found 2000, damageCents := .found 200001 }.recoverableLimitCents.2 = some 200000) ∧
    ({ fixtureCase with dailyLodgingRateCents := .found 2000, damageCents := .found 200000, faultByInnkeeperOrStaff := .unknown }.recoverableLimitCents.2 = some 200000) ∧
    ({ fixtureCase with dailyLodgingRateCents := .found 2000, damageCents := .found 200001, faultByInnkeeperOrStaff := .unknown }.recoverableLimitCents.2 = none) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide

theorem statutory_exclusions_and_unappointed_staff_prevent_strict_liability :
    ({ fixtureCase with introduction := .designatedOutsideDuringStay (.staff ⟨"Hausmeister", .no, .no⟩) }.strictLiabilityBasis.established false) ∧
    ({ fixtureCase with category := .leftInVehicle }.strictLiabilityBasis.established false) ∧
    ({ fixtureCase with category := .liveAnimal }.strictLiabilityBasis.established false) ∧
    ({ fixtureCase with cause := .guestOrCompanionOrGuestVisitor }.strictLiabilityBasis.established false) ∧
    ({ fixtureCase with cause := .natureOfItem }.strictLiabilityBasis.established false) ∧
    openIssue ({ fixtureCase with introduction := .custodyAdjacentToStay true none .unknown }.strictLiabilityBasis) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide

theorem safekeeping_acceptance_and_wrongful_refusal_boundaries :
    let acceptedUnsealed := { fixtureCase with
      category := .cashOrSecuritiesOrValuables
      damageCents := .found 400000
      safekeeping := .accepted true .no
      noticeWithoutUndueDelayGiven := .no }
    acceptedUnsealed.safekeepingAccepted.established ∧
    acceptedUnsealed.unlimitedLiability.established ∧
    acceptedUnsealed.claimPreservedUnder703Sentence2.established ∧
    acceptedUnsealed.claimExtinguishedByLateNotice.established false ∧
    acceptedUnsealed.recoverableLimitCents.2 = some 400000 ∧
    ({ fixtureCase with
        category := .cashOrSecuritiesOrValuables
        damageCents := .found 400000
        safekeeping := .refused .no .no true .yes }.wrongfulRefusalOfSafekeeping.established) ∧
    ({ fixtureCase with
        category := .cashOrSecuritiesOrValuables
        damageCents := .found 400000
        safekeeping := .refused .no .no true .yes }.recoverableLimitCents.2 = some 400000) ∧
    ({ fixtureCase with
        category := .cashOrSecuritiesOrValuables
        damageCents := .found 400000
        safekeeping := .refused .yes .no false .no }.wrongfulRefusalOfSafekeeping.established false) ∧
    ({ fixtureCase with
        category := .cashOrSecuritiesOrValuables
        damageCents := .found 400000
        safekeeping := .refused .no .yes false .no }.wrongfulRefusalOfSafekeeping.established false) ∧
    ({ fixtureCase with
        category := .cashOrSecuritiesOrValuables
        damageCents := .found 400000
        safekeeping := .refused .no .no true .no }.wrongfulRefusalOfSafekeeping.established false) ∧
    ({ fixtureCase with
        category := .cashOrSecuritiesOrValuables
        damageCents := .found 400000
        safekeeping := .refused .no .no true .no }.recoverableLimitCents.2 = some 80000) ∧
    ({ fixtureCase with
        category := .ordinary
        damageCents := .found 400000
        safekeeping := .refused .no .no false .no }.wrongfulRefusalOfSafekeeping.established false) ∧
    ({ fixtureCase with
        category := .ordinary
        damageCents := .found 400000
        safekeeping := .refused .no .no false .no }.recoverableLimitCents.2 = some 180000) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide

theorem advance_waiver_scope_agreement_kind_form_and_post_loss_boundaries :
    ({ fixtureCase with
        faultByInnkeeperOrStaff := .slightNegligence
        damageCents := .found 400000
        waiver := some ⟨.yes, .onlyAboveStatutoryCap, .individualAgreement, .yes, .yes⟩ }.recoverableLimitCents.2 = some 180000) ∧
    ({ fixtureCase with
        faultByInnkeeperOrStaff := .slightNegligence
        damageCents := .found 400000
        waiver := some ⟨.yes, .fullLiabilityIncludingStatutoryCap, .individualAgreement, .yes, .yes⟩ }.effectiveExcessWaiver.established) ∧
    ({ fixtureCase with
        faultByInnkeeperOrStaff := .slightNegligence
        damageCents := .found 400000
        waiver := some ⟨.yes, .fullLiabilityIncludingStatutoryCap, .individualAgreement, .yes, .yes⟩ }.recoverableLimitCents.2 = some 180000) ∧
    ({ fixtureCase with
        faultByInnkeeperOrStaff := .slightNegligence
        damageCents := .found 400000
        waiver := some ⟨.yes, .fullLiabilityIncludingStatutoryCap, .standardTermsAGB, .yes, .yes⟩ }.effectiveExcessWaiver.established false) ∧
    ({ fixtureCase with
        faultByInnkeeperOrStaff := .slightNegligence
        damageCents := .found 400000
        waiver := some ⟨.yes, .fullLiabilityIncludingStatutoryCap, .standardTermsAGB, .yes, .yes⟩ }.recoverableLimitCents.2 = some 400000) ∧
    openIssue ({ fixtureCase with
        faultByInnkeeperOrStaff := .slightNegligence
        damageCents := .found 400000
        waiver := some ⟨.yes, .fullLiabilityIncludingStatutoryCap, .unknown, .yes, .yes⟩ }.effectiveExcessWaiver) ∧
    ({ fixtureCase with
        faultByInnkeeperOrStaff := .slightNegligence
        damageCents := .found 400000
        waiver := some ⟨.yes, .fullLiabilityIncludingStatutoryCap, .unknown, .yes, .yes⟩ }.recoverableLimitCents.2 = none) ∧
    ({ fixtureCase with
        faultByInnkeeperOrStaff := .slightNegligence
        damageCents := .found 400000
        waiver := some ⟨.yes, .onlyAboveStatutoryCap, .individualAgreement, .no, .yes⟩ }.effectiveExcessWaiver.established false) ∧
    ({ fixtureCase with
        faultByInnkeeperOrStaff := .slightNegligence
        damageCents := .found 400000
        waiver := some ⟨.yes, .onlyAboveStatutoryCap, .individualAgreement, .no, .yes⟩ }.recoverableLimitCents.2 = some 400000) ∧
    ({ fixtureCase with
        category := .cashOrSecuritiesOrValuables
        damageCents := .found 400000
        safekeeping := .refused .no .no false .no
        waiver := some ⟨.yes, .onlyAboveStatutoryCap, .individualAgreement, .yes, .yes⟩ }.effectiveExcessWaiver.established false) ∧
    openIssue ({ fixtureCase with
        faultByInnkeeperOrStaff := .slightNegligence
        damageCents := .found 400000
        waiver := some ⟨.no, .fullLiabilityIncludingStatutoryCap, .individualAgreement, .no, .no⟩ }.effectiveExcessWaiver) ∧
    ({ fixtureCase with
        faultByInnkeeperOrStaff := .slightNegligence
        damageCents := .found 400000
        waiver := some ⟨.no, .fullLiabilityIncludingStatutoryCap, .individualAgreement, .no, .no⟩ }.recoverableLimitCents.2 = none) ∧
    ({ fixtureCase with
        faultByInnkeeperOrStaff := .none
        damageCents := .found 100000
        waiver := some ⟨.no, .fullLiabilityIncludingStatutoryCap, .individualAgreement, .no, .no⟩ }.recoverableLimitCents.2 = none) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide

theorem notice_extinction_knowledge_exception_and_innkeeper_lien_562_to_562d :
    ({ fixtureCase with
        faultByInnkeeperOrStaff := .slightNegligence
        noticeWithoutUndueDelayGiven := .no }.claimPreservedUnder703Sentence2.established) ∧
    ({ fixtureCase with
        faultByInnkeeperOrStaff := .none
        safekeeping := .notRequested
        noticeWithoutUndueDelayGiven := .no }.claimExtinguishedByLateNotice.established) ∧
    ({ fixtureCase with
        faultByInnkeeperOrStaff := .none
        safekeeping := .notRequested
        guestLearnedOfDamage := .no
        noticeWithoutUndueDelayGiven := .no }.claimExtinguishedByLateNotice.established false) ∧
    ({ fixtureCase with
        faultByInnkeeperOrStaff := .none
        safekeeping := .notRequested
        guestLearnedOfDamage := .no
        noticeWithoutUndueDelayGiven := .no }.recoverableLimitCents.2 = some 180000) ∧
    let lienOnPremises : InnkeeperLien := {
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
      removedFromPremises := .no
      guestDepartingOrDeparted := .no
      unawareAtRemoval := .no
      validObjectionRaised := .no
      removalConsistentWithOrdinaryLife := .no
      remainingItemsPlainlySuffice := .no
      oneMonthExpiredAfterKnowledgeWithoutSuit := .no
      security := .nonePosted .yes
      leviedByThirdPartyCreditor := .yes
      claimOlderThanOneYearBeforeLevy := .no
    }
    let lienRemoved : InnkeeperLien := {
      lienOnPremises with
      removedFromPremises := .yes
      unawareAtRemoval := .yes
    }
    lienOnPremises.mayPreventRemovalWithoutCourt.established ∧
    ({ lienOnPremises with removalConsistentWithOrdinaryLife := .yes }.mayPreventRemovalWithoutCourt.established false) ∧
    lienOnPremises.mayTakePossessionOnDeparture.established false ∧
    ({ lienOnPremises with guestDepartingOrDeparted := .yes }.mayTakePossessionOnDeparture.established) ∧
    lienRemoved.preservedDespiteRemoval.established ∧
    lienRemoved.mayReclaimForReturn.established ∧
    lienRemoved.mayDemandPossessionAfterDeparture.established false ∧
    ({ lienRemoved with guestDepartingOrDeparted := .yes }.mayDemandPossessionAfterDeparture.established) ∧
    lienRemoved.activeAndEnforceable.established ∧
    lienRemoved.blockedAgainstThirdPartyLevy.established false ∧
    ({ lienRemoved with oneMonthExpiredAfterKnowledgeWithoutSuit := .yes }.activeAndEnforceable.established false) ∧
    ({ lienRemoved with oneMonthExpiredAfterKnowledgeWithoutSuit := .yes }.mayReclaimForReturn.established false) ∧
    ({ lienOnPremises with security := .wholeEnforcement .yes }.avertedBySecurity.established) ∧
    ({ lienOnPremises with security := .wholeEnforcement .yes }.itemReleasedBySecurity.established false) ∧
    ({ lienOnPremises with security := .wholeEnforcement .yes }.mayPreventRemovalWithoutCourt.established false) ∧
    ({ lienOnPremises with security := .singleItem 50000 50000 .yes }.itemReleasedBySecurity.established) ∧
    ({ lienOnPremises with security := .singleItem 50000 50000 .yes }.avertedBySecurity.established false) ∧
    ({ lienOnPremises with security := .singleItem 50000 50000 .yes }.activeAndEnforceable.established false) ∧
    ({ lienOnPremises with security := .singleItem 49999 50000 .yes }.itemReleasedBySecurity.established false) ∧
    ({ lienOnPremises with security := .singleItem 49999 50000 .yes }.activeAndEnforceable.established) ∧
    ({ lienOnPremises with belongsToGuest := .no }.arose.established false) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide

#print axioms statutory_cap_exact_thresholds_and_damage_cap_boundaries
#print axioms statutory_exclusions_and_unappointed_staff_prevent_strict_liability
#print axioms safekeeping_acceptance_and_wrongful_refusal_boundaries
#print axioms advance_waiver_scope_agreement_kind_form_and_post_loss_boundaries
#print axioms notice_extinction_knowledge_exception_and_innkeeper_lien_562_to_562d

end GermanLegalLean.Verification.IndependentInnkeeperLiability
