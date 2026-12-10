import GermanLegalLean.Statutes.BGB.Package

/-!
# Gemeinschaft nach Bruchteilen (§§ 741–758 BGB)

Anteile werden als ganze Einheiten über einem gemeinsamen Nenner erfasst: Ein Anteil von 1/4 bei
einer Gesamtsumme von 4 Einheiten hat `units := 1`. Daraus berechnet das Paket die Anteilsquote
für Früchte (§ 743 Abs. 1), Lasten und Kosten (§ 748), die Stimmenmehrheit (§ 745 Abs. 1 S. 2)
und die Berichtigung einer Teilhaberforderung (§ 756).

Unbestimmte Rechtsbegriffe bleiben ausdrückliche Fallfeststellungen: ordnungsmäßige Verwaltung,
billiges Ermessen, wesentliche Veränderung, Beeinträchtigung des Mitgebrauchs, notwendige
Erhaltungsmaßregel, wichtiger Grund, Teilbarkeit in Natur ohne Wertminderung und die
Unstatthaftigkeit einer Veräußerung an Dritte. Ein unbekannter Befund lässt die Ableitung offen.
-/

namespace GermanLegalLean.BGB.FractionalShareCommunity

abbrev scopeSource := "bgb.741.1.rules-on-fractional-community-apply-to-jointly-held-right"
abbrev equalSharesSource := "bgb.742.1.equal-shares-in-doubt"
abbrev fruitSource := "bgb.743.1.1.fruits-in-proportion-to-share"
abbrev useSource := "bgb.743.2.1.use-without-impairing-co-use"
abbrev jointAdministrationSource := "bgb.744.1.1.administration-belongs-to-participants-jointly"
abbrev preservationSource := "bgb.744.2.1.necessary-preservation-measure-without-consent"
abbrev majoritySource := "bgb.745.1.1.majority-resolution-on-proper-administration-and-use"
abbrev shareWeightSource := "bgb.745.1.2.majority-counted-by-share-size"
abbrev equitableDemandSource := "bgb.745.2.1.demand-for-equitable-administration-and-use"
abbrev essentialChangeSource := "bgb.745.3.1.no-essential-change-by-resolution-or-demand"
abbrev usageShareSource := "bgb.745.3.2.usage-share-not-impaired-without-consent"
abbrev successorAdministrationSource := "bgb.746.1.administration-arrangement-binds-special-successor"
abbrev shareDispositionSource := "bgb.747.1.disposition-over-own-share"
abbrev wholeDispositionSource := "bgb.747.2.disposition-over-whole-object-only-jointly"
abbrev burdenSource := "bgb.748.1.burdens-and-costs-in-proportion-to-share"
abbrev partitionSource := "bgb.749.1.1.partition-demand-at-any-time"
abbrev importantGroundSource := "bgb.749.2.1.partition-despite-agreed-exclusion-for-important-ground"
abbrev noticeSource := "bgb.749.2.2.partition-without-agreed-notice-for-important-ground"
abbrev contraryAgreementSource := "bgb.749.3.1.agreement-contrary-to-partition-rules-void"
abbrev deathSource := "bgb.750.1.temporary-exclusion-lapses-on-death-in-doubt"
abbrev successorExclusionSource := "bgb.751.1.exclusion-or-notice-binds-special-successor"
abbrev creditorSource := "bgb.751.2.attaching-creditor-may-demand-partition"
abbrev naturalDivisionSource := "bgb.752.1.partition-by-division-in-kind"
abbrev lotSource := "bgb.752.2.equal-parts-allocated-by-lot"
abbrev saleSource := "bgb.753.1.1.partition-by-sale-and-division-of-proceeds"
abbrev internalAuctionSource := "bgb.753.1.2.auction-among-participants-if-third-party-sale-barred"
abbrev repeatSaleSource := "bgb.753.2.1.repeat-failed-sale-and-cost-risk"
abbrev claimSaleSource := "bgb.754.1.sale-of-common-claim-only-before-collectible"
abbrev collectionSource := "bgb.754.2.demand-joint-collection"
abbrev jointDebtSource := "bgb.755.1.1.joint-debt-settled-from-common-object"
abbrev jointDebtSuccessorSource := "bgb.755.2.1.joint-debt-claim-against-special-successor"
abbrev jointDebtSaleSource := "bgb.755.3.1.sale-for-joint-debt-under-753"
abbrev participantDebtSource := "bgb.756.1.participant-claim-settled-from-debtor-portion"
abbrev participantDebtReferenceSource := "bgb.756.2.participant-claim-applies-755-2-and-3"
abbrev warrantySource := "bgb.757.1.pro-rata-warranty-like-seller-on-allocation"
abbrev imprescriptibleSource := "bgb.758.1.partition-claim-not-subject-to-limitation"

private def fact (source label : String) (value : Evidence) : Guard := .fact label value [source]
private def gap (source label : String) : Guard := fact source label .unknown
private def emit (id subject outcome : String) (sources : List String) (guard : Guard)
    (eventAt : Option Tick := none) : Branch String := ⟨id, sources, subject, outcome, guard, eventAt⟩

/-- Ein Teilhaber mit seinem Anteil in ganzen Einheiten über dem gemeinsamen Nenner der Gemeinschaft. -/
structure Participant where
  name : String
  units : Nat
  deriving Repr

/-- `determined` enthält festgestellte Anteile. `inDoubt` erfasst, dass sich die Größe der Anteile
    nicht feststellen lässt; § 742 ordnet dann gleiche Anteile zu. -/
inductive ShareRecord where
  | determined (participants : List Participant)
  | inDoubt (names : List String)
  deriving Repr

def ShareRecord.participants : ShareRecord → List Participant
  | .determined participants => participants
  | .inDoubt names => names.map fun name => ⟨name, 1⟩

def ShareRecord.isInDoubt : ShareRecord → Bool
  | .inDoubt _ => true
  | .determined _ => false

structure Community where
  object : String
  shares : ShareRecord
  /-- § 741: Das Recht steht den Teilhabern gemeinschaftlich zu. -/
  jointlyHeld : Evidence := .unknown
  /-- § 741: Aus dem Gesetz ergibt sich nichts anderes, etwa eine Gesamthand. -/
  noDivergentStatute : Evidence := .unknown
  deriving Repr

def distinctNames (names : List String) : Bool :=
  names.all fun name => (names.filter (· == name)).length == 1

namespace Community

def participants (c : Community) : List Participant := c.shares.participants

def names (c : Community) : List String := c.participants.map (·.name)

def total (c : Community) : Nat := (c.participants.map (·.units)).foldl (· + ·) 0

def unitsFor (c : Community) (group : List String) : Nat :=
  ((c.participants.filter fun p => group.contains p.name).map (·.units)).foldl (· + ·) 0

def unitsOf (c : Community) (name : String) : Nat := c.unitsFor [name]

def includes (c : Community) (name : String) : Bool := c.names.contains name

/-- Alle Teilhaber gehören zur angegebenen Gruppe. -/
def allAmong (c : Community) (group : List String) : Bool := c.participants.all fun p => group.contains p.name

def wellFormed (c : Community) : Bool :=
  !c.object.isEmpty && 2 ≤ c.participants.length && distinctNames c.names &&
    c.participants.all fun p => !p.name.isEmpty && 0 < p.units

def quota (c : Community) (name : String) : String := s!"{c.unitsOf name}/{c.total}"

/-- § 741: Anwendungsbereich der §§ 742–758. -/
def scope (c : Community) : Guard := .all [
  .check "Gegenstand und mindestens zwei eindeutig bezeichnete Teilhaber mit positiven Anteilen sind erfasst"
    c.wellFormed,
  fact scopeSource "Das Recht steht den Teilhabern gemeinschaftlich zu" c.jointlyHeld,
  fact scopeSource "Aus dem Gesetz ergibt sich für diese Gemeinschaft nichts anderes" c.noDivergentStatute]

/-- Quellen, die bei einer anteilsabhängigen Rechtsfolge zusätzlich gelten: Bei ungeklärten Anteilen
    rechnet das Paket nach § 742 mit gleichen Anteilen. -/
def shareSources (c : Community) : List String := if c.shares.isInDoubt then [equalSharesSource] else []

def scopeRule (c : Community) (asOf : Tick) : Branch String :=
  emit "vorschriften-ueber-die-bruchteilsgemeinschaft-anwendbar" c.object
    "Auf das gemeinschaftlich zustehende Recht finden die §§ 742 bis 758 Anwendung."
    [scopeSource] c.scope (some asOf)

/-- § 742: Gleiche Anteile im Zweifel. -/
def equalSharesRule (c : Community) (asOf : Tick) : Branch String :=
  emit "gleiche-anteile-im-zweifel" c.object
    "Im Zweifel stehen den Teilhabern gleiche Anteile zu."
    [equalSharesSource]
    (.all [c.scope, .check "Die Größe der Anteile ist nicht anderweitig festgestellt" c.shares.isInDoubt])
    (some asOf)

end Community

/-- Der einem Anteil entsprechende Bruchteil eines Betrags in ganzen Einheiten. -/
def proportional (amount units total : Nat) : Nat := amount * units / total

/-- Der anteilige Betrag ist ohne Rundung in ganzen Einheiten darstellbar. -/
def exactlyDivisible (amount units total : Nat) : Bool := 0 < total && (amount * units) % total == 0

private def divisibilityGuard (source : String) (amount units total : Nat) : Guard :=
  if exactlyDivisible amount units total then .top
  else gap source "Aufteilung eines Betrags, der sich nicht ohne Rundung in ganze anteilige Einheiten teilen lässt"

/-! ## § 743 Früchte und Gebrauch -/

structure FruitClaim where
  community : Community
  claimant : String
  /-- Bezifferte Früchte in ganzen Einheiten, etwa Cent. -/
  fruits : Nat
  fruitsOfCommonObject : Evidence := .unknown
  asOf : Tick
  deriving Repr

def FruitClaim.share (r : FruitClaim) : Nat :=
  proportional r.fruits (r.community.unitsOf r.claimant) r.community.total

def FruitClaim.rule (r : FruitClaim) : Branch String :=
  let c := r.community
  emit "fruechteanteil-nach-anteil" (c.object ++ " / " ++ r.claimant)
    s!"Dem Teilhaber gebühren {r.share} von {r.fruits} Einheiten der Früchte (Anteil {c.quota r.claimant})."
    ([fruitSource] ++ c.shareSources)
    (.all [c.scope, .check "Der Anspruchsteller ist Teilhaber" (c.includes r.claimant),
      fact fruitSource "Die bezifferten Früchte stammen aus dem gemeinschaftlichen Gegenstand" r.fruitsOfCommonObject,
      divisibilityGuard fruitSource r.fruits (c.unitsOf r.claimant) c.total])
    (some r.asOf)

structure UseClaim where
  community : Community
  user : String
  use : String
  impairsCoUse : Evidence := .unknown
  asOf : Tick
  deriving Repr

def UseClaim.rule (r : UseClaim) : Branch String :=
  let c := r.community
  emit "gebrauch-ohne-beeintraechtigung-des-mitgebrauchs" (c.object ++ " / " ++ r.user ++ " / " ++ r.use)
    "Der Teilhaber ist zu diesem Gebrauch des gemeinschaftlichen Gegenstands befugt."
    [useSource]
    (.all [c.scope, .check "Der Nutzende ist Teilhaber" (c.includes r.user),
      .deny (fact useSource "Der Gebrauch beeinträchtigt den Mitgebrauch der übrigen Teilhaber" r.impairsCoUse)])
    (some r.asOf)

/-! ## § 744 Gemeinschaftliche Verwaltung und Notverwaltung -/

structure AdministrationMeasure where
  community : Community
  actor : String
  measure : String
  consenting : List String := []
  necessaryForPreservation : Evidence := .unknown
  asOf : Tick
  deriving Repr

def AdministrationMeasure.preservation (r : AdministrationMeasure) : Guard :=
  .all [r.community.scope, .check "Der Handelnde ist Teilhaber" (r.community.includes r.actor),
    fact preservationSource "Die Maßregel ist zur Erhaltung des Gegenstands notwendig" r.necessaryForPreservation]

def AdministrationMeasure.rules (r : AdministrationMeasure) : List (Branch String) :=
  let c := r.community
  let subject := c.object ++ " / " ++ r.measure
  [emit "verwaltung-durch-alle-teilhaber-gemeinschaftlich" subject
    "Die Verwaltungsmaßnahme ist von allen Teilhabern gemeinschaftlich getroffen."
    [jointAdministrationSource]
    (.all [c.scope, .check "Alle Teilhaber haben der Maßnahme zugestimmt" (c.allAmong r.consenting)]) (some r.asOf),
   emit "notwendige-erhaltungsmassregel-ohne-zustimmung" (subject ++ " / " ++ r.actor)
    "Der Teilhaber darf die notwendige Erhaltungsmaßregel ohne Zustimmung der anderen Teilhaber treffen."
    [preservationSource] r.preservation (some r.asOf),
   emit "einwilligung-zur-erhaltungsmassregel-im-voraus-verlangen" (subject ++ " / " ++ r.actor)
    "Der Teilhaber kann verlangen, dass die anderen Teilhaber ihre Einwilligung zu der Maßregel im Voraus erteilen."
    [preservationSource] r.preservation (some r.asOf)]

/-! ## § 745 Mehrheitsbeschluss und Verwaltungsverlangen -/

structure Resolution where
  community : Community
  measure : String
  /-- Zustimmende Teilhaber. Eine Zustimmung gilt zugleich als Zustimmung im Sinne von § 745 Abs. 3 S. 2. -/
  votesFor : List String
  properAndMatchingNature : Evidence := .unknown
  essentialChange : Evidence := .unknown
  /-- Teilhaber, deren Recht auf den anteiligen Bruchteil der Nutzungen der Beschluss beeinträchtigt. -/
  usageShareImpaired : List String := []
  asOf : Tick
  deriving Repr

def Resolution.yesUnits (r : Resolution) : Nat := r.community.unitsFor r.votesFor

/-- § 745 Abs. 1 S. 2: Mehrheit nach der Größe der Anteile, also mehr als die Hälfte aller Einheiten. -/
def Resolution.majority (r : Resolution) : Bool := r.community.total < 2 * r.yesUnits

def Resolution.impairedParticipants (r : Resolution) : List String :=
  r.usageShareImpaired.filter r.community.includes

def Resolution.impairedConsented (r : Resolution) : Bool :=
  r.impairedParticipants.all r.votesFor.contains

def Resolution.rules (r : Resolution) : List (Branch String) :=
  let c := r.community
  let subject := c.object ++ " / " ++ r.measure
  [emit "mehrheitsbeschluss-ueber-ordnungsmaessige-verwaltung" subject
    s!"Die Maßnahme ist mit {r.yesUnits} von {c.total} Anteilseinheiten wirksam beschlossen."
    ([majoritySource, shareWeightSource, essentialChangeSource, usageShareSource] ++ c.shareSources)
    (.all [c.scope,
      .check "Die zustimmenden Teilhaber halten mehr als die Hälfte der Anteile" r.majority,
      fact majoritySource "Die Maßnahme ist eine der Beschaffenheit des Gegenstands entsprechende ordnungsmäßige Verwaltung und Benutzung"
        r.properAndMatchingNature,
      .deny (fact essentialChangeSource "Die Maßnahme verändert den Gegenstand wesentlich" r.essentialChange),
      .check "Jeder in seinem Nutzungsanteil beeinträchtigte Teilhaber hat zugestimmt" r.impairedConsented])
    (some r.asOf),
   emit "wesentliche-veraenderung-nicht-beschliessbar" subject
    "Die wesentliche Veränderung des Gegenstands kann nicht beschlossen werden."
    [essentialChangeSource]
    (.all [c.scope, fact essentialChangeSource "Die Maßnahme verändert den Gegenstand wesentlich" r.essentialChange])
    (some r.asOf),
   emit "nutzungsanteil-nicht-ohne-zustimmung-beeintraechtigt" subject
    "Der Beschluss kann das Recht der nicht zustimmenden Teilhaber auf ihren Bruchteil der Nutzungen nicht beeinträchtigen."
    [usageShareSource]
    (.all [c.scope,
      .check "Der Beschluss beeinträchtigt den Nutzungsanteil mindestens eines nicht zustimmenden Teilhabers"
        (!r.impairedParticipants.isEmpty && !r.impairedConsented)])
    (some r.asOf)]

structure AdministrationDemand where
  community : Community
  claimant : String
  measure : String
  regulatedByAgreementOrResolution : Evidence := .unknown
  /-- Billiges Ermessen bleibt eine Feststellung im Einzelfall. -/
  equitableInInterestOfAll : Evidence := .unknown
  essentialChange : Evidence := .unknown
  impairsUsageShareWithoutConsent : Evidence := .unknown
  asOf : Tick
  deriving Repr

def AdministrationDemand.rule (r : AdministrationDemand) : Branch String :=
  let c := r.community
  emit "verwaltung-nach-billigem-ermessen-verlangen" (c.object ++ " / " ++ r.measure ++ " / " ++ r.claimant)
    "Der Teilhaber kann diese Verwaltung und Benutzung verlangen."
    [equitableDemandSource, essentialChangeSource, usageShareSource]
    (.all [c.scope, .check "Der Verlangende ist Teilhaber" (c.includes r.claimant),
      .deny (fact equitableDemandSource "Verwaltung und Benutzung sind durch Vereinbarung oder Mehrheitsbeschluss geregelt"
        r.regulatedByAgreementOrResolution),
      fact equitableDemandSource "Die verlangte Verwaltung und Benutzung entspricht nach billigem Ermessen dem Interesse aller Teilhaber"
        r.equitableInInterestOfAll,
      .deny (fact essentialChangeSource "Die verlangte Maßnahme verändert den Gegenstand wesentlich" r.essentialChange),
      .deny (fact usageShareSource "Die verlangte Maßnahme beeinträchtigt einen Nutzungsanteil ohne Zustimmung des Betroffenen"
        r.impairsUsageShareWithoutConsent)])
    (some r.asOf)

/-! ## § 746 Wirkung gegen Sondernachfolger -/

structure SuccessorBinding where
  community : Community
  predecessor : String
  successor : String
  arrangementMade : Evidence := .unknown
  acquiredBySpecialSuccession : Evidence := .unknown
  asOf : Tick
  deriving Repr

def SuccessorBinding.rule (r : SuccessorBinding) : Branch String :=
  let c := r.community
  emit "verwaltungsregelung-wirkt-fuer-und-gegen-sondernachfolger" (c.object ++ " / " ++ r.successor)
    "Die Regelung über Verwaltung und Benutzung wirkt für und gegen den Sondernachfolger."
    [successorAdministrationSource]
    (.all [c.scope, .check "Der Nachfolger ist Teilhaber und vom bisherigen Teilhaber verschieden"
        (c.includes r.successor && !r.predecessor.isEmpty && r.predecessor != r.successor),
      fact successorAdministrationSource "Die Teilhaber haben die Verwaltung und Benutzung geregelt" r.arrangementMade,
      fact successorAdministrationSource "Der Nachfolger hat den Anteil durch Sondernachfolge erworben"
        r.acquiredBySpecialSuccession])
    (some r.asOf)

/-! ## § 747 Verfügungen -/

inductive DispositionTarget where
  | shareOf (owner : String)
  | wholeObject
  deriving Repr, BEq

structure Disposition where
  community : Community
  disposers : List String
  target : DispositionTarget
  asOf : Tick
  deriving Repr

def Disposition.ownShareRule (r : Disposition) : Branch String :=
  let c := r.community
  let owner := match r.target with | .shareOf who => who | .wholeObject => ""
  let subject := if owner.isEmpty then c.object ++ " / Anteil" else c.object ++ " / Anteil " ++ owner
  emit "verfuegung-ueber-den-eigenen-anteil" subject
    "Der Teilhaber kann über seinen Anteil verfügen."
    [shareDispositionSource]
    (.all [c.scope, .check "Der verfügende Teilhaber verfügt über seinen eigenen Anteil"
      (r.target == .shareOf owner && c.includes owner && r.disposers == [owner])])
    (some r.asOf)

def Disposition.wholeObjectRule (r : Disposition) : Branch String :=
  let c := r.community
  emit "verfuegung-ueber-den-gegenstand-im-ganzen-nur-gemeinschaftlich" (c.object ++ " / im Ganzen")
    "Die Verfügung über den gemeinschaftlichen Gegenstand im Ganzen ist von allen Teilhabern gemeinschaftlich getroffen."
    [wholeDispositionSource]
    (.all [c.scope, .check "Die Verfügung betrifft den Gegenstand im Ganzen" (r.target == .wholeObject),
      .check "Alle Teilhaber verfügen gemeinschaftlich" (c.allAmong r.disposers)])
    (some r.asOf)

def Disposition.rules (r : Disposition) : List (Branch String) :=
  match r.target with
  | .shareOf _ => [r.ownShareRule]
  | .wholeObject => [r.wholeObjectRule]

/-! ## § 748 Lasten und Kosten -/

inductive CostKind where
  | burden | preservation | administration | jointUse | soleUse
  deriving Repr, BEq

structure CostShare where
  community : Community
  participant : String
  amount : Nat
  kind : CostKind
  attributableToCommonObject : Evidence := .unknown
  asOf : Tick
  deriving Repr

def CostShare.share (r : CostShare) : Nat :=
  proportional r.amount (r.community.unitsOf r.participant) r.community.total

def CostShare.rule (r : CostShare) : Branch String :=
  let c := r.community
  emit "lasten-und-kosten-nach-dem-verhaeltnis-des-anteils" (c.object ++ " / " ++ r.participant)
    s!"Der Teilhaber hat im Verhältnis zu den anderen Teilhabern {r.share} von {r.amount} Einheiten zu tragen (Anteil {c.quota r.participant})."
    ([burdenSource] ++ c.shareSources)
    (.all [c.scope, .check "Der Verpflichtete ist Teilhaber" (c.includes r.participant),
      .check "Es handelt sich um Lasten oder Kosten der Erhaltung, der Verwaltung oder einer gemeinschaftlichen Benutzung"
        (r.kind != .soleUse),
      fact burdenSource "Lasten oder Kosten betreffen den gemeinschaftlichen Gegenstand" r.attributableToCommonObject,
      divisibilityGuard burdenSource r.amount (c.unitsOf r.participant) c.total])
    (some r.asOf)

/-! ## §§ 749–751, 758 Aufhebungsanspruch -/

inductive Exclusion where
  | none
  | permanent
  | temporary (untilTick : Tick)
  | noticePeriod (period : Nat) (noticeGivenAt : Option Tick)
  deriving Repr

def Exclusion.isAgreed : Exclusion → Bool
  | .none => false
  | _ => true

def Exclusion.isExclusion : Exclusion → Bool
  | .permanent | .temporary _ => true
  | _ => false

def Exclusion.isNoticePeriod : Exclusion → Bool
  | .noticePeriod .. => true
  | _ => false

def Exclusion.isTemporary : Exclusion → Bool
  | .temporary _ => true
  | _ => false

inductive Claimant where
  | participant (name : String)
  | attachingCreditor (creditor debtor : String)
  deriving Repr

structure PartitionDemand where
  community : Community
  claimant : Claimant
  demandAt : Tick
  exclusion : Exclusion := .none
  /-- Wichtiger Grund nach § 749 Abs. 2 bleibt eine Feststellung im Einzelfall. -/
  importantGround : Evidence := .unknown
  /-- Die Vereinbarung soll die Aufhebung auch bei wichtigem Grund ausschließen oder beschränken. -/
  clauseExcludesImportantGround : Bool := false
  participantDiedAt : Option Tick := none
  /-- Für § 750 genügt nur ein festgestellter abweichender Wille, um die Zweifelsregel zu verdrängen. -/
  contraryIntentOnDeath : Evidence := .unknown
  claimantIsSpecialSuccessor : Bool := false
  attachment : Evidence := .unknown
  titleOnlyProvisionallyEnforceable : Evidence := .unknown
  /-- Seit Entstehung des Aufhebungsanspruchs verstrichene Jahre; nach § 758 ohne Bedeutung. -/
  yearsSinceClaimArose : Nat := 0
  deriving Repr

namespace PartitionDemand

/-- § 750: Ein Ausschluss auf Zeit tritt im Zweifel mit dem Tod eines Teilhabers außer Kraft,
    sofern der Tod vor Ablauf der vereinbarten Zeit eintritt. -/
def lapsedByDeath (r : PartitionDemand) : Bool :=
  match r.exclusion, r.participantDiedAt with
  | .temporary untilTick, some died => died < untilTick && died ≤ r.demandAt && r.contraryIntentOnDeath != .yes
  | _, _ => false

def exclusionInForce (r : PartitionDemand) : Bool :=
  match r.exclusion with
  | .none => false
  | .permanent => true
  | .temporary untilTick => r.demandAt < untilTick && !r.lapsedByDeath
  | .noticePeriod period noticeGivenAt =>
    match noticeGivenAt with
    | some given => r.demandAt < given + period
    | none => true

def participantGuard (r : PartitionDemand) : Guard :=
  match r.claimant with
  | .participant name => .check "Der Anspruchsteller ist Teilhaber" (r.community.includes name)
  | .attachingCreditor .. => .check "Der Anspruchsteller ist Teilhaber" false

def claimantLabel (r : PartitionDemand) : String :=
  match r.claimant with
  | .participant name => name
  | .attachingCreditor creditor _ => creditor

def successorSources (r : PartitionDemand) : List String :=
  if r.claimantIsSpecialSuccessor then [successorExclusionSource] else []

def creditorGuard (r : PartitionDemand) : Guard :=
  match r.claimant with
  | .participant _ => .check "Der Anspruchsteller ist Pfändungsgläubiger eines Teilhabers" false
  | .attachingCreditor creditor debtor => .all [
    .check "Der Gläubiger ist bezeichnet, vom Schuldner verschieden und der Schuldner ist Teilhaber"
      (!creditor.isEmpty && r.community.includes debtor && creditor != debtor),
    fact creditorSource "Der Gläubiger hat die Pfändung des Anteils dieses Teilhabers erwirkt" r.attachment,
    .deny (fact creditorSource "Der Schuldtitel ist bloß vorläufig vollstreckbar" r.titleOnlyProvisionallyEnforceable)]

def rules (r : PartitionDemand) : List (Branch String) :=
  let c := r.community
  let subject := c.object ++ " / " ++ r.claimantLabel
  let time := some r.demandAt
  let deathConfirmed : Evidence := if r.contraryIntentOnDeath == .yes then .yes else .no
  [emit "aufhebung-der-gemeinschaft-jederzeit-verlangen" subject
    "Der Teilhaber kann die Aufhebung der Gemeinschaft verlangen. Keine Ausschlussvereinbarung und keine Kündigungsfrist steht entgegen."
    ([partitionSource] ++ (if r.lapsedByDeath then [deathSource] else []) ++ r.successorSources)
    (.all [c.scope, r.participantGuard,
      .check "Im Zeitpunkt des Verlangens hindert kein vereinbarter Ausschluss und keine laufende Kündigungsfrist die Aufhebung"
        (!r.exclusionInForce)]) time,
   emit "aufhebung-aus-wichtigem-grund-trotz-ausschluss" subject
    "Der Teilhaber kann die Aufhebung trotz des vereinbarten Ausschlusses verlangen, weil ein wichtiger Grund vorliegt."
    ([importantGroundSource] ++ r.successorSources ++ (if r.clauseExcludesImportantGround then [contraryAgreementSource] else []))
    (.all [c.scope, r.participantGuard,
      .check "Das Recht, die Aufhebung zu verlangen, ist durch Vereinbarung für immer oder auf Zeit ausgeschlossen und der Ausschluss wirkt noch"
        (r.exclusion.isExclusion && r.exclusionInForce),
      fact importantGroundSource "Ein wichtiger Grund liegt vor" r.importantGround]) time,
   emit "aufhebung-aus-wichtigem-grund-ohne-einhaltung-der-kuendigungsfrist" subject
    "Der Teilhaber kann die Aufhebung ohne Einhaltung der vereinbarten Kündigungsfrist verlangen, weil ein wichtiger Grund vorliegt."
    ([noticeSource] ++ r.successorSources ++ (if r.clauseExcludesImportantGround then [contraryAgreementSource] else []))
    (.all [c.scope, r.participantGuard,
      .check "Eine vereinbarte Kündigungsfrist ist im Zeitpunkt des Verlangens nicht abgelaufen"
        (r.exclusion.isNoticePeriod && r.exclusionInForce),
      fact noticeSource "Ein wichtiger Grund liegt vor" r.importantGround]) time,
   emit "vereinbarung-gegen-aufhebung-aus-wichtigem-grund-nichtig" c.object
    "Die Vereinbarung, die das Recht auf Aufhebung auch bei wichtigem Grund ausschließt oder beschränkt, ist nichtig."
    [contraryAgreementSource]
    (.all [c.scope, .check "Die Vereinbarung schließt das Aufhebungsrecht auch für den wichtigen Grund aus oder beschränkt es"
      (r.exclusion.isAgreed && r.clauseExcludesImportantGround)]) time,
   emit "ausschluss-auf-zeit-tritt-mit-dem-tod-eines-teilhabers-ausser-kraft" c.object
    "Die Vereinbarung über den Ausschluss der Aufhebung auf Zeit ist mit dem Tod eines Teilhabers außer Kraft getreten."
    [deathSource]
    (.all [c.scope, .check "Die Aufhebung ist auf Zeit ausgeschlossen" r.exclusion.isTemporary,
      .check "Ein Teilhaber ist vor Ablauf des Ausschlusses auf Zeit und bis zum Verlangen verstorben"
        (match r.exclusion, r.participantDiedAt with
         | .temporary untilTick, some died => died < untilTick && died ≤ r.demandAt
         | _, _ => false),
      .deny (fact deathSource "Ein abweichender Wille der Teilhaber für den Todesfall ist festgestellt" deathConfirmed)]) time,
   emit "ausschluss-oder-kuendigungsfrist-wirkt-gegen-sondernachfolger" subject
    "Die Vereinbarung über den Ausschluss der Aufhebung oder die Kündigungsfrist wirkt für und gegen den Sondernachfolger."
    [successorExclusionSource]
    (.all [c.scope, r.participantGuard,
      .check "Der Anspruchsteller hat seinen Anteil als Sondernachfolger erworben" r.claimantIsSpecialSuccessor,
      .check "Eine vereinbarte Ausschluss- oder Kündigungsregelung wirkt im Zeitpunkt des Verlangens"
        (r.exclusion.isAgreed && r.exclusionInForce)]) time,
   emit "pfaendungsglaeubiger-kann-aufhebung-ohne-ruecksicht-auf-ausschluss-verlangen" subject
    "Der Pfändungsgläubiger kann ohne Rücksicht auf die Vereinbarung die Aufhebung der Gemeinschaft verlangen."
    [creditorSource] (.all [c.scope, r.creditorGuard]) time] ++
  match r.claimant with
  | .participant _ =>
    [emit "aufhebungsanspruch-unterliegt-nicht-der-verjaehrung" subject
      s!"Der Anspruch des Teilhabers auf Aufhebung unterliegt nicht der Verjährung. {r.yearsSinceClaimArose} Jahre seit seiner Entstehung stehen ihm nicht entgegen."
      [imprescriptibleSource] (.all [c.scope, r.participantGuard]) time]
  | .attachingCreditor .. => []

end PartitionDemand

/-! ## §§ 752–754 Art der Teilung -/

inductive ObjectKind where
  | movable | land | claim
  deriving Repr, BEq

structure PartitionMethod where
  community : Community
  kind : ObjectKind
  /-- Aufhebung ist verlangt und nach §§ 749–751 durchzuführen. -/
  partitionDue : Evidence := .unknown
  divisibleInKindWithoutLoss : Evidence := .unknown
  partsEqual : Evidence := .unknown
  saleToThirdPartyBarred : Evidence := .unknown
  claimCollectible : Evidence := .unknown
  firstSaleFailed : Evidence := .unknown
  repeatRequestedBy : Option String := none
  repeatedSaleFailed : Evidence := .unknown
  asOf : Tick
  deriving Repr

namespace PartitionMethod

def base (r : PartitionMethod) : Guard :=
  .all [r.community.scope, fact naturalDivisionSource "Die Aufhebung der Gemeinschaft ist verlangt und durchzuführen" r.partitionDue]

def inKind (r : PartitionMethod) : Guard :=
  fact naturalDivisionSource "Der Gegenstand lässt sich ohne Verminderung des Wertes in gleichartige, den Anteilen entsprechende Teile zerlegen"
    r.divisibleInKindWithoutLoss

def barred (r : PartitionMethod) : Guard :=
  fact internalAuctionSource "Die Veräußerung an einen Dritten ist unstatthaft" r.saleToThirdPartyBarred

def collectible (r : PartitionMethod) : Guard :=
  fact claimSaleSource "Die gemeinschaftliche Forderung kann bereits eingezogen werden" r.claimCollectible

/-- Verkaufsweg nach § 753 Abs. 1 S. 1 und § 754 S. 1: Teilung in Natur ausgeschlossen und eine
    Forderung ist noch nicht einziehbar. -/
def saleRoute (r : PartitionMethod) : Guard :=
  .all [r.base, .deny r.inKind, if r.kind == .claim then .deny r.collectible else .top]

def rules (r : PartitionMethod) : List (Branch String) :=
  let c := r.community
  let time := some r.asOf
  let requester := r.repeatRequestedBy.getD ""
  let requesterSubject := if requester.isEmpty then c.object else c.object ++ " / " ++ requester
  [emit "aufhebung-durch-teilung-in-natur" c.object
    "Die Aufhebung erfolgt durch Teilung in Natur."
    [naturalDivisionSource] (.all [r.base, r.inKind]) time,
   emit "gleiche-teile-werden-durch-das-los-verteilt" c.object
    "Die gleichen Teile werden durch das Los unter die Teilhaber verteilt."
    [lotSource] (.all [r.base, r.inKind, fact lotSource "Die zu verteilenden Teile sind gleich" r.partsEqual]) time,
   emit "verkauf-nach-pfandverkaufsrecht-und-teilung-des-erloeses" c.object
    "Der Gegenstand wird nach den Vorschriften über den Pfandverkauf verkauft und der Erlös geteilt."
    ([saleSource] ++ (if r.kind == .claim then [claimSaleSource] else []))
    (.all [r.saleRoute, .check "Der Gegenstand ist kein Grundstück" (r.kind != .land), .deny r.barred]) time,
   emit "grundstueck-durch-zwangsversteigerung-und-teilung-des-erloeses" c.object
    "Das Grundstück wird durch Zwangsversteigerung verwertet und der Erlös geteilt."
    [saleSource] (.all [r.saleRoute, .check "Der Gegenstand ist ein Grundstück" (r.kind == .land), .deny r.barred]) time,
   emit "versteigerung-unter-den-teilhabern" c.object
    "Der Gegenstand ist unter den Teilhabern zu versteigern."
    [internalAuctionSource] (.all [r.saleRoute, r.barred]) time,
   emit "wiederholung-des-erfolglosen-verkaufs-verlangen" requesterSubject
    "Der Teilhaber kann die Wiederholung des erfolglosen Verkaufsversuchs verlangen."
    [repeatSaleSource]
    (.all [r.saleRoute, .check "Ein Teilhaber verlangt die Wiederholung" (c.includes requester),
      fact repeatSaleSource "Der Versuch, den Gegenstand zu verkaufen, hatte keinen Erfolg" r.firstSaleFailed]) time,
   emit "kosten-des-misslungenen-wiederholten-versuchs-traegt-der-verlangende" requesterSubject
    "Der Teilhaber, der die Wiederholung verlangt hat, trägt die Kosten des misslungenen wiederholten Versuchs."
    [repeatSaleSource]
    (.all [r.saleRoute, .check "Ein Teilhaber verlangt die Wiederholung" (c.includes requester),
      fact repeatSaleSource "Der Versuch, den Gegenstand zu verkaufen, hatte keinen Erfolg" r.firstSaleFailed,
      fact repeatSaleSource "Der wiederholte Versuch ist misslungen" r.repeatedSaleFailed]) time,
   emit "verkauf-der-gemeinschaftlichen-forderung-zulaessig" c.object
    "Der Verkauf der gemeinschaftlichen Forderung ist zulässig, weil sie noch nicht eingezogen werden kann."
    [claimSaleSource]
    (.all [r.base, .deny r.inKind, .check "Der Gegenstand ist eine gemeinschaftliche Forderung" (r.kind == .claim),
      .deny r.collectible]) time,
   emit "gemeinschaftliche-einziehung-verlangen" c.object
    "Jeder Teilhaber kann gemeinschaftliche Einziehung der Forderung verlangen."
    [collectionSource]
    (.all [r.base, .deny r.inKind, .check "Der Gegenstand ist eine gemeinschaftliche Forderung" (r.kind == .claim),
      r.collectible]) time]

end PartitionMethod

/-! ## §§ 755–756 Berichtigung von Schulden bei der Aufhebung -/

structure JointDebt where
  community : Community
  claimant : String
  debt : String
  atPartition : Evidence := .unknown
  jointAndSeveralLiability : Evidence := .unknown
  /-- Die Verbindlichkeit ist nach § 748 anteilig zu erfüllen oder zu deren Erfüllung eingegangen. -/
  arisesFrom748 : Evidence := .unknown
  specialSuccessor : Option String := none
  successorAcquiredShare : Evidence := .unknown
  saleRequired : Evidence := .unknown
  asOf : Tick
  deriving Repr

namespace JointDebt

def base (r : JointDebt) : Guard :=
  .all [r.community.scope, .check "Der Verlangende ist Teilhaber" (r.community.includes r.claimant),
    fact jointDebtSource "Das Verlangen wird bei der Aufhebung der Gemeinschaft gestellt" r.atPartition,
    fact jointDebtSource "Die Teilhaber haften für die Verbindlichkeit als Gesamtschuldner" r.jointAndSeveralLiability,
    fact jointDebtSource "Die Verbindlichkeit ist nach § 748 anteilig zu erfüllen oder zu deren Erfüllung eingegangen" r.arisesFrom748]

def rules (r : JointDebt) : List (Branch String) :=
  let c := r.community
  let subject := c.object ++ " / " ++ r.debt
  let successor := r.specialSuccessor.getD ""
  let successorSubject := if successor.isEmpty then subject else subject ++ " / " ++ successor
  [emit "gesamtschuld-aus-dem-gemeinschaftlichen-gegenstand-berichtigen" subject
    "Der Teilhaber kann verlangen, dass die Schuld aus dem gemeinschaftlichen Gegenstand berichtigt wird."
    [jointDebtSource] r.base (some r.asOf),
   emit "berichtigung-der-gesamtschuld-gegen-sondernachfolger" successorSubject
    "Der Anspruch auf Berichtigung kann auch gegen den Sondernachfolger geltend gemacht werden."
    [jointDebtSuccessorSource]
    (.all [r.base, .check "Der Sondernachfolger ist Teilhaber und vom Anspruchsteller verschieden"
        (c.includes successor && successor != r.claimant),
      fact jointDebtSuccessorSource "Der Sondernachfolger hat den Anteil durch Sondernachfolge erworben" r.successorAcquiredShare])
    (some r.asOf),
   emit "verkauf-zur-berichtigung-der-gesamtschuld-nach-753" subject
    "Der zur Berichtigung erforderliche Verkauf des gemeinschaftlichen Gegenstands erfolgt nach § 753."
    [jointDebtSaleSource]
    (.all [r.base, fact jointDebtSaleSource "Zur Berichtigung der Schuld ist der Verkauf des gemeinschaftlichen Gegenstands erforderlich"
      r.saleRequired]) (some r.asOf)]

end JointDebt

structure ParticipantDebt where
  community : Community
  creditor : String
  /-- Teilhaber, gegen den die Forderung entstanden ist. -/
  debtor : String
  claimAmount : Nat
  /-- Wert des gemeinschaftlichen Gegenstands oder Erlös in ganzen Einheiten. -/
  objectValue : Nat
  atPartition : Evidence := .unknown
  claimBasedOnCommunity : Evidence := .unknown
  /-- Sondernachfolger, der den Anteil des Schuldners inzwischen hält (§ 756 S. 2 i. V. m. § 755 Abs. 2). -/
  specialSuccessor : Option String := none
  successorAcquiredDebtorShare : Evidence := .unknown
  saleRequired : Evidence := .unknown
  asOf : Tick
  deriving Repr

namespace ParticipantDebt

/-- Inhaber des Anteils, aus dem berichtigt wird: der Schuldner oder sein Sondernachfolger. -/
def shareHolder (r : ParticipantDebt) : String := r.specialSuccessor.getD r.debtor

/-- Der auf den Schuldner entfallende Teil des gemeinschaftlichen Gegenstands. -/
def debtorPortion (r : ParticipantDebt) : Nat :=
  proportional r.objectValue (r.community.unitsOf r.shareHolder) r.community.total

/-- Höchstens die Forderung und höchstens der Teil des Schuldners. -/
def settlement (r : ParticipantDebt) : Nat := min r.claimAmount r.debtorPortion

def successorGuard (r : ParticipantDebt) : Guard :=
  match r.specialSuccessor with
  | none => .top
  | some successor => .all [
    .check "Der Sondernachfolger ist Teilhaber und vom Schuldner verschieden"
      (r.community.includes successor && successor != r.debtor),
    fact participantDebtReferenceSource "Der Sondernachfolger hat den Anteil des Schuldners durch Sondernachfolge erworben"
      r.successorAcquiredDebtorShare]

def base (r : ParticipantDebt) : Guard :=
  let c := r.community
  .all [c.scope, .check "Der Gläubiger ist Teilhaber und vom Schuldner und vom Inhaber des Schuldneranteils verschieden"
      (c.includes r.creditor && c.includes r.shareHolder && !r.debtor.isEmpty &&
        r.creditor != r.debtor && r.creditor != r.shareHolder),
    r.successorGuard,
    fact participantDebtSource "Das Verlangen wird bei der Aufhebung der Gemeinschaft gestellt" r.atPartition,
    fact participantDebtSource "Die Forderung gründet sich auf die Gemeinschaft" r.claimBasedOnCommunity,
    .check "Die Forderung ist positiv beziffert" (0 < r.claimAmount),
    divisibilityGuard participantDebtSource r.objectValue (c.unitsOf r.shareHolder) c.total]

def rules (r : ParticipantDebt) : List (Branch String) :=
  let c := r.community
  let subject := c.object ++ " / " ++ r.creditor ++ " gegen " ++ r.debtor
  [emit "teilhaberforderung-aus-dem-anteil-des-schuldners-berichtigen" subject
    s!"Der Teilhaber kann Berichtigung von {r.settlement} Einheiten aus dem auf den Schuldner entfallenden Teil ({r.debtorPortion} Einheiten) verlangen."
    ([participantDebtSource] ++ c.shareSources ++
      (if r.specialSuccessor.isSome then [participantDebtReferenceSource, jointDebtSuccessorSource] else [])) r.base (some r.asOf),
   emit "teilhaberforderung-gegen-sondernachfolger" (subject ++ " / " ++ r.shareHolder)
    "Der Anspruch auf Berichtigung der Teilhaberforderung kann auch gegen den Sondernachfolger des Schuldners geltend gemacht werden."
    [participantDebtReferenceSource, jointDebtSuccessorSource]
    (.all [r.base, .check "Der Anteil des Schuldners ist auf einen Sondernachfolger übergegangen" r.specialSuccessor.isSome])
    (some r.asOf),
   emit "verkauf-zur-berichtigung-der-teilhaberforderung-nach-753" subject
    "Der zur Berichtigung erforderliche Verkauf des gemeinschaftlichen Gegenstands erfolgt nach § 753."
    [participantDebtReferenceSource, jointDebtSaleSource]
    (.all [r.base, fact participantDebtReferenceSource
      "Zur Berichtigung der Forderung ist der Verkauf des gemeinschaftlichen Gegenstands erforderlich" r.saleRequired])
    (some r.asOf)]

end ParticipantDebt

/-! ## § 757 Gewährleistung bei Zuteilung -/

inductive DefectKind where
  | legal | material | none
  deriving Repr, BEq

structure Warranty where
  community : Community
  item : String
  allocatee : String
  warrantor : String
  defect : DefectKind
  allocatedAtPartition : Evidence := .unknown
  asOf : Tick
  deriving Repr

def Warranty.rule (r : Warranty) : Branch String :=
  let c := r.community
  emit "gewaehrleistung-der-uebrigen-teilhaber-zu-ihrem-anteil" (r.item ++ " / " ++ r.warrantor)
    s!"Der Teilhaber hat dem Zuteilungsempfänger zu seinem Anteil ({c.quota r.warrantor}) wie ein Verkäufer Gewähr zu leisten."
    ([warrantySource] ++ c.shareSources)
    (.all [c.scope,
      .check "Zuteilungsempfänger und Gewährleistender sind Teilhaber" (c.includes r.allocatee && c.includes r.warrantor),
      .check "Der Gewährleistende ist einer der übrigen Teilhaber" (r.warrantor != r.allocatee),
      fact warrantySource "Der gemeinschaftliche Gegenstand wurde bei der Aufhebung diesem Teilhaber zugeteilt" r.allocatedAtPartition,
      .check "Es besteht ein Mangel im Recht oder ein Mangel der Sache" (r.defect != .none)])
    (some r.asOf)

/-! ## Allgemeine Modelleigenschaften -/

theorem all_refuted_of_mem {g : Guard} : ∀ {gs : List Guard}, g ∈ gs → g.established false = true →
    (Guard.all gs).established false = true
  | [], h, _ => by cases h
  | [x], h, hg => by
    simp only [List.mem_singleton] at h
    subst h
    simpa [Guard.all] using hg
  | x :: y :: rest, h, hg => by
    have unfolded : Guard.all (x :: y :: rest) = .conj x (Guard.all (y :: rest)) := rfl
    rw [unfolded]
    simp only [Guard.established, Bool.false_eq_true, ↓reduceIte, Bool.or_eq_true]
    rcases List.mem_cons.mp h with rfl | tail
    · exact Or.inl hg
    · exact Or.inr (all_refuted_of_mem tail hg)

/-- § 742: Bei ungeklärten Anteilen erhält jeder Teilhaber genau eine Einheit. -/
theorem equal_units_in_doubt (names : List String) (p : Participant)
    (member : p ∈ (ShareRecord.inDoubt names).participants) : p.units = 1 := by
  simp only [ShareRecord.participants, List.mem_map] at member
  obtain ⟨_, _, rfl⟩ := member
  rfl

/-- §§ 742, 743 Abs. 1, 748: Bei gleichen Anteilen sind auch Früchte- und Kostenanteile gleich. -/
theorem equal_shares_give_equal_portions (names : List String) (p q : Participant)
    (hp : p ∈ (ShareRecord.inDoubt names).participants) (hq : q ∈ (ShareRecord.inDoubt names).participants)
    (amount total : Nat) : proportional amount p.units total = proportional amount q.units total := by
  rw [equal_units_in_doubt names p hp, equal_units_in_doubt names q hq]

/-- §§ 743 Abs. 1, 748, 756: Ohne Rundungsrest entspricht der berechnete Betrag genau der Anteilsquote. -/
theorem proportional_exact {amount units total : Nat} (h : exactlyDivisible amount units total = true) :
    proportional amount units total * total = amount * units := by
  simp only [exactlyDivisible, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
  exact Nat.div_mul_cancel (Nat.dvd_of_mod_eq_zero h.2)

/-- Ein größerer Anteil führt nie zu einem kleineren Früchte- oder Kostenanteil. -/
theorem proportional_mono {amount u v total : Nat} (h : u ≤ v) :
    proportional amount u total ≤ proportional amount v total := by
  unfold proportional
  rcases Nat.eq_zero_or_pos total with rfl | pos
  · simp
  · exact (Nat.le_div_iff_mul_le pos).2
      (Nat.le_trans (Nat.div_mul_le_self _ _) (Nat.mul_le_mul_left amount h))

/-- § 745 Abs. 1 S. 2: Genau die Hälfte der Anteile ist keine Stimmenmehrheit. -/
theorem exact_half_is_no_majority (r : Resolution) (h : 2 * r.yesUnits = r.community.total) :
    r.majority = false := by
  simp [Resolution.majority, ← h]

/-- § 747 S. 2: Fehlt auch nur ein Teilhaber, ist die Verfügung über den Gegenstand im Ganzen widerlegt. -/
theorem whole_disposition_requires_every_participant (d : Disposition) (p : Participant)
    (member : p ∈ d.community.participants) (missing : d.disposers.contains p.name = false) :
    d.wholeObjectRule.guard.established false = true := by
  have notAll : d.community.allAmong d.disposers = false := by
    rw [Bool.eq_false_iff]
    intro h
    simp only [Community.allAmong, List.all_eq_true] at h
    have := h p member
    rw [missing] at this
    exact Bool.false_ne_true this
  apply all_refuted_of_mem (g := .check "Alle Teilhaber verfügen gemeinschaftlich" (d.community.allAmong d.disposers))
  · simp [Disposition.wholeObjectRule, emit]
  · simp [notAll, Guard.check, Guard.established]

/-- § 749 Abs. 2: Ein Ausschluss auf Zeit wirkt nach Ablauf der vereinbarten Zeit nicht mehr. -/
theorem temporary_exclusion_ends_at_agreed_time (r : PartitionDemand) (untilTick : Tick)
    (h : r.exclusion = .temporary untilTick) (late : untilTick ≤ r.demandAt) : r.exclusionInForce = false := by
  simp [PartitionDemand.exclusionInForce, h, Nat.not_lt.mpr late]

/-- § 750 erfasst nur den Ausschluss auf Zeit; ein Ausschluss für immer bleibt beim Tod eines Teilhabers bestehen. -/
theorem permanent_exclusion_survives_death (r : PartitionDemand) (h : r.exclusion = .permanent) :
    r.lapsedByDeath = false ∧ r.exclusionInForce = true := by
  constructor
  · unfold PartitionDemand.lapsedByDeath
    rw [h]
  · simp [PartitionDemand.exclusionInForce, h]

/-- § 758: Keine Ableitung des Aufhebungsanspruchs hängt von der seit seiner Entstehung verstrichenen Zeit ab. -/
theorem partition_claim_independent_of_elapsed_time (r : PartitionDemand) (years : Nat) :
    ({ r with yearsSinceClaimArose := years }.rules.map Branch.supported) = r.rules.map Branch.supported := by
  cases r with
  | mk community claimant demandAt exclusion ground clause died intent successor attachment provisional elapsed =>
    cases claimant <;> rfl

/-- § 756: Berichtigt wird höchstens die Forderung und höchstens der Teil des Schuldners. -/
theorem participant_debt_settlement_bounded (r : ParticipantDebt) :
    r.settlement ≤ r.claimAmount ∧ r.settlement ≤ r.debtorPortion :=
  ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

/-- § 745 Abs. 3 S. 2: Nichtteilhaber lösen den Schutz des Nutzungsanteils nicht aus. -/
theorem non_participant_cannot_invoke_usage_share_protection (r : Resolution)
    (h : r.usageShareImpaired.all (fun name => !r.community.includes name) = true) :
    r.impairedParticipants = [] ∧ r.impairedConsented = true := by
  have hempty : r.impairedParticipants = [] := by
    unfold Resolution.impairedParticipants
    generalize r.usageShareImpaired = xs at h ⊢
    induction xs with
    | nil => rfl
    | cons x rest ih =>
      simp only [List.all_cons, Bool.and_eq_true, Bool.not_eq_true'] at h
      simp only [List.filter_cons, h.1]
      exact ih h.2
  exact ⟨hempty, by simp [Resolution.impairedConsented, hempty]⟩

/-- § 747 S. 1: Kein Teilhaber kann allein über den Anteil eines anderen Teilhabers verfügen. -/
theorem other_share_disposition_refuted (d : Disposition) (owner : String)
    (ht : d.target = .shareOf owner) (hne : d.disposers ≠ [owner]) :
    d.ownShareRule.guard.established false = true := by
  have hcheck : (d.target == .shareOf owner && d.community.includes owner && d.disposers == [owner]) = false := by
    have hneq : (d.disposers == [owner]) = false := beq_false_of_ne hne
    simp [hneq]
  apply all_refuted_of_mem
    (g := .check "Der verfügende Teilhaber verfügt über seinen eigenen Anteil"
      (d.target == .shareOf owner && d.community.includes owner && d.disposers == [owner]))
  · simp [Disposition.ownShareRule, emit, ht]
  · simp [hcheck, Guard.check, Guard.established]

/-- § 750: Stirbt ein Teilhaber erst nach Ablauf eines Ausschlusses auf Zeit, greift § 750 nicht mehr. -/
theorem death_after_temporary_expiry_does_not_trigger_750 (r : PartitionDemand)
    (untilTick died : Tick) (he : r.exclusion = .temporary untilTick)
    (hd : r.participantDiedAt = some died) (hafter : untilTick ≤ died) :
    r.lapsedByDeath = false := by
  unfold PartitionDemand.lapsedByDeath
  rw [he, hd]
  simp [Nat.not_lt.mpr hafter]

/-- § 755 Abs. 2: Der Anspruch auf Berichtigung einer Gesamtschuld richtet sich nicht gegen den Anspruchsteller selbst. -/
theorem joint_debt_successor_claim_requires_other_participant (r : JointDebt)
    (hsame : r.specialSuccessor = some r.claimant) :
    ∀ b ∈ r.rules, b.id = "berichtigung-der-gesamtschuld-gegen-sondernachfolger" →
      b.guard.established false = true := by
  intro b hb hid
  simp only [JointDebt.rules, emit, List.mem_cons, List.not_mem_nil, or_false] at hb
  rcases hb with rfl | rfl | rfl
  · simp at hid
  · apply all_refuted_of_mem
      (g := .check "Der Sondernachfolger ist Teilhaber und vom Anspruchsteller verschieden"
        (r.community.includes (r.specialSuccessor.getD "") && (r.specialSuccessor.getD "") != r.claimant))
    · simp
    · simp [hsame, Guard.check, Guard.established]
  · simp at hid

/-- § 757: Der Zuteilungsempfänger leistet sich selbst keine Gewähr. -/
theorem allocatee_owes_itself_no_warranty (r : Warranty) (same : r.warrantor = r.allocatee) :
    r.rule.guard.established false = true := by
  apply all_refuted_of_mem (g := .check "Der Gewährleistende ist einer der übrigen Teilhaber" (r.warrantor != r.allocatee))
  · simp [Warranty.rule, emit]
  · simp [same, Guard.check, Guard.established]

end GermanLegalLean.BGB.FractionalShareCommunity
