import GermanLegalLean.Statutes.BGB.InnkeeperLiability

namespace GermanLegalLean.BGB.InnkeeperLiabilityCases

open InnkeeperLiability Obligations PerformanceBreach

private def casePrefix := "701-innkeeper-"
private def openGuard (g : Guard) : Bool := !g.established && !g.established false
private def fact (source label : String) (value : Evidence) : Guard := .fact label value [source]
private def gap (source label : String) : Guard := fact source label .unknown

private def finding (id : String) (sources : List String) (subject text : String) (g : Guard) : Branch String :=
  ⟨casePrefix ++ id, sources, subject, text, g, none⟩

private def event (name : String) (atTime : Tick) : Occurrence := ⟨name, atTime, .yes⟩

private def baseCase : LodgingCase := {
  caseId := "GAST-701-BASIS"
  innkeeper := "Hotel Krone GmbH"
  guest := "Klara Weber"
  item := "Reisekoffer"
  commercialInnkeeper := .yes
  guestAdmittedInBusiness := .yes
  lossDestructionOrDamageOccurred := .yes
  damageEvent := event "Verlust des Koffers aus dem Hotelzimmer" 20
  damageCents := .found 220000
  dailyLodgingRateCents := .found 15000
  category := .ordinary
  introduction := .insideInnDuringStay
  cause := .innkeeperOrOperationalSphere
  faultByInnkeeperOrStaff := .none
  safekeeping := .notRequested
  waiver := none
  guestLearnedOfDamage := .yes
  noticeWithoutUndueDelayGiven := .yes
  asOf := 30
}

private def porterApparent : StaffAuthority := ⟨"Nachtportier", .no, .yes⟩

private def caseApparentAdjacent : LodgingCase := {
  baseCase with
  caseId := "GAST-701-ANSCHEIN-OBHUT"
  item := "Reisetasche"
  dailyLodgingRateCents := .found 500
  damageCents := .found 90000
  introduction := .custodyAdjacentToStay false (some porterApparent) .yes
}

private def caseVehicle : LodgingCase := {
  baseCase with
  caseId := "GAST-701-KFZ"
  item := "Pkw auf Hotelhof"
  category := .vehicle
}

private def caseForceMajeure : LodgingCase := {
  baseCase with
  caseId := "GAST-701-HOEHERE-GEWALT"
  cause := .forceMajeure
}

private def caseValuablesCap : LodgingCase := {
  baseCase with
  caseId := "GAST-702-WERTSACHEN-CAP"
  item := "Bargeld und Goldarmbanduhr"
  category := .cashOrSecuritiesOrValuables
  damageCents := .found 250000
  dailyLodgingRateCents := .found 12000
}

private def caseSealedSafekeeping : LodgingCase := {
  caseValuablesCap with
  caseId := "GAST-702-AUFBEWAHRUNG-VERSIEGELT"
  safekeeping := .accepted true .yes
}

private def caseAcceptedUnsealedLateNotice : LodgingCase := {
  caseValuablesCap with
  caseId := "GAST-702-AUFBEWAHRUNG-UNVERSIEGELT"
  safekeeping := .accepted true .no
  noticeWithoutUndueDelayGiven := .no
}

private def caseWrongfulRefusal : LodgingCase := {
  baseCase with
  caseId := "GAST-702-VERWEIGERUNG"
  item := "Professionelle Kameraausrüstung"
  category := .otherValuables
  damageCents := .found 480000
  dailyLodgingRateCents := .found 15000
  safekeeping := .refused .no .no true .yes
}

private def caseRefusedMissingSealedContainer : LodgingCase := {
  caseValuablesCap with
  caseId := "GAST-702-VERWEIGERUNG-BEHAELTNIS"
  safekeeping := .refused .no .no true .no
}

private def caseRefusedOrdinaryItem : LodgingCase := {
  baseCase with
  caseId := "GAST-702-VERWEIGERUNG-GEWOEHNLICH"
  item := "Wintermantel"
  category := .ordinary
  damageCents := .found 480000
  dailyLodgingRateCents := .found 15000
  safekeeping := .refused .no .no false .no
}

private def caseSlightFaultWithValidWaiver : LodgingCase := {
  baseCase with
  caseId := "GAST-702A-ERLASS-WIRKSAM"
  damageCents := .found 500000
  dailyLodgingRateCents := .found 2000
  faultByInnkeeperOrStaff := .slightNegligence
  waiver := some ⟨.yes, .onlyAboveStatutoryCap, .individualAgreement, .yes, .yes⟩
}

private def caseOverbroadIndividualWaiver : LodgingCase := {
  caseSlightFaultWithValidWaiver with
  caseId := "GAST-702A-TOTALERLASS-INDIVIDUAL"
  waiver := some ⟨.yes, .fullLiabilityIncludingStatutoryCap, .individualAgreement, .yes, .yes⟩
}

private def caseOverbroadAgbWaiver : LodgingCase := {
  caseSlightFaultWithValidWaiver with
  caseId := "GAST-702A-TOTALERLASS-AGB"
  waiver := some ⟨.yes, .fullLiabilityIncludingStatutoryCap, .standardTermsAGB, .yes, .yes⟩
}

private def caseGrossFaultWithWaiver : LodgingCase := {
  caseSlightFaultWithValidWaiver with
  caseId := "GAST-702A-GROBE-FAHRLAESSIGKEIT"
  faultByInnkeeperOrStaff := .intentOrGrossNegligence
}

private def caseBoilerplateWaiver : LodgingCase := {
  caseSlightFaultWithValidWaiver with
  caseId := "GAST-702A-AGB-UNWIRKSAM"
  waiver := some ⟨.yes, .onlyAboveStatutoryCap, .standardTermsAGB, .yes, .no⟩
}

private def caseUnwrittenWaiver : LodgingCase := {
  caseSlightFaultWithValidWaiver with
  caseId := "GAST-702A-MUENDLICH-UNWIRKSAM"
  waiver := some ⟨.yes, .onlyAboveStatutoryCap, .individualAgreement, .no, .yes⟩
}

private def casePostLossWaiver : LodgingCase := {
  caseSlightFaultWithValidWaiver with
  caseId := "GAST-702A-NACHTRAEGLICH-OFFEN"
  waiver := some ⟨.no, .fullLiabilityIncludingStatutoryCap, .individualAgreement, .no, .no⟩
}

private def caseLateNoticeExtinct : LodgingCase := {
  baseCase with
  caseId := "GAST-703-VERSPAETETE-ANZEIGE"
  noticeWithoutUndueDelayGiven := .no
}

private def caseNoKnowledgePreserved : LodgingCase := {
  baseCase with
  caseId := "GAST-703-OHNE-KENNTNIS"
  guestLearnedOfDamage := .no
  noticeWithoutUndueDelayGiven := .no
}

private def caseLateNoticePreserved : LodgingCase := {
  caseSealedSafekeeping with
  caseId := "GAST-703-AUFBEWAHRUNG-ERHALTEN"
  noticeWithoutUndueDelayGiven := .no
}

private def baseLien : InnkeeperLien := {
  caseId := "GAST-704-PFANDRECHT"
  innkeeper := "Hotel Krone GmbH"
  guest := "Klara Weber"
  item := "Lederkoffer"
  commercialInnkeeper := .yes
  guestAdmittedInBusiness := .yes
  claimKind := .lodging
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
  leviedByThirdPartyCreditor := .no
  claimOlderThanOneYearBeforeLevy := .no
}

private def lienUnattachable : InnkeeperLien := {
  baseLien with
  caseId := "GAST-704-UNPFAENDBAR"
  item := "Berufliches Arbeitsgerät"
  attachableInThisState := .no
}

private def lienDepartureSelfHelp : InnkeeperLien := {
  baseLien with
  caseId := "GAST-704-SELBSTHILFE-ABREISE"
  guestDepartingOrDeparted := .yes
}

private def lienRemovedReclaimAndPossession : InnkeeperLien := {
  baseLien with
  caseId := "GAST-704-HERAUSGABE-BESITZ"
  removedFromPremises := .yes
  guestDepartingOrDeparted := .yes
  unawareAtRemoval := .yes
}

private def lienWholeSecurity : InnkeeperLien := {
  baseLien with
  caseId := "GAST-704-GESAMTSICHERHEIT"
  security := .wholeEnforcement .yes
  leviedByThirdPartyCreditor := .yes
  claimOlderThanOneYearBeforeLevy := .yes
}

private def lienSingleItemSecurity : InnkeeperLien := {
  baseLien with
  caseId := "GAST-704-EINZELSICHERHEIT"
  security := .singleItem 50000 50000 .yes
}

private def lienOrdinaryRemoval : InnkeeperLien := {
  baseLien with
  caseId := "GAST-704-GEWOEHNLICHE-ENTFERNUNG"
  removedFromPremises := .yes
  unawareAtRemoval := .no
  validObjectionRaised := .yes
  removalConsistentWithOrdinaryLife := .yes
}

private def lienActiveLevied : InnkeeperLien := {
  baseLien with
  caseId := "GAST-704-DRITTPFAENDUNG-JAHRESGRENZE"
  leviedByThirdPartyCreditor := .yes
  claimOlderThanOneYearBeforeLevy := .yes
}

theorem innkeeper_introduction_exclusions_and_caps_work_distinctly :
    baseCase.strictLiabilityBasis.established ∧
    baseCase.recoverableLimitCents.2 = some 220000 ∧
    caseApparentAdjacent.strictLiabilityBasis.established ∧
    caseApparentAdjacent.recoverableLimitCents.2 = some 60000 ∧
    caseVehicle.strictLiabilityBasis.established false ∧
    caseForceMajeure.strictLiabilityBasis.established false ∧
    caseValuablesCap.recoverableLimitCents.2 = some 80000 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide

theorem unlimited_liability_safekeeping_and_waiver_barriers_apply :
    caseSealedSafekeeping.unlimitedLiability.established ∧
    caseSealedSafekeeping.recoverableLimitCents.2 = some 250000 ∧
    caseAcceptedUnsealedLateNotice.unlimitedLiability.established ∧
    caseAcceptedUnsealedLateNotice.claimPreservedUnder703Sentence2.established ∧
    caseAcceptedUnsealedLateNotice.claimExtinguishedByLateNotice.established false ∧
    caseAcceptedUnsealedLateNotice.recoverableLimitCents.2 = some 250000 ∧
    caseWrongfulRefusal.wrongfulRefusalOfSafekeeping.established ∧
    caseWrongfulRefusal.unlimitedLiability.established ∧
    caseWrongfulRefusal.recoverableLimitCents.2 = some 480000 ∧
    caseRefusedMissingSealedContainer.wrongfulRefusalOfSafekeeping.established false ∧
    caseRefusedMissingSealedContainer.recoverableLimitCents.2 = some 80000 ∧
    caseRefusedOrdinaryItem.wrongfulRefusalOfSafekeeping.established false ∧
    caseRefusedOrdinaryItem.recoverableLimitCents.2 = some 350000 ∧
    caseSlightFaultWithValidWaiver.effectiveExcessWaiver.established ∧
    caseSlightFaultWithValidWaiver.recoverableLimitCents.2 = some 200000 ∧
    caseOverbroadIndividualWaiver.effectiveExcessWaiver.established ∧
    caseOverbroadIndividualWaiver.recoverableLimitCents.2 = some 200000 ∧
    caseOverbroadAgbWaiver.effectiveExcessWaiver.established false ∧
    caseOverbroadAgbWaiver.recoverableLimitCents.2 = some 500000 ∧
    caseGrossFaultWithWaiver.grossFaultEstablished.established ∧
    caseGrossFaultWithWaiver.effectiveExcessWaiver.established false ∧
    caseGrossFaultWithWaiver.recoverableLimitCents.2 = some 500000 ∧
    caseBoilerplateWaiver.effectiveExcessWaiver.established false ∧
    caseBoilerplateWaiver.recoverableLimitCents.2 = some 500000 ∧
    caseUnwrittenWaiver.effectiveExcessWaiver.established false ∧
    caseUnwrittenWaiver.recoverableLimitCents.2 = some 500000 ∧
    openGuard casePostLossWaiver.effectiveExcessWaiver ∧
    casePostLossWaiver.recoverableLimitCents.2 = none := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide

theorem notice_extinction_knowledge_and_innkeeper_lien_rules_apply :
    caseLateNoticeExtinct.claimExtinguishedByLateNotice.established ∧
    caseLateNoticeExtinct.claimNotExtinguished.established false ∧
    caseLateNoticeExtinct.recoverableLimitCents.2 = none ∧
    caseNoKnowledgePreserved.claimExtinguishedByLateNotice.established false ∧
    caseNoKnowledgePreserved.recoverableLimitCents.2 = some 220000 ∧
    caseLateNoticePreserved.claimPreservedUnder703Sentence2.established ∧
    caseLateNoticePreserved.claimExtinguishedByLateNotice.established false ∧
    caseLateNoticePreserved.recoverableLimitCents.2 = some 250000 ∧
    baseLien.activeAndEnforceable.established ∧
    baseLien.mayPreventRemovalWithoutCourt.established ∧
    baseLien.mayTakePossessionOnDeparture.established false ∧
    lienUnattachable.arose.established false ∧
    lienDepartureSelfHelp.mayTakePossessionOnDeparture.established ∧
    lienRemovedReclaimAndPossession.mayReclaimForReturn.established ∧
    lienRemovedReclaimAndPossession.mayDemandPossessionAfterDeparture.established ∧
    lienOrdinaryRemoval.mayObjectToRemoval.established false ∧
    lienOrdinaryRemoval.extinguishedByRemoval.established ∧
    lienWholeSecurity.avertedBySecurity.established ∧
    lienWholeSecurity.itemReleasedBySecurity.established false ∧
    lienWholeSecurity.activeAndEnforceable.established false ∧
    lienSingleItemSecurity.itemReleasedBySecurity.established ∧
    lienSingleItemSecurity.avertedBySecurity.established false ∧
    lienSingleItemSecurity.activeAndEnforceable.established false ∧
    lienActiveLevied.blockedAgainstThirdPartyLevy.established ∧
    openGuard ({ baseCase with commercialInnkeeper := .unknown }.strictLiabilityBasis) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide

private def lodgingFindings (c : LodgingCase) : List (Branch String) :=
  let sub := s!"{c.innkeeper} · {c.guest} · {c.item}"
  let (capGuard, capOpt) := c.recoverableLimitCents
  let capText := match capOpt, c.damageCents.value?, c.dailyLodgingRateCents.value?, c.category.capCategoryOption with
    | some amt, some damage, some rate, some cat =>
      let cap := statutoryCapCents rate cat
      if amt == damage && damage > cap then
        s!"Unbeschränkte Ersatzpflicht über dem gesetzlichen Höchstbetrag ({cap} Cent): voller Schaden von {amt} Cent ersatzfähig."
      else if amt == damage then
        s!"Schaden liegt innerhalb des gesetzlichen Höchstbetrags ({cap} Cent): voller Schaden von {amt} Cent ersatzfähig."
      else
        s!"Gesetzlicher Höchstbetrag nach § 702 Abs. 1 (ggf. i.V.m. § 702a) greift: ersatzfähige Obergrenze beträgt {amt} Cent (Schaden {damage} Cent)."
    | some amt, _, _, _ =>
      s!"Ersatzfähige Schadenshöhe beträgt {amt} Cent."
    | none, _, _, _ =>
      "Die ersatzfähige Höhe nach §§ 701–702a bleibt offen oder der Anspruch entfällt."
  let capFinalGuard := match capOpt with
    | some _ => .all [.check "Ersatzfähige Haftungsobergrenze nach §§ 701–702a rechnerisch bestimmt" true, capGuard]
    | none => capGuard
  [finding "strict-liability" [strictLiabilitySource] sub
    "Der Gastwirt haftet nach § 701 Abs. 1 für den Verlust, die Zerstörung oder Beschädigung der eingebrachten Sache."
    c.strictLiabilityBasis,
   finding "introduced-during-stay" [introducedDuringStaySource] sub
    "Die Sache gilt nach § 701 Abs. 2 Nr. 1 während der Beherbergungszeit als eingebracht."
    (match c.introduction with
     | .insideInnDuringStay | .designatedOutsideDuringStay _ | .custodyOutsideDuringStay .. | .notIntroduced _ => c.introducedGuard
     | .custodyAdjacentToStay .. => .bottom
     | .unknown => gap introducedDuringStaySource "Einbringung während der Beherbergungszeit nach § 701 Abs. 2 Nr. 1"
     | .disputed => fact introducedDuringStaySource "Einbringung während der Beherbergungszeit ist streitig" .disputed),
   finding "staff-authority" [staffAuthoritySource] sub
    "Handelnde Leute waren bestellt oder nach den Umständen als dazu bestellt anzusehen."
    (match c.introduction with
     | .designatedOutsideDuringStay (.staff st) => st.authorized
     | .designatedOutsideDuringStay .unknown => gap staffAuthoritySource "Befugnis zur Anweisung außerhalb der Gastwirtschaft"
     | .designatedOutsideDuringStay .disputed => fact staffAuthoritySource "Befugnis zur Anweisung ist streitig" .disputed
     | .custodyOutsideDuringStay false (some st) => st.authorized
     | .custodyOutsideDuringStay false none => gap staffAuthoritySource "Bestellung der in Obhut nehmenden Leute"
     | .custodyAdjacentToStay false (some st) _ => st.authorized
     | .custodyAdjacentToStay false none _ => gap staffAuthoritySource "Bestellung der vor oder nach Beherbergung handelnden Leute"
     | .insideInnDuringStay | .designatedOutsideDuringStay .innkeeper
     | .designatedOutsideDuringStay .generalDeterminationByInnkeeper
     | .custodyOutsideDuringStay true _ | .custodyAdjacentToStay true _ _ | .notIntroduced _ => .bottom
     | .unknown => gap staffAuthoritySource "Anweisung oder Obhutübernahme durch bestellte Leute"
     | .disputed => fact staffAuthoritySource "Handeln durch bestellte Leute ist streitig" .disputed),
   finding "introduced-adjacent" [introducedAdjacentPeriodSource] sub
    "Sache wurde innerhalb angemessener Frist vor oder nach der Beherbergung in Obhut genommen."
    (match c.introduction with
     | .custodyAdjacentToStay _ _ reasonable =>
       fact introducedAdjacentPeriodSource "Obhutübernahme erfolgte innerhalb angemessener Frist" reasonable
     | .insideInnDuringStay | .designatedOutsideDuringStay _ | .custodyOutsideDuringStay .. | .notIntroduced _ => .bottom
     | .unknown => gap introducedAdjacentPeriodSource "Obhutübernahme vor oder nach der Beherbergungszeit"
     | .disputed => fact introducedAdjacentPeriodSource "Obhutübernahme vor oder nach der Beherbergungszeit ist streitig" .disputed),
   finding "cause-exclusion" [causeExclusionSource] sub
    "Kein Haftungsausschluss wegen Verursachung durch den Gast, Begleiter, eine vom Gast aufgenommene Person, Sachbeschaffenheit oder höhere Gewalt."
    c.noCauseExclusion,
   finding "object-category" [excludedObjectsSource] sub
    "Die Sache fällt nicht unter den Fahrzeug- oder Tierausschluss des § 701 Abs. 4."
    c.category.coveredBy701,
   finding "cap-limit" [statutoryCapSource] sub capText capFinalGuard,
   finding "fault-unlimited" [faultUnlimitedSource] sub
    "Unbeschränkte Haftung wegen Verschuldens des Gastwirts oder seiner Leute (§ 702 Abs. 2 Nr. 1)."
    c.faultEstablished,
   finding "safekeeping-accepted" [safekeepingUnlimitedSource] sub
    "Unbeschränkte Haftung wegen Übernahme zur Aufbewahrung oder pflichtwidriger Ablehnung (§ 702 Abs. 2 Nr. 2)."
    (.any [c.safekeepingAccepted, c.wrongfulRefusalOfSafekeeping]),
   finding "safekeeping-duty" [safekeepingDutySource] sub
    "Aufbewahrungspflicht für Geld, Wertpapiere, Kostbarkeiten und sonstige Wertsachen nach § 702 Abs. 3 Satz 1."
    c.dutyToAcceptSafekeeping,
   finding "sealed-container" [sealedContainerSource] sub
    "Anforderung eines verschlossenen oder versiegelten Behältnisses nach § 702 Abs. 3 Satz 2 eingehalten."
    (match c.safekeeping with
     | .accepted true delivered =>
       fact sealedContainerSource "Übergabe im verlangten verschlossenen oder versiegelten Behältnis" delivered
     | .refused _ _ true guestSealed =>
       fact sealedContainerSource "Gast bot Übergabe im verlangten verschlossenen oder versiegelten Behältnis an" guestSealed
     | .accepted false _ | .refused _ _ false _ | .notRequested => .bottom
     | .unknown => gap sealedContainerSource "Verlangen nach verschlossenem oder versiegeltem Behältnis"
     | .disputed => fact sealedContainerSource "Verlangen nach verschlossenem oder versiegeltem Behältnis ist streitig" .disputed),
   finding "waiver-above-cap" [waiverOnlyAboveCapSource] sub
    "Wirksamer Voraus-Erlass des den Höchstbetrag übersteigenden Haftungsteils nach § 702a Abs. 1 Satz 1."
    c.effectiveExcessWaiver,
   finding "gross-fault-bar" [waiverForbiddenGrossOrRefusalSource] sub
    "Erlasssperre wegen Vorsatzes, grober Fahrlässigkeit oder pflichtwidriger Aufbewahrungsverweigerung (§ 702a Abs. 1 Satz 2)."
    (.any [c.grossFaultEstablished, c.wrongfulRefusalOfSafekeeping]),
   finding "waiver-form" [waiverFormSource] sub
    "Schriftliche und von anderen Bestimmungen freie Verzichtserklärung nach § 702a Abs. 2."
    (match c.waiver with
     | some w =>
       match w.agreedInAdvance with
       | .yes => LodgingCase.advanceWaiverFormValid w
       | .no => .bottom
       | .unknown => gap waiverFormSource "Schriftliche gesonderte Verzichtserklärung nach § 702a Abs. 2"
       | .disputed => fact waiverFormSource "Schriftliche gesonderte Verzichtserklärung ist streitig" .disputed
     | none => .bottom),
   finding "notice-extinction" [noticeExtinctionSource] sub
    "Anspruch erlischt wegen nicht unverzüglicher Anzeige nach Kenntnis (§ 703 Satz 1)."
    c.claimExtinguishedByLateNotice,
   finding "notice-preservation" [noticePreservationSource] sub
    (if c.noticeWithoutUndueDelayGiven == .no then
      "Anspruch bleibt trotz unterbliebener unverzüglicher Anzeige wegen Aufbewahrung oder Verschuldens bestehen (§ 703 Satz 2)."
     else
      "Ausnahmetatbestand des § 703 Satz 2 (Aufbewahrung oder Verschulden) schließt ein Erlöschen wegen verspäteter Anzeige aus.")
    c.claimPreservedUnder703Sentence2]

private def lienFindings (l : InnkeeperLien) : List (Branch String) :=
  let sub := s!"{l.innkeeper} · {l.guest} · {l.item}"
  [finding "lien-arose" [innkeeperLienSource] sub
    "Gesetzliches Gastwirtspfandrecht an der eingebrachten Sache des Gastes nach § 704 Satz 1."
    l.arose,
   finding "lien-enforceable" [innkeeperLienAppliedRulesSource] sub
    "Durchsetzbarkeit des Gastwirtspfandrechts bei entsprechender Anwendung von §§ 562 Abs. 1 Satz 2, 562a bis 562d."
    l.activeAndEnforceable,
   finding "lien-prevent-removal" [innkeeperLienAppliedRulesSource] sub
    "Selbsthilferecht zur Verhinderung widerspruchsfähiger Entfernung ohne Gericht (§ 704 Satz 2 i.V.m. § 562b Abs. 1 Satz 1)."
    l.mayPreventRemovalWithoutCourt,
   finding "lien-take-possession-departure" [innkeeperLienAppliedRulesSource] sub
    "Befugnis zur Inbesitznahme der Pfandsache bei Abreise des Gastes (§ 704 Satz 2 i.V.m. § 562b Abs. 1 Satz 2)."
    l.mayTakePossessionOnDeparture,
   finding "lien-reclaim-return" [innkeeperLienAppliedRulesSource] sub
    "Herausgabeanspruch zur Zurückschaffung nach entfernungserhaltendem Tatbestand (§ 704 Satz 2 i.V.m. § 562b Abs. 2 Satz 1)."
    l.mayReclaimForReturn,
   finding "lien-demand-possession-departure" [innkeeperLienAppliedRulesSource] sub
    "Anspruch auf Besitzüberlassung an der entfernten Sache nach Abreise des Gastes (§ 704 Satz 2 i.V.m. § 562b Abs. 2 Satz 1)."
    l.mayDemandPossessionAfterDeparture,
   finding "lien-averted-security" [innkeeperLienAppliedRulesSource] sub
    "Abwendung der Geltendmachung des Gastwirtspfandrechts durch Sicherheitsleistung (§ 704 Satz 2 i.V.m. § 562c Satz 1)."
    l.avertedBySecurity,
   finding "lien-released-single-item" [innkeeperLienAppliedRulesSource] sub
    "Befreiung der einzelnen Sache durch Sicherheitsleistung in Werthöhe (§ 704 Satz 2 i.V.m. § 562c Satz 2)."
    l.itemReleasedBySecurity,
   finding "lien-third-party-bar" [innkeeperLienAppliedRulesSource] sub
    "Drittpfändungssperre für ältere Forderungen als ein Jahr vor Pfändung (§ 704 Satz 2 i.V.m. § 562d)."
    l.blockedAgainstThirdPartyLevy]

private def wrapCase (id description : String) (branches : List (Branch String)) (asOf : Tick) : PackageCase :=
  ⟨casePrefix ++ id, description, branches, some asOf, [], []⟩

def cases : List PackageCase := [
  wrapCase "701-regelfall-zimmer"
    "Ein gewerbsmäßiger Hotelbetreiber haftet für den Verlust des im Hotelzimmer eingebrachten Koffers innerhalb der Höchstgrenze von 3.500 EUR."
    (lodgingFindings baseCase) baseCase.asOf,
  wrapCase "701-obhut-vor-aufenthalt-anschein"
    "Ein anscheinend bestellter Nachtportier nimmt die Reisetasche angemessene Zeit vor der Beherbergung in Obhut; der Mindestbetrag von 600 EUR greift ein."
    (lodgingFindings caseApparentAdjacent) caseApparentAdjacent.asOf,
  wrapCase "701-kfz-ausgeschlossen"
    "Auf dem Hotelhof abgestellte Kraftfahrzeuge unterliegen nicht der Gastwirtshaftung nach § 701 Abs. 4."
    (lodgingFindings caseVehicle) caseVehicle.asOf,
  wrapCase "701-hoehere-gewalt"
    "Bei Verursachung des Schadens durch höhere Gewalt tritt die Ersatzpflicht des Gastwirts nach § 701 Abs. 3 nicht ein."
    (lodgingFindings caseForceMajeure) caseForceMajeure.asOf,
  wrapCase "702-wertsachen-800-grenze"
    "Für Bargeld und eine goldene Armbanduhr ohne gesonderte Aufbewahrung gilt der Höchstbetrag von 800 EUR statt 3.500 EUR."
    (lodgingFindings caseValuablesCap) caseValuablesCap.asOf,
  wrapCase "702-aufbewahrung-versiegelt"
    "Wertsachen werden im vom Gastwirt verlangten versiegelten Behältnis zur Aufbewahrung übernommen; es besteht unbeschränkte Haftung."
    (lodgingFindings caseSealedSafekeeping) caseSealedSafekeeping.asOf,
  wrapCase "702-aufbewahrung-unversiegelt-spaetanzeige"
    "Übernimmt der Gastwirt Wertsachen trotz fehlenden verlangten Behältnisses tatsächlich zur Aufbewahrung, haftet er unbeschränkt und der Anspruch bleibt trotz verspäteter Anzeige erhalten."
    (lodgingFindings caseAcceptedUnsealedLateNotice) caseAcceptedUnsealedLateNotice.asOf,
  wrapCase "702-verweigerung-aufbewahrung"
    "Lehnt der Gastwirt die Aufbewahrung einer sonstigen Wertsache (Kameraausrüstung im Wert von 4.800 EUR) ohne Ablehnungsgrund ab, haftet er über die 3.500-EUR-Grenze hinaus unbeschränkt."
    (lodgingFindings caseWrongfulRefusal) caseWrongfulRefusal.asOf,
  wrapCase "702-verweigerung-behaeltnis-fehlt"
    "Lehnt der Gastwirt die Aufbewahrung ab, weil der Gast das zulässig verlangte verschlossene Behältnis nicht stellt, liegt keine pflichtwidrige Verweigerung vor; es gilt der Höchstbetrag von 800 EUR."
    (lodgingFindings caseRefusedMissingSealedContainer) caseRefusedMissingSealedContainer.asOf,
  wrapCase "702-verweigerung-gewoehnliche-sache"
    "Für eine gewöhnliche Sache (Wintermantel) besteht keine Aufbewahrungspflicht nach § 702 Abs. 3 Satz 1; die Ablehnung begründet keine unbeschränkte Haftung."
    (lodgingFindings caseRefusedOrdinaryItem) caseRefusedOrdinaryItem.asOf,
  wrapCase "702a-erlass-ueber-hoechstbetrag"
    "Bei leichter Fahrlässigkeit greift ein formgültig gesonderter schriftlicher Voraus-Erlass für den den Höchstbetrag von 2.000 EUR übersteigenden Teil."
    (lodgingFindings caseSlightFaultWithValidWaiver) caseSlightFaultWithValidWaiver.asOf,
  wrapCase "702a-totalerlass-individualabrede"
    "Ein individualvertraglich im Voraus vereinbarter Totalerlass wirkt nach § 702a Abs. 1 Satz 1 teilwirksam für den den Höchstbetrag von 2.000 EUR übersteigenden Teil."
    (lodgingFindings caseOverbroadIndividualWaiver) caseOverbroadIndividualWaiver.asOf,
  wrapCase "702a-totalerlass-agb-unwirksam"
    "Ein über den gesetzlichen Höchstbetrag hinausgehender Totalerlass in AGB scheitert mangels geltungserhaltender Reduktion (§ 306 BGB) insgesamt; es verbleibt bei voller Haftung."
    (lodgingFindings caseOverbroadAgbWaiver) caseOverbroadAgbWaiver.asOf,
  wrapCase "702a-erlass-grobe-fahrlaessigkeit"
    "Bei grober Fahrlässigkeit ist auch ein formal einwandfreier schriftlicher Voraus-Erlass nach § 702a Abs. 1 Satz 2 unwirksam."
    (lodgingFindings caseGrossFaultWithWaiver) caseGrossFaultWithWaiver.asOf,
  wrapCase "702a-erlass-formnichtig-agb"
    "Eine Verzichtsklausel in einem Dokument mit weiteren Bestimmungen verstößt gegen § 702a Abs. 2 und lässt den Erlass scheitern."
    (lodgingFindings caseBoilerplateWaiver) caseBoilerplateWaiver.asOf,
  wrapCase "702a-erlass-muendlich-unwirksam"
    "Ein nur mündlich erklärter Voraus-Erlass genügt der Schriftform des § 702a Abs. 2 nicht und lässt die unbeschränkte Haftung unberührt."
    (lodgingFindings caseUnwrittenWaiver) caseUnwrittenWaiver.asOf,
  wrapCase "702a-nachtraeglicher-erlass-offen"
    "Ein erst nach Schadenseintritt vereinbarter Erlass fällt nicht unter § 702a, sondern bleibt als Anschlussfrage nach § 397 BGB offen."
    (lodgingFindings casePostLossWaiver) casePostLossWaiver.asOf,
  wrapCase "703-verspaetete-anzeige-erloschen"
    "Unterlässt der Gast nach Kenntniserlangung die unverzügliche Anzeige ohne Verschulden oder Aufbewahrung, erlischt der Anspruch."
    (lodgingFindings caseLateNoticeExtinct) caseLateNoticeExtinct.asOf,
  wrapCase "703-ohne-kenntnis-erhalten"
    "Ohne Kenntnis des Gastes vom Schadensfall läuft die Anzeigeobliegenheit des § 703 Satz 1 nicht an; der Anspruch bleibt bestehen."
    (lodgingFindings caseNoKnowledgePreserved) caseNoKnowledgePreserved.asOf,
  wrapCase "703-verspaetete-anzeige-aufbewahrung"
    "Bei zur Aufbewahrung übernommenen Sachen erlischt der Anspruch trotz nicht unverzüglicher Anzeige nach § 703 Satz 2 nicht."
    (lodgingFindings caseLateNoticePreserved) caseLateNoticePreserved.asOf,
  wrapCase "704-pfandrecht-entstanden"
    "Für offene Beherbergungsforderungen entsteht an pfändbaren eingebrachten Sachen des Gastes ein durchsetzbares Gastwirtspfandrecht samt Selbsthilferecht nach § 562b Abs. 1 Satz 1."
    (lienFindings baseLien) 30,
  wrapCase "704-unpfaendbare-sache"
    "Auf unpfändbare Arbeitsgeräte erstreckt sich das Gastwirtspfandrecht nach § 704 Satz 2 i.V.m. § 562 Abs. 1 Satz 2 nicht."
    (lienFindings lienUnattachable) 30,
  wrapCase "704-selbsthilfe-abreise"
    "Bei Abreise des Gastes darf der Gastwirt die noch in der Gastwirtschaft befindliche Pfandsache nach § 704 Satz 2 i.V.m. § 562b Abs. 1 Satz 2 in Besitz nehmen."
    (lienFindings lienDepartureSelfHelp) 30,
  wrapCase "704-herausgabe-und-besitz-nach-entfernung"
    "Wird die Pfandsache ohne Wissen des Gastwirts entfernt und reist der Gast ab, kann der Gastwirt innerhalb der Monatsfrist Herausgabe und Besitzüberlassung nach § 562b Abs. 2 Satz 1 verlangen."
    (lienFindings lienRemovedReclaimAndPossession) 30,
  wrapCase "704-sicherheit-wendets-ab"
    "Ausreichende Gesamtsicherheitsleistung wendet die Geltendmachung des Gastwirtspfandrechts nach § 704 Satz 2 i.V.m. § 562c Satz 1 ab."
    (lienFindings lienWholeSecurity) 30,
  wrapCase "704-einzelsicherheit-werthoehe"
    "Eine Sicherheitsleistung in Höhe des festgestellten Sachwerts befreit genau diese einzelne Sache vom Gastwirtspfandrecht (§ 704 Satz 2 i.V.m. § 562c Satz 2)."
    (lienFindings lienSingleItemSecurity) 30,
  wrapCase "704-drittpfand-jahresgrenze"
    "Bei Pfändung durch einen anderen Gläubiger sperrt § 562d das Gastwirtspfandrecht für ältere Forderungen als ein Jahr vor der Pfändung."
    (lienFindings lienActiveLevied) 30,
  wrapCase "704-gewoehnliche-entfernung"
    "Gegen das Entfernen im Rahmen gewöhnlicher Lebensverhältnisse kann der Gastwirt nicht widersprechen; das Pfandrecht erlischt."
    (lienFindings lienOrdinaryRemoval) 30]

def package : Package :=
  ⟨"innkeeper-liability", "Einbringung von Sachen bei Gastwirten nach §§ 701–704 BGB", cases⟩

end GermanLegalLean.BGB.InnkeeperLiabilityCases
