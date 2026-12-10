import GermanLegalLean.Statutes.BGB.FractionalShareCommunity

namespace GermanLegalLean.BGB.FractionalShareCommunityCases

open FractionalShareCommunity

private def openGuard (g : Guard) : Bool := !g.established && !g.established false
private def supports (bs : List (Branch String)) (id : String) : Bool :=
  bs.any fun b => b.id == id && b.supported
private def refutes (bs : List (Branch String)) (id : String) : Bool :=
  bs.any fun b => b.id == id && b.guard.established false
private def leavesOpen (bs : List (Branch String)) (id : String) : Bool :=
  bs.any fun b => b.id == id && openGuard b.guard

/-- Anna hält 1/2, Ben und Cem halten je 1/4 (Gesamtsumme 4 Einheiten). -/
def house : Community := {
  object := "Ferienhaus Seeweg 3"
  shares := .determined [⟨"Anna", 2⟩, ⟨"Ben", 1⟩, ⟨"Cem", 1⟩]
  jointlyHeld := .yes
  noDivergentStatute := .yes }

/-- Cem hat seinen Anteil an Hanna verkauft und übertragen. -/
def houseAfterSale : Community := { house with shares := .determined [⟨"Anna", 2⟩, ⟨"Ben", 1⟩, ⟨"Hanna", 1⟩] }

/-- Die Größe der Anteile von Dora und Emil lässt sich nicht feststellen. -/
def boat : Community := {
  object := "Segelboot Möwe"
  shares := .inDoubt ["Dora", "Emil"]
  jointlyHeld := .yes
  noDivergentStatute := .yes }

/-- Emil hat seinen hälftigen Anteil am Segelboot (bewegliche Sache, kein § 1010 Abs. 1) an Hanna übertragen. -/
def boatAfterSale : Community := { boat with shares := .determined [⟨"Dora", 1⟩, ⟨"Hanna", 1⟩] }

/-- Das Haus gehört einer Erbengemeinschaft; das Gesetz ordnet eine Gesamthand an. -/
def inheritedHouse : Community := { house with object := "Elternhaus Lindenstraße 8", noDivergentStatute := .no }

def unclearHolding : Community := { house with object := "Garage Hofweg 2", noDivergentStatute := .unknown }

def wine : Community := { boat with object := "400 Flaschen Riesling gleichen Jahrgangs" }

def receivable : Community := {
  object := "Kaufpreisforderung gegen die Werft GmbH"
  shares := .determined [⟨"Anna", 1⟩, ⟨"Ben", 1⟩]
  jointlyHeld := .yes
  noDivergentStatute := .yes }

/-! ## §§ 741, 742 -/

def scopeHouse := [house.scopeRule 1, house.equalSharesRule 1]
def scopeInherited := [inheritedHouse.scopeRule 1]
def scopeUnclear := [unclearHolding.scopeRule 1]
def scopeBoat := [boat.scopeRule 1, boat.equalSharesRule 1,
  FruitClaim.rule { community := boat, claimant := "Dora", fruits := 600, fruitsOfCommonObject := .yes, asOf := 1 }]

theorem joint_right_without_divergent_statute_opens_the_fractional_rules :
    supports scopeHouse "vorschriften-ueber-die-bruchteilsgemeinschaft-anwendbar" ∧
    refutes scopeInherited "vorschriften-ueber-die-bruchteilsgemeinschaft-anwendbar" ∧
    leavesOpen scopeUnclear "vorschriften-ueber-die-bruchteilsgemeinschaft-anwendbar" := by
  decide

theorem equal_shares_apply_only_while_the_shares_are_undetermined :
    supports scopeBoat "gleiche-anteile-im-zweifel" ∧
    supports scopeBoat "fruechteanteil-nach-anteil" ∧
    (FruitClaim.share { community := boat, claimant := "Dora", fruits := 600, asOf := 1 }) = 300 ∧
    refutes scopeHouse "gleiche-anteile-im-zweifel" := by
  decide

/-! ## § 743 -/

private def rent (who : String) (fruits : Nat) : FruitClaim :=
  { community := house, claimant := who, fruits := fruits, fruitsOfCommonObject := .yes, asOf := 2 }

def fruitsAnna := [(rent "Anna" 1200).rule]
def fruitsBen := [(rent "Ben" 1200).rule]
def fruitsRemainder := [(rent "Ben" 1001).rule]
def fruitsStranger := [(rent "Zoe" 1200).rule]

private def use (impairs : Evidence) : UseClaim :=
  { community := house, user := "Ben", use := "Nutzung im August", impairsCoUse := impairs, asOf := 2 }

def useFine := [(use .no).rule]
def useImpairing := [(use .yes).rule]
def useUnclear := [(use .unknown).rule]

theorem fruits_follow_the_share_size :
    (rent "Anna" 1200).share = 600 ∧ (rent "Ben" 1200).share = 300 ∧
    supports fruitsAnna "fruechteanteil-nach-anteil" ∧ supports fruitsBen "fruechteanteil-nach-anteil" ∧
    leavesOpen fruitsRemainder "fruechteanteil-nach-anteil" ∧
    refutes fruitsStranger "fruechteanteil-nach-anteil" := by
  decide

theorem use_is_limited_by_the_co_use_of_the_others :
    supports useFine "gebrauch-ohne-beeintraechtigung-des-mitgebrauchs" ∧
    refutes useImpairing "gebrauch-ohne-beeintraechtigung-des-mitgebrauchs" ∧
    leavesOpen useUnclear "gebrauch-ohne-beeintraechtigung-des-mitgebrauchs" := by
  decide

/-! ## § 744 -/

def emergencyRepair := AdministrationMeasure.rules
  { community := house, actor := "Ben", measure := "Abdichtung des undichten Dachs nach Sturm",
    necessaryForPreservation := .yes, asOf := 3 }
def jointRepaint := AdministrationMeasure.rules
  { community := house, actor := "Ben", measure := "Neuer Fassadenanstrich", consenting := ["Anna", "Ben", "Cem"],
    necessaryForPreservation := .no, asOf := 3 }

theorem necessary_preservation_needs_no_consent_but_ordinary_measures_need_everyone :
    supports emergencyRepair "notwendige-erhaltungsmassregel-ohne-zustimmung" ∧
    supports emergencyRepair "einwilligung-zur-erhaltungsmassregel-im-voraus-verlangen" ∧
    refutes emergencyRepair "verwaltung-durch-alle-teilhaber-gemeinschaftlich" ∧
    supports jointRepaint "verwaltung-durch-alle-teilhaber-gemeinschaftlich" ∧
    refutes jointRepaint "notwendige-erhaltungsmassregel-ohne-zustimmung" := by
  decide

/-! ## § 745 -/

private def vote (yes : List String) (essential : Evidence := .no) (impaired : List String := []) : Resolution :=
  { community := house, measure := "Vermietung im Juli an Feriengäste", votesFor := yes,
    properAndMatchingNature := .yes, essentialChange := essential, usageShareImpaired := impaired, asOf := 4 }

def majorityAnnaBen := (vote ["Anna", "Ben"]).rules
def halfAnnaAlone := (vote ["Anna"]).rules
def headsBenCem := (vote ["Ben", "Cem"]).rules
def essentialConversion := (vote ["Anna", "Ben"] .yes).rules
def usageShareCut := (vote ["Anna", "Ben"] .no ["Cem"]).rules
def usageShareAgreed := (vote ["Anna", "Ben", "Cem"] .no ["Cem"]).rules
def usageShareStranger := (vote ["Anna", "Ben"] .no ["Zoe"]).rules

theorem majority_is_counted_by_share_size_and_exact_half_fails :
    (vote ["Anna", "Ben"]).yesUnits = 3 ∧ supports majorityAnnaBen "mehrheitsbeschluss-ueber-ordnungsmaessige-verwaltung" ∧
    (vote ["Anna"]).yesUnits = 2 ∧ (vote ["Anna"]).majority = false ∧
    refutes halfAnnaAlone "mehrheitsbeschluss-ueber-ordnungsmaessige-verwaltung" ∧
    (vote ["Ben", "Cem"]).yesUnits = 2 ∧ refutes headsBenCem "mehrheitsbeschluss-ueber-ordnungsmaessige-verwaltung" := by
  decide

theorem essential_change_and_usage_share_are_outside_the_majority_power :
    refutes essentialConversion "mehrheitsbeschluss-ueber-ordnungsmaessige-verwaltung" ∧
    supports essentialConversion "wesentliche-veraenderung-nicht-beschliessbar" ∧
    refutes usageShareCut "mehrheitsbeschluss-ueber-ordnungsmaessige-verwaltung" ∧
    supports usageShareCut "nutzungsanteil-nicht-ohne-zustimmung-beeintraechtigt" ∧
    supports usageShareAgreed "mehrheitsbeschluss-ueber-ordnungsmaessige-verwaltung" ∧
    refutes usageShareAgreed "nutzungsanteil-nicht-ohne-zustimmung-beeintraechtigt" ∧
    supports usageShareStranger "mehrheitsbeschluss-ueber-ordnungsmaessige-verwaltung" ∧
    refutes usageShareStranger "nutzungsanteil-nicht-ohne-zustimmung-beeintraechtigt" := by
  decide

private def demand (regulated equitable : Evidence) (essential : Evidence := .no) : AdministrationDemand :=
  { community := house, claimant := "Cem", measure := "Belegungsplan nach Anteilen", regulatedByAgreementOrResolution := regulated,
    equitableInInterestOfAll := equitable, essentialChange := essential, impairsUsageShareWithoutConsent := .no, asOf := 4 }

def demandEquitable := [(demand .no .yes).rule]
def demandAlreadyRegulated := [(demand .yes .yes).rule]
def demandDiscretionOpen := [(demand .no .unknown).rule]
def demandEssentialChange := [(demand .no .yes .yes).rule]

theorem equitable_demand_requires_absence_of_a_regulation :
    supports demandEquitable "verwaltung-nach-billigem-ermessen-verlangen" ∧
    refutes demandAlreadyRegulated "verwaltung-nach-billigem-ermessen-verlangen" ∧
    leavesOpen demandDiscretionOpen "verwaltung-nach-billigem-ermessen-verlangen" ∧
    refutes demandEssentialChange "verwaltung-nach-billigem-ermessen-verlangen" := by
  decide

/-! ## § 746 -/

private def successor (arranged : Evidence) : SuccessorBinding :=
  { community := boatAfterSale, predecessor := "Emil", successor := "Hanna", arrangementMade := arranged,
    acquiredBySpecialSuccession := .yes, asOf := 5 }

def successorBound := [(successor .yes).rule]
def successorNothingArranged := [(successor .no).rule]

theorem administration_arrangement_binds_the_buyer_of_a_share :
    supports successorBound "verwaltungsregelung-wirkt-fuer-und-gegen-sondernachfolger" ∧
    refutes successorNothingArranged "verwaltungsregelung-wirkt-fuer-und-gegen-sondernachfolger" ∧
    refutes [{ successor .yes with successor := "Emil" }.rule] "verwaltungsregelung-wirkt-fuer-und-gegen-sondernachfolger" := by
  decide

/-! ## § 747 -/

def benSellsShare := Disposition.rules { community := house, disposers := ["Ben"], target := .shareOf "Ben", asOf := 6 }
def benDisposesCemShare := Disposition.rules { community := house, disposers := ["Ben"], target := .shareOf "Cem", asOf := 6 }
def strangerDisposesShare := Disposition.rules { community := house, disposers := ["Zoe"], target := .shareOf "Ben", asOf := 6 }
def wholeWithoutCem := Disposition.rules { community := house, disposers := ["Anna", "Ben"], target := .wholeObject, asOf := 6 }
def wholeByAll := Disposition.rules { community := house, disposers := ["Anna", "Ben", "Cem"], target := .wholeObject, asOf := 6 }

theorem own_share_freely_but_whole_object_only_jointly :
    supports benSellsShare "verfuegung-ueber-den-eigenen-anteil" ∧
    refutes benDisposesCemShare "verfuegung-ueber-den-eigenen-anteil" ∧
    refutes strangerDisposesShare "verfuegung-ueber-den-eigenen-anteil" ∧
    refutes wholeWithoutCem "verfuegung-ueber-den-gegenstand-im-ganzen-nur-gemeinschaftlich" ∧
    supports wholeByAll "verfuegung-ueber-den-gegenstand-im-ganzen-nur-gemeinschaftlich" := by
  decide

/-! ## § 748 -/

private def cost (kind : CostKind) : CostShare :=
  { community := house, participant := "Ben", amount := 800, kind := kind, attributableToCommonObject := .yes, asOf := 7 }

def propertyTax := [(cost .burden).rule]
def soleUseCost := [(cost .soleUse).rule]

theorem burdens_follow_the_share_and_exclude_sole_use :
    (cost .burden).share = 200 ∧ supports propertyTax "lasten-und-kosten-nach-dem-verhaeltnis-des-anteils" ∧
    refutes soleUseCost "lasten-und-kosten-nach-dem-verhaeltnis-des-anteils" := by
  decide

/-! ## §§ 749–751, 758 -/

private def partition (claimant : Claimant := .participant "Ben") (exclusion : Exclusion := .none)
    (ground : Evidence := .unknown) (demandAt : Tick := 40) : PartitionDemand :=
  { community := house, claimant := claimant, demandAt := demandAt, exclusion := exclusion,
    importantGround := ground, yearsSinceClaimArose := 35 }

def demandAnyTime := (partition).rules
def excludedNoGround := (partition (exclusion := .permanent) (ground := .no)).rules
def excludedWithGround := (partition (exclusion := .permanent) (ground := .yes)).rules
def excludedGroundOpen := (partition (exclusion := .permanent)).rules
def noticeRunningWithGround := (partition (exclusion := .noticePeriod 6 (some 36)) (ground := .yes)).rules
def noticeElapsed := (partition (exclusion := .noticePeriod 6 (some 30)) (ground := .no)).rules
def temporaryExpired := (partition (exclusion := .temporary 30) (ground := .no)).rules
def clauseAgainstGround := ({ partition (exclusion := .permanent) (ground := .yes) with clauseExcludesImportantGround := true }).rules
def deathEndsTemporary := ({ partition (exclusion := .temporary 100) (ground := .no) with participantDiedAt := some 20 }).rules
def deathAfterTemporaryExpired := ({ partition (exclusion := .temporary 30) (ground := .no) with participantDiedAt := some 35 }).rules
def deathContraryIntent := ({ partition (exclusion := .temporary 100) (ground := .no) with
  participantDiedAt := some 20, contraryIntentOnDeath := .yes }).rules
def deathPermanent := ({ partition (exclusion := .permanent) (ground := .no) with participantDiedAt := some 20 }).rules
def successorNoGround := ({ partition (.participant "Hanna") .permanent .no with
  community := boatAfterSale, claimantIsSpecialSuccessor := true }).rules
def successorWithGround := ({ partition (.participant "Hanna") .permanent .yes with
  community := boatAfterSale, claimantIsSpecialSuccessor := true }).rules
def creditorFinalTitle := ({ partition (.attachingCreditor "Sparkasse Nord" "Ben") .permanent .no with
  attachment := .yes, titleOnlyProvisionallyEnforceable := .no }).rules
def creditorCoparticipant := ({ partition (.attachingCreditor "Anna" "Ben") .permanent .no with
  attachment := .yes, titleOnlyProvisionallyEnforceable := .no }).rules
def creditorProvisionalTitle := ({ partition (.attachingCreditor "Sparkasse Nord" "Ben") .permanent .no with
  attachment := .yes, titleOnlyProvisionallyEnforceable := .yes }).rules
def strangerPartitionDemand := (partition (.participant "Zoe")).rules

theorem partition_may_be_demanded_at_any_time_and_never_becomes_time_barred :
    supports demandAnyTime "aufhebung-der-gemeinschaft-jederzeit-verlangen" ∧
    supports demandAnyTime "aufhebungsanspruch-unterliegt-nicht-der-verjaehrung" ∧
    supports temporaryExpired "aufhebung-der-gemeinschaft-jederzeit-verlangen" ∧
    supports noticeElapsed "aufhebung-der-gemeinschaft-jederzeit-verlangen" ∧
    refutes strangerPartitionDemand "aufhebung-der-gemeinschaft-jederzeit-verlangen" ∧
    refutes strangerPartitionDemand "aufhebungsanspruch-unterliegt-nicht-der-verjaehrung" := by
  decide

theorem agreed_exclusion_yields_only_to_an_important_ground :
    refutes excludedNoGround "aufhebung-der-gemeinschaft-jederzeit-verlangen" ∧
    refutes excludedNoGround "aufhebung-aus-wichtigem-grund-trotz-ausschluss" ∧
    supports excludedWithGround "aufhebung-aus-wichtigem-grund-trotz-ausschluss" ∧
    leavesOpen excludedGroundOpen "aufhebung-aus-wichtigem-grund-trotz-ausschluss" ∧
    supports noticeRunningWithGround "aufhebung-aus-wichtigem-grund-ohne-einhaltung-der-kuendigungsfrist" ∧
    refutes noticeRunningWithGround "aufhebung-der-gemeinschaft-jederzeit-verlangen" ∧
    supports clauseAgainstGround "vereinbarung-gegen-aufhebung-aus-wichtigem-grund-nichtig" ∧
    supports clauseAgainstGround "aufhebung-aus-wichtigem-grund-trotz-ausschluss" ∧
    refutes excludedWithGround "vereinbarung-gegen-aufhebung-aus-wichtigem-grund-nichtig" := by
  decide

theorem only_a_temporary_exclusion_lapses_on_death_in_doubt :
    supports deathEndsTemporary "ausschluss-auf-zeit-tritt-mit-dem-tod-eines-teilhabers-ausser-kraft" ∧
    supports deathEndsTemporary "aufhebung-der-gemeinschaft-jederzeit-verlangen" ∧
    refutes deathAfterTemporaryExpired "ausschluss-auf-zeit-tritt-mit-dem-tod-eines-teilhabers-ausser-kraft" ∧
    supports deathAfterTemporaryExpired "aufhebung-der-gemeinschaft-jederzeit-verlangen" ∧
    refutes deathContraryIntent "ausschluss-auf-zeit-tritt-mit-dem-tod-eines-teilhabers-ausser-kraft" ∧
    refutes deathContraryIntent "aufhebung-der-gemeinschaft-jederzeit-verlangen" ∧
    refutes deathPermanent "ausschluss-auf-zeit-tritt-mit-dem-tod-eines-teilhabers-ausser-kraft" ∧
    refutes deathPermanent "aufhebung-der-gemeinschaft-jederzeit-verlangen" := by
  decide

theorem special_successor_is_bound_while_attaching_creditor_with_final_title_is_not :
    supports successorNoGround "ausschluss-oder-kuendigungsfrist-wirkt-gegen-sondernachfolger" ∧
    refutes successorNoGround "aufhebung-der-gemeinschaft-jederzeit-verlangen" ∧
    supports successorWithGround "aufhebung-aus-wichtigem-grund-trotz-ausschluss" ∧
    supports creditorFinalTitle "pfaendungsglaeubiger-kann-aufhebung-ohne-ruecksicht-auf-ausschluss-verlangen" ∧
    refutes creditorFinalTitle "aufhebung-der-gemeinschaft-jederzeit-verlangen" ∧
    supports creditorCoparticipant "pfaendungsglaeubiger-kann-aufhebung-ohne-ruecksicht-auf-ausschluss-verlangen" ∧
    refutes creditorProvisionalTitle "pfaendungsglaeubiger-kann-aufhebung-ohne-ruecksicht-auf-ausschluss-verlangen" ∧
    refutes demandAnyTime "pfaendungsglaeubiger-kann-aufhebung-ohne-ruecksicht-auf-ausschluss-verlangen" := by
  decide

/-! ## §§ 752–754 -/

private def method (community : Community) (kind : ObjectKind) (divisible : Evidence) : PartitionMethod :=
  { community := community, kind := kind, partitionDue := .yes, divisibleInKindWithoutLoss := divisible,
    saleToThirdPartyBarred := .no, asOf := 50 }

def wineInKind := ({ method wine .movable .yes with partsEqual := .yes }).rules
def wineUnequalParts := ({ method wine .movable .yes with partsEqual := .no }).rules
def houseAuction := (method house .land .no).rules
def boatSale := (method boat .movable .no).rules
def boatInternalOnly := ({ method boat .movable .no with saleToThirdPartyBarred := .yes }).rules
def boatRepeatFailed := ({ method boat .movable .no with
  firstSaleFailed := .yes, repeatRequestedBy := some "Emil", repeatedSaleFailed := .yes }).rules
def boatRepeatSucceeded := ({ method boat .movable .no with
  firstSaleFailed := .yes, repeatRequestedBy := some "Emil", repeatedSaleFailed := .no }).rules
def claimCollectible := ({ method receivable .claim .no with claimCollectible := .yes }).rules
def claimNotYetDue := ({ method receivable .claim .no with claimCollectible := .no }).rules

theorem division_in_kind_precedes_sale_and_lots_need_equal_parts :
    supports wineInKind "aufhebung-durch-teilung-in-natur" ∧
    supports wineInKind "gleiche-teile-werden-durch-das-los-verteilt" ∧
    refutes wineInKind "verkauf-nach-pfandverkaufsrecht-und-teilung-des-erloeses" ∧
    supports wineUnequalParts "aufhebung-durch-teilung-in-natur" ∧
    refutes wineUnequalParts "gleiche-teile-werden-durch-das-los-verteilt" := by
  decide

theorem sale_route_depends_on_object_and_third_party_bar :
    supports houseAuction "grundstueck-durch-zwangsversteigerung-und-teilung-des-erloeses" ∧
    refutes houseAuction "verkauf-nach-pfandverkaufsrecht-und-teilung-des-erloeses" ∧
    supports boatSale "verkauf-nach-pfandverkaufsrecht-und-teilung-des-erloeses" ∧
    refutes boatSale "grundstueck-durch-zwangsversteigerung-und-teilung-des-erloeses" ∧
    supports boatInternalOnly "versteigerung-unter-den-teilhabern" ∧
    refutes boatInternalOnly "verkauf-nach-pfandverkaufsrecht-und-teilung-des-erloeses" := by
  decide

theorem repeated_sale_costs_fall_on_the_requester_only_if_it_fails :
    supports boatRepeatFailed "wiederholung-des-erfolglosen-verkaufs-verlangen" ∧
    supports boatRepeatFailed "kosten-des-misslungenen-wiederholten-versuchs-traegt-der-verlangende" ∧
    supports boatRepeatSucceeded "wiederholung-des-erfolglosen-verkaufs-verlangen" ∧
    refutes boatRepeatSucceeded "kosten-des-misslungenen-wiederholten-versuchs-traegt-der-verlangende" := by
  decide

theorem collectible_claim_is_collected_not_sold :
    refutes claimCollectible "verkauf-der-gemeinschaftlichen-forderung-zulaessig" ∧
    supports claimCollectible "gemeinschaftliche-einziehung-verlangen" ∧
    refutes claimCollectible "verkauf-nach-pfandverkaufsrecht-und-teilung-des-erloeses" ∧
    supports claimNotYetDue "verkauf-der-gemeinschaftlichen-forderung-zulaessig" ∧
    refutes claimNotYetDue "gemeinschaftliche-einziehung-verlangen" := by
  decide

/-! ## §§ 755, 756 -/

private def roofLoan (from748 : Evidence) : JointDebt :=
  { community := houseAfterSale, claimant := "Anna", debt := "Darlehen für die Dachsanierung", atPartition := .yes,
    jointAndSeveralLiability := .yes, arisesFrom748 := from748, specialSuccessor := some "Hanna",
    successorAcquiredShare := .yes, saleRequired := .yes, asOf := 60 }

def jointDebtSettled := (roofLoan .yes).rules
def unrelatedJointDebt := (roofLoan .no).rules
def jointDebtSelfSuccessor := ({ roofLoan .yes with specialSuccessor := some "Anna" }).rules

private def advance (claim : Nat) (based : Evidence := .yes) : ParticipantDebt :=
  { community := house, creditor := "Anna", debtor := "Ben", claimAmount := claim, objectValue := 40000,
    atPartition := .yes, claimBasedOnCommunity := based, saleRequired := .yes, asOf := 60 }

def advanceWithinPortion := (advance 5000).rules
def advanceAbovePortion := (advance 15000).rules
def privateLoan := (advance 5000 .no).rules

theorem joint_debts_from_748_are_paid_out_of_the_common_object :
    supports jointDebtSettled "gesamtschuld-aus-dem-gemeinschaftlichen-gegenstand-berichtigen" ∧
    supports jointDebtSettled "berichtigung-der-gesamtschuld-gegen-sondernachfolger" ∧
    supports jointDebtSettled "verkauf-zur-berichtigung-der-gesamtschuld-nach-753" ∧
    refutes unrelatedJointDebt "gesamtschuld-aus-dem-gemeinschaftlichen-gegenstand-berichtigen" ∧
    refutes jointDebtSelfSuccessor "berichtigung-der-gesamtschuld-gegen-sondernachfolger" := by
  decide

theorem participant_claims_are_paid_from_the_debtor_portion_up_to_its_value :
    (advance 5000).debtorPortion = 10000 ∧ (advance 5000).settlement = 5000 ∧
    (advance 15000).settlement = 10000 ∧
    supports advanceWithinPortion "teilhaberforderung-aus-dem-anteil-des-schuldners-berichtigen" ∧
    supports advanceAbovePortion "teilhaberforderung-aus-dem-anteil-des-schuldners-berichtigen" ∧
    supports advanceWithinPortion "verkauf-zur-berichtigung-der-teilhaberforderung-nach-753" ∧
    refutes privateLoan "teilhaberforderung-aus-dem-anteil-des-schuldners-berichtigen" := by
  decide

/-- Ben hat seinen Anteil an Hanna übertragen; Annas Forderung gegen Ben stammt aus der Gemeinschaft. -/
def houseAfterBenSale : Community := { house with shares := .determined [⟨"Anna", 2⟩, ⟨"Hanna", 1⟩, ⟨"Cem", 1⟩] }

def advanceAgainstSuccessor := ParticipantDebt.rules { advance 5000 with
  community := houseAfterBenSale, specialSuccessor := some "Hanna", successorAcquiredDebtorShare := .yes }
def advanceSuccessorUnproven := ParticipantDebt.rules { advance 5000 with
  community := houseAfterBenSale, specialSuccessor := some "Hanna", successorAcquiredDebtorShare := .no }

theorem participant_claim_reaches_the_special_successor :
    supports advanceAgainstSuccessor "teilhaberforderung-gegen-sondernachfolger" ∧
    supports advanceAgainstSuccessor "teilhaberforderung-aus-dem-anteil-des-schuldners-berichtigen" ∧
    refutes advanceSuccessorUnproven "teilhaberforderung-gegen-sondernachfolger" ∧
    refutes advanceWithinPortion "teilhaberforderung-gegen-sondernachfolger" := by
  decide

/-! ## § 757 -/

private def allotment (warrantor : String) (defect : DefectKind := .material) : Warranty :=
  { community := boat, item := "Segelboot Möwe", allocatee := "Dora", warrantor := warrantor, defect := defect,
    allocatedAtPartition := .yes, asOf := 70 }

def warrantyEmil := [(allotment "Emil").rule]
def warrantyEmilLegal := [(allotment "Emil" .legal).rule]
def warrantyDoraHerself := [(allotment "Dora").rule]
def warrantyNoDefect := [(allotment "Emil" .none).rule]

theorem other_participants_warrant_pro_rata_but_not_the_allocatee :
    supports warrantyEmil "gewaehrleistung-der-uebrigen-teilhaber-zu-ihrem-anteil" ∧
    supports warrantyEmilLegal "gewaehrleistung-der-uebrigen-teilhaber-zu-ihrem-anteil" ∧
    refutes warrantyDoraHerself "gewaehrleistung-der-uebrigen-teilhaber-zu-ihrem-anteil" ∧
    refutes warrantyNoDefect "gewaehrleistung-der-uebrigen-teilhaber-zu-ihrem-anteil" := by
  decide

/-! ## Paket -/

private def demo (id description : String) (findings : List (Branch String)) (asOf : Tick) : PackageCase :=
  ⟨id, description, findings, some asOf, [], []⟩

def package : Package := ⟨"fractional-share-community", "Gemeinschaft nach Bruchteilen (§§ 741–758 BGB)", [
  demo "BRG-741-MITEIGENTUM-ANWENDBAR"
    "Anna (1/2), Ben (1/4) und Cem (1/4) steht das Eigentum an einem Ferienhaus gemeinschaftlich zu; kein Gesetz ordnet etwas anderes an."
    scopeHouse 1,
  demo "BRG-741-ERBENGEMEINSCHAFT-GESAMTHAND"
    "Das Elternhaus gehört einer Erbengemeinschaft; das Gesetz ordnet die Gesamthand an."
    scopeInherited 1,
  demo "BRG-741-REGIME-UNGEKLAERT"
    "Ob sich für die gemeinschaftlich gehaltene Garage aus dem Gesetz etwas anderes ergibt, ist nicht festgestellt."
    scopeUnclear 1,
  demo "BRG-742-ANTEILE-IM-ZWEIFEL-GLEICH"
    "Die Anteile von Dora und Emil am Segelboot lassen sich nicht feststellen; Dora verlangt ihren Anteil an 600 Einheiten Charterertrag."
    scopeBoat 1,
  demo "BRG-743-FRUECHTE-HAELFTIGE-TEILHABERIN"
    "Anna verlangt ihren Anteil an 1.200 Einheiten Mieteinnahmen aus dem Ferienhaus."
    fruitsAnna 2,
  demo "BRG-743-FRUECHTE-VIERTELANTEIL"
    "Ben verlangt seinen Anteil an 1.200 Einheiten Mieteinnahmen aus dem Ferienhaus."
    fruitsBen 2,
  demo "BRG-743-FRUECHTE-NICHT-GLATT-TEILBAR"
    "Ben verlangt seinen Anteil an 1.001 Einheiten Mieteinnahmen; ein Viertel ergibt keine ganze Einheit."
    fruitsRemainder 2,
  demo "BRG-743-FRUECHTE-NICHTTEILHABERIN"
    "Zoe, die nicht Teilhaberin ist, verlangt einen Anteil an den Mieteinnahmen."
    fruitsStranger 2,
  demo "BRG-743-GEBRAUCH-OHNE-BEEINTRAECHTIGUNG"
    "Ben nutzt das Haus im August; der Mitgebrauch von Anna und Cem wird nicht beeinträchtigt."
    useFine 2,
  demo "BRG-743-GEBRAUCH-BEEINTRAECHTIGT-MITGEBRAUCH"
    "Bens Nutzung im August beeinträchtigt den Mitgebrauch der übrigen Teilhaber."
    useImpairing 2,
  demo "BRG-743-BEEINTRAECHTIGUNG-UNGEKLAERT"
    "Ob Bens Nutzung den Mitgebrauch beeinträchtigt, ist nicht festgestellt."
    useUnclear 2,
  demo "BRG-744-NOTWENDIGE-DACHABDICHTUNG"
    "Ben lässt nach einem Sturm das undichte Dach ohne Zustimmung der anderen abdichten; die Maßregel ist zur Erhaltung notwendig."
    emergencyRepair 3,
  demo "BRG-744-FASSADENANSTRICH-GEMEINSAM"
    "Alle drei Teilhaber beschließen einen nicht notwendigen Fassadenanstrich."
    jointRepaint 3,
  demo "BRG-745-MEHRHEIT-NACH-ANTEILEN"
    "Anna und Ben (3/4 der Anteile) beschließen die Vermietung an Feriengäste als ordnungsmäßige Verwaltung."
    majorityAnnaBen 4,
  demo "BRG-745-GENAU-DIE-HAELFTE"
    "Anna stimmt allein mit genau der Hälfte der Anteile für die Vermietung."
    halfAnnaAlone 4,
  demo "BRG-745-KOPFMEHRHEIT-OHNE-ANTEILSMEHRHEIT"
    "Ben und Cem stellen zwei von drei Köpfen, halten aber nur die Hälfte der Anteile."
    headsBenCem 4,
  demo "BRG-745-WESENTLICHE-VERAENDERUNG"
    "Anna und Ben beschließen mit 3/4 eine Maßnahme, die das Haus wesentlich verändert."
    essentialConversion 4,
  demo "BRG-745-NUTZUNGSANTEIL-OHNE-ZUSTIMMUNG"
    "Der Mehrheitsbeschluss beeinträchtigt Cems Bruchteil der Nutzungen; Cem stimmt nicht zu."
    usageShareCut 4,
  demo "BRG-745-NUTZUNGSANTEIL-MIT-ZUSTIMMUNG"
    "Der Beschluss beeinträchtigt Cems Nutzungsanteil; Cem stimmt zu."
    usageShareAgreed 4,
  demo "BRG-745-NUTZUNGSANTEIL-NICHTTEILHABER"
    "Ein in der Liste genannter Nichtteilhaber (Zoe) löst den Schutz des § 745 Abs. 3 S. 2 nicht aus."
    usageShareStranger 4,
  demo "BRG-745-VERLANGEN-BILLIGES-ERMESSEN"
    "Cem verlangt einen Belegungsplan nach Anteilen; Verwaltung und Benutzung sind nicht geregelt und der Plan entspricht billigem Ermessen."
    demandEquitable 4,
  demo "BRG-745-VERLANGEN-BEREITS-GEREGELT"
    "Cem verlangt einen Belegungsplan, obwohl die Benutzung bereits durch Vereinbarung geregelt ist."
    demandAlreadyRegulated 4,
  demo "BRG-745-ERMESSEN-UNGEKLAERT"
    "Ob der verlangte Belegungsplan billigem Ermessen entspricht, ist nicht festgestellt."
    demandDiscretionOpen 4,
  demo "BRG-745-VERLANGEN-WESENTLICHE-VERAENDERUNG"
    "Cem verlangt nach § 745 Abs. 2 eine Maßnahme, die das Haus wesentlich verändert; § 745 Abs. 3 S. 1 sperrt auch das Verlangen."
    demandEssentialChange 4,
  demo "BRG-746-SONDERNACHFOLGERIN-GEBUNDEN"
    "Hanna hat Emils Anteil am Segelboot gekauft; die Teilhaber hatten Verwaltung und Benutzung geregelt."
    successorBound 5,
  demo "BRG-746-KEINE-REGELUNG"
    "Hanna hat Emils Anteil am Segelboot gekauft; eine Regelung über Verwaltung und Benutzung besteht nicht."
    successorNothingArranged 5,
  demo "BRG-747-ANTEIL-VERKAUFT"
    "Ben verfügt allein über seinen eigenen Anteil."
    benSellsShare 6,
  demo "BRG-747-FREMDER-ANTEIL"
    "Ben versucht allein über Cems Anteil zu verfügen."
    benDisposesCemShare 6,
  demo "BRG-747-NICHTTEILHABERIN-ANTEIL"
    "Zoe, die nicht Teilhaberin ist, versucht über Bens Anteil zu verfügen."
    strangerDisposesShare 6,
  demo "BRG-747-GANZES-OHNE-CEM"
    "Anna und Ben verfügen ohne Cem über das ganze Haus."
    wholeWithoutCem 6,
  demo "BRG-747-GANZES-GEMEINSAM"
    "Alle drei Teilhaber verfügen gemeinschaftlich über das ganze Haus."
    wholeByAll 6,
  demo "BRG-748-GRUNDSTEUER-NACH-ANTEIL"
    "Auf das Haus entfallen 800 Einheiten Grundsteuer; Ben hält 1/4."
    propertyTax 7,
  demo "BRG-748-KOSTEN-DER-ALLEINNUTZUNG"
    "Die 800 Einheiten betreffen allein Bens eigene Nutzung."
    soleUseCost 7,
  demo "BRG-749-AUFHEBUNG-JEDERZEIT"
    "Ben verlangt 35 Jahre nach Begründung der Gemeinschaft die Aufhebung; ein Ausschluss ist nicht vereinbart."
    demandAnyTime 40,
  demo "BRG-749-AUSSCHLUSS-OHNE-WICHTIGEN-GRUND"
    "Die Aufhebung ist für immer ausgeschlossen; ein wichtiger Grund liegt nicht vor."
    excludedNoGround 40,
  demo "BRG-749-AUSSCHLUSS-WICHTIGER-GRUND"
    "Die Aufhebung ist für immer ausgeschlossen; ein wichtiger Grund liegt vor."
    excludedWithGround 40,
  demo "BRG-749-WICHTIGER-GRUND-UNGEKLAERT"
    "Die Aufhebung ist für immer ausgeschlossen; ob ein wichtiger Grund vorliegt, ist nicht festgestellt."
    excludedGroundOpen 40,
  demo "BRG-749-KUENDIGUNGSFRIST-WICHTIGER-GRUND"
    "Eine Kündigungsfrist von 6 Zeitmarken läuft seit Marke 36; Ben verlangt bei Marke 40 aus wichtigem Grund die Aufhebung."
    noticeRunningWithGround 40,
  demo "BRG-749-KUENDIGUNGSFRIST-ABGELAUFEN"
    "Die bei Marke 30 erklärte Kündigung mit Frist von 6 Zeitmarken ist bei Marke 40 abgelaufen."
    noticeElapsed 40,
  demo "BRG-749-AUSSCHLUSS-AUF-ZEIT-ABGELAUFEN"
    "Der Ausschluss galt bis Marke 30; Ben verlangt bei Marke 40 die Aufhebung."
    temporaryExpired 40,
  demo "BRG-749-KLAUSEL-GEGEN-WICHTIGEN-GRUND"
    "Die Vereinbarung schließt die Aufhebung auch bei wichtigem Grund aus; ein wichtiger Grund liegt vor."
    clauseAgainstGround 40,
  demo "BRG-750-TOD-BEENDET-AUSSCHLUSS-AUF-ZEIT"
    "Die Aufhebung ist bis Marke 100 ausgeschlossen; ein Teilhaber stirbt bei Marke 20; ein abweichender Wille ist nicht festgestellt."
    deathEndsTemporary 40,
  demo "BRG-750-TOD-NACH-ABLAUF"
    "Der Ausschluss galt bis Marke 30 und war vor dem Tod bei Marke 35 bereits durch Zeitablauf beendet."
    deathAfterTemporaryExpired 40,
  demo "BRG-750-ABWEICHENDER-WILLE"
    "Wie zuvor, aber die Teilhaber wollten den Ausschluss ausdrücklich über den Tod hinaus."
    deathContraryIntent 40,
  demo "BRG-750-AUSSCHLUSS-FUER-IMMER-UND-TOD"
    "Die Aufhebung ist für immer ausgeschlossen; ein Teilhaber stirbt."
    deathPermanent 40,
  demo "BRG-751-SONDERNACHFOLGERIN-OHNE-GRUND"
    "Hanna erwarb Emils Anteil am Segelboot; die Aufhebung ist für immer ausgeschlossen; ein wichtiger Grund fehlt."
    successorNoGround 40,
  demo "BRG-751-SONDERNACHFOLGERIN-WICHTIGER-GRUND"
    "Hanna erwarb Emils Anteil am Segelboot; die Aufhebung ist für immer ausgeschlossen; ein wichtiger Grund liegt vor."
    successorWithGround 40,
  demo "BRG-751-PFAENDUNG-ENDGUELTIGER-TITEL"
    "Die Sparkasse hat Bens Anteil aufgrund eines nicht bloß vorläufig vollstreckbaren Titels gepfändet; die Aufhebung ist ausgeschlossen."
    creditorFinalTitle 40,
  demo "BRG-751-PFAENDUNG-DURCH-MITTEILHABERIN"
    "Anna hat als Gläubigerin den Anteil ihres Mitteilhabers Ben aufgrund eines endgültigen Titels gepfändet; der Aufhebungsausschluss hindert sie nicht."
    creditorCoparticipant 40,
  demo "BRG-751-PFAENDUNG-VORLAEUFIGER-TITEL"
    "Die Sparkasse hat Bens Anteil aufgrund eines bloß vorläufig vollstreckbaren Titels gepfändet."
    creditorProvisionalTitle 40,
  demo "BRG-758-NICHTTEILHABERIN-AUFHEBUNG"
    "Zoe, die nicht Teilhaberin ist, verlangt die Aufhebung der Gemeinschaft; ihr steht kein unverjährbarer Aufhebungsanspruch zu."
    strangerPartitionDemand 40,
  demo "BRG-752-WEIN-IN-NATUR-UND-LOS"
    "400 gleichartige Flaschen werden in zwei gleiche Teile zerlegt."
    wineInKind 50,
  demo "BRG-752-UNGLEICHE-TEILE"
    "Die Flaschen lassen sich in Natur teilen, die Teile sind aber nicht gleich."
    wineUnequalParts 50,
  demo "BRG-753-GRUNDSTUECK-ZWANGSVERSTEIGERUNG"
    "Das Ferienhaus lässt sich nicht in Natur teilen."
    houseAuction 50,
  demo "BRG-753-BOOT-PFANDVERKAUF"
    "Das Segelboot lässt sich nicht in Natur teilen; die Veräußerung an Dritte ist statthaft."
    boatSale 50,
  demo "BRG-753-DRITTVERAEUSSERUNG-UNSTATTHAFT"
    "Die Veräußerung des Segelboots an einen Dritten ist unstatthaft."
    boatInternalOnly 50,
  demo "BRG-753-WIEDERHOLUNG-MISSLUNGEN"
    "Der Verkaufsversuch scheitert; Emil verlangt die Wiederholung, die ebenfalls misslingt."
    boatRepeatFailed 50,
  demo "BRG-753-WIEDERHOLUNG-ERFOLGREICH"
    "Der Verkaufsversuch scheitert; Emil verlangt die Wiederholung, die gelingt."
    boatRepeatSucceeded 50,
  demo "BRG-754-FORDERUNG-EINZIEHBAR"
    "Die gemeinschaftliche Kaufpreisforderung ist fällig und kann eingezogen werden."
    claimCollectible 50,
  demo "BRG-754-FORDERUNG-NOCH-NICHT-EINZIEHBAR"
    "Die gemeinschaftliche Kaufpreisforderung kann noch nicht eingezogen werden."
    claimNotYetDue 50,
  demo "BRG-755-DACHDARLEHEN-AUS-GEGENSTAND"
    "Die Teilhaber haften gesamtschuldnerisch für ein Darlehen zur Dachsanierung; Anna verlangt bei der Aufhebung Berichtigung aus dem Haus, auch gegenüber Hanna."
    jointDebtSettled 60,
  demo "BRG-755-SCHULD-OHNE-748-BEZUG"
    "Die Gesamtschuld steht in keinem Zusammenhang mit Lasten oder Kosten nach § 748."
    unrelatedJointDebt 60,
  demo "BRG-755-SONDERNACHFOLGER-SELBST"
    "Anna macht die Berichtigung nach § 755 Abs. 2 gegen sich selbst als Sondernachfolgerin geltend."
    jointDebtSelfSuccessor 60,
  demo "BRG-756-VORSCHUSS-INNERHALB-DES-ANTEILS"
    "Anna hat für Ben Hauskosten von 5.000 Einheiten vorgestreckt; Bens Viertel am Wert von 40.000 Einheiten beträgt 10.000."
    advanceWithinPortion 60,
  demo "BRG-756-FORDERUNG-UEBERSTEIGT-ANTEIL"
    "Annas Forderung von 15.000 Einheiten übersteigt Bens Teil von 10.000 Einheiten."
    advanceAbovePortion 60,
  demo "BRG-756-PRIVATDARLEHEN"
    "Annas Forderung gegen Ben gründet sich nicht auf die Gemeinschaft."
    privateLoan 60,
  demo "BRG-756-GEGEN-SONDERNACHFOLGERIN"
    "Ben hat seinen Anteil an Hanna übertragen; Anna macht ihre Forderung aus der Gemeinschaft bei der Aufhebung gegen Hanna geltend."
    advanceAgainstSuccessor 60,
  demo "BRG-756-SONDERNACHFOLGE-NICHT-BELEGT"
    "Hanna hält den früheren Anteil Bens; der Erwerb durch Sondernachfolge ist ausdrücklich verneint."
    advanceSuccessorUnproven 60,
  demo "BRG-757-SACHMANGEL-NACH-ZUTEILUNG"
    "Das Segelboot wird Dora zugeteilt und hat einen Sachmangel; Emil haftet zu seinem Anteil."
    warrantyEmil 70,
  demo "BRG-757-RECHTSMANGEL-NACH-ZUTEILUNG"
    "Das Segelboot wird Dora zugeteilt und ist mit einem Rechtsmangel behaftet; Emil haftet zu seinem Anteil."
    warrantyEmilLegal 70,
  demo "BRG-757-ZUTEILUNGSEMPFAENGERIN-SELBST"
    "Dora soll sich selbst für den Mangel des ihr zugeteilten Boots Gewähr leisten."
    warrantyDoraHerself 70,
  demo "BRG-757-KEIN-MANGEL"
    "Das zugeteilte Boot ist mangelfrei."
    warrantyNoDefect 70
]⟩

end GermanLegalLean.BGB.FractionalShareCommunityCases
