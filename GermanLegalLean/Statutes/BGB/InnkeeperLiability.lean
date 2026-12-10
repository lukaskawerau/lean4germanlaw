import GermanLegalLean.Statutes.BGB.Obligations
import GermanLegalLean.Statutes.BGB.PerformanceBreach

namespace GermanLegalLean.BGB.InnkeeperLiability

open Obligations (Datum)
open PerformanceBreach (Occurrence)

abbrev strictLiabilitySource := "bgb.701.1.commercial-innkeeper-strict-liability"
abbrev introducedDuringStaySource := "bgb.701.2.1.1.introduced-during-accommodation-or-outside-custody"
abbrev introducedAdjacentPeriodSource := "bgb.701.2.1.2.custody-within-reasonable-period-before-or-after"
abbrev staffAuthoritySource := "bgb.701.2.2.staff-appointed-or-ostensibly-appointed"
abbrev causeExclusionSource := "bgb.701.3.exclusion-for-guest-companion-item-nature-or-force-majeure"
abbrev excludedObjectsSource := "bgb.701.4.exclusion-for-vehicles-items-in-vehicles-and-live-animals"
abbrev statutoryCapSource := "bgb.702.1.statutory-cap-100x-daily-rate-with-600-to-3500-and-800-valuables"
abbrev faultUnlimitedSource := "bgb.702.2.1.unlimited-liability-on-fault-of-innkeeper-or-staff"
abbrev safekeepingUnlimitedSource := "bgb.702.2.2.unlimited-liability-on-safekeeping-or-wrongful-refusal"
abbrev safekeepingDutySource := "bgb.702.3.1.duty-to-accept-valuables-for-safekeeping-with-exceptions"
abbrev sealedContainerSource := "bgb.702.3.2.innkeeper-may-require-closed-or-sealed-container"
abbrev waiverOnlyAboveCapSource := "bgb.702a.1.1.advance-waiver-valid-only-above-702-1-cap"
abbrev waiverForbiddenGrossOrRefusalSource := "bgb.702a.1.2.no-advance-waiver-for-intent-gross-negligence-or-wrongful-refusal"
abbrev waiverFormSource := "bgb.702a.2.written-separate-declaration-required-for-waiver"
abbrev noticeExtinctionSource := "bgb.703.1.claim-extinguished-without-immediate-notice-after-knowledge"
abbrev noticePreservationSource := "bgb.703.2.claim-preserved-on-safekeeping-or-fault"
abbrev innkeeperLienSource := "bgb.704.1.innkeeper-lien-on-introduced-items-for-guest-claims"
abbrev innkeeperLienAppliedRulesSource := "bgb.704.2.corresponding-application-of-562-1-2-and-562a-to-562d"

private def fact (source label : String) (value : Evidence) : Guard :=
  .fact label value [source]

private def gap (source label : String) : Guard :=
  fact source label .unknown

def minCapCents : Nat := 60000
def standardMaxCapCents : Nat := 350000
def valuablesMaxCapCents : Nat := 80000

inductive CapCategory where
  | regular
  | moneySecuritiesOrValuables
  deriving BEq, DecidableEq, Repr

/-- Haftungshöchstbetrag nach § 702 Abs. 1 BGB in Cent:
    Hundertfaches des Tagesbeherbergungspreises, mindestens 600 EUR (60.000 Cent)
    und höchstens 3.500 EUR (350.000 Cent), bei Geld, Wertpapieren und
    Kostbarkeiten höchstens 800 EUR (80.000 Cent). -/
def statutoryCapCents (dailyLodgingRateCents : Nat) (category : CapCategory) : Nat :=
  let upper := match category with
    | .regular => standardMaxCapCents
    | .moneySecuritiesOrValuables => valuablesMaxCapCents
  min upper (max minCapCents (100 * dailyLodgingRateCents))

theorem statutoryCapCents_lower_bound (rateCents : Nat) (cat : CapCategory) :
    minCapCents ≤ statutoryCapCents rateCents cat := by
  cases cat <;> simp [statutoryCapCents, minCapCents, standardMaxCapCents, valuablesMaxCapCents] <;> omega

theorem statutoryCapCents_regular_upper_bound (rateCents : Nat) :
    statutoryCapCents rateCents .regular ≤ standardMaxCapCents := by
  simp [statutoryCapCents]
  omega

theorem statutoryCapCents_valuables_upper_bound (rateCents : Nat) :
    statutoryCapCents rateCents .moneySecuritiesOrValuables ≤ valuablesMaxCapCents := by
  simp [statutoryCapCents]
  omega

structure StaffAuthority where
  employee : String
  actuallyAppointed : Evidence := .unknown
  appearedAppointedByCircumstances : Evidence := .unknown
  deriving BEq, Repr

def StaffAuthority.authorized (s : StaffAuthority) : Guard :=
  if s.employee.isEmpty then gap staffAuthoritySource "Konkreter Mitarbeiter des Gastwirts ist bezeichnet"
  else .any [
    fact staffAuthoritySource "Leute waren zur Anweisung oder Obhutübernahme tatsächlich bestellt" s.actuallyAppointed,
    fact staffAuthoritySource "Leute waren nach den Umständen als dazu bestellt anzusehen" s.appearedAppointedByCircumstances]

inductive DesignationActor where
  | innkeeper
  | generalDeterminationByInnkeeper
  | staff (actor : StaffAuthority)
  | unknown | disputed
  deriving BEq, Repr

inductive IntroductionRoute where
  | insideInnDuringStay
  | designatedOutsideDuringStay (byWhom : DesignationActor)
  | custodyOutsideDuringStay (byInnkeeper : Bool) (staffActor : Option StaffAuthority)
  | custodyAdjacentToStay (byInnkeeper : Bool) (staffActor : Option StaffAuthority) (withinReasonablePeriod : Evidence)
  | notIntroduced (noStatutoryRoute : Evidence)
  | unknown | disputed
  deriving BEq, Repr

inductive ItemCategory where
  | ordinary
  | cashOrSecuritiesOrValuables
  | otherValuables
  | vehicle
  | leftInVehicle
  | liveAnimal
  | unknown | disputed
  deriving BEq, DecidableEq, Repr

def ItemCategory.capCategoryOption : ItemCategory → Option CapCategory
  | .ordinary | .otherValuables => some .regular
  | .cashOrSecuritiesOrValuables => some .moneySecuritiesOrValuables
  | _ => none

def ItemCategory.coveredBy701 (cat : ItemCategory) : Guard :=
  match cat with
  | .ordinary | .cashOrSecuritiesOrValuables | .otherValuables =>
    fact excludedObjectsSource "Sache fällt nicht unter die Ausschlüsse des § 701 Abs. 4" .yes
  | .vehicle | .leftInVehicle | .liveAnimal =>
    fact excludedObjectsSource "Fahrzeug, im Fahrzeug belassene Sache oder lebendes Tier nach § 701 Abs. 4 ausgeschlossen" .no
  | .unknown => gap excludedObjectsSource "Einordnung der Sache gegenüber Fahrzeug- und Tierausnahme"
  | .disputed => fact excludedObjectsSource "Einordnung der Sache gegenüber § 701 Abs. 4 ist streitig" .disputed

def ItemCategory.isStatutoryValuableForSafekeeping : ItemCategory → Evidence
  | .cashOrSecuritiesOrValuables | .otherValuables => .yes
  | .ordinary | .vehicle | .leftInVehicle | .liveAnimal => .no
  | .unknown => .unknown
  | .disputed => .disputed

inductive DamageCause where
  | innkeeperOrOperationalSphere
  | guestOrCompanionOrGuestVisitor
  | natureOfItem
  | forceMajeure
  | unknown | disputed
  deriving BEq, DecidableEq, Repr

inductive FaultLevel where
  | none
  | slightNegligence
  | intentOrGrossNegligence
  | unknown | disputed
  deriving BEq, DecidableEq, Repr

inductive SafekeepingStatus where
  | notRequested
  | accepted (sealedContainerDemanded : Bool) (deliveredClosedOrSealed : Evidence)
  | refused (excessiveValueOrSize : Evidence) (dangerous : Evidence)
      (sealedContainerDemanded : Bool) (guestDeliveredSealed : Evidence)
  | unknown | disputed
  deriving BEq, Repr

inductive WaiverAmountScope where
  | fullLiabilityIncludingStatutoryCap
  | onlyAboveStatutoryCap
  | unknown | disputed
  deriving BEq, DecidableEq, Repr

inductive WaiverAgreementKind where
  | individualAgreement
  | standardTermsAGB
  | unknown | disputed
  deriving BEq, DecidableEq, Repr

structure AdvanceWaiver where
  agreedInAdvance : Evidence := .unknown
  amountScope : WaiverAmountScope := .unknown
  agreementKind : WaiverAgreementKind := .unknown
  writtenDeclarationByGuest : Evidence := .unknown
  containsNoOtherProvisions : Evidence := .unknown
  deriving BEq, Repr

structure LodgingCase where
  caseId : String
  innkeeper : String
  guest : String
  item : String
  commercialInnkeeper : Evidence := .unknown
  guestAdmittedInBusiness : Evidence := .unknown
  lossDestructionOrDamageOccurred : Evidence := .unknown
  damageEvent : Occurrence
  damageCents : Datum Nat
  dailyLodgingRateCents : Datum Nat
  category : ItemCategory := .unknown
  introduction : IntroductionRoute := .unknown
  cause : DamageCause := .unknown
  faultByInnkeeperOrStaff : FaultLevel := .unknown
  safekeeping : SafekeepingStatus := .unknown
  waiver : Option AdvanceWaiver := none
  guestLearnedOfDamage : Evidence := .unknown
  noticeWithoutUndueDelayGiven : Evidence := .unknown
  asOf : Tick
  deriving Repr

def LodgingCase.partiesAndEventBound (c : LodgingCase) (source : String) : Guard := .all [
  .check "Gastwirt, Gast und eingebrachte Sache sind eindeutig bezeichnet"
    (!c.caseId.isEmpty && !c.innkeeper.isEmpty && !c.guest.isEmpty && c.innkeeper != c.guest && !c.item.isEmpty),
  c.damageEvent.observed c.asOf "Verlust, Zerstörung oder Beschädigung der Sache" [source],
  fact source "Verlust, Zerstörung oder Beschädigung verursachte einen ersatzfähigen Schaden" c.lossDestructionOrDamageOccurred]

def LodgingCase.introducedGuard (c : LodgingCase) : Guard :=
  match c.introduction with
  | .insideInnDuringStay =>
    fact introducedDuringStaySource "Sache wurde während der Beherbergung in die Gastwirtschaft eingebracht" .yes
  | .designatedOutsideDuringStay actor => .all [
    fact introducedDuringStaySource "Ort außerhalb war für die Einbringung bestimmt oder angewiesen"
      (match actor with
       | .innkeeper | .generalDeterminationByInnkeeper => .yes
       | .staff _ => .yes
       | .unknown => .unknown
       | .disputed => .disputed),
    match actor with
    | .staff st => st.authorized
    | .innkeeper | .generalDeterminationByInnkeeper => .top
    | .unknown => gap staffAuthoritySource "Befugnis zur Anweisung außerhalb der Gastwirtschaft"
    | .disputed => fact staffAuthoritySource "Befugnis zur Anweisung ist streitig" .disputed]
  | .custodyOutsideDuringStay byInnkeeper staffOpt =>
    if byInnkeeper then
      fact introducedDuringStaySource "Gastwirt übernahm die Sache außerhalb während der Beherbergung in Obhut" .yes
    else match staffOpt with
      | some st => .all [
        fact introducedDuringStaySource "Leute übernahmen die Sache außerhalb während der Beherbergung in Obhut" .yes,
        st.authorized]
      | none => gap staffAuthoritySource "Bestellung der in Obhut nehmenden Leute"
  | .custodyAdjacentToStay byInnkeeper staffOpt reasonable => .all [
    fact introducedAdjacentPeriodSource "Obhutübernahme erfolgte innerhalb angemessener Frist vor oder nach Beherbergung" reasonable,
    if byInnkeeper then .top
    else match staffOpt with
      | some st => st.authorized
      | none => gap staffAuthoritySource "Bestellung der vor oder nach Beherbergung handelnden Leute"]
  | .notIntroduced noRoute =>
    fact introducedDuringStaySource "Sache gilt nach § 701 Abs. 2 als eingebracht" (absentEvidence noRoute)
  | .unknown => gap introducedDuringStaySource "Tatbestand des Einbringens nach § 701 Abs. 2"
  | .disputed => fact introducedDuringStaySource "Einbringung der Sache ist streitig" .disputed

def LodgingCase.noCauseExclusion (c : LodgingCase) : Guard :=
  match c.cause with
  | .innkeeperOrOperationalSphere =>
    fact causeExclusionSource "Kein Ausschlussgrund nach § 701 Abs. 3 festgestellt" .yes
  | .guestOrCompanionOrGuestVisitor | .natureOfItem | .forceMajeure =>
    fact causeExclusionSource "Ausschlussgrund nach § 701 Abs. 3 greift ein" .no
  | .unknown => gap causeExclusionSource "Verursachung durch Gast, Begleiter, aufgenommene Person, Sachbeschaffenheit oder höhere Gewalt"
  | .disputed => fact causeExclusionSource "Verursachungsursache nach § 701 Abs. 3 ist streitig" .disputed

def LodgingCase.strictLiabilityBasis (c : LodgingCase) : Guard := .all [
  c.partiesAndEventBound strictLiabilitySource,
  fact strictLiabilitySource "Gastwirt nimmt gewerbsmäßig Fremde zur Beherbergung auf" c.commercialInnkeeper,
  fact strictLiabilitySource "Gast ist im Betrieb dieses Gewerbes zur Beherbergung aufgenommen" c.guestAdmittedInBusiness,
  c.introducedGuard,
  c.category.coveredBy701,
  c.noCauseExclusion]

def LodgingCase.faultEstablished (c : LodgingCase) : Guard :=
  match c.faultByInnkeeperOrStaff with
  | .slightNegligence | .intentOrGrossNegligence =>
    fact faultUnlimitedSource "Verlust, Zerstörung oder Beschädigung vom Gastwirt oder seinen Leuten verschuldet" .yes
  | .none =>
    fact faultUnlimitedSource "Kein Verschulden des Gastwirts oder seiner Leute" .no
  | .unknown => gap faultUnlimitedSource "Verschulden des Gastwirts oder seiner Leute nach § 702 Abs. 2 Nr. 1"
  | .disputed => fact faultUnlimitedSource "Verschulden ist streitig" .disputed

def LodgingCase.grossFaultEstablished (c : LodgingCase) : Guard :=
  match c.faultByInnkeeperOrStaff with
  | .intentOrGrossNegligence =>
    fact waiverForbiddenGrossOrRefusalSource "Vorsatz oder grobe Fahrlässigkeit des Gastwirts oder seiner Leute" .yes
  | .none | .slightNegligence =>
    fact waiverForbiddenGrossOrRefusalSource "Kein Vorsatz und keine grobe Fahrlässigkeit festgestellt" .no
  | .unknown => gap waiverForbiddenGrossOrRefusalSource "Vorsatz oder grobe Fahrlässigkeit nach § 702a Abs. 1 Satz 2"
  | .disputed => fact waiverForbiddenGrossOrRefusalSource "Vorsatz oder grobe Fahrlässigkeit ist streitig" .disputed

def LodgingCase.safekeepingAccepted (c : LodgingCase) : Guard :=
  match c.safekeeping with
  | .accepted .. =>
    fact safekeepingUnlimitedSource "Sache vom Gastwirt zur Aufbewahrung übernommen" .yes
  | .notRequested | .refused .. =>
    fact safekeepingUnlimitedSource "Keine Übernahme zur Aufbewahrung erfolgt" .no
  | .unknown => gap safekeepingUnlimitedSource "Aufbewahrungsstatus nach § 702 Abs. 2 Nr. 2"
  | .disputed => fact safekeepingUnlimitedSource "Übernahme zur Aufbewahrung ist streitig" .disputed

def LodgingCase.dutyToAcceptSafekeeping (c : LodgingCase) : Guard :=
  match c.safekeeping with
  | .accepted .. =>
    fact safekeepingDutySource "Pflichtgemäße Aufbewahrung von Geld, Wertpapieren, Kostbarkeiten oder Wertsachen" c.category.isStatutoryValuableForSafekeeping
  | .refused excessive dangerous _ _ => .all [
    fact safekeepingDutySource "Sache ist Geld, Wertpapier, Kostbarkeit oder sonstige Wertsache" c.category.isStatutoryValuableForSafekeeping,
    .deny (fact safekeepingDutySource "Übermäßiger Wert oder Umfang angesichts Größe und Rang der Gastwirtschaft" excessive),
    .deny (fact safekeepingDutySource "Sache ist gefährlich" dangerous)]
  | .notRequested =>
    fact safekeepingDutySource "Aufbewahrung nicht verlangt" .no
  | .unknown => gap safekeepingDutySource "Aufbewahrungspflicht nach § 702 Abs. 3 Satz 1"
  | .disputed => fact safekeepingDutySource "Aufbewahrungspflicht ist streitig" .disputed

def LodgingCase.wrongfulRefusalOfSafekeeping (c : LodgingCase) : Guard :=
  match c.safekeeping with
  | .refused excessive dangerous sealedDemanded guestDeliveredSealed => .all [
    fact safekeepingDutySource "Sache ist aufbewahrungspflichtige Wertsache" c.category.isStatutoryValuableForSafekeeping,
    .deny (fact safekeepingDutySource "Übermäßiger Wert oder Umfang" excessive),
    .deny (fact safekeepingDutySource "Sache ist gefährlich" dangerous),
    if sealedDemanded then
      fact sealedContainerSource "Gast kam dem zulässigen Verlangen nach verschlossenem oder versiegeltem Behältnis nach" guestDeliveredSealed
    else .top]
  | .notRequested | .accepted .. =>
    fact safekeepingUnlimitedSource "Keine pflichtwidrige Ablehnung der Aufbewahrung" .no
  | .unknown => gap safekeepingUnlimitedSource "Pflichtwidrige Ablehnung der Aufbewahrung nach § 702 Abs. 2 Nr. 2"
  | .disputed => fact safekeepingUnlimitedSource "Ablehnung der Aufbewahrung ist streitig" .disputed

def LodgingCase.unlimitedLiability (c : LodgingCase) : Guard := .all [
  c.strictLiabilityBasis,
  .any [c.faultEstablished, c.safekeepingAccepted, c.wrongfulRefusalOfSafekeeping]]

def LodgingCase.advanceWaiverFormValid (w : AdvanceWaiver) : Guard := .all [
  fact waiverFormSource "Erklärung im Voraus vom Gast schriftlich erteilt" w.writtenDeclarationByGuest,
  fact waiverFormSource "Schriftliche Verzichtserklärung enthält keine anderen Bestimmungen" w.containsNoOtherProvisions]

def LodgingCase.effectiveExcessWaiver (c : LodgingCase) : Guard :=
  match c.waiver with
  | none =>
    fact waiverOnlyAboveCapSource "Kein im Voraus vereinbarter Haftungserlass" .no
  | some w =>
    match w.agreedInAdvance with
    | .no =>
      gap waiverOnlyAboveCapSource
        "Nachträglicher Haftungserlass nach Schadenseintritt unterliegt § 397 BGB (Anschlussfrage außerhalb von § 702a)"
    | .unknown =>
      gap waiverOnlyAboveCapSource
        "Zeitpunkt der Erlassvereinbarung (im Voraus nach § 702a vs. nachträglich nach § 397 BGB)"
    | .disputed =>
      fact waiverOnlyAboveCapSource "Vereinbarung eines Voraus-Erlasses ist streitig" .disputed
    | .yes => .all [
      fact waiverOnlyAboveCapSource "Erlass im Voraus vereinbart" .yes,
      (match w.amountScope with
       | .onlyAboveStatutoryCap =>
         fact waiverOnlyAboveCapSource
           "Erlass betrifft ausschließlich den den Höchstbetrag nach § 702 Abs. 1 übersteigenden Teil" .yes
       | .fullLiabilityIncludingStatutoryCap =>
         match w.agreementKind with
         | .individualAgreement =>
           fact waiverOnlyAboveCapSource
             "Individualvertraglicher Totalerlass wirkt nach § 702a Abs. 1 Satz 1 teilwirksam nur für den den Höchstbetrag übersteigenden Teil" .yes
         | .standardTermsAGB =>
           fact waiverOnlyAboveCapSource
             "Übermäßiger Totalerlass in AGB ist mangels geltungserhaltender Reduktion (§ 306 BGB) insgesamt unwirksam" .no
         | .unknown =>
           gap waiverOnlyAboveCapSource
             "Einordnung des über den Höchstbetrag hinausgehenden Voraus-Erlasses als Individualabrede oder AGB (§ 306 BGB)"
         | .disputed =>
           fact waiverOnlyAboveCapSource
             "Einordnung des Totalerlasses als Individualabrede oder AGB ist streitig" .disputed
       | .unknown => gap waiverOnlyAboveCapSource "Reichweite des Voraus-Erlasses gegenüber § 702 Abs. 1"
       | .disputed => fact waiverOnlyAboveCapSource "Reichweite des Erlasses ist streitig" .disputed),
      .deny c.grossFaultEstablished,
      .deny c.wrongfulRefusalOfSafekeeping,
      LodgingCase.advanceWaiverFormValid w]

def LodgingCase.claimPreservedAgainstLateNotice (c : LodgingCase) : Guard :=
  .any [c.safekeepingAccepted, c.faultEstablished]

def LodgingCase.claimPreservedUnder703Sentence2 (c : LodgingCase) : Guard := .all [
  c.strictLiabilityBasis,
  .any [
    .all [c.safekeepingAccepted, fact noticePreservationSource "Ausnahme nach § 703 Satz 2 wegen Übernahme zur Aufbewahrung" .yes],
    .all [c.faultEstablished, fact noticePreservationSource "Ausnahme nach § 703 Satz 2 wegen Verschuldens des Gastwirts oder seiner Leute" .yes]]]

def LodgingCase.claimExtinguishedByLateNotice (c : LodgingCase) : Guard := .all [
  fact noticeExtinctionSource "Gast hat von Verlust, Zerstörung oder Beschädigung Kenntnis erlangt" c.guestLearnedOfDamage,
  .deny (fact noticeExtinctionSource "Gast hat dem Gastwirt nach Kenntniserlangung unverzüglich Anzeige gemacht" c.noticeWithoutUndueDelayGiven),
  .deny c.claimPreservedAgainstLateNotice]

def LodgingCase.claimNotExtinguished (c : LodgingCase) : Guard :=
  .deny c.claimExtinguishedByLateNotice

def LodgingCase.claimSurvivesForCap (c : LodgingCase) : Guard := .all [
  c.strictLiabilityBasis,
  c.claimNotExtinguished]

/-- Berechnet die erstattungsfähige Haftungsobergrenze in Cent nach §§ 701–703 BGB
    unter Berücksichtigung eines etwaigen wirksamen Erlasses über dem Höchstbetrag (§ 702a).
    Rückgabe `none` bedeutet offener Wert oder fehlende Anspruchsgrundlage. -/
def LodgingCase.recoverableLimitCents (c : LodgingCase) : Guard × Option Nat :=
  let basis := c.claimSurvivesForCap
  if !basis.established then (basis, none)
  else if c.waiver.any (fun w => w.agreedInAdvance != .yes) then
    (c.effectiveExcessWaiver, none)
  else match c.damageCents.value?, c.dailyLodgingRateCents.value?, c.category.capCategoryOption with
  | some damage, some rate, some cat =>
    let cap := statutoryCapCents rate cat
    if c.unlimitedLiability.established then
      if c.effectiveExcessWaiver.established then
        (.all [basis, c.effectiveExcessWaiver], some (min damage cap))
      else if c.effectiveExcessWaiver.established false then
        (.all [basis, c.unlimitedLiability, .deny c.effectiveExcessWaiver], some damage)
      else if damage ≤ cap then
        (basis, some damage)
      else
        (.all [basis, c.unlimitedLiability, .deny c.effectiveExcessWaiver], none)
    else if c.unlimitedLiability.established false then
      (.all [basis, .deny c.unlimitedLiability], some (min damage cap))
    else if damage ≤ cap then
      (basis, some damage)
    else
      (.all [basis, c.unlimitedLiability], none)
  | _, _, _ =>
    (gap statutoryCapSource "Schadensbetrag, Tagesbeherbergungspreis und Sachkategorie festgestellt", none)

theorem LodgingCase.recoverableLimitCents_at_least_capped_damage
    (c : LodgingCase) (damage rate limit : Nat) (cat : CapCategory)
    (hDam : c.damageCents = .found damage)
    (hRate : c.dailyLodgingRateCents = .found rate)
    (hCat : c.category.capCategoryOption = some cat)
    (hBasis : c.claimSurvivesForCap.established = true)
    (hRes : c.recoverableLimitCents.2 = some limit) :
    min damage (statutoryCapCents rate cat) ≤ limit := by
  simp only [recoverableLimitCents, hBasis, Bool.not_true, Bool.false_eq_true, ↓reduceIte,
    hDam, hRate, hCat, Datum.value?] at hRes
  split at hRes
  · cases hRes
  · split at hRes
    · split at hRes
      · cases hRes; exact Nat.le_refl _
      · split at hRes
        · cases hRes; exact Nat.min_le_left _ _
        · split at hRes
          · cases hRes; exact Nat.min_le_left _ _
          · cases hRes
    · split at hRes
      · cases hRes; exact Nat.le_refl _
      · split at hRes
        · cases hRes; exact Nat.min_le_left _ _
        · cases hRes

inductive InnkeeperClaimKind where
  | lodging
  | guestNeedsService
  | outlays
  | unrelatedClaim
  | unknown | disputed
  deriving BEq, DecidableEq, Repr

def InnkeeperClaimKind.eligible : InnkeeperClaimKind → Guard
  | .lodging | .guestNeedsService | .outlays =>
    fact innkeeperLienSource "Forderung betrifft Wohnung, Bedürfnisbefriedigung oder Auslagen für den Gast" .yes
  | .unrelatedClaim =>
    fact innkeeperLienSource "Forderung betrifft keine beherbergungs- oder gastbedürfnisbezogene Leistung nach § 704 Satz 1" .no
  | .unknown => gap innkeeperLienSource "Art der Forderung des Gastwirts nach § 704 Satz 1"
  | .disputed => fact innkeeperLienSource "Einordnung der Forderung nach § 704 Satz 1 ist streitig" .disputed

inductive LienSecurity where
  | nonePosted (confirmedAbsent : Evidence)
  | wholeEnforcement (sufficient : Evidence)
  | singleItem (postedCents itemValueCents : Nat) (valuesVerified : Evidence)
  | unknown | disputed
  deriving BEq, Repr

structure InnkeeperLien where
  caseId : String
  innkeeper : String
  guest : String
  item : String
  commercialInnkeeper : Evidence := .unknown
  guestAdmittedInBusiness : Evidence := .unknown
  claimKind : InnkeeperClaimKind := .unknown
  claimOutstanding : Evidence := .unknown
  introduced : Evidence := .unknown
  belongsToGuest : Evidence := .unknown
  attachableInThisState : Evidence := .unknown
  removedFromPremises : Evidence := .unknown
  guestDepartingOrDeparted : Evidence := .unknown
  unawareAtRemoval : Evidence := .unknown
  validObjectionRaised : Evidence := .unknown
  removalConsistentWithOrdinaryLife : Evidence := .unknown
  remainingItemsPlainlySuffice : Evidence := .unknown
  oneMonthExpiredAfterKnowledgeWithoutSuit : Evidence := .unknown
  security : LienSecurity := .unknown
  leviedByThirdPartyCreditor : Evidence := .unknown
  claimOlderThanOneYearBeforeLevy : Evidence := .unknown
  deriving Repr

def InnkeeperLien.arose (l : InnkeeperLien) : Guard := .all [
  .check "Gastwirt, Gast und eingebrachte Pfandsache sind bezeichnet"
    (!l.caseId.isEmpty && !l.innkeeper.isEmpty && !l.guest.isEmpty && l.innkeeper != l.guest && !l.item.isEmpty),
  fact innkeeperLienSource "Gastwirt nimmt gewerbsmäßig Fremde zur Beherbergung auf" l.commercialInnkeeper,
  fact innkeeperLienSource "Gast ist im Betrieb dieses Gewerbes aufgenommen" l.guestAdmittedInBusiness,
  l.claimKind.eligible,
  fact innkeeperLienSource "Gesicherte Forderung des Gastwirts besteht und ist offen" l.claimOutstanding,
  fact innkeeperLienSource "Sache wurde vom Gast eingebracht" l.introduced,
  fact innkeeperLienSource "Eingebrachte Sache gehört dem Gast" l.belongsToGuest,
  fact innkeeperLienAppliedRulesSource "Sache unterliegt der Pfändung (§ 704 Satz 2 i.V.m. § 562 Abs. 1 Satz 2)" l.attachableInThisState]

def InnkeeperLien.mayObjectToRemoval (l : InnkeeperLien) : Guard := .all [
  l.arose,
  .deny (.any [
    fact innkeeperLienAppliedRulesSource "Entfernung entspricht den gewöhnlichen Lebensverhältnissen (§ 562a Satz 2)"
      l.removalConsistentWithOrdinaryLife,
    fact innkeeperLienAppliedRulesSource "Zurückbleibende Sachen reichen zur Sicherung offenbar aus (§ 562a Satz 2)"
      l.remainingItemsPlainlySuffice])]

def InnkeeperLien.removalPreservationGround (l : InnkeeperLien) : Guard := .any [
  fact innkeeperLienAppliedRulesSource "Entfernung erfolgte ohne Wissen des Gastwirts (§ 562a Satz 1)" l.unawareAtRemoval,
  .all [
    l.mayObjectToRemoval,
    fact innkeeperLienAppliedRulesSource "Gastwirt hat der Entfernung widersprochen (§ 562a Satz 1)" l.validObjectionRaised]]

def InnkeeperLien.preservedDespiteRemoval (l : InnkeeperLien) : Guard := .all [
  l.arose,
  fact innkeeperLienAppliedRulesSource "Sache wurde von den Räumen oder dem Grundstück des Gastwirts entfernt" l.removedFromPremises,
  l.removalPreservationGround,
  .deny (fact innkeeperLienAppliedRulesSource
    "Monatsfrist ab Kenntnis ohne gerichtliche Geltendmachung abgelaufen (§ 562b Abs. 2 Satz 2)"
    l.oneMonthExpiredAfterKnowledgeWithoutSuit)]

def InnkeeperLien.extinguishedByRemoval (l : InnkeeperLien) : Guard := .all [
  l.arose,
  fact innkeeperLienAppliedRulesSource "Sache wurde entfernt" l.removedFromPremises,
  .any [
    .deny l.removalPreservationGround,
    fact innkeeperLienAppliedRulesSource
      "Monatsfrist ab Kenntnis ohne gerichtliche Geltendmachung abgelaufen (§ 562b Abs. 2 Satz 2)"
      l.oneMonthExpiredAfterKnowledgeWithoutSuit]]

def InnkeeperLien.avertedBySecurity (l : InnkeeperLien) : Guard := .all [
  l.arose,
  match l.security with
  | .wholeEnforcement sufficient =>
    fact innkeeperLienAppliedRulesSource
      "Ausreichende Sicherheit wendet die Geltendmachung des Pfandrechts ab (§ 562c Satz 1)" sufficient
  | .singleItem .. => .bottom
  | .nonePosted .yes =>
    fact innkeeperLienAppliedRulesSource "Abwendende Sicherheitsleistung nach § 562c Satz 1 liegt vor" .no
  | .nonePosted .disputed | .disputed =>
    fact innkeeperLienAppliedRulesSource "Sicherheitsleistung nach § 562c Satz 1 ist streitig" .disputed
  | _ => gap innkeeperLienAppliedRulesSource "Abwendende Sicherheitsleistung nach § 562c Satz 1"]

def InnkeeperLien.itemReleasedBySecurity (l : InnkeeperLien) : Guard := .all [
  l.arose,
  match l.security with
  | .singleItem posted worth verified => .all [
    fact innkeeperLienAppliedRulesSource
      "Wert der einzelnen Sache und Höhe der Sicherheit sind festgestellt (§ 562c Satz 2)" verified,
    .check "Geleistete Sicherheit erreicht mindestens den Wert der einzelnen Sache (§ 562c Satz 2)"
      (worth ≤ posted)]
  | .wholeEnforcement _ => .bottom
  | .nonePosted .yes =>
    fact innkeeperLienAppliedRulesSource "Einzelsicherheit in Werthöhe nach § 562c Satz 2 liegt vor" .no
  | .nonePosted .disputed | .disputed =>
    fact innkeeperLienAppliedRulesSource "Einzelsicherheit nach § 562c Satz 2 ist streitig" .disputed
  | _ => gap innkeeperLienAppliedRulesSource "Einzelsicherheit in Werthöhe nach § 562c Satz 2"]

def InnkeeperLien.noBlockingSecurity (l : InnkeeperLien) : Guard :=
  match l.security with
  | .wholeEnforcement _ => .deny l.avertedBySecurity
  | .singleItem .. => .deny l.itemReleasedBySecurity
  | .nonePosted .yes =>
    fact innkeeperLienAppliedRulesSource "Keine abwendende oder freigebende Sicherheit nach § 562c geleistet" .yes
  | .nonePosted .disputed | .disputed =>
    fact innkeeperLienAppliedRulesSource "Sicherheitsleistung nach § 562c ist streitig" .disputed
  | _ => gap innkeeperLienAppliedRulesSource "Etwaige Sicherheitsleistung nach § 562c"

def InnkeeperLien.activeAndEnforceable (l : InnkeeperLien) : Guard := .all [
  l.arose,
  .deny l.extinguishedByRemoval,
  l.noBlockingSecurity]

def InnkeeperLien.mayPreventRemovalWithoutCourt (l : InnkeeperLien) : Guard := .all [
  l.arose,
  l.mayObjectToRemoval,
  l.noBlockingSecurity,
  .deny (fact innkeeperLienAppliedRulesSource "Sache wurde bereits aus der Gastwirtschaft entfernt" l.removedFromPremises)]

def InnkeeperLien.mayTakePossessionOnDeparture (l : InnkeeperLien) : Guard := .all [
  l.arose,
  l.noBlockingSecurity,
  .deny (fact innkeeperLienAppliedRulesSource "Sache wurde bereits aus der Gastwirtschaft entfernt" l.removedFromPremises),
  fact innkeeperLienAppliedRulesSource "Gast reist ab (§ 704 Satz 2 i.V.m. § 562b Abs. 1 Satz 2)" l.guestDepartingOrDeparted]

def InnkeeperLien.mayReclaimForReturn (l : InnkeeperLien) : Guard := .all [
  l.preservedDespiteRemoval,
  l.noBlockingSecurity]

def InnkeeperLien.mayDemandPossessionAfterDeparture (l : InnkeeperLien) : Guard := .all [
  l.mayReclaimForReturn,
  fact innkeeperLienAppliedRulesSource "Gast ist abgereist (§ 704 Satz 2 i.V.m. § 562b Abs. 2 Satz 1)" l.guestDepartingOrDeparted]

def InnkeeperLien.blockedAgainstThirdPartyLevy (l : InnkeeperLien) : Guard := .all [
  l.activeAndEnforceable,
  fact innkeeperLienAppliedRulesSource "Sache wurde für einen anderen Gläubiger gepfändet (§ 562d)" l.leviedByThirdPartyCreditor,
  fact innkeeperLienAppliedRulesSource "Forderung betrifft frühere Zeit als letztes Jahr vor Pfändung (§ 562d)"
    l.claimOlderThanOneYearBeforeLevy]

end GermanLegalLean.BGB.InnkeeperLiability
