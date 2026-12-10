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

private def caseWrongfulRefusal : LodgingCase := {
  baseCase with
  caseId := "GAST-702-VERWEIGERUNG"
  item := "Schmuckschatulle"
  category := .otherValuables
  safekeeping := .refused .no .no true .yes
}

private def caseSlightFaultWithValidWaiver : LodgingCase := {
  baseCase with
  caseId := "GAST-702A-ERLASS-WIRKSAM"
  damageCents := .found 500000
  dailyLodgingRateCents := .found 2000
  faultByInnkeeperOrStaff := .slightNegligence
  waiver := some ⟨.yes, .onlyAboveStatutoryCap, .yes, .yes⟩
}

private def caseGrossFaultWithWaiver : LodgingCase := {
  caseSlightFaultWithValidWaiver with
  caseId := "GAST-702A-GROBE-FAHRLAESSIGKEIT"
  faultByInnkeeperOrStaff := .intentOrGrossNegligence
}

private def caseBoilerplateWaiver : LodgingCase := {
  caseSlightFaultWithValidWaiver with
  caseId := "GAST-702A-AGB-UNWIRKSAM"
  waiver := some ⟨.yes, .onlyAboveStatutoryCap, .yes, .no⟩
}

private def caseLateNoticeExtinct : LodgingCase := {
  baseCase with
  caseId := "GAST-703-VERSPAETETE-ANZEIGE"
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
  unawareAtRemoval := .no
  validObjectionRaised := .no
  removalConsistentWithOrdinaryLife := .no
  remainingItemsPlainlySuffice := .no
  oneMonthExpiredAfterKnowledgeWithoutSuit := .no
  sufficientSecurityPosted := .no
  leviedByThirdPartyCreditor := .no
  claimOlderThanOneYearBeforeLevy := .no
}

private def lienUnattachable : InnkeeperLien := {
  baseLien with
  caseId := "GAST-704-UNPFAENDBAR"
  item := "Berufliches Arbeitsgerät"
  attachableInThisState := .no
}

private def lienSecuredAndLevied : InnkeeperLien := {
  baseLien with
  caseId := "GAST-704-SICHERHEIT-DRITTPFAENDUNG"
  sufficientSecurityPosted := .yes
  leviedByThirdPartyCreditor := .yes
  claimOlderThanOneYearBeforeLevy := .yes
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

theorem unlimited_liability_and_waiver_barriers_preserve_minimum_cap :
    caseSealedSafekeeping.unlimitedLiability.established ∧
    caseSealedSafekeeping.recoverableLimitCents.2 = some 250000 ∧
    caseWrongfulRefusal.wrongfulRefusalOfSafekeeping.established ∧
    caseWrongfulRefusal.unlimitedLiability.established ∧
    caseSlightFaultWithValidWaiver.effectiveExcessWaiver.established ∧
    caseSlightFaultWithValidWaiver.recoverableLimitCents.2 = some 200000 ∧
    caseGrossFaultWithWaiver.grossFaultEstablished.established ∧
    caseGrossFaultWithWaiver.effectiveExcessWaiver.established false ∧
    caseGrossFaultWithWaiver.recoverableLimitCents.2 = some 500000 ∧
    caseBoilerplateWaiver.effectiveExcessWaiver.established false ∧
    caseBoilerplateWaiver.recoverableLimitCents.2 = some 500000 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide

theorem notice_extinction_safekeeping_exception_and_innkeeper_lien_apply :
    caseLateNoticeExtinct.claimExtinguishedByLateNotice.established ∧
    caseLateNoticeExtinct.claimNotExtinguished.established false ∧
    caseLateNoticeExtinct.recoverableLimitCents.2 = none ∧
    caseLateNoticePreserved.claimPreservedUnder703Sentence2.established ∧
    caseLateNoticePreserved.claimExtinguishedByLateNotice.established false ∧
    caseLateNoticePreserved.recoverableLimitCents.2 = some 250000 ∧
    baseLien.activeAndEnforceable.established ∧
    lienUnattachable.arose.established false ∧
    lienOrdinaryRemoval.mayObjectToRemoval.established false ∧
    lienOrdinaryRemoval.extinguishedByRemoval.established ∧
    lienSecuredAndLevied.avertedBySecurity.established ∧
    lienSecuredAndLevied.activeAndEnforceable.established false ∧
    lienActiveLevied.blockedAgainstThirdPartyLevy.established ∧
    openGuard ({ baseCase with commercialInnkeeper := .unknown }.strictLiabilityBasis) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide

private def lodgingFindings (c : LodgingCase) : List (Branch String) :=
  let sub := s!"{c.innkeeper} · {c.guest} · {c.item}"
  let (capGuard, capOpt) := c.recoverableLimitCents
  [finding "strict-liability" [strictLiabilitySource] sub
    "Der Gastwirt haftet nach § 701 Abs. 1 für den Verlust, die Zerstörung oder Beschädigung der eingebrachten Sache."
    c.strictLiabilityBasis,
   finding "introduced-during-stay" [introducedDuringStaySource] sub
    "Die Sache gilt nach § 701 Abs. 2 Nr. 1 während der Beherbergungszeit als eingebracht."
    (match c.introduction with
     | .insideInnDuringStay | .designatedOutsideDuringStay _ | .custodyOutsideDuringStay .. | .notIntroduced _ => c.introducedGuard
     | _ => gap introducedDuringStaySource "Einbringung während der Beherbergungszeit nach § 701 Abs. 2 Nr. 1"),
   finding "staff-authority" [staffAuthoritySource] sub
    "Handelnde Leute waren bestellt oder nach den Umständen als dazu bestellt anzusehen."
    (match c.introduction with
     | .designatedOutsideDuringStay (.staff st) => st.authorized
     | .custodyOutsideDuringStay false (some st) => st.authorized
     | .custodyAdjacentToStay false (some st) _ => st.authorized
     | _ => gap staffAuthoritySource "Anweisung oder Obhutübernahme durch bestellte Leute"),
   finding "introduced-adjacent" [introducedAdjacentPeriodSource] sub
    "Sache wurde innerhalb angemessener Frist vor oder nach der Beherbergung in Obhut genommen."
    (match c.introduction with
     | .custodyAdjacentToStay _ _ reasonable =>
       fact introducedAdjacentPeriodSource "Obhutübernahme erfolgte innerhalb angemessener Frist" reasonable
     | _ => gap introducedAdjacentPeriodSource "Obhutübernahme vor oder nach der Beherbergungszeit"),
   finding "cause-exclusion" [causeExclusionSource] sub
    "Kein Haftungsausschluss wegen Verursachung durch den Gast, Begleiter, Sachbeschaffenheit oder höhere Gewalt."
    c.noCauseExclusion,
   finding "object-category" [excludedObjectsSource] sub
    "Die Sache fällt nicht unter den Fahrzeug- oder Tierauschluss des § 701 Abs. 4."
    c.category.coveredBy701,
   finding "cap-limit" [statutoryCapSource] sub
    (capOpt.elim "Die ersatzfähige Höhe nach §§ 701–702a bleibt offen oder der Anspruch entfällt."
      (fun amt => s!"Ersatzfähige Obergrenze beträgt {amt} Cent."))
    (.all [fact statutoryCapSource "Höchstbetragsregelung nach § 702 Abs. 1 geprüft"
      (if capOpt.isSome then .yes else .unknown), capGuard]),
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
     | _ => gap sealedContainerSource "Verlangen nach verschlossenem oder versiegeltem Behältnis"),
   finding "waiver-above-cap" [waiverOnlyAboveCapSource] sub
    "Wirksamer Voraus-Erlass des den Höchstbetrag übersteigenden Haftungsteils nach § 702a Abs. 1 Satz 1."
    c.effectiveExcessWaiver,
   finding "gross-fault-bar" [waiverForbiddenGrossOrRefusalSource] sub
    "Erlasssperre wegen Vorsatzes, grober Fahrlässigkeit oder pflichtwidriger Aufbewahrungsverweigerung (§ 702a Abs. 1 Satz 2)."
    (.any [c.grossFaultEstablished, c.wrongfulRefusalOfSafekeeping]),
   finding "waiver-form" [waiverFormSource] sub
    "Schriftliche und von anderen Bestimmungen freie Verzichtserklärung nach § 702a Abs. 2."
    (match c.waiver with
     | some w => LodgingCase.advanceWaiverFormValid w
     | none => gap waiverFormSource "Schriftliche gesonderte Verzichtserklärung nach § 702a Abs. 2"),
   finding "notice-extinction" [noticeExtinctionSource] sub
    "Anspruch erlischt wegen nicht unverzüglicher Anzeige nach Kenntnis (§ 703 Satz 1)."
    c.claimExtinguishedByLateNotice,
   finding "notice-preservation" [noticePreservationSource] sub
    "Anspruch bleibt trotz unterbliebener unverzüglicher Anzeige wegen Aufbewahrung oder Verschuldens bestehen (§ 703 Satz 2)."
    c.claimPreservedUnder703Sentence2]

private def lienFindings (l : InnkeeperLien) : List (Branch String) :=
  let sub := s!"{l.innkeeper} · {l.guest} · {l.item}"
  [finding "lien-arose" [innkeeperLienSource] sub
    "Gesetzliches Gastwirtspfandrecht an der eingebrachten Sache des Gastes nach § 704 Satz 1."
    l.arose,
   finding "lien-enforceable" [innkeeperLienAppliedRulesSource] sub
    "Durchsetzbarkeit des Gastwirtspfandrechts bei entsprechender Anwendung von §§ 562 Abs. 1 Satz 2, 562a bis 562d."
    l.activeAndEnforceable,
   finding "lien-third-party-bar" [innkeeperLienAppliedRulesSource] sub
    "Drittpfändungssperre für ältere Forderungen als ein Jahr vor Pfändung (§ 704 Satz 2 i.V.m. § 562d)."
    l.blockedAgainstThirdPartyLevy]

private def wrapCase (id description : String) (branches : List (Branch String)) (asOf : Tick) : PackageCase :=
  ⟨casePrefix ++ id, description, branches, some asOf, [], []⟩

def cases : List PackageCase := [
  wrapCase "701-regelfall-zimmer"
    "Ein gewerbsmäßiger Hotelbetreiber haftet für den Verlust des im Hotelzimmer eingebrachten Koffers bis zur Höchstgrenze von 3.500 EUR."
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
  wrapCase "702-verweigerung-aufbewahrung"
    "Lehnt der Gastwirt die Aufbewahrung von Wertsachen ohne gesetzlichen Ablehnungsgrund ab, haftet er unbeschränkt."
    (lodgingFindings caseWrongfulRefusal) caseWrongfulRefusal.asOf,
  wrapCase "702a-erlass-ueber-hoechstbetrag"
    "Bei leichter Fahrlässigkeit greift ein formgültig gesonderter schriftlicher Voraus-Erlass für den den Höchstbetrag von 2.000 EUR übersteigenden Teil."
    (lodgingFindings caseSlightFaultWithValidWaiver) caseSlightFaultWithValidWaiver.asOf,
  wrapCase "702a-erlass-grobe-fahrlaessigkeit"
    "Bei grober Fahrlässigkeit ist auch ein formal einwandfreier schriftlicher Voraus-Erlass nach § 702a Abs. 1 Satz 2 unwirksam."
    (lodgingFindings caseGrossFaultWithWaiver) caseGrossFaultWithWaiver.asOf,
  wrapCase "702a-erlass-formnichtig-agb"
    "Eine Verzichtsklausel in einem Dokument mit weiteren Bestimmungen verstößt gegen § 702a Abs. 2 und lässt den Erlass scheitern."
    (lodgingFindings caseBoilerplateWaiver) caseBoilerplateWaiver.asOf,
  wrapCase "703-verspaetete-anzeige-erloschen"
    "Unterlässt der Gast nach Kenntniserlangung die unverzügliche Anzeige ohne Verschulden oder Aufbewahrung, erlischt der Anspruch."
    (lodgingFindings caseLateNoticeExtinct) caseLateNoticeExtinct.asOf,
  wrapCase "703-verspaetete-anzeige-aufbewahrung"
    "Bei zur Aufbewahrung übernommenen Sachen erlischt der Anspruch trotz nicht unverzüglicher Anzeige nach § 703 Satz 2 nicht."
    (lodgingFindings caseLateNoticePreserved) caseLateNoticePreserved.asOf,
  wrapCase "704-pfandrecht-entstanden"
    "Für offene Beherbergungsforderungen entsteht an pfändbaren eingebrachten Sachen des Gastes ein durchsetzbares Gastwirtspfandrecht."
    (lienFindings baseLien) 30,
  wrapCase "704-unpfaendbare-sache"
    "Auf unpfändbare Arbeitsgeräte erstreckt sich das Gastwirtspfandrecht nach § 704 Satz 2 i.V.m. § 562 Abs. 1 Satz 2 nicht."
    (lienFindings lienUnattachable) 30,
  wrapCase "704-sicherheit-wendets-ab"
    "Ausreichende Sicherheitsleistung wendet das Gastwirtspfandrecht ab (§ 704 Satz 2 i.V.m. § 562c)."
    (lienFindings lienSecuredAndLevied) 30,
  wrapCase "704-drittpfand-jahresgrenze"
    "Bei Pfändung durch einen anderen Gläubiger sperrt § 562d das Gastwirtspfandrecht für ältere Forderungen als ein Jahr vor der Pfändung."
    (lienFindings lienActiveLevied) 30,
  wrapCase "704-gewoehnliche-entfernung"
    "Gegen das Entfernen im Rahmen gewöhnlicher Lebensverhältnisse kann der Gastwirt nicht widersprechen; das Pfandrecht erlischt."
    (lienFindings lienOrdinaryRemoval) 30]

def package : Package :=
  ⟨"innkeeper-liability", "Einbringung von Sachen bei Gastwirten nach §§ 701–704 BGB", cases⟩

end GermanLegalLean.BGB.InnkeeperLiabilityCases
