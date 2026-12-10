# Modellierungsstand der StGB-Normpakete

Die Quellenprüfung bindet jede Paketaussage an `stgb-gii-xml-20260928220002` und an ihren Textausschnitt. Absatz und Listennummer stammen aus dem XML. Satznummern bezeichnen die fachlich zugeordneten Sätze des Wortlauts. [Quellenmanifest](../sources/stgb-manifest.json) · [Maschinenlesbarer Bericht](stgb-pakete.json) · [Vollständige Fallbelege als JSON-Archiv](stgb-pakete-faelle.json.gz)

126 der 519 Paragraphen mit Quellentext haben mindestens eine verknüpfte ausführbare Regel. Die Normpakete enthalten 463 modellierte Aussagen. Der Prämissenstatus ist 42 Aussagen zugeordnet. Offen sind 0. Für 109 Paragraphen ist das Aussageninventar fachlich als vollständig ausgewiesen. Davon sind bei 89 Paragraphen alle inventarisierten Aussagen im jeweils angegebenen Umfang modelliert. Die Zähler beziehen sich auf das Aussageninventar. Offene Sachverhaltsmerkmale stehen bei den einzelnen Fällen. Der JSON-Bericht weist die Regelbindung jedes Paragraphen mit Quellentext unter `paragraphCoverage` einzeln aus.

Lean prüfte 213 Beweisterme und 474 Regelbezeichner. Der Bericht bestätigt die Quellenrückverweise aus 498 ausgeführten Fällen. Die JSON-Verknüpfungen zu auditierten Theoremen beziehen sich auf die dem Fall zugeordneten Aussagen. Den Beweisumfang bestimmt der jeweilige Satz in Lean.

Für 281 der 463 modellierten Paketaussagen enthalten die ausdrücklich zugeordneten Fälle sowohl einen gestützten als auch einen widerlegten Folgenbefund mit direktem Bezug auf dieselbe Aussage. Der JSON-Bericht nennt diese Fall-IDs und offene Befunde je Aussage in `caseEvidenceByStatus`. Die Übersicht macht sichtbar, wo ein dokumentierter widerlegender Fallbefund fehlt.

| Buch | Paragraphen mit Quellentext | Mit Regelbindung | Ohne Regelbindung |
|---|---:|---:|---:|
| 1 · Allgemeiner Teil | 138 | 93 | 45 |
| 2 · Besonderer Teil | 381 | 33 | 348 |

## Verbrechen und Vergehen, Versuch und Rücktritt nach §§ 12, 22–24 StGB

[Quellenzuordnung](../sources/stgb-packages/attempt-and-withdrawal.json) · [Lean-Modul](../GermanLegalLean/Statutes/StGB/AttemptAndWithdrawal.lean)

| Fundstelle | Modelliert | Mit gestütztem und widerlegtem Fallbefund | Prämisse | Offen | Aussageninventar |
|---|---:|---:|---:|---:|---|
| § 12 | 3 | 3 | 0 | 0 | als vollständig ausgewiesen |
| § 22 | 1 | 1 | 0 | 0 | als vollständig ausgewiesen |
| § 23 | 3 | 3 | 0 | 0 | als vollständig ausgewiesen |
| § 24 | 4 | 4 | 0 | 0 | als vollständig ausgewiesen |

### Modellgrenzen

- Die Einteilung nach § 12 wird aus dem Mindestmaß der Freiheitsstrafe im Regelstrafrahmen und einer etwaigen Geldstrafenalternative berechnet. Sonderstrafrahmen für besonders schwere oder minder schwere Fälle und Milderungen des Allgemeinen Teils bleiben nach § 12 Abs. 3 außer Betracht.
- Tatentschluss, unmittelbares Ansetzen, grober Unverstand, Abschluss des Versuchs (unbeendet oder beendet) und Freiwilligkeit sind festgestellte Wertungen. Der fehlgeschlagene Versuch und der Rücktritt vom vorbereitenden Verhalten sind nicht eigens modelliert.
- Ob das Gesetz die Versuchsstrafbarkeit eines Vergehens bestimmt, wird je Tatbestand festgestellt. Die Bemessung einer gemilderten Strafe und das Absehen von Strafe bleiben dem Gericht vorbehalten.

| Ausgeführter Fall | Sachverhalt | Gestützte Ergebnisse | Widerlegt | Offen |
|---|---|---|---:|---:|
| `stgb-12-robbery` | Raub ist im Regelstrafrahmen mit Freiheitsstrafe nicht unter einem Jahr bedroht; der minder schwere Fall bleibt außer Betracht. | Die Tat ist ein Verbrechen | 1 | 0 |
| `stgb-12-theft` | Diebstahl ist mit Freiheitsstrafe oder Geldstrafe bedroht. | Die Tat ist ein Vergehen | 1 | 0 |
| `stgb-23-theft-attempt` | Der Täter greift bereits in die fremde Jackentasche, wird aber gestört. | Der Versuch ist strafbar · Der Versuch kann nach § 49 Abs. 1 milder bestraft werden als die vollendete Tat | 1 | 0 |
| `stgb-23-trespass-attempt` | Versuchter Hausfriedensbruch; das Gesetz bestimmt die Versuchsstrafbarkeit nicht. | — | 3 | 0 |
| `stgb-22-preparation` | Der Täter beschafft nur Werkzeug und setzt noch nicht unmittelbar an. | — | 3 | 0 |
| `stgb-23-3-voodoo` | Die Täterin will durch einen Zauberspruch töten. | Der Versuch ist strafbar · Der Versuch kann nach § 49 Abs. 1 milder bestraft werden als die vollendete Tat · Das Gericht kann von Strafe absehen oder sie nach § 49 Abs. 2 mildern | 0 | 0 |
| `stgb-24-abandoned` | Der Täter lässt von der Tasche ab, obwohl er ungestört weitermachen könnte. | Der Versuch ist strafbar · Der Versuch kann nach § 49 Abs. 1 milder bestraft werden als die vollendete Tat · Der Zurücktretende wird wegen Versuchs nicht bestraft | 1 | 0 |
| `stgb-24-not-voluntary` | Der Täter gibt nur auf, weil eine Polizeistreife naht. | Der Versuch ist strafbar · Der Versuch kann nach § 49 Abs. 1 milder bestraft werden als die vollendete Tat | 2 | 0 |
| `stgb-24-rescue` | Nach dem tödlich gemeinten Stich ruft die Täterin aus eigenem Antrieb den Notarzt; das Opfer überlebt. | Der Versuch ist strafbar · Der Versuch kann nach § 49 Abs. 1 milder bestraft werden als die vollendete Tat · Der Zurücktretende wird wegen Versuchs nicht bestraft | 1 | 0 |
| `stgb-24-voluntariness-open` | Warum der Täter aufgehört hat, ist nicht festgestellt. | Der Versuch ist strafbar · Der Versuch kann nach § 49 Abs. 1 milder bestraft werden als die vollendete Tat | 1 | 1 |
| `stgb-24-2-accomplice-leaves` | Ein Mittäter beim Raub geht einfach nach Hause, die anderen machen weiter. | Der Versuch ist strafbar · Der Versuch kann nach § 49 Abs. 1 milder bestraft werden als die vollendete Tat | 2 | 0 |
| `stgb-24-2-accomplice-prevents` | Der Mittäter warnt die Polizei, die den Raub verhindert. | Der Versuch ist strafbar · Der Versuch kann nach § 49 Abs. 1 milder bestraft werden als die vollendete Tat · Der Zurücktretende wird wegen Versuchs nicht bestraft | 1 | 0 |

## Körperverletzung, gefährliche und schwere Körperverletzung, Körperverletzung mit Todesfolge und Einwilligung (§§ 223–228 StGB)

[Quellenzuordnung](../sources/stgb-packages/bodily-harm.json) · [Lean-Modul](../GermanLegalLean/Statutes/StGB/BodilyHarm.lean)

| Fundstelle | Modelliert | Mit gestütztem und widerlegtem Fallbefund | Prämisse | Offen | Aussageninventar |
|---|---:|---:|---:|---:|---|
| § 223 | 3 | 2 | 1 | 0 | als vollständig ausgewiesen |
| § 224 | 6 | 0 | 1 | 0 | als vollständig ausgewiesen |
| § 225 | 13 | 0 | 1 | 0 | als vollständig ausgewiesen |
| § 226 | 6 | 0 | 0 | 0 | als vollständig ausgewiesen |
| § 227 | 3 | 0 | 0 | 0 | als vollständig ausgewiesen |
| § 228 | 3 | 2 | 0 | 0 | als vollständig ausgewiesen |

### Modellgrenzen

- Körperlich Mißhandeln, Schädigung der Gesundheit, die Begehungsmittel des § 224, die Schutzbefohlenen- und Beziehungsalternativen des § 225, die Erfolge des § 226, die Todesfolge und die Einwilligung sind Fallfeststellungen; die Auslegung unbestimmter Merkmale (etwa hinterlistiger Überfall, gefährliches Werkzeug, Leben gefährdende Behandlung oder gute Sitten) wird nicht aus Tatsachen abgeleitet.
- § 224 Abs. 1 Nr. 1 bis 5, die Beziehungsalternativen des § 225 Abs. 1 Nr. 1 bis 4 und § 226 Abs. 1 Nr. 1 bis 3 sind je Nummer eine zusammengefasste Feststellung. Innerhalb einer Nummer werden die Alternativen nicht getrennt ausgewiesen: etwa Verlust des Sehvermögens auf einem Auge oder beiden Augen, des Gehörs, des Sprechvermögens oder der Fortpflanzungsfähigkeit (§ 226 Abs. 1 Nr. 1), Verlust oder dauernde Nichtgebrauchen eines wichtigen Glieds (§ 226 Abs. 1 Nr. 2) und erhebliche dauernde Entstellung oder Verfall in Siechtum, Lähmung oder geistige Krankheit oder Behinderung (§ 226 Abs. 1 Nr. 3). Die Opferalternativen und die beiden Tatbegehungsalternativen des § 225 Abs. 1 sind dagegen eigene Feststellungen.
- Minder schwere Fälle (§ 224 Abs. 1, § 225 Abs. 4, § 226 Abs. 3, § 227 Abs. 2), die Verschärfung des § 225 Abs. 3 und § 226 Abs. 2 (absichtlich oder wissentlich verursachte Folge) sind keine eigenen Zweige: Sie werden weder festgestellt noch verneint, und die Zweige geben die Grundstrafrahmen des Absatzes 1 aus. Die zugehörigen Aussagen sind an den Zweigen gebunden und im Ergebnistext als nicht gesondert ausgewiesen kenntlich gemacht.
- § 227 verlangt die Grundtat des § 223, den Tod der verletzten Person durch die Körperverletzung und wenigstens Fahrlässigkeit hinsichtlich der Todesfolge. Die Fahrlässigkeitsfeststellung ist ein § 18-Anschluss über die Aussage stgb.18.1.heavier-penalty-only-with-at-least-negligence-re-consequence des Pakets stgb-intent-and-mistake und wird nicht aus dem Tod abgeleitet. § 226a, auf den § 227 verweist, ist nicht Gegenstand dieses Pakets; eine Qualifikation nach den §§ 224 bis 226a wird für den Todesfolge-Zweig nicht gesondert verlangt.
- § 228 ist ein Rechtfertigungszweig: Bei festgestellter Einwilligung und festgestelltem Fehlen eines Verstoßes gegen die guten Sitten ist die Tat nicht rechtswidrig. Deshalb enthalten die Strafzweige der §§ 223 bis 227 die Verneinung des Rechtfertigungs-Guards; bleibt die Einwilligung oder der Sittenverstoß offen, bleiben auch diese Zweige offen. Einwilligungsfähigkeit und Willensmängel sind keine Ableitungen aus der festgestellten Einwilligung, sondern gesonderte Fragen der Feststellung.
- Die Versuchsstrafbarkeit (§ 223 Abs. 2, § 224 Abs. 2, § 225 Abs. 2) wird als Quellverweis an den Zweigen zu Körperverletzung, gefährlicher Körperverletzung und Mißhandlung von Schutzbefohlenen geführt; ein Versuchsstadium ist in den Fakten nicht modelliert, die Zweige entscheiden nur die vollendete Tat.
- Rechtswidrigkeit außer der Einwilligung des § 228, Schuld außer dem § 18-Anschluss bei § 227, Strafzumessung und die minder schweren Fallgestaltungen sind nicht Gegenstand dieses Pakets.

| Ausgeführter Fall | Sachverhalt | Gestützte Ergebnisse | Widerlegt | Offen |
|---|---|---|---:|---:|
| `bh-bodily-harm-basic` | Eine andere Person wird körperlich mißhandelt; eine Schädigung der Gesundheit, ein Begehungsmittel des § 224, eine Schutzbefohlenenlage, ein Erfolg des § 226, eine Todesfolge und eine Einwilligung liegen nicht vor. | Körperverletzung (§ 223 Abs. 1): Wer eine andere Person körperlich mißhandelt oder an der Gesundheit schädigt, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. | 5 | 0 |
| `bh-bodily-harm-health-only` | Eine andere Person wird nicht körperlich mißhandelt, aber an der Gesundheit geschädigt; die übrigen Qualifikations- und Rechtfertigungsfeststellungen der Basis liegen nicht vor. | Körperverletzung (§ 223 Abs. 1): Wer eine andere Person körperlich mißhandelt oder an der Gesundheit schädigt, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. | 5 | 0 |
| `bh-no-bodily-harm` | Eine andere Person wird weder körperlich mißhandelt noch an der Gesundheit geschädigt; die übrigen Feststellungen der Basis liegen nicht vor. | — | 6 | 0 |
| `bh-bodily-harm-open` | Ob eine andere Person körperlich mißhandelt wird, ist ungeklärt; eine Schädigung der Gesundheit und eine Einwilligung liegen nicht vor. | — | 5 | 1 |
| `bh-dangerous-poison` | Die Körperverletzung wird durch Beibringung von Gift oder anderen gesundheitsschädlichen Stoffen begangen; die übrigen Begehungsmittel des § 224 und eine Einwilligung liegen nicht vor. | Körperverletzung (§ 223 Abs. 1): Wer eine andere Person körperlich mißhandelt oder an der Gesundheit schädigt, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. · Gefährliche Körperverletzung (§ 224 Abs. 1): Wer die Körperverletzung durch Beibringung von Gift oder anderen gesundheitsschädlichen Stoffen, mittels einer Waffe oder eines anderen gefährlichen Werkzeugs, mittels eines hinterlistigen Überfalls, mit einem anderen Beteiligten gemeinschaftlich oder mittels einer das Leben gefährdenden Behandlung begeht, wird mit Freiheitsstrafe von sechs Monaten bis zu zehn Jahren, in minder schweren Fällen mit Freiheitsstrafe von drei Monaten bis zu fünf Jahren bestraft. | 4 | 0 |
| `bh-dangerous-weapon` | Die Körperverletzung wird mittels einer Waffe oder eines anderen gefährlichen Werkzeugs begangen; die übrigen Begehungsmittel des § 224 und eine Einwilligung liegen nicht vor. | Körperverletzung (§ 223 Abs. 1): Wer eine andere Person körperlich mißhandelt oder an der Gesundheit schädigt, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. · Gefährliche Körperverletzung (§ 224 Abs. 1): Wer die Körperverletzung durch Beibringung von Gift oder anderen gesundheitsschädlichen Stoffen, mittels einer Waffe oder eines anderen gefährlichen Werkzeugs, mittels eines hinterlistigen Überfalls, mit einem anderen Beteiligten gemeinschaftlich oder mittels einer das Leben gefährdenden Behandlung begeht, wird mit Freiheitsstrafe von sechs Monaten bis zu zehn Jahren, in minder schweren Fällen mit Freiheitsstrafe von drei Monaten bis zu fünf Jahren bestraft. | 4 | 0 |
| `bh-dangerous-insidious-attack` | Die Körperverletzung wird mittels eines hinterlistigen Überfalls begangen; die übrigen Begehungsmittel des § 224 und eine Einwilligung liegen nicht vor. | Körperverletzung (§ 223 Abs. 1): Wer eine andere Person körperlich mißhandelt oder an der Gesundheit schädigt, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. · Gefährliche Körperverletzung (§ 224 Abs. 1): Wer die Körperverletzung durch Beibringung von Gift oder anderen gesundheitsschädlichen Stoffen, mittels einer Waffe oder eines anderen gefährlichen Werkzeugs, mittels eines hinterlistigen Überfalls, mit einem anderen Beteiligten gemeinschaftlich oder mittels einer das Leben gefährdenden Behandlung begeht, wird mit Freiheitsstrafe von sechs Monaten bis zu zehn Jahren, in minder schweren Fällen mit Freiheitsstrafe von drei Monaten bis zu fünf Jahren bestraft. | 4 | 0 |
| `bh-dangerous-jointly` | Die Körperverletzung wird mit einem anderen Beteiligten gemeinschaftlich begangen; die übrigen Begehungsmittel des § 224 und eine Einwilligung liegen nicht vor. | Körperverletzung (§ 223 Abs. 1): Wer eine andere Person körperlich mißhandelt oder an der Gesundheit schädigt, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. · Gefährliche Körperverletzung (§ 224 Abs. 1): Wer die Körperverletzung durch Beibringung von Gift oder anderen gesundheitsschädlichen Stoffen, mittels einer Waffe oder eines anderen gefährlichen Werkzeugs, mittels eines hinterlistigen Überfalls, mit einem anderen Beteiligten gemeinschaftlich oder mittels einer das Leben gefährdenden Behandlung begeht, wird mit Freiheitsstrafe von sechs Monaten bis zu zehn Jahren, in minder schweren Fällen mit Freiheitsstrafe von drei Monaten bis zu fünf Jahren bestraft. | 4 | 0 |
| `bh-dangerous-life-endangering-treatment` | Die Körperverletzung wird mittels einer das Leben gefährdenden Behandlung begangen; die übrigen Begehungsmittel des § 224 und eine Einwilligung liegen nicht vor. | Körperverletzung (§ 223 Abs. 1): Wer eine andere Person körperlich mißhandelt oder an der Gesundheit schädigt, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. · Gefährliche Körperverletzung (§ 224 Abs. 1): Wer die Körperverletzung durch Beibringung von Gift oder anderen gesundheitsschädlichen Stoffen, mittels einer Waffe oder eines anderen gefährlichen Werkzeugs, mittels eines hinterlistigen Überfalls, mit einem anderen Beteiligten gemeinschaftlich oder mittels einer das Leben gefährdenden Behandlung begeht, wird mit Freiheitsstrafe von sechs Monaten bis zu zehn Jahren, in minder schweren Fällen mit Freiheitsstrafe von drei Monaten bis zu fünf Jahren bestraft. | 4 | 0 |
| `bh-protected-tormented-under-care` | Eine Person unter achtzehn Jahren untersteht der Fürsorge oder Obhut des Täters und wird von ihm gequält oder roh mißhandelt; eine Einwilligung liegt nicht vor. | Körperverletzung (§ 223 Abs. 1): Wer eine andere Person körperlich mißhandelt oder an der Gesundheit schädigt, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. · Mißhandlung von Schutzbefohlenen (§ 225 Abs. 1): Wer eine Person unter achtzehn Jahren oder eine wegen Gebrechlichkeit oder Krankheit wehrlose Person, die seiner Fürsorge oder Obhut untersteht, seinem Hausstand angehört, von dem Fürsorgepflichtigen seiner Gewalt überlassen worden oder ihm im Rahmen eines Dienst- oder Arbeitsverhältnisses untergeordnet ist, quält oder roh mißhandelt, oder wer durch böswillige Vernachlässigung seiner Pflicht, für sie zu sorgen, sie an der Gesundheit schädigt, wird mit Freiheitsstrafe von sechs Monaten bis zu zehn Jahren bestraft; die Verschärfung des Absatzes 3 und die Milderung des Absatzes 4 werden in diesem Zweig nicht gesondert ausgewiesen. | 4 | 0 |
| `bh-protected-household` | Eine Person unter achtzehn Jahren gehört dem Hausstand des Täters an und wird von ihm roh mißhandelt; eine Einwilligung liegt nicht vor. | Körperverletzung (§ 223 Abs. 1): Wer eine andere Person körperlich mißhandelt oder an der Gesundheit schädigt, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. · Mißhandlung von Schutzbefohlenen (§ 225 Abs. 1): Wer eine Person unter achtzehn Jahren oder eine wegen Gebrechlichkeit oder Krankheit wehrlose Person, die seiner Fürsorge oder Obhut untersteht, seinem Hausstand angehört, von dem Fürsorgepflichtigen seiner Gewalt überlassen worden oder ihm im Rahmen eines Dienst- oder Arbeitsverhältnisses untergeordnet ist, quält oder roh mißhandelt, oder wer durch böswillige Vernachlässigung seiner Pflicht, für sie zu sorgen, sie an der Gesundheit schädigt, wird mit Freiheitsstrafe von sechs Monaten bis zu zehn Jahren bestraft; die Verschärfung des Absatzes 3 und die Milderung des Absatzes 4 werden in diesem Zweig nicht gesondert ausgewiesen. | 4 | 0 |
| `bh-protected-handed-over` | Eine wegen Gebrechlichkeit oder Krankheit wehrlose Person ist von dem Fürsorgepflichtigen der Gewalt des Täters überlassen worden und wird von ihm gequält oder roh mißhandelt; eine Einwilligung liegt nicht vor. | Körperverletzung (§ 223 Abs. 1): Wer eine andere Person körperlich mißhandelt oder an der Gesundheit schädigt, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. · Mißhandlung von Schutzbefohlenen (§ 225 Abs. 1): Wer eine Person unter achtzehn Jahren oder eine wegen Gebrechlichkeit oder Krankheit wehrlose Person, die seiner Fürsorge oder Obhut untersteht, seinem Hausstand angehört, von dem Fürsorgepflichtigen seiner Gewalt überlassen worden oder ihm im Rahmen eines Dienst- oder Arbeitsverhältnisses untergeordnet ist, quält oder roh mißhandelt, oder wer durch böswillige Vernachlässigung seiner Pflicht, für sie zu sorgen, sie an der Gesundheit schädigt, wird mit Freiheitsstrafe von sechs Monaten bis zu zehn Jahren bestraft; die Verschärfung des Absatzes 3 und die Milderung des Absatzes 4 werden in diesem Zweig nicht gesondert ausgewiesen. | 4 | 0 |
| `bh-protected-neglected` | Eine wegen Gebrechlichkeit oder Krankheit wehrlose Person ist dem Täter im Rahmen eines Dienst- oder Arbeitsverhältnisses untergeordnet und wird durch böswillige Vernachlässigung seiner Sorgepflicht an der Gesundheit geschädigt; eine Einwilligung liegt nicht vor. | Körperverletzung (§ 223 Abs. 1): Wer eine andere Person körperlich mißhandelt oder an der Gesundheit schädigt, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. · Mißhandlung von Schutzbefohlenen (§ 225 Abs. 1): Wer eine Person unter achtzehn Jahren oder eine wegen Gebrechlichkeit oder Krankheit wehrlose Person, die seiner Fürsorge oder Obhut untersteht, seinem Hausstand angehört, von dem Fürsorgepflichtigen seiner Gewalt überlassen worden oder ihm im Rahmen eines Dienst- oder Arbeitsverhältnisses untergeordnet ist, quält oder roh mißhandelt, oder wer durch böswillige Vernachlässigung seiner Pflicht, für sie zu sorgen, sie an der Gesundheit schädigt, wird mit Freiheitsstrafe von sechs Monaten bis zu zehn Jahren bestraft; die Verschärfung des Absatzes 3 und die Milderung des Absatzes 4 werden in diesem Zweig nicht gesondert ausgewiesen. | 4 | 0 |
| `bh-mistreatment-not-protected` | Eine Person wird gequält oder roh mißhandelt und untersteht der Fürsorge oder Obhut des Täters; sie ist aber weder unter achtzehn Jahren noch wegen Gebrechlichkeit oder Krankheit wehrlos. | Körperverletzung (§ 223 Abs. 1): Wer eine andere Person körperlich mißhandelt oder an der Gesundheit schädigt, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. | 5 | 0 |
| `bh-serious-loss-of-sight` | Die Körperverletzung hat zur Folge, daß die verletzte Person das Sehvermögen auf einem Auge verliert; ein Erfolg nach Nummer 2 oder 3 und eine Einwilligung liegen nicht vor. | Körperverletzung (§ 223 Abs. 1): Wer eine andere Person körperlich mißhandelt oder an der Gesundheit schädigt, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. · Schwere Körperverletzung (§ 226 Abs. 1): Hat die Körperverletzung zur Folge, daß die verletzte Person das Sehvermögen auf einem Auge oder beiden Augen, das Gehör, das Sprechvermögen oder die Fortpflanzungsfähigkeit verliert, ein wichtiges Glied des Körpers verliert oder dauernd nicht mehr gebrauchen kann oder in erheblicher Weise dauernd entstellt wird oder in Siechtum, Lähmung oder geistige Krankheit oder Behinderung verfällt, so ist die Strafe Freiheitsstrafe von einem Jahr bis zu zehn Jahren; die Absätze 2 und 3 werden in diesem Zweig nicht gesondert ausgewiesen. | 4 | 0 |
| `bh-serious-important-limb` | Die Körperverletzung hat zur Folge, daß die verletzte Person ein wichtiges Glied des Körpers verliert oder dauernd nicht mehr gebrauchen kann; ein Erfolg nach Nummer 1 oder 3 und eine Einwilligung liegen nicht vor. | Körperverletzung (§ 223 Abs. 1): Wer eine andere Person körperlich mißhandelt oder an der Gesundheit schädigt, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. · Schwere Körperverletzung (§ 226 Abs. 1): Hat die Körperverletzung zur Folge, daß die verletzte Person das Sehvermögen auf einem Auge oder beiden Augen, das Gehör, das Sprechvermögen oder die Fortpflanzungsfähigkeit verliert, ein wichtiges Glied des Körpers verliert oder dauernd nicht mehr gebrauchen kann oder in erheblicher Weise dauernd entstellt wird oder in Siechtum, Lähmung oder geistige Krankheit oder Behinderung verfällt, so ist die Strafe Freiheitsstrafe von einem Jahr bis zu zehn Jahren; die Absätze 2 und 3 werden in diesem Zweig nicht gesondert ausgewiesen. | 4 | 0 |
| `bh-serious-disfigurement-or-decline` | Die Körperverletzung hat zur Folge, daß die verletzte Person in erheblicher Weise dauernd entstellt wird oder in Siechtum, Lähmung oder geistige Krankheit oder Behinderung verfällt; ein Erfolg nach Nummer 1 oder 2 und eine Einwilligung liegen nicht vor. | Körperverletzung (§ 223 Abs. 1): Wer eine andere Person körperlich mißhandelt oder an der Gesundheit schädigt, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. · Schwere Körperverletzung (§ 226 Abs. 1): Hat die Körperverletzung zur Folge, daß die verletzte Person das Sehvermögen auf einem Auge oder beiden Augen, das Gehör, das Sprechvermögen oder die Fortpflanzungsfähigkeit verliert, ein wichtiges Glied des Körpers verliert oder dauernd nicht mehr gebrauchen kann oder in erheblicher Weise dauernd entstellt wird oder in Siechtum, Lähmung oder geistige Krankheit oder Behinderung verfällt, so ist die Strafe Freiheitsstrafe von einem Jahr bis zu zehn Jahren; die Absätze 2 und 3 werden in diesem Zweig nicht gesondert ausgewiesen. | 4 | 0 |
| `bh-death-result-with-negligence` | Der Täter verursacht durch die Körperverletzung den Tod der verletzten Person, und ihm fällt hinsichtlich der Todesfolge wenigstens Fahrlässigkeit zur Last; eine Einwilligung liegt nicht vor. | Körperverletzung (§ 223 Abs. 1): Wer eine andere Person körperlich mißhandelt oder an der Gesundheit schädigt, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. · Körperverletzung mit Todesfolge (§ 227 Abs. 1): Verursacht der Täter durch die Körperverletzung (§§ 223 bis 226a) den Tod der verletzten Person, so ist die Strafe Freiheitsstrafe nicht unter drei Jahren; nach § 18 setzt die schwerere Strafe voraus, dass dem Täter hinsichtlich der Todesfolge wenigstens Fahrlässigkeit zur Last fällt, und ein minder schwerer Fall (§ 227 Abs. 2) wird in diesem Zweig nicht gesondert ausgewiesen. | 4 | 0 |
| `bh-death-result-without-negligence` | Der Täter verursacht durch die Körperverletzung den Tod der verletzten Person; Fahrlässigkeit hinsichtlich der Todesfolge liegt ausdrücklich nicht vor. | Körperverletzung (§ 223 Abs. 1): Wer eine andere Person körperlich mißhandelt oder an der Gesundheit schädigt, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. | 5 | 0 |
| `bh-death-result-negligence-open` | Der Täter verursacht durch die Körperverletzung den Tod der verletzten Person; ob ihm hinsichtlich der Todesfolge wenigstens Fahrlässigkeit zur Last fällt, ist ungeklärt. | Körperverletzung (§ 223 Abs. 1): Wer eine andere Person körperlich mißhandelt oder an der Gesundheit schädigt, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. | 4 | 1 |
| `bh-consent-not-unlawful` | Eine andere Person wird körperlich mißhandelt; die Tat geschieht mit Einwilligung der verletzten Person, und ein Verstoß gegen die guten Sitten liegt nicht vor. | Einwilligung (§ 228): Wer eine Körperverletzung mit Einwilligung der verletzten Person vornimmt, handelt nur dann rechtswidrig, wenn die Tat trotz der Einwilligung gegen die guten Sitten verstößt; bei festgestellter Einwilligung und festgestelltem Fehlen eines solchen Verstoßes ist die Tat nicht rechtswidrig. | 5 | 0 |
| `bh-consent-contrary-to-good-morals` | Eine andere Person wird körperlich mißhandelt; die Tat geschieht mit Einwilligung der verletzten Person, verstößt aber trotz der Einwilligung gegen die guten Sitten. | Körperverletzung (§ 223 Abs. 1): Wer eine andere Person körperlich mißhandelt oder an der Gesundheit schädigt, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. | 5 | 0 |
| `bh-consent-open` | Eine andere Person wird körperlich mißhandelt, und ein Verstoß gegen die guten Sitten liegt nicht vor; ob die Einwilligung der verletzten Person vorliegt, ist ungeklärt. | — | 4 | 2 |

## Tateinheit, Tatmehrheit und Gesamtstrafe nach §§ 52–55 StGB

[Quellenzuordnung](../sources/stgb-packages/concurrence.json) · [Lean-Modul](../GermanLegalLean/Statutes/StGB/Concurrence.lean)

| Fundstelle | Modelliert | Mit gestütztem und widerlegtem Fallbefund | Prämisse | Offen | Aussageninventar |
|---|---:|---:|---:|---:|---|
| § 52 | 3 | 0 | 0 | 0 | Teilinventar |
| § 53 | 2 | 0 | 0 | 0 | Teilinventar |
| § 54 | 5 | 2 | 0 | 0 | Teilinventar |
| § 55 | 1 | 1 | 0 | 0 | Teilinventar |

### Modellgrenzen

- Einzelstrafen und Gesamtstrafe werden in vollen Monaten oder Tagessätzen erfasst; ein Monat zählt bei gemischter Summe als 30 Tage. Die konkrete Höhe der Gesamtstrafe innerhalb des Rahmens (zusammenfassende Würdigung) ist nicht modelliert.
- Die Schwere bei Tateinheit wird nach lebenslanger Strafe, Höchstmaß und Mindestmaß verglichen. Gesonderte Geldstrafe (§ 52 Abs. 3, § 53 Abs. 2 Satz 2), Nebenstrafen und Maßnahmen (§ 52 Abs. 4, § 55 Abs. 2) sind nicht modelliert.
- Ob eine oder mehrere Handlungen vorliegen und ob Gesetzeskonkurrenz besteht, ist Eingabe.

| Ausgeführter Fall | Sachverhalt | Gestützte Ergebnisse | Widerlegt | Offen |
|---|---|---|---:|---:|
| `stgb-52-theft-coercion` | Eine Handlung verwirklicht Diebstahl und Nötigung. | Es wird nur auf eine Strafe erkannt: Freiheitsstrafe von 1 Monat bis 5 Jahren oder Geldstrafe von 5 bis 360 Tagessätzen | 0 | 0 |
| `stgb-52-minimum` | Eine Handlung verwirklicht gefährliche Körperverletzung und ein Gesetz mit drei Monaten Mindeststrafe. | Es wird nur auf eine Strafe erkannt: Freiheitsstrafe von 6 Monaten bis 10 Jahren | 0 | 0 |
| `stgb-52-murder` | Eine Handlung verwirklicht Raub und Mord. | Es wird nur auf eine Strafe erkannt: lebenslange Freiheitsstrafe | 0 | 0 |
| `stgb-53-prison` | Zwei Einbrüche: zwei Jahre und ein Jahr. | Auf eine Gesamtstrafe ist zu erkennen: Gesamtfreiheitsstrafe von 2 Jahren und 1 Monat bis 2 Jahren und 11 Monaten | 0 | 0 |
| `stgb-53-fines` | Zwei Geldstrafen: 90 und 60 Tagessätze. | Auf eine Gesamtstrafe ist zu erkennen: Gesamtgeldstrafe von 91 bis 149 Tagessätzen | 0 | 0 |
| `stgb-54-cap` | Zwei hohe Freiheitsstrafen: zehn und acht Jahre. | Auf eine Gesamtstrafe ist zu erkennen: Gesamtfreiheitsstrafe von 10 Jahren und 1 Monat bis 15 Jahren | 0 | 0 |
| `stgb-54-3-mixed` | Sechs Monate Freiheitsstrafe und 90 Tagessätze. | Auf eine Gesamtstrafe ist zu erkennen: Gesamtfreiheitsstrafe von 7 Monaten bis 8 Monaten | 0 | 0 |
| `stgb-54-life` | Neben lebenslanger Freiheitsstrafe ist eine zeitige verwirkt. | Auf eine Gesamtstrafe ist zu erkennen: lebenslange Freiheitsstrafe | 0 | 0 |
| `stgb-55-subsequent` | Nach rechtskräftiger, noch nicht vollstreckter Verurteilung wird eine frühere Tat abgeurteilt. | Auf eine Gesamtstrafe ist zu erkennen: Gesamtfreiheitsstrafe von 2 Jahren und 1 Monat bis 2 Jahren und 11 Monaten | 0 | 0 |
| `stgb-55-served` | Die frühere Strafe ist bereits vollstreckt. | — | 1 | 0 |
| `stgb-54-months-too-coarse` | Zwei Strafen von je einem Monat lassen sich in vollen Monaten nicht zusammenführen. | — | 1 | 0 |

## Strafantrag, Antragsfrist und Rücknahme nach §§ 77, 77b, 77d StGB

[Quellenzuordnung](../sources/stgb-packages/criminal-complaint.json) · [Lean-Modul](../GermanLegalLean/Statutes/StGB/CriminalComplaint.lean)

| Fundstelle | Modelliert | Mit gestütztem und widerlegtem Fallbefund | Prämisse | Offen | Aussageninventar |
|---|---:|---:|---:|---:|---|
| § 77 | 2 | 2 | 0 | 0 | Teilinventar |
| § 77b | 4 | 3 | 0 | 0 | Teilinventar |
| § 77d | 3 | 3 | 0 | 0 | Teilinventar |

### Modellgrenzen

- Das Fristende wird aus dem Kenntnistag über die BGB-Fristen (§ 187 Abs. 1, § 188 Abs. 2) berechnet und bei Sonnabend, Sonntag oder einem am Ort anerkannten allgemeinen Feiertag auf den nächsten Werktag verschoben. Fehlt die Feiertagslage für einen Kandidatentag, bleibt das Ergebnis offen.
- Übergang des Antragsrechts beim Tod (§ 77 Abs. 2, § 77b Abs. 4, § 77d Abs. 2), Vertretung (§ 77 Abs. 3, § 77b Abs. 2 Satz 2), Dienstvorgesetzte (§ 77a), wechselseitige Taten (§ 77c), Ruhen bei Sühneversuch (§ 77b Abs. 5) und Ermächtigung oder Strafverlangen (§ 77e) sind nicht modelliert.
- Ob die Tat nur auf Antrag verfolgbar ist und ob ein besonderes öffentliches Interesse den Antrag ersetzt, regelt der jeweilige Tatbestand und ist nicht Teil des Pakets.

| Ausgeführter Fall | Sachverhalt | Gestützte Ergebnisse | Widerlegt | Offen |
|---|---|---|---:|---:|
| `stgb-77b-timely` | Kenntnis am 10. März 2026, Antrag am 10. Juni 2026. | Die nur auf Antrag verfolgbare Tat kann verfolgt werden | 0 | 0 |
| `stgb-77b-late` | Der Antrag geht einen Tag nach Fristende ein. | — | 1 | 0 |
| `stgb-77b-easter` | Kenntnis am 3. Januar; das Fristende fällt auf Karfreitag, die Frist endet am Dienstag nach Ostern. | Die nur auf Antrag verfolgbare Tat kann verfolgt werden | 0 | 0 |
| `stgb-77b-3-second-victim` | Die erste Verletzte ist zu spät, der zweite Verletzte stellt rechtzeitig Antrag. | Die nur auf Antrag verfolgbare Tat kann verfolgt werden | 0 | 0 |
| `stgb-77d-withdrawn` | Die Verletzte nimmt den Antrag zurück und stellt ihn später erneut. | — | 1 | 0 |
| `stgb-77d-after-judgment` | Die Rücknahme wird erst nach rechtskräftigem Abschluss erklärt. | Die nur auf Antrag verfolgbare Tat kann verfolgt werden | 0 | 0 |
| `stgb-77-not-injured` | Ein Unbeteiligter stellt den Antrag. | — | 1 | 0 |
| `stgb-77b-holiday-open` | Die Feiertagslage am Fristende ist nicht festgestellt. | — | 0 | 1 |

## Urkundenfälschung, mittelbare Falschbeurkundung, amtliche Ausweise und Urkundenunterdrückung (§§ 267, 271, 273, 274 StGB)

[Quellenzuordnung](../sources/stgb-packages/document-offences.json) · [Lean-Modul](../GermanLegalLean/Statutes/StGB/DocumentOffences.lean)

| Fundstelle | Modelliert | Mit gestütztem und widerlegtem Fallbefund | Prämisse | Offen | Aussageninventar |
|---|---:|---:|---:|---:|---|
| § 267 | 8 | 2 | 0 | 0 | als vollständig ausgewiesen |
| § 271 | 4 | 1 | 0 | 0 | als vollständig ausgewiesen |
| § 273 | 4 | 3 | 0 | 0 | als vollständig ausgewiesen |
| § 274 | 4 | 1 | 0 | 0 | als vollständig ausgewiesen |

### Modellgrenzen

- Der Urkundenbegriff wird im Text der §§ 267, 271, 273, 274 nicht definiert. Verkörperte Willenserklärung oder Gedanke, Erkennbarkeit des Ausstellers, Eignung zur Beweissicherung und Bestimmung zur Beweissicherung sind vier getrennte Fallfeststellungen (Evidence-Prämissen) und werden nicht aus dem Tatgeschehen abgeleitet; bei § 274 Abs. 1 Nr. 1 genügt alternativ eine technische Aufzeichnung ohne diese Urkundenfeststellungen.
- § 272 ist im gepinnten XML-Text als „(weggefallen)“ mit ABSATZ „-“ ausgewiesen. Für § 272 wird weder ein Abschnitt noch eine Aussage oder ein Zweig angelegt; das Paket deckt nur die §§ 267, 271, 273 und 274 ab.
- Täuschungszweck (§§ 267, 271 Abs. 2, 273), Absicht der Nachteilszufügung (§ 274), besonders schwerer Fall (§ 267 Abs. 3; die Regelbeispiele Nr. 1 bis 4 werden als eine Feststellung gebündelt, „in der Regel“ wird nicht berechnet), Bandenmitgliedschaft, Gewerbsmäßigkeit und minder schwerer Fall (§ 267 Abs. 4), Entgelt beziehungsweise Bereicherungs- oder Schädigungsabsicht (§ 271 Abs. 3), Versuchshandlungen, Vorliegen eines amtlichen Ausweises, Strafbedrohung in § 267 oder § 274 (§ 273), Eigentums- und Verfügungsfeststellungen (§ 274) sowie Erheblichkeit, öffentliches Medium und Abweichungsart (§ 271) sind Fallfeststellungen. Rechtswidrigkeit, Schuld, Strafzumessung und Konkurrenzen werden nicht modelliert; die Strafrahmen stehen nur im Wortlaut der Ergebnistexte.
- Begriffe außerhalb der §§ 267, 271, 273, 274 werden nicht abgeleitet, insbesondere nicht die beweiserheblichen Daten (§ 202a Abs. 2). § 271 verlangt kein gesondertes Amtsträger-Merkmal; maßgeblich ist allein die Feststellung des Bewirkens einer öffentlichen Beurkundung oder Speicherung.
- Abweichungen zwischen Arbeitsbeschreibung und gepinntem Wortlaut: § 274 Abs. 1 Nr. 1 lautet hinsichtlich der Tathandlungen „vernichtet, beschädigt oder unterdrückt“ („unbrauchbar macht“ gehört zu Nr. 2 für Daten; „verbirgt“ steht nicht im Nr.-1-Wortlaut); § 274 Abs. 1 Nr. 3 (Grenzbezeichnung) ist einbezogen. § 271 Abs. 1 enthält vier unnummerierte Abweichungsalternativen statt Nummern 1 bis 3. Der gepinnte Text des § 274 enthält kein „widerrechtlich“; maßgeblich sind die Eigentums- und Verfügungsfeststellungen sowie die Absicht der Nachteilszufügung.
- Die Versuchs-Zweige bündeln Ansetzen und Zielrichtung in einer einzigen Feststellung. Die Abgrenzung von Versuch und Vollendung sowie der Rücktritt (§ 24) werden nicht modelliert.

| Ausgeführter Fall | Sachverhalt | Gestützte Ergebnisse | Widerlegt | Offen |
|---|---|---|---:|---:|
| `do-make-fake-document` | Eine Urkunde wird zur Täuschung im Rechtsverkehr als unechte Urkunde hergestellt. | Urkundenfälschung durch Herstellen einer unechten Urkunde zur Täuschung im Rechtsverkehr (§ 267 Abs. 1). | 17 | 0 |
| `do-alter-real-document` | Eine echte Urkunde wird zur Täuschung im Rechtsverkehr verfälscht. | Urkundenfälschung durch Verfälschen einer echten Urkunde zur Täuschung im Rechtsverkehr (§ 267 Abs. 1). | 17 | 0 |
| `do-use-fake-or-altered-document` | Eine unechte oder verfälschte Urkunde wird zur Täuschung im Rechtsverkehr gebraucht. | Urkundenfälschung durch Gebrauchen einer unechten oder verfälschten Urkunde zur Täuschung im Rechtsverkehr (§ 267 Abs. 1). | 17 | 0 |
| `do-forgery-without-deception-purpose` | Eine unechte Urkunde wird hergestellt, aber eine Täuschungsabsicht im Rechtsverkehr ist ausdrücklich nicht belegt. | — | 18 | 0 |
| `do-document-character-open` | Herstellen und Täuschungszweck sind belegt; ob die Urkunde zur Beweissicherung geeignet ist, ist ungeklärt. | — | 17 | 1 |
| `do-attempted-document-forgery` | Zur Täuschung im Rechtsverkehr wurde unmittelbar zu einer Urkundenfälschung angesetzt; die Vollendung ist nicht belegt. | Der Versuch der Urkundenfälschung ist strafbar (§ 267 Abs. 2). | 17 | 0 |
| `do-particularly-serious-forgery` | Eine unechte Urkunde wird zur Täuschung im Rechtsverkehr hergestellt; ein besonders schwerer Fall ist festgestellt. | Urkundenfälschung durch Herstellen einer unechten Urkunde zur Täuschung im Rechtsverkehr (§ 267 Abs. 1). · Besonders schwerer Fall der Urkundenfälschung: Freiheitsstrafe von sechs Monaten bis zu zehn Jahren (§ 267 Abs. 3). | 16 | 0 |
| `do-gang-commercial-forgery` | Eine unechte Urkunde wird zur Täuschung im Rechtsverkehr hergestellt; gewerbsmäßige Bandentat ohne minder schweren Fall ist festgestellt. | Urkundenfälschung durch Herstellen einer unechten Urkunde zur Täuschung im Rechtsverkehr (§ 267 Abs. 1). · Gewerbsmäßige Urkundenfälschung als Mitglied einer Bande: Freiheitsstrafe von einem Jahr bis zu zehn Jahren (§ 267 Abs. 4). | 16 | 0 |
| `do-gang-commercial-lesser-case` | Eine unechte Urkunde wird zur Täuschung im Rechtsverkehr hergestellt; gewerbsmäßige Bandentat in einem minder schweren Fall ist festgestellt. | Urkundenfälschung durch Herstellen einer unechten Urkunde zur Täuschung im Rechtsverkehr (§ 267 Abs. 1). · Minder schwerer Fall der gewerbsmäßigen Banden-Urkundenfälschung: Freiheitsstrafe von sechs Monaten bis zu fünf Jahren (§ 267 Abs. 4). | 16 | 0 |
| `do-indirect-false-certification` | Der Täter bewirkt eine öffentliche Beurkundung erheblicher Tatsachen, die von einer anderen Person abgegeben wurden. | Mittelbare Falschbeurkundung: Bewirken einer Beurkundung oder Speicherung in öffentlichen Urkunden, Büchern, Dateien oder Registern, die so nicht abgegeben oder geschehen ist (§ 271 Abs. 1). | 17 | 0 |
| `do-271-discrepancy-open` | Bewirken, Erheblichkeit und öffentliches Medium sind belegt; welche Abweichung der beurkundeten Angaben vorliegt, ist ungeklärt. | — | 17 | 1 |
| `do-use-false-certification` | Eine falsche öffentliche Beurkundung erheblicher, überhaupt nicht abgegebener Erklärungen wird zur Täuschung im Rechtsverkehr gebraucht. | Gebrauchen einer falschen Beurkundung oder Datenspeicherung zur Täuschung im Rechtsverkehr (§ 271 Abs. 2). | 17 | 0 |
| `do-qualified-indirect-false-certification` | Der Täter bewirkt eine öffentliche Beurkundung erheblicher Tatsachen in nicht zustehender Eigenschaft und handelt gegen Entgelt. | Mittelbare Falschbeurkundung: Bewirken einer Beurkundung oder Speicherung in öffentlichen Urkunden, Büchern, Dateien oder Registern, die so nicht abgegeben oder geschehen ist (§ 271 Abs. 1). · Qualifizierte mittelbare Falschbeurkundung gegen Entgelt oder in Bereicherungs- oder Schädigungsabsicht: Freiheitsstrafe von drei Monaten bis zu fünf Jahren (§ 271 Abs. 3). | 16 | 0 |
| `do-attempted-indirect-false-certification` | Unmittelbares Ansetzen zu einer mittelbaren Falschbeurkundung ist festgestellt; die Vollendung ist nicht belegt. | Der Versuch der mittelbaren Falschbeurkundung ist strafbar (§ 271 Abs. 4). | 17 | 0 |
| `do-remove-entry-from-official-id` | Zur Täuschung im Rechtsverkehr wird eine Eintragung in einem amtlichen Ausweis entfernt; eine Strafdrohung nach § 267 oder § 274 ist nicht belegt. | Verändern eines amtlichen Ausweises durch Entfernen, Unkenntlichmachen, Überdecken oder Unterdrücken einer Eintragung oder Entfernen einer einzelnen Seite zur Täuschung im Rechtsverkehr (§ 273 Abs. 1 Nr. 1). | 17 | 0 |
| `do-use-altered-official-id` | Ein derart veränderter amtlicher Ausweis wird zur Täuschung im Rechtsverkehr gebraucht; eine Strafdrohung nach § 267 oder § 274 ist nicht belegt. | Gebrauchen eines derart veränderten amtlichen Ausweises zur Täuschung im Rechtsverkehr (§ 273 Abs. 1 Nr. 2). | 17 | 0 |
| `do-official-id-act-threatened-under-267` | Eine Eintragung in einem amtlichen Ausweis wird zur Täuschung im Rechtsverkehr entfernt; die Tat ist in § 267 oder § 274 mit Strafe bedroht. | — | 18 | 0 |
| `do-attempted-official-id-alteration` | Unmittelbares Ansetzen zur Veränderung eines amtlichen Ausweises zur Täuschung im Rechtsverkehr ist festgestellt; die Vollendung ist nicht belegt. | Der Versuch des Veränderns amtlicher Ausweise ist strafbar (§ 273 Abs. 2). | 17 | 0 |
| `do-suppress-document` | Eine fremde Urkunde wird in der Absicht, einem anderen Nachteil zuzufügen, vernichtet. | Urkundenunterdrückung: Vernichten, Beschädigen oder Unterdrücken einer fremden Urkunde oder technischen Aufzeichnung in der Absicht, einem anderen Nachteil zuzufügen (§ 274 Abs. 1 Nr. 1). | 17 | 0 |
| `do-suppress-technical-recording` | Eine dem Täter nicht ausschließlich gehörende technische Aufzeichnung wird in Nachteilszufügungsabsicht unterdrückt; die Urkundeneigenschaft des Bezugsmaterials ist nicht belegt. | Urkundenunterdrückung: Vernichten, Beschädigen oder Unterdrücken einer fremden Urkunde oder technischen Aufzeichnung in der Absicht, einem anderen Nachteil zuzufügen (§ 274 Abs. 1 Nr. 1). | 17 | 0 |
| `do-destroy-own-document-only` | Eine nur dem Täter gehörende Urkunde wird in Nachteilszufügungsabsicht vernichtet; ein Fremdbezug der Urkunde ist ausdrücklich nicht belegt. | — | 18 | 0 |
| `do-delete-evidence-relevant-data` | Beweiserhebliche Daten, über die der Täter nicht ausschließlich verfügen darf, werden in Nachteilszufügungsabsicht gelöscht. | Unterdrückung beweiserheblicher Daten durch Löschen, Unterdrücken, Unbrauchbarmachen oder Verändern in der Absicht, einem anderen Nachteil zuzufügen (§ 274 Abs. 1 Nr. 2). | 17 | 0 |
| `do-boundary-mark` | Ein Grenzstein wird in der Absicht, einem anderen Nachteil zuzufügen, verrückt. | Veränderung einer Grenzbezeichnung in der Absicht, einem anderen Nachteil zuzufügen (§ 274 Abs. 1 Nr. 3). | 17 | 0 |
| `do-attempted-document-suppression` | Unmittelbares Ansetzen zu einer Urkundenunterdrückung in Nachteilszufügungsabsicht ist festgestellt; die Vollendung ist nicht belegt. | Der Versuch einer Tat nach § 274 Abs. 1 ist strafbar (§ 274 Abs. 2). | 17 | 0 |

## Fahrverbot, Entziehung der Fahrerlaubnis und Sperre nach §§ 44, 69, 69a StGB

[Quellenzuordnung](../sources/stgb-packages/driving-ban.json) · [Lean-Modul](../GermanLegalLean/Statutes/StGB/DrivingBan.lean)

| Fundstelle | Modelliert | Mit gestütztem und widerlegtem Fallbefund | Prämisse | Offen | Aussageninventar |
|---|---:|---:|---:|---:|---|
| § 44 | 3 | 1 | 0 | 0 | Teilinventar |
| § 69 | 2 | 2 | 0 | 0 | Teilinventar |
| § 69a | 7 | 4 | 0 | 0 | Teilinventar |

### Modellgrenzen

- Dauern werden in vollen Monaten erfasst; Fristende ist der Tag vor dem entsprechenden Kalendertag. Anstaltsverwahrung (§ 44 Abs. 3 Satz 3), mehrere Fahrverbote (§ 44 Abs. 4) und die Anrechnung nach § 69a Abs. 5 Satz 2 sind nicht modelliert.
- Ungeeignetheit, Widerlegung der Regelvermutung und Gefahrprognose für die lebenslange Sperre sind Eingaben; ob ein Katalogvergehen nach § 69 Abs. 2 vorliegt, ebenso.
- Ausnahmen für bestimmte Fahrzeugarten (§ 69a Abs. 2) und ausländische Führerscheine sind nicht Teil des Pakets.

| Ausgeführter Fall | Sachverhalt | Gestützte Ergebnisse | Widerlegt | Offen |
|---|---|---|---:|---:|
| `stgb-44-deposit` | Zwei Monate Fahrverbot, Führerschein neun Tage nach Rechtskraft abgegeben. | Das Fahrverbot wird am 2026-03-10 wirksam und endet mit Ablauf des 2026-05-09 | 0 | 0 |
| `stgb-44-late-deposit` | Der Führerschein wird erst zwei Monate nach Rechtskraft abgegeben. | Das Fahrverbot wird am 2026-04-01 wirksam und endet mit Ablauf des 2026-06-30 | 0 | 0 |
| `stgb-44-already-in-custody` | Der Führerschein war schon vor Rechtskraft verwahrt. | Das Fahrverbot wird am 2026-03-01 wirksam und endet mit Ablauf des 2026-04-30 | 0 | 0 |
| `stgb-44-too-long` | Ein Fahrverbot von sieben Monaten. | — | 1 | 0 |
| `stgb-69-drunk` | Trunkenheitsfahrt nach § 316, Sperre neun Monate. | Das Gericht entzieht die Fahrerlaubnis · Sperre bis zum Ablauf des 2026-11-30, vorzeitige Aufhebung frühestens nach 3 Monaten | 0 | 0 |
| `stgb-69-2-rebutted` | Die Regelvermutung ist ausnahmsweise widerlegt. | — | 2 | 0 |
| `stgb-69a-3-repeat` | Bereits eine Sperre in den letzten drei Jahren; neun Monate sind zu kurz. | Das Gericht entzieht die Fahrerlaubnis | 1 | 0 |
| `stgb-69a-4-provisional` | Vier Monate vorläufige Entziehung; Sperre drei Monate. | Das Gericht entzieht die Fahrerlaubnis · Sperre bis zum Ablauf des 2026-05-31, vorzeitige Aufhebung frühestens nach 3 Monaten | 0 | 0 |
| `stgb-69a-1-lifetime` | Sperre für immer, weil fünf Jahre nicht ausreichen. | Das Gericht entzieht die Fahrerlaubnis · Sperre für immer | 0 | 0 |
| `stgb-69a-too-long` | Eine befristete Sperre von 61 Monaten. | Das Gericht entzieht die Fahrerlaubnis | 1 | 0 |

## Untreue und Mißbrauch von Scheck- und Kreditkarten (§§ 266, 266b StGB)

[Quellenzuordnung](../sources/stgb-packages/embezzlement.json) · [Lean-Modul](../GermanLegalLean/Statutes/StGB/Embezzlement.lean)

| Fundstelle | Modelliert | Mit gestütztem und widerlegtem Fallbefund | Prämisse | Offen | Aussageninventar |
|---|---:|---:|---:|---:|---|
| § 266 | 3 | 3 | 1 | 0 | als vollständig ausgewiesen |
| § 266b | 1 | 1 | 1 | 0 | als vollständig ausgewiesen |

### Modellgrenzen

- Befugnisquelle (Gesetz, behördlicher Auftrag oder Rechtsgeschäft), Befugnisinhalt (Verfügen über fremdes Vermögen oder Verpflichten eines anderen), Mißbrauch der Befugnis, Pflichtquelle (Gesetz, behördlicher Auftrag, Rechtsgeschäft oder Treueverhältnis), Pflichtinhalt (Wahrnehmung fremder Vermögensinteressen), Pflichtverletzung und der dadurch verursachte Nachteil sind getrennte Fallfeststellungen und werden nicht aus einem Vertrags- oder Geschäftsverhältnis abgeleitet.
- Der gepinnte Text des § 266 Abs. 1 enthält keine Nummern 1 und 2 und kein ausdrückliches subjektives Merkmal wie eine Bereicherungs- oder Schädigungsabsicht; ein solches Merkmal wird nicht als Tatbestandsprämisse geführt. Vorsatz, Rechtswidrigkeit, Schuld und Rechtfertigungsgründe sind gesonderte Fragen.
- Missbrauchs- und Treubruchalternative sind zwei Zweige mit gemeinsamem Merkmalsteil: der Täter fügt dadurch dem, dessen Vermögensinteressen er zu betreuen hat, Nachteil zu. Ist dieses Merkmal nicht festgestellt, ist kein Zweig gestützt; ist es ungeklärt, bleibt der sonst erfüllte Zweig offen.
- § 266 Abs. 2 (§ 243 Abs. 2 und die §§ 247, 248a und 263 Abs. 3 gelten entsprechend) und § 266b Abs. 2 (§ 248a gilt entsprechend) werden als Prämissen geführt. Die entsprechende Anwendung der verwiesenen Vorschriften, etwa zu Geringwertigkeit, Antragserfordernis oder besonders schwerem Fall, ist kein eigenes Tatbestandselement der Zweige und nicht modelliert.
- § 266a (Vorenthalten und Veruntreuen von Arbeitsentgelt) ist nicht enthalten. Die Arbeitgeberpflichten des § 266a Abs. 1 bis 6 mit den Regelbeispielen des Absatzes 4 und der Nichtbestrafungsregel des Absatzes 6 sind ein gesonderter, hier nicht modellierter Ausschnitt.
- § 266b betrifft nach dem gepinnten Text den Mißbrauch von Scheck- und Kreditkarten und enthält keine Nummern 1 bis 4; die Kartenart, die Möglichkeit, den Aussteller zu einer Zahlung zu veranlassen, der Mißbrauch dieser Möglichkeit und die dadurch verursachte Schädigung des Ausstellers sind getrennte Feststellungen.
- Rechtswidrigkeit, Schuld, Rechtfertigungsgründe und Strafzumessung sind gesonderte Fragen; die Zweige entscheiden allein aus den festgestellten Tatbestandsprämissen.

| Ausgeführter Fall | Sachverhalt | Gestützte Ergebnisse | Widerlegt | Offen |
|---|---|---|---:|---:|
| `un-missbrauch-dispose-basic` | Die Befugnis ist durch Rechtsgeschäft eingeräumt, über fremdes Vermögen zu verfügen; sie wird mißbraucht und dadurch entsteht dem Betreuten ein Nachteil. | Untreue durch Mißbrauch der Befugnis (§ 266 Abs. 1): Wer die ihm durch Gesetz, behördlichen Auftrag oder Rechtsgeschäft eingeräumte Befugnis, über fremdes Vermögen zu verfügen oder einen anderen zu verpflichten, mißbraucht und dadurch dem, dessen Vermögensinteressen er zu betreuen hat, Nachteil zufügt, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. | 2 | 0 |
| `un-missbrauch-bind-by-law` | Die Befugnis ist durch Gesetz eingeräumt, einen anderen zu verpflichten; sie wird mißbraucht und dadurch entsteht dem Betreuten ein Nachteil. | Untreue durch Mißbrauch der Befugnis (§ 266 Abs. 1): Wer die ihm durch Gesetz, behördlichen Auftrag oder Rechtsgeschäft eingeräumte Befugnis, über fremdes Vermögen zu verfügen oder einen anderen zu verpflichten, mißbraucht und dadurch dem, dessen Vermögensinteressen er zu betreuen hat, Nachteil zufügt, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. | 2 | 0 |
| `un-missbrauch-by-official-order` | Die Befugnis ist durch behördlichen Auftrag eingeräumt, über fremdes Vermögen zu verfügen; sie wird mißbraucht und dadurch entsteht dem Betreuten ein Nachteil. | Untreue durch Mißbrauch der Befugnis (§ 266 Abs. 1): Wer die ihm durch Gesetz, behördlichen Auftrag oder Rechtsgeschäft eingeräumte Befugnis, über fremdes Vermögen zu verfügen oder einen anderen zu verpflichten, mißbraucht und dadurch dem, dessen Vermögensinteressen er zu betreuen hat, Nachteil zufügt, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. | 2 | 0 |
| `un-missbrauch-no-authority-source` | Die Befugnis ist weder durch Gesetz noch durch behördlichen Auftrag noch durch Rechtsgeschäft eingeräumt; Mißbrauch und Nachteil sind festgestellt. | — | 3 | 0 |
| `un-missbrauch-no-authority-content` | Die Befugnis besteht weder im Verfügen über fremdes Vermögen noch im Verpflichten eines anderen; Einräumung, Mißbrauch und Nachteil sind festgestellt. | — | 3 | 0 |
| `un-missbrauch-no-abuse` | Die Befugnis ist durch Rechtsgeschäft eingeräumt, über fremdes Vermögen zu verfügen; ein Mißbrauch ist nicht festgestellt, ein Nachteil ist festgestellt. | — | 3 | 0 |
| `un-missbrauch-no-disadvantage` | Die Befugnis wird mißbraucht, aber ein dadurch verursachter Nachteil des Betreuten ist nicht festgestellt. | — | 3 | 0 |
| `un-missbrauch-disadvantage-open` | Die Befugnis wird mißbraucht; ob dadurch ein Nachteil des Betreuten entsteht, ist ungeklärt. | — | 2 | 1 |
| `un-treubruch-fiduciary-relationship` | Kraft eines Treueverhältnisses obliegt die Pflicht, fremde Vermögensinteressen wahrzunehmen; sie wird verletzt und dadurch entsteht dem Betreuten ein Nachteil. | Untreue durch Verletzung der Vermögensbetreuungspflicht (§ 266 Abs. 1): Wer die ihm kraft Gesetzes, behördlichen Auftrags, Rechtsgeschäfts oder eines Treueverhältnisses obliegende Pflicht, fremde Vermögensinteressen wahrzunehmen, verletzt und dadurch dem, dessen Vermögensinteressen er zu betreuen hat, Nachteil zufügt, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. | 2 | 0 |
| `un-treubruch-by-official-order` | Kraft behördlichen Auftrags obliegt die Pflicht, fremde Vermögensinteressen wahrzunehmen; sie wird verletzt und dadurch entsteht dem Betreuten ein Nachteil. | Untreue durch Verletzung der Vermögensbetreuungspflicht (§ 266 Abs. 1): Wer die ihm kraft Gesetzes, behördlichen Auftrags, Rechtsgeschäfts oder eines Treueverhältnisses obliegende Pflicht, fremde Vermögensinteressen wahrzunehmen, verletzt und dadurch dem, dessen Vermögensinteressen er zu betreuen hat, Nachteil zufügt, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. | 2 | 0 |
| `un-treubruch-no-breach` | Kraft Gesetzes obliegt die Pflicht, fremde Vermögensinteressen wahrzunehmen; eine Pflichtverletzung ist nicht festgestellt, ein Nachteil ist festgestellt. | — | 3 | 0 |
| `un-treubruch-duty-source-open` | Die Pflicht, fremde Vermögensinteressen wahrzunehmen, wird verletzt und verursacht einen Nachteil; ob die Pflicht kraft Gesetzes, behördlichen Auftrags, Rechtsgeschäfts oder eines Treueverhältnisses obliegt, ist ungeklärt. | — | 2 | 1 |
| `un-card-cheque-basic` | Durch Überlassung einer Scheckkarte ist die Möglichkeit eingeräumt, den Aussteller zu einer Zahlung zu veranlassen; sie wird mißbraucht und der Aussteller wird dadurch geschädigt. | Mißbrauch von Scheck- und Kreditkarten (§ 266b Abs. 1): Wer die ihm durch die Überlassung einer Scheckkarte oder einer Kreditkarte eingeräumte Möglichkeit, den Aussteller zu einer Zahlung zu veranlassen, mißbraucht und diesen dadurch schädigt, wird mit Freiheitsstrafe bis zu drei Jahren oder mit Geldstrafe bestraft. | 2 | 0 |
| `un-card-credit-no-damage` | Durch Überlassung einer Kreditkarte ist die Möglichkeit eingeräumt, den Aussteller zu einer Zahlung zu veranlassen; sie wird mißbraucht, aber eine Schädigung des Ausstellers ist nicht festgestellt. | — | 3 | 0 |
| `un-card-no-payment-possibility` | Durch Überlassung einer Scheckkarte ist eine Möglichkeit eingeräumt; sie besteht nicht darin, den Aussteller zu einer Zahlung zu veranlassen, wird aber mißbraucht und schädigt den Aussteller. | — | 3 | 0 |
| `un-card-damage-open` | Die durch Überlassung einer Kreditkarte eingeräumte Möglichkeit, den Aussteller zu einer Zahlung zu veranlassen, wird mißbraucht; ob der Aussteller dadurch geschädigt wird, ist ungeklärt. | — | 2 | 1 |

## Vollstreckungsverjährung nach §§ 79–79b StGB

[Quellenzuordnung](../sources/stgb-packages/enforcement-limitation.json) · [Lean-Modul](../GermanLegalLean/Statutes/StGB/EnforcementLimitation.lean)

| Fundstelle | Modelliert | Mit gestütztem und widerlegtem Fallbefund | Prämisse | Offen | Aussageninventar |
|---|---:|---:|---:|---:|---|
| § 79 | 9 | 8 | 0 | 0 | Teilinventar |
| § 79a | 1 | 1 | 0 | 0 | Teilinventar |
| § 79b | 1 | 1 | 0 | 0 | Teilinventar |

### Modellgrenzen

- Die Frist läuft ab Rechtskraft in Jahren beziehungsweise Monaten; der letzte Tag ist der Tag vor dem entsprechenden Kalendertag. Ruhenstage nach § 79a werden als Zahl eingegeben und angehängt.
- Maßnahmen (§ 79 Abs. 1 und 4), Sicherungsverwahrung und die Ruhenstatbestände im Einzelnen (§ 79a Nr. 1–3) sind nicht modelliert; § 79 Abs. 5 ist nur für zugleich verhängte Strafen erfasst.
- Ob die Verlängerung nach § 79b vor Fristablauf gerichtlich angeordnet wurde, ist Eingabe.

| Ausgeführter Fall | Sachverhalt | Gestützte Ergebnisse | Widerlegt | Offen |
|---|---|---|---:|---:|
| `stgb-79-3-5-fine` | Geldstrafe von 20 Tagessätzen, rechtskräftig am 4. Mai 2020, Stichtag 4. Mai 2023. | Die Strafe darf nicht mehr vollstreckt werden · Die Vollstreckungsverjährung endet mit Ablauf des 2023-05-03 | 1 | 0 |
| `stgb-79-3-3-prison` | Zwei Jahre Freiheitsstrafe, rechtskräftig am 15. Januar 2015, Stichtag 15. Januar 2025. | Die Strafe darf nicht mehr vollstreckt werden · Die Vollstreckungsverjährung endet mit Ablauf des 2025-01-14 | 1 | 0 |
| `stgb-79-last-day` | Am letzten Tag der Frist darf noch vollstreckt werden. | Die Vollstreckungsverjährung endet mit Ablauf des 2025-01-14 | 2 | 0 |
| `stgb-79-2-life` | Lebenslange Freiheitsstrafe. | Die Vollstreckung verjährt nicht | 2 | 0 |
| `stgb-79-5-joint` | Sechs Monate Freiheitsstrafe und 20 Tagessätze zugleich, Stichtag 4. Mai 2024. | Die Vollstreckungsverjährung endet mit Ablauf des 2025-05-03 | 2 | 0 |
| `stgb-79a-suspended` | Die Vollstreckung war 30 Tage aufgeschoben. | Die Vollstreckungsverjährung endet mit Ablauf des 2025-02-13 | 2 | 0 |
| `stgb-79b-extended` | Die Frist wurde verlängert; der Verurteilte ist nicht auslieferbar. | Die Vollstreckungsverjährung endet mit Ablauf des 2030-01-14 | 2 | 0 |
| `stgb-79b-not-abroad` | Die Verlängerung stützt sich auf einen Aufenthalt, der die Auslieferung nicht hindert. | Die Vollstreckungsverjährung endet mit Ablauf des 2025-01-14 | 2 | 0 |
| `stgb-79-3-1-long-prison` | Zwölf Jahre Freiheitsstrafe. | Die Vollstreckungsverjährung endet mit Ablauf des 2040-01-14 | 2 | 0 |
| `stgb-79-3-2-prison` | Acht Jahre Freiheitsstrafe. | Die Vollstreckungsverjährung endet mit Ablauf des 2035-01-14 | 2 | 0 |
| `stgb-79-3-4-fine` | Geldstrafe von 90 Tagessätzen. | Die Vollstreckungsverjährung endet mit Ablauf des 2025-05-03 | 2 | 0 |

## Falsche uneidliche Aussage, Meineid, falsche Versicherung an Eides Statt, Aussagenotstand, Berichtigung und Fahrlässigkeit (§§ 153–158, 161 StGB)

[Quellenzuordnung](../sources/stgb-packages/false-testimony.json) · [Lean-Modul](../GermanLegalLean/Statutes/StGB/FalseTestimony.lean)

| Fundstelle | Modelliert | Mit gestütztem und widerlegtem Fallbefund | Prämisse | Offen | Aussageninventar |
|---|---:|---:|---:|---:|---|
| § 153 | 1 | 1 | 0 | 0 | als vollständig ausgewiesen |
| § 154 | 2 | 2 | 0 | 0 | als vollständig ausgewiesen |
| § 155 | 2 | 2 | 0 | 0 | als vollständig ausgewiesen |
| § 156 | 1 | 1 | 0 | 0 | als vollständig ausgewiesen |
| § 157 | 2 | 0 | 0 | 0 | als vollständig ausgewiesen |
| § 158 | 3 | 3 | 0 | 0 | als vollständig ausgewiesen |
| § 161 | 3 | 3 | 0 | 0 | als vollständig ausgewiesen |

### Modellgrenzen

- §§ 159 (Versuch der Anstiftung zur Falschaussage) und 160 (Verleitung zur Falschaussage) sind nicht Gegenstand dieses Pakets; die Anstiftung und Verleitung eines anderen bleiben eine gesonderte Prüfung.
- Objektive Falschheit der Aussage, die Zuständigkeit der Vernehmungs- oder Abnahmestelle, die Eigenschaft als Zeuge oder Sachverständiger sowie das Wider-besseres-Wissen (Vorsatz) oder die Fahrlässigkeit sind getrennt festzustellende Fallprämissen; die §§ 153, 154 und 156 setzen im Modell Wissen wider besseres Wissen voraus, § 161 Abs. 1 dagegen Fahrlässigkeit bei einer Handlung der §§ 154 bis 156 (nicht bei § 153).
- Die Bezeichnung für die zur Abnahme zuständige Stelle und die Annahme des § 156 folgen dem Handoff aus dem BGB-Paket AccountingAndSwornStatements (givenBeforeCompetentAcceptanceAuthority); ob eine Behörde zur Abnahme einer Versicherung an Eides Statt zuständig ist, bleibt Feststellung im Einzelfall.
- § 157 und § 158 Abs. 1 sind Ermessensregeln (kann mildern, von Strafe absehen); das Modell bildet nur die tatbestandlichen Voraussetzungen der Ermessensentscheidung ab, nicht ihre Ausübung oder die Strafhöhe. Nur § 161 Abs. 2 ordnet Straflosigkeit zwingend an, wenn die fahrlässig falsche Angabe rechtzeitig berichtigt wird.
- Rechtzeitigkeit der Berichtigung folgt aus dem Fehlen der Verspätungsgründe des § 158 Abs. 2 (Verwertbarkeit bei der Entscheidung, Nachteil für einen anderen, Anzeige oder Untersuchung); diese Gründe und der Berichtigungsort des § 158 Abs. 3 sind eigene Feststellungen, die bei § 161 Abs. 2 entsprechend gelten.
- Die Schuldfeststellung des § 157 Abs. 1 (Meineid oder falsche uneidliche Aussage) und der Rettungszweck davor sind eigene Prämissen und werden nicht aus den übrigen Tatbestandsmerkmalen abgeleitet. Strafrahmen werden nicht berechnet.

| Ausgeführter Fall | Sachverhalt | Gestützte Ergebnisse | Widerlegt | Offen |
|---|---|---|---:|---:|
| `ft-false-unsworn-before-court` | Als Zeuge vor Gericht uneidlich wider besseres Wissen falsch ausgesagt. | Falsche uneidliche Aussage: Als Zeuge oder Sachverständiger vor Gericht oder vor einer anderen zur eidlichen Vernehmung zuständigen Stelle uneidlich falsch ausgesagt (§ 153). | 13 | 0 |
| `ft-false-unsworn-before-competent-authority` | Als Sachverständiger vor einer anderen zur eidlichen Vernehmung zuständigen Stelle uneidlich falsch ausgesagt. | Falsche uneidliche Aussage: Als Zeuge oder Sachverständiger vor Gericht oder vor einer anderen zur eidlichen Vernehmung zuständigen Stelle uneidlich falsch ausgesagt (§ 153). | 13 | 0 |
| `ft-false-unsworn-incompetent-place` | Vor einer unzuständigen Stelle als Zeuge uneidlich falsch ausgesagt; die Zuständigkeit ist ausdrücklich verneint. | — | 14 | 0 |
| `ft-true-unsworn-statement` | Uneidlich vor Gericht ausgesagt; objektive Falschheit ist ausdrücklich verneint. | — | 14 | 0 |
| `ft-perjury-before-court` | Vor Gericht falsch geschworen. | Meineid: Vor Gericht oder vor einer anderen zur Abnahme von Eiden zuständigen Stelle falsch geschworen (§ 154 Abs. 1). | 13 | 0 |
| `ft-perjury-less-serious` | Falsch geschworen; ein minder schwerer Fall liegt vor. | Meineid in einem minder schweren Fall (§ 154 Abs. 2). | 13 | 0 |
| `ft-oath-substitute-affirmation` | Statt des Eides die den Eid ersetzende Bekräftigung falsch abgegeben. | Meineid: Vor Gericht oder vor einer anderen zur Abnahme von Eiden zuständigen Stelle falsch geschworen (§ 154 Abs. 1). · Die den Eid ersetzende Bekräftigung steht dem Eid gleich (§ 155 Nr. 1). | 12 | 0 |
| `ft-reliance-on-earlier-oath` | Auf einen früheren Eid berufen und falsch ausgesagt. | Meineid: Vor Gericht oder vor einer anderen zur Abnahme von Eiden zuständigen Stelle falsch geschworen (§ 154 Abs. 1). · Die Berufung auf einen früheren Eid oder eine frühere Bekräftigung steht dem Eid gleich (§ 155 Nr. 2). | 12 | 0 |
| `ft-false-affidavit-competent-authority` | Vor der zur Abnahme zuständigen Behörde eine falsche Versicherung an Eides Statt abgegeben. | Falsche Versicherung an Eides Statt vor einer zur Abnahme zuständigen Behörde falsch abgegeben (§ 156). | 13 | 0 |
| `ft-false-statement-by-reference` | Vor der zuständigen Behörde unter Berufung auf eine Versicherung an Eides Statt falsch ausgesagt. | Unter Berufung auf eine Versicherung an Eides Statt vor einer zur Abnahme zuständigen Behörde falsch ausgesagt (§ 156). | 13 | 0 |
| `ft-false-affidavit-incompetent-authority` | Eine Versicherung an Eides Statt wurde falsch abgegeben, aber nicht vor der zur Abnahme zuständigen Behörde. | — | 14 | 0 |
| `ft-negligent-false-oath` | Falsch geschworen, jedoch nur fahrlässig und nicht wider besseres Wissen. | Fahrlässiger Falscheid oder fahrlässige falsche Versicherung an Eides Statt aus einer Handlung der §§ 154 bis 156 (§ 161 Abs. 1). | 13 | 0 |
| `ft-negligent-false-unsworn-only` | Nur fahrlässig uneidlich falsch ausgesagt; ein Eid oder eine Versicherung an Eides Statt liegt nicht vor. | — | 14 | 0 |
| `ft-timely-correction-of-perjury` | Nach dem Meineid die falsche Angabe rechtzeitig bei der zuständigen Stelle berichtigt; kein Verspätungsgrund liegt vor. | Meineid: Vor Gericht oder vor einer anderen zur Abnahme von Eiden zuständigen Stelle falsch geschworen (§ 154 Abs. 1). · Rechtzeitige Berichtigung: Das Gericht kann die Strafe wegen Meineids, falscher Versicherung an Eides Statt oder falscher uneidlicher Aussage mildern oder von Strafe absehen (§ 158 Abs. 1). · Die Berichtigung kann bei der Stelle der falschen Angabe oder der sie prüfenden Stelle sowie bei Gericht, Staatsanwalt oder Polizeibehörde erfolgen (§ 158 Abs. 3). | 11 | 0 |
| `ft-late-correction-disadvantage` | Die falsche Angabe erst berichtigt, nachdem aus der Tat ein Nachteil für einen anderen entstanden ist. | Meineid: Vor Gericht oder vor einer anderen zur Abnahme von Eiden zuständigen Stelle falsch geschworen (§ 154 Abs. 1). · Die Berichtigung ist verspätet, wenn sie bei der Entscheidung nicht mehr verwertet werden kann, ein Nachteil für einen anderen entstanden ist oder schon eine Anzeige erstattet oder Untersuchung eingeleitet worden ist (§ 158 Abs. 2). · Die Berichtigung kann bei der Stelle der falschen Angabe oder der sie prüfenden Stelle sowie bei Gericht, Staatsanwalt oder Polizeibehörde erfolgen (§ 158 Abs. 3). | 11 | 0 |
| `ft-correction-wrong-place` | Eine Berichtigung ist erfolgt, aber nicht bei einer Stelle des § 158 Abs. 3. | Meineid: Vor Gericht oder vor einer anderen zur Abnahme von Eiden zuständigen Stelle falsch geschworen (§ 154 Abs. 1). | 13 | 0 |
| `ft-negligent-timely-correction-impunity` | Fahrlässig falsch geschworen und die Angabe rechtzeitig berichtigt. | Die Berichtigung kann bei der Stelle der falschen Angabe oder der sie prüfenden Stelle sowie bei Gericht, Staatsanwalt oder Polizeibehörde erfolgen (§ 158 Abs. 3). · Fahrlässiger Falscheid oder fahrlässige falsche Versicherung an Eides Statt aus einer Handlung der §§ 154 bis 156 (§ 161 Abs. 1). · Straflosigkeit bei rechtzeitiger Berichtigung der fahrlässig falschen Angabe; § 158 Abs. 2 und 3 gelten entsprechend (§ 161 Abs. 2). | 11 | 0 |
| `ft-negligent-correction-after-complaint` | Fahrlässig falsche Versicherung an Eides Statt; berichtigt erst nach Erstattung einer Anzeige. | Die Berichtigung ist verspätet, wenn sie bei der Entscheidung nicht mehr verwertet werden kann, ein Nachteil für einen anderen entstanden ist oder schon eine Anzeige erstattet oder Untersuchung eingeleitet worden ist (§ 158 Abs. 2). · Die Berichtigung kann bei der Stelle der falschen Angabe oder der sie prüfenden Stelle sowie bei Gericht, Staatsanwalt oder Polizeibehörde erfolgen (§ 158 Abs. 3). · Fahrlässiger Falscheid oder fahrlässige falsche Versicherung an Eides Statt aus einer Handlung der §§ 154 bis 156 (§ 161 Abs. 1). | 11 | 0 |
| `ft-aussagenotstand-relative` | Die Unwahrheit wurde gesagt, um einen Angehörigen vor Bestrafung zu bewahren. | Meineid: Vor Gericht oder vor einer anderen zur Abnahme von Eiden zuständigen Stelle falsch geschworen (§ 154 Abs. 1). · Aussagenotstand: Das Gericht kann die Strafe mildern und bei uneidlicher Aussage auch ganz von Strafe absehen, wenn der Täter die Unwahrheit sagte, um von einem Angehörigen oder sich selbst die Gefahr abzuwenden, bestraft oder einer freiheitsentziehenden Maßregel unterworfen zu werden (§ 157 Abs. 1). | 12 | 0 |
| `ft-not-yet-oath-capable-minor` | Ein noch nicht Eidesmündiger hat als Zeuge uneidlich falsch ausgesagt. | Das Gericht kann mildern oder ganz von Strafe absehen, wenn ein noch nicht Eidesmündiger uneidlich falsch ausgesagt hat (§ 157 Abs. 2). | 13 | 0 |
| `ft-falsity-open` | Ob die uneidliche Aussage objektiv falsch war, ist ungeklärt. | — | 13 | 1 |

## Geldstrafe, Zahlungserleichterungen, Ersatzfreiheitsstrafe und Anrechnung nach §§ 40, 42, 43, 51 StGB

[Quellenzuordnung](../sources/stgb-packages/fine.json) · [Lean-Modul](../GermanLegalLean/Statutes/StGB/Fine.lean)

| Fundstelle | Modelliert | Mit gestütztem und widerlegtem Fallbefund | Prämisse | Offen | Aussageninventar |
|---|---:|---:|---:|---:|---|
| § 40 | 2 | 2 | 0 | 0 | Teilinventar |
| § 42 | 1 | 0 | 0 | 0 | Teilinventar |
| § 43 | 3 | 3 | 0 | 0 | als vollständig ausgewiesen |
| § 51 | 3 | 2 | 0 | 0 | Teilinventar |

### Modellgrenzen

- Zahl und Höhe der Tagessätze sind Eingaben; die Bemessung nach Einkommen (§ 40 Abs. 2 Satz 1–3, Abs. 3) ist nicht modelliert. Zahlungen tilgen nur volle Tagessätze.
- Bei ungerader Zahl offener Tagessätze wird der halbe Tag Ersatzfreiheitsstrafe abgerundet; das ist eine Modellannahme.
- Anrechnung ausländischer Strafen (§ 51 Abs. 3, Abs. 4 Satz 2), Ersetzung früherer Strafen (§ 51 Abs. 2) und die Fahrerlaubnis (§ 51 Abs. 5) sind nicht modelliert; die Gründe für den Ausschluss der Anrechnung sind Eingabe.

| Ausgeführter Fall | Sachverhalt | Gestützte Ergebnisse | Widerlegt | Offen |
|---|---|---|---:|---:|
| `stgb-40-fine` | 60 Tagessätze zu 40 Euro. | Geldstrafe von 60 Tagessätzen zu je 40 Euro, insgesamt 2400 Euro | 1 | 2 |
| `stgb-40-rate-too-high` | Ein Tagessatz von 30.001 Euro überschreitet § 40 Abs. 2 Satz 4. | — | 4 | 0 |
| `stgb-51-credit` | Zehn Tage Untersuchungshaft werden angerechnet. | Geldstrafe von 60 Tagessätzen zu je 40 Euro, insgesamt 2400 Euro · Auf die Geldstrafe werden 10 Tagessätze angerechnet | 0 | 2 |
| `stgb-51-withheld` | Das Gericht schließt die Anrechnung aus. | Geldstrafe von 60 Tagessätzen zu je 40 Euro, insgesamt 2400 Euro | 1 | 2 |
| `stgb-43-substitute` | Nach Anrechnung von zehn Tagen und Zahlung von 1.000 Euro ist der Rest uneinbringlich. | Geldstrafe von 60 Tagessätzen zu je 40 Euro, insgesamt 2400 Euro · Auf die Geldstrafe werden 10 Tagessätze angerechnet · Ersatzfreiheitsstrafe von 12 Tagen für 25 offene Tagessätze | 0 | 1 |
| `stgb-43-paid` | Die Geldstrafe ist vollständig bezahlt. | Geldstrafe von 60 Tagessätzen zu je 40 Euro, insgesamt 2400 Euro | 2 | 1 |
| `stgb-43-one-day` | Ein einziger Tagessatz ist offen und uneinbringlich. | Geldstrafe von 60 Tagessätzen zu je 40 Euro, insgesamt 2400 Euro · Ersatzfreiheitsstrafe von 1 Tag für 1 offenen Tagessatz | 1 | 1 |
| `stgb-42-relief` | Sofortige Zahlung ist nicht zuzumuten. | Geldstrafe von 60 Tagessätzen zu je 40 Euro, insgesamt 2400 Euro · Das Gericht bewilligt eine Zahlungsfrist oder Teilzahlungen | 1 | 1 |

## Geltung für Auslandstaten in anderen Fällen nach § 7 StGB

[Quellenzuordnung](../sources/stgb-packages/foreign-acts.json) · [Lean-Modul](../GermanLegalLean/Statutes/StGB/ForeignActs.lean)

| Fundstelle | Modelliert | Mit gestütztem und widerlegtem Fallbefund | Prämisse | Offen | Aussageninventar |
|---|---:|---:|---:|---:|---|
| § 7 | 4 | 3 | 0 | 0 | als vollständig ausgewiesen |

### Modellgrenzen

- Ob die Tat im Ausland begangen ist, richtet sich nach § 9 (Paket „Zeit und Ort der Tat“) und ist hier Eingabe.
- Strafbarkeit am Tatort, fehlende Strafgewalt, Staatsangehörigkeit und Auslieferungslage sind Eingaben; das Auslieferungsrecht selbst ist nicht modelliert.
- Die Kataloge der §§ 5 und 6 sowie Verfolgungsverzichte nach §§ 153c ff. StPO sind nicht Teil des Pakets.

| Ausgeführter Fall | Sachverhalt | Gestützte Ergebnisse | Widerlegt | Offen |
|---|---|---|---:|---:|
| `stgb-7-1-tourist` | Diebstahl zum Nachteil eines deutschen Touristen in Spanien. | Das deutsche Strafrecht gilt für die Auslandstat gegen einen Deutschen | 1 | 0 |
| `stgb-7-1-not-punishable` | Die Tat ist am Tatort nicht strafbar. | — | 2 | 0 |
| `stgb-7-1-high-seas` | Die Tat geschieht auf hoher See ohne Strafgewalt. | Das deutsche Strafrecht gilt für die Auslandstat gegen einen Deutschen | 1 | 0 |
| `stgb-7-2-1-german` | Ein Deutscher begeht in Frankreich einen Betrug. | Das deutsche Strafrecht gilt für die Auslandstat wegen der Person des Täters | 1 | 0 |
| `stgb-7-2-1-naturalised` | Der Täter wird nach der Tat eingebürgert. | Das deutsche Strafrecht gilt für die Auslandstat wegen der Person des Täters | 1 | 0 |
| `stgb-7-2-2-foreigner` | Ein Ausländer wird in Deutschland betroffen; ein Auslieferungsersuchen bleibt aus. | Das deutsche Strafrecht gilt für die Auslandstat wegen der Person des Täters | 1 | 0 |
| `stgb-7-2-2-extradited` | Der Ausländer wird ausgeliefert. | — | 2 | 0 |
| `stgb-7-domestic` | Die Tat wurde im Inland begangen; § 3 ist einschlägig. | — | 2 | 0 |

## Einziehung von Taterträgen, Tatprodukten und Tatmitteln (§§ 73 bis 74f StGB)

[Quellenzuordnung](../sources/stgb-packages/forfeiture.json) · [Lean-Modul](../GermanLegalLean/Statutes/StGB/Forfeiture.lean)

| Fundstelle | Modelliert | Mit gestütztem und widerlegtem Fallbefund | Prämisse | Offen | Aussageninventar |
|---|---:|---:|---:|---:|---|
| § 73 | 4 | 1 | 0 | 0 | als vollständig ausgewiesen |
| § 73a | 2 | 0 | 0 | 0 | als vollständig ausgewiesen |
| § 73b | 7 | 4 | 0 | 0 | als vollständig ausgewiesen |
| § 73c | 2 | 1 | 0 | 0 | als vollständig ausgewiesen |
| § 74 | 4 | 0 | 0 | 0 | als vollständig ausgewiesen |
| § 74a | 3 | 0 | 0 | 0 | als vollständig ausgewiesen |
| § 74b | 9 | 5 | 0 | 0 | als vollständig ausgewiesen |
| § 74c | 4 | 0 | 0 | 0 | als vollständig ausgewiesen |
| § 74d | 9 | 0 | 0 | 0 | als vollständig ausgewiesen |
| § 74e | 1 | 0 | 0 | 0 | als vollständig ausgewiesen |
| § 74f | 6 | 3 | 0 | 0 | als vollständig ausgewiesen |

### Modellgrenzen

- Maßgeblich ist der gepinnte Wortlaut: Die Vorschriften sprechen von Einziehung, nicht von Verfall. § 73a ist die erweiterte Einziehung von Taterträgen, nicht der Wertersatz; der Wertersatz der Taterträge steht in § 73c und wird aufgenommen, weil er zwischen §§ 73b und 74 steht und § 73 Abs. 3 verknüpft. § 74f ist der Grundsatz der Verhältnismäßigkeit, nicht die selbständige Einziehung; diese steht in § 76a außerhalb der §§ 73 bis 74f und wird nicht modelliert.
- § 74 Abs. 1 enthält keine Nummern: Tatprodukte (durch vorsätzliche Tat hervorgebracht) und Tatmittel (zur Begehung oder Vorbereitung gebraucht oder bestimmt) sind zwei Alternativen desselben Satzes. Tatobjekte (§ 74 Abs. 2) werden nur über die Feststellung einer maßgeblichen besonderen Vorschrift verzweigt; besondere Einziehungsvorschriften außerhalb dieses Pakets werden nicht modelliert.
- Beträge werden in Eurocent als Option Nat eingegeben; fehlende Beträge halten den Zweig offen. § 73c Satz 1 verlangt Geldbetrag gleich Wert des Erlangten, § 73b Abs. 2 beim entsprechenden Gegenstand Geldbetrag gleich Wert des Erlangten, § 74c Abs. 1 Geldbetrag gleich Gegenstandswert und § 74c Abs. 2 Satz 2 beim Wertersatz neben der Einziehung Geldbetrag gleich Belastungswert. § 73c Satz 2 wird als Fehlbetrag modelliert: Geldbetrag plus verbliebener Gegenstandswert muss dem Wert des zunächst Erlangten entsprechen. Ob ein Betrag geschätzt werden kann (§ 74c Abs. 3), ist eine eigene Feststellung; Bewertungen werden nicht nachgerechnet.
- Kann-Anordnungen (§§ 73 Abs. 3, 73b Abs. 3, 74 Abs. 1, 74a, 74b Abs. 1, 74c) werden nur über ihre gesetzlichen Voraussetzungen verzweigt; das Ermessen des Gerichts und die Verhältnismäßigkeit im Einzelfall werden nicht abgeleitet, soweit § 74f sie nicht als eigene Feststellungen verlangt.
- § 73b Abs. 1 Nummern 2 und 3 fassen ihre Buchstaben a und b als Alternative je Nummer zusammen; die Satz-2-Schranke (vorherige entgeltliche Übertragung mit rechtlichem Grund an einen Unwissenden) sperrt nur Nummer 2 und 3 und nur bei ausdrücklichem Beleg. § 73b Abs. 2 erfasst gezogene Nutzungen ohne Betragsgleichheit.
- Derselbe leichtfertige Beitrag und derselbe verwerfliche Erwerb in Kenntnis werden für § 74a Nr. 1 und 2 und für den Entschädigungsausschluss des § 74b Abs. 3 Satz 1 Nr. 1 wiederverwendet; die normative Zuordnung bleibt je Zweig getrennt. Entschädigungsbeträge nach Verkehrswert (§ 74b Abs. 2, § 74d Abs. 5) werden nicht berechnet.
- § 74c Abs. 2 wird nur für die Neben-Anordnung mit der Höhenregel des Satzes 2 verzweigt; die Statt-Alternative des Satzes 1 ist in der Voraussetzung mitenthalten, aber kein eigener Höhenzweig. § 75 (Wirkung der Einziehung, Rechte Dritter) und § 76 (nachträglicher Wertersatz) liegen außerhalb der §§ 73 bis 74f und werden nicht modelliert.
- § 74d Abs. 2 bündelt die drei Umfangsalternativen (Besitz der Mitwirkenden, öffentliches Auslegen, Versenden ohne Aushändigung) zu einer Feststellung. Der Gleichstellungszweig des § 74d Abs. 4 prüft nur das Öffentlich-Zugänglich-Machen und die Voraussetzungen der Absätze 1 bis 3 nicht erneut. § 11 Abs. 3 (Inhaltsbegriff) wird nicht mitmodelliert.
- § 74e bündelt die Nummern 1 bis 5 zu einer Feststellung der leitenden Funktion; die Zurechnung setzt zusätzlich die Eignung der Handlung unter den übrigen Voraussetzungen der §§ 74 bis 74c voraus. Die entsprechende Geltung des § 14 Abs. 3 wird nicht gesondert verzweigt.
- § 74f verzweigt die Fallgruppen (§§ 74, 74a einerseits; §§ 74 bis 74b und 74d andererseits) und die Anweisungsalternativen als Feststellungen. Befolgung und Nichtbefolgung der Anweisung werden getrennt eingegeben und nicht voneinander abgeleitet. Ein außer-Verhältnis-Stehen wird nicht aus Beträgen oder der Tat Strafe abgeleitet.
- Die zeitliche Geltung für die Einziehung (§ 2 Abs. 5) und die selbständige Einziehung (§ 76a) sind außerhalb dieses Pakets; die Entscheidungs- und Rechtskraftzeitpunkte werden nur als Beobachtungen zum Bezugspunkt geführt.

| Ausgeführter Fall | Sachverhalt | Gestützte Ergebnisse | Widerlegt | Offen |
|---|---|---|---:|---:|
| `fo-proceeds-73-1` | Der Täter hat durch eine rechtswidrige Tat 1000 Euro erlangt. | Der Täter oder Teilnehmer hat durch eine rechtswidrige Tat oder für sie etwas erlangt; das Gericht ordnet dessen Einziehung an (§ 73 Abs. 1). | 36 | 0 |
| `fo-benefits-and-substitute-73` | Der Teilnehmer hat Nutzungen gezogen und Gegenstände durch Veräußerung des Erlangten sowie auf Grund eines erlangten Rechts erworben. | Der Täter oder Teilnehmer hat Nutzungen aus dem Erlangten gezogen; das Gericht ordnet auch deren Einziehung an (§ 73 Abs. 2). · Das Gericht kann die Einziehung der Gegenstände anordnen, die der Täter oder Teilnehmer durch Veräußerung des Erlangten oder als Ersatz für dessen Zerstörung, Beschädigung oder Entziehung erworben hat (§ 73 Abs. 3 Nr. 1). · Das Gericht kann die Einziehung der Gegenstände anordnen, die der Täter oder Teilnehmer auf Grund eines erlangten Rechts erworben hat (§ 73 Abs. 3 Nr. 2). | 34 | 0 |
| `fo-no-proceeds-refuted` | Der Täter hat durch die Tat ausdrücklich nichts erlangt. | — | 37 | 0 |
| `fo-proceeds-open` | Ob der Täter durch die Tat etwas erlangt hat, ist ungeklärt. | — | 36 | 1 |
| `fo-extended-73a` | Eine rechtswidrige Tat ist begangen; Gegenstände des Täters stammen aus anderen rechtswidrigen Taten, die frühere Anordnung wird berücksichtigt. | Ist eine rechtswidrige Tat begangen worden, ordnet das Gericht die Einziehung von Gegenständen des Täters oder Teilnehmers auch dann an, wenn diese durch andere rechtswidrige Taten oder für sie erlangt worden sind (§ 73a Abs. 1). · Bei erneuter Entscheidung über die Einziehung nach § 73a Abs. 1 berücksichtigt das Gericht die bereits ergangene Anordnung (§ 73a Abs. 2). | 35 | 0 |
| `fo-other-acted-for-him-73b-nr1` | Ein anderer hat durch die Tat etwas erlangt und der Täter hat für ihn gehandelt. | Die Einziehung nach § 73 richtet sich gegen einen anderen, der durch die Tat etwas erlangt hat und für den der Täter oder Teilnehmer gehandelt hat (§ 73b Abs. 1 Satz 1 Nr. 1). | 36 | 0 |
| `fo-other-gratuitous-73b-nr2` | Dem anderen wurde das Erlangte unentgeltlich übertragen; eine unschuldige Vorübertragung ist nicht festgestellt. | Die Einziehung richtet sich gegen einen anderen, dem das Erlangte unentgeltlich oder ohne rechtlichen Grund übertragen wurde oder der bei der Übertragung erkannt hat oder hätte erkennen müssen, dass es aus einer rechtswidrigen Tat herrührt (§ 73b Abs. 1 Satz 1 Nr. 2). | 36 | 0 |
| `fo-other-innocent-prior-blocks-73b` | Der andere ist Erbe, doch das Erlangte wurde zuvor einem Unwissenden entgeltlich mit rechtlichem Grund übertragen. | — | 37 | 0 |
| `fo-other-inherited-73b-nr3` | Das Erlangte ist auf den anderen als Erben übergegangen. | Die Einziehung richtet sich gegen einen anderen, auf den das Erlangte als Erbe übergegangen ist oder als Pflichtteilsberechtigter oder Vermächtnisnehmer übertragen worden ist (§ 73b Abs. 1 Satz 1 Nr. 3). | 36 | 0 |
| `fo-other-knowing-equivalent-73b` | Einem anderen wurde das Erlangte mit Erkennen übertragen; er erlangte einen gleichwertigen Gegenstand und Nutzungen daneben. | Die Einziehung richtet sich gegen einen anderen, dem das Erlangte unentgeltlich oder ohne rechtlichen Grund übertragen wurde oder der bei der Übertragung erkannt hat oder hätte erkennen müssen, dass es aus einer rechtswidrigen Tat herrührt (§ 73b Abs. 1 Satz 1 Nr. 2). · Erlangt der andere unter den Voraussetzungen des § 73b Abs. 1 Satz 1 Nr. 2 oder Nr. 3 einen Gegenstand, der dem Wert des Erlangten entspricht, oder gezogene Nutzungen, ordnet das Gericht auch deren Einziehung an (§ 73b Abs. 2). · Unter den Voraussetzungen des § 73b Abs. 1 Satz 1 Nr. 2 oder Nr. 3 kann das Gericht auch die Einziehung dessen anordnen, was durch Veräußerung des erlangten Gegenstandes, als Ersatz oder auf Grund eines erlangten Rechts erworben wurde (§ 73b Abs. 3). | 34 | 0 |
| `fo-value-proceeds-equal-73c` | Die Einziehung des Erlangten ist unmöglich; der Geldbetrag von 250 Euro entspricht dem Wert des Erlangten. | Der Täter oder Teilnehmer hat durch eine rechtswidrige Tat oder für sie etwas erlangt; das Gericht ordnet dessen Einziehung an (§ 73 Abs. 1). · Ist die Einziehung des Erlangten nicht möglich oder wird von der Einziehung eines Ersatzgegenstandes abgesehen, ordnet das Gericht die Einziehung eines Geldbetrages an, der dem Wert des Erlangten entspricht (§ 73c Satz 1). | 35 | 0 |
| `fo-value-proceeds-mismatch-73c` | Die Einziehung des Erlangten ist unmöglich; der Geldbetrag von 200 Euro entspricht nicht dem Wert von 250 Euro. | — | 37 | 0 |
| `fo-value-proceeds-shortfall-73c` | Neben einem Gegenstand im Wert von 100 Euro bleibt ein Geldbetrag von 200 Euro zum Wert des Erlangten von 300 Euro offen. | Neben der Einziehung eines Gegenstandes ordnet das Gericht die Einziehung eines Geldbetrages an, soweit dessen Wert hinter dem Wert des zunächst Erlangten zurückbleibt (§ 73c Satz 2). | 36 | 0 |
| `fo-tatmittel-and-tatprodukt-74` | Eine vorsätzliche Tat brachte Gegenstände hervor und bediente sich eines Tatmittels; beide gehören dem Täter zur Entscheidungszeit. | Gegenstände, die durch eine vorsätzliche Tat hervorgebracht worden sind (Tatprodukte), können eingezogen werden, wenn sie zur Zeit der Entscheidung dem Täter oder Teilnehmer gehören oder zustehen (§ 74 Abs. 1 und 3). · Gegenstände, die zu Begehung oder Vorbereitung einer vorsätzlichen Tat gebraucht worden oder bestimmt gewesen sind (Tatmittel), können eingezogen werden, wenn sie zur Zeit der Entscheidung dem Täter oder Teilnehmer gehören oder zustehen (§ 74 Abs. 1 und 3). · Gegenstände, auf die sich eine Straftat bezieht (Tatobjekte), unterliegen der Einziehung nach der Maßgabe besonderer Vorschriften; die Zugehörigkeit zum Täter oder Teilnehmer zur Zeit der Entscheidung bleibt Voraussetzung (§ 74 Abs. 2 und 3). | 34 | 0 |
| `fo-tatmittel-not-owned-74-abs3` | Das Tatmittel gehört zur Entscheidungszeit ausdrücklich nicht dem Täter. | — | 37 | 0 |
| `fo-74a-light-contribution` | Ein Gesetz verweist auf § 74a; der Eigentümer hat mindestens leichtfertig zur Verwendung als Tatmittel beigetragen. | Verweist ein Gesetz auf § 74a, können Gegenstände abweichend von § 74 Abs. 3 eingezogen werden, wenn der Eigentümer mindestens leichtfertig beigetragen hat oder den Gegenstand in Kenntnis in verwerflicher Weise erworben hat (§ 74a). | 36 | 0 |
| `fo-security-no-fault-74b` | Der Gegenstand gefährdet die Allgemeinheit; der Täter handelte ohne Schuld. | Gefährden Gegenstände die Allgemeinheit oder besteht die Gefahr, dass sie rechtswidrigen Taten dienen werden, können sie eingezogen werden, wenn der Täter ohne Schuld handelte oder sie einem anderen gehören oder zustehen (§ 74b Abs. 1). | 36 | 0 |
| `fo-security-other-compensation-74b` | Der gefährliche Gegenstand gehört einem anderen; dieser und der Belastete werden unter Berücksichtigung des Verkehrswertes entschädigt. | Gefährden Gegenstände die Allgemeinheit oder besteht die Gefahr, dass sie rechtswidrigen Taten dienen werden, können sie eingezogen werden, wenn der Täter ohne Schuld handelte oder sie einem anderen gehören oder zustehen (§ 74b Abs. 1). · Der andere wird in den Fällen des § 74b Abs. 1 Nr. 2 aus der Staatskasse unter Berücksichtigung des Verkehrswertes angemessen in Geld entschädigt (§ 74b Abs. 2 Satz 1). · Ist der eingezogene Gegenstand mit dem Recht eines anderen belastet, das durch die Entscheidung erloschen oder beeinträchtigt ist, wird dieser ebenso entschädigt (§ 74b Abs. 2 Satz 2). | 34 | 0 |
| `fo-security-no-compensation-74b` | Der andere Eigentümer trug mindestens leichtfertig bei; eine unbillige Härte liegt nicht vor. | Gefährden Gegenstände die Allgemeinheit oder besteht die Gefahr, dass sie rechtswidrigen Taten dienen werden, können sie eingezogen werden, wenn der Täter ohne Schuld handelte oder sie einem anderen gehören oder zustehen (§ 74b Abs. 1). · Eine Entschädigung wird nicht gewährt, wenn der Berechtigte leichtfertig beigetragen oder in Kenntnis verwerflich erworben hat oder ihm der Gegenstand außerhalb des Strafrechts ohne Entschädigung dauerhaft entzogen werden könnte (§ 74b Abs. 3 Satz 1). | 35 | 0 |
| `fo-security-hardship-74b` | Der andere Eigentümer trug leichtfertig bei, doch die Versagung der Entschädigung wäre eine unbillige Härte. | Gefährden Gegenstände die Allgemeinheit oder besteht die Gefahr, dass sie rechtswidrigen Taten dienen werden, können sie eingezogen werden, wenn der Täter ohne Schuld handelte oder sie einem anderen gehören oder zustehen (§ 74b Abs. 1). · Abweichend von § 74b Abs. 3 Satz 1 kann eine Entschädigung gewährt werden, wenn es eine unbillige Härte wäre, sie zu versagen (§ 74b Abs. 3 Satz 2). | 35 | 0 |
| `fo-value-object-74c` | Der Täter veräußerte den Gegenstand; der Geldbetrag von 800 Euro entspricht seinem Wert und kann geschätzt werden. | Ist die Einziehung eines Gegenstandes nicht möglich, weil der Täter oder Teilnehmer ihn veräußert, verbraucht oder die Einziehung vereitelt hat, kann das Gericht die Einziehung eines Geldbetrages anordnen, der dem Wert des Gegenstandes entspricht (§ 74c Abs. 1). · Der Wert des Gegenstandes und der Belastung kann geschätzt werden (§ 74c Abs. 3). | 35 | 0 |
| `fo-value-burden-74c-abs2` | Der Gegenstand wurde mit einem Drittrecht belastet, dessen Erlöschen nur mit Entschädigung möglich ist; der Wertersatz entspricht der Belastung. | Wird der Gegenstand vor der Entscheidung mit dem Recht eines Dritten belastet, dessen Erlöschen nicht oder ohne Entschädigung nicht angeordnet werden kann, kann Wertersatz neben der Einziehung nach dem Wert der Belastung angeordnet werden (§ 74c Abs. 2). | 36 | 0 |
| `fo-copies-74d` | Verkörperungen eines Inhalts im Besitz der Mitwirkenden werden eingezogen, Vorrichtungen unbrauchbar gemacht, der Inhalt öffentlich zugänglich gemacht und die Unbrauchbarmachung vorbehalten. | Verkörperungen eines Inhalts, dessen vorsätzliche Verbreitung den Tatbestand eines Strafgesetzes verwirklichen würde, werden eingezogen, wenn der Inhalt durch eine rechtswidrige Tat verbreitet oder zur Verbreitung bestimmt worden ist (§ 74d Abs. 1 Satz 1). · Zugleich wird angeordnet, dass die zur Herstellung der Verkörperungen gebrauchten oder bestimmten Vorrichtungen unbrauchbar gemacht werden (§ 74d Abs. 1 Satz 2). · Dem Verbreiten im Sinne des § 74d steht es gleich, wenn ein Inhalt der Öffentlichkeit zugänglich gemacht wird (§ 74d Abs. 4). · Bei der Unbrauchbarmachung nach § 74d gilt § 74f Abs. 1 Satz 2 und 3 entsprechend: Der Vorbehalt einer weniger einschneidenden Maßnahme kommt auch für die Unbrauchbarmachung in Betracht (§ 74f Abs. 2). | 33 | 0 |
| `fo-copies-abs3-and-compensation-74d` | Der Inhalt wäre nur mit weiteren Umständen strafbar; die Maßnahmen sind erforderlich und ein anderer Eigentümer wird entschädigt. | Bei einem Inhalt, dessen vorsätzliche Verbreitung nur mit weiteren Tatumständen den Tatbestand verwirklichen würde, werden Verkörperungen und Vorrichtungen nur eingezogen beziehungsweise unbrauchbar gemacht, soweit sie sich im Besitz der bezeichneten Personen befinden oder von ihnen zur Verbreitung bestimmt sind und die Maßnahmen zur Verhinderung gesetzwidrigen Verbreitens erforderlich sind (§ 74d Abs. 3). · Stand das Eigentum zur Zeit der Rechtskraft einem anderen zu oder war der Gegenstand mit einem erloschenen oder beeinträchtigten Recht eines Dritten belastet, wird dieser aus der Staatskasse unter Berücksichtigung des Verkehrswertes entschädigt; § 74b Abs. 3 gilt entsprechend (§ 74d Abs. 5). | 35 | 0 |
| `fo-organ-attribution-74e` | Ein vertretungsberechtigtes Organ handelte so, dass die Einziehung gegenüber ihm zulässig wäre. | Die Handlung einer in § 74e Nr. 1 bis 5 bezeichneten Person wird bei Anwendung der §§ 74 bis 74c dem Vertretenen zugerechnet, wenn sie ihm gegenüber die Einziehung oder den Ausschluss der Entschädigung zulassen würde (§ 74e). | 36 | 0 |
| `fo-disproportionate-74f` | Die Einziehung ist nicht vorgeschrieben und stünde in einem Fall des § 74 außer Verhältnis; sie kann auf einen Teil beschränkt werden. | Ist die Einziehung nicht vorgeschrieben, darf sie in den Fällen der §§ 74 und 74a nicht angeordnet werden, wenn sie zur begangenen Tat und zum Vorwurf außer Verhältnis stünde (§ 74f Abs. 1 Satz 1). · Ist die Einziehung nicht vorgeschrieben, kann sie auf einen Teil der Gegenstände beschränkt werden (§ 74f Abs. 1 Satz 5). | 35 | 0 |
| `fo-reservation-complied-74f` | In einem Fall des § 74 genügt eine weniger einschneidende Anweisung; sie wird befolgt und der Vorbehalt aufgehoben. | In den Fällen der §§ 74 bis 74b und 74d ordnet das Gericht an, dass die Einziehung vorbehalten bleibt, wenn ihr Zweck auch durch eine weniger einschneidende Maßnahme erreicht werden kann (§ 74f Abs. 1 Satz 2). · Wird die Anweisung einer weniger einschneidenden Maßnahme befolgt, wird der Vorbehalt der Einziehung aufgehoben (§ 74f Abs. 1 Satz 4, erste Alternative). | 35 | 0 |
| `fo-reservation-not-followed-74f` | Die Anweisung, Einrichtungen zu beseitigen, wird nicht befolgt; die Einziehung wird nachträglich angeordnet. | In den Fällen der §§ 74 bis 74b und 74d ordnet das Gericht an, dass die Einziehung vorbehalten bleibt, wenn ihr Zweck auch durch eine weniger einschneidende Maßnahme erreicht werden kann (§ 74f Abs. 1 Satz 2). · Wird die Anweisung nicht befolgt, ordnet das Gericht die Einziehung nachträglich an (§ 74f Abs. 1 Satz 4, zweite Alternative). | 35 | 0 |
| `fo-amount-open-73c` | Die Einziehung des Erlangten ist unmöglich, aber weder sein Wert noch der Geldbetrag ist festgestellt. | — | 36 | 1 |

## Betrug und Computerbetrug (§§ 263, 263a StGB)

[Quellenzuordnung](../sources/stgb-packages/fraud.json) · [Lean-Modul](../GermanLegalLean/Statutes/StGB/Fraud.lean)

| Fundstelle | Modelliert | Mit gestütztem und widerlegtem Fallbefund | Prämisse | Offen | Aussageninventar |
|---|---:|---:|---:|---:|---|
| § 263 | 9 | 3 | 2 | 0 | als vollständig ausgewiesen |
| § 263a | 9 | 0 | 1 | 0 | als vollständig ausgewiesen |

### Modellgrenzen

- Die Kausalkette des § 263 Abs. 1 wird als Folge getrennter Feststellungen modelliert: Täuschung durch Vorspiegelung falscher oder durch Entstellung oder Unterdrückung wahrer Tatsachen (als eine zusammengefasste Feststellung), Erregung oder Unterhaltung eines Irrtums, Vermögensverfügung des Getäuschten, Vermögensschaden, Absicht, sich oder einem Dritten einen Vermögensvorteil zu verschaffen, und Rechtswidrigkeit dieses Vorteils. Die Vermögensverfügung ist im Wortlaut des Absatzes 1 nicht ausdrücklich benannt, wird aber als eigenes Kettenglied geführt; die Zuordnung von Irrtum, Verfügung und Schaden (einschließlich Dreieckskonstellationen) ist Fallfeststellung und wird nicht abgeleitet.
- Beim Computerbetrug (§ 263a Abs. 1) ist kein menschlicher Irrtum erforderlich. Die vier Einwirkungsalternativen (Nr. 1 unrichtige Gestaltung des Programms, Nr. 2 Verwendung unrichtiger oder unvollständiger Daten, Nr. 3 unbefugte Verwendung von Daten, Nr. 4 sonstige unbefugte Einwirkung auf den Ablauf) sind je eigene Feststellungen; die Beeinflussung des Ergebnisses eines Datenverarbeitungsvorgangs ist in jeder Nr.-Feststellung mitgeführt. Vermögensschaden, Bereicherungsabsicht und Rechtswidrigkeit des Vorteils werden mit den § 263 Abs. 1 entsprechenden Feststellungen geteilt.
- Die Regelbeispiele des § 263 Abs. 3 Satz 2 Nr. 1 bis 5 werden je Nummer als eine zusammengefasste Feststellung eingegeben (Nr. 2 enthält zwei Alternativen, Nr. 5 die Brand-/Schiffsbegehung). Ein besonders schwerer Fall liegt bei Erfüllung eines Regelbeispiels nur in der Regel vor (Regelvermutung); atypische Fälle und eine abweichende Gesamtwürdigung sind gesonderte Fragen.
- § 263 Abs. 4 (entsprechende Geltung des § 243 Abs. 2 sowie der §§ 247 und 248a) und § 263 Abs. 6 (Führungsaufsicht) werden als Prämissen an der Grundtat geführt und nicht als eigene Zweige modelliert; Geringwertigkeits-, Antrags- und Führungsaufsichtsvoraussetzungen sind gesonderte Fragen. § 263 Abs. 7 ist im gepinnten XML-Text als „(weggefallen)“ ausgewiesen; dafür wird weder eine Aussage noch ein Zweig angelegt.
- § 263a Abs. 2 verweist auf § 263 Abs. 2 bis 6. Modelliert wird die entsprechende Geltung über den Versuchszweig des Computerbetrugs (§ 263 Abs. 2); ein besonders schwerer Fall des Computerbetrugs und die Bandenregel des § 263 Abs. 5 werden für § 263a nicht als eigene Zweige geführt.
- Die Versuchs-Zweige (§ 263 Abs. 2; § 263a Abs. 2 i.V.m. § 263 Abs. 2) bündeln das unmittelbare Ansetzen in einer einzigen Feststellung. Die Abgrenzung von Versuch und Vollendung sowie der Rücktritt (§ 24) werden nicht modelliert.
- Die Vorbereitungshandlungen des § 263a Abs. 3 werden je Nummer als eine zusammengefasste Feststellung eingegeben (Nr. 1: Computerprogramme herstellen, sich oder einem anderen verschaffen, feilhalten, verwahren oder einem anderen überlassen; Nr. 2: Passwörter oder sonstige Sicherungscodes mit denselben Handlungen). § 263a Abs. 4 (entsprechende Geltung des § 149 Abs. 2 und 3) wird als Prämisse am Vorbereitungszweig geführt.
- Tatbestandsmerkmale jenseits der festgestellten Prämissen, insbesondere die Rechtswidrigkeit der Tat insgesamt, Schuld, Strafzumessung (minder schwerer Fall nur als Feststellung im § 263-Abs.-5-Zweig) und Konkurrenzen werden nicht modelliert; die Strafrahmen stehen nur im Wortlaut der Ergebnistexte.

| Ausgeführter Fall | Sachverhalt | Gestützte Ergebnisse | Widerlegt | Offen |
|---|---|---|---:|---:|
| `fr-fraud-basic` | Die vollständige Kausalkette ist festgestellt: Täuschung über Tatsachen, Irrtum, Vermögensverfügung des Getäuschten, Vermögensschaden sowie Bereicherungsabsicht mit rechtswidrigem Vorteil; kein Regelbeispiel, keine Bande, keine Dateneinwirkung, keine Versuchshandlung und keine Vorbereitung sind festgestellt. | Betrug (§ 263 Abs. 1): Wer in der Absicht, sich oder einem Dritten einen rechtswidrigen Vermögensvorteil zu verschaffen, das Vermögen eines anderen dadurch beschädigt, daß er durch Vorspiegelung falscher oder durch Entstellung oder Unterdrückung wahrer Tatsachen einen Irrtum erregt oder unterhält, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. | 7 | 0 |
| `fr-fraud-no-deception` | Eine Täuschung über Tatsachen ist nicht festgestellt; Irrtum, Verfügung, Vermögensschaden und Bereicherungsabsicht mit rechtswidrigem Vorteil sind festgestellt. | — | 8 | 0 |
| `fr-fraud-no-error` | Ein Irrtum ist nicht festgestellt; Täuschung, Verfügung, Vermögensschaden und Bereicherungsabsicht mit rechtswidrigem Vorteil sind festgestellt. | — | 8 | 0 |
| `fr-fraud-no-disposition` | Eine Vermögensverfügung des Getäuschten ist nicht festgestellt; Täuschung, Irrtum, Vermögensschaden und Bereicherungsabsicht mit rechtswidrigem Vorteil sind festgestellt. | — | 8 | 0 |
| `fr-fraud-no-financial-loss` | Ein Vermögensschaden ist nicht festgestellt; Täuschung, Irrtum, Verfügung und Bereicherungsabsicht mit rechtswidrigem Vorteil sind festgestellt. | — | 8 | 0 |
| `fr-fraud-no-enrichment-intent` | Die Absicht, sich oder einem Dritten einen Vermögensvorteil zu verschaffen, ist nicht festgestellt; die übrige Kausalkette und eine Einwirkung über ein unrichtig gestaltetes Programm sind festgestellt. | — | 8 | 0 |
| `fr-fraud-no-unlawful-enrichment` | Rechtswidrigkeit des erstrebten Vermögensvorteils ist nicht festgestellt; Täuschung, Irrtum, Verfügung, Vermögensschaden und Bereicherungsabsicht sind festgestellt. | — | 8 | 0 |
| `fr-fraud-open-error` | Täuschung, Verfügung, Vermögensschaden und Bereicherungsabsicht mit rechtswidrigem Vorteil sind festgestellt; ob ein Irrtum erregt oder unterhalten wurde, ist ungeklärt. | — | 7 | 1 |
| `fr-fraud-attempt` | Unmittelbares Ansetzen zum Betrug ist festgestellt; die Glieder der vollendeten Kausalkette sind nicht festgestellt. | Der Versuch des Betrugs ist strafbar (§ 263 Abs. 2). | 7 | 0 |
| `fr-serious-commercial-or-gang` | Der Betrug ist vollendet; gewerbsmäßiges Handeln oder Bandenmitgliedschaft nach § 263 Abs. 3 Satz 2 Nr. 1 ist festgestellt. | Betrug (§ 263 Abs. 1): Wer in der Absicht, sich oder einem Dritten einen rechtswidrigen Vermögensvorteil zu verschaffen, das Vermögen eines anderen dadurch beschädigt, daß er durch Vorspiegelung falscher oder durch Entstellung oder Unterdrückung wahrer Tatsachen einen Irrtum erregt oder unterhält, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. · Besonders schwerer Fall des Betrugs (§ 263 Abs. 3): Freiheitsstrafe von sechs Monaten bis zu zehn Jahren; ein besonders schwerer Fall liegt in der Regel vor, wenn ein Regelbeispiel erfüllt ist (Regelvermutung). | 6 | 0 |
| `fr-serious-large-loss` | Der Betrug ist vollendet; ein Vermögensverlust großen Ausmaßes oder die Absicht, eine große Zahl von Menschen in die Gefahr des Verlustes von Vermögenswerten zu bringen, ist festgestellt. | Betrug (§ 263 Abs. 1): Wer in der Absicht, sich oder einem Dritten einen rechtswidrigen Vermögensvorteil zu verschaffen, das Vermögen eines anderen dadurch beschädigt, daß er durch Vorspiegelung falscher oder durch Entstellung oder Unterdrückung wahrer Tatsachen einen Irrtum erregt oder unterhält, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. · Besonders schwerer Fall des Betrugs (§ 263 Abs. 3): Freiheitsstrafe von sechs Monaten bis zu zehn Jahren; ein besonders schwerer Fall liegt in der Regel vor, wenn ein Regelbeispiel erfüllt ist (Regelvermutung). | 6 | 0 |
| `fr-serious-economic-distress` | Der Betrug ist vollendet; eine andere Person wird in wirtschaftliche Not gebracht. | Betrug (§ 263 Abs. 1): Wer in der Absicht, sich oder einem Dritten einen rechtswidrigen Vermögensvorteil zu verschaffen, das Vermögen eines anderen dadurch beschädigt, daß er durch Vorspiegelung falscher oder durch Entstellung oder Unterdrückung wahrer Tatsachen einen Irrtum erregt oder unterhält, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. · Besonders schwerer Fall des Betrugs (§ 263 Abs. 3): Freiheitsstrafe von sechs Monaten bis zu zehn Jahren; ein besonders schwerer Fall liegt in der Regel vor, wenn ein Regelbeispiel erfüllt ist (Regelvermutung). | 6 | 0 |
| `fr-serious-abuse-of-office` | Der Betrug ist vollendet; Befugnisse oder Stellung als Amtsträger oder Europäischer Amtsträger werden missbraucht. | Betrug (§ 263 Abs. 1): Wer in der Absicht, sich oder einem Dritten einen rechtswidrigen Vermögensvorteil zu verschaffen, das Vermögen eines anderen dadurch beschädigt, daß er durch Vorspiegelung falscher oder durch Entstellung oder Unterdrückung wahrer Tatsachen einen Irrtum erregt oder unterhält, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. · Besonders schwerer Fall des Betrugs (§ 263 Abs. 3): Freiheitsstrafe von sechs Monaten bis zu zehn Jahren; ein besonders schwerer Fall liegt in der Regel vor, wenn ein Regelbeispiel erfüllt ist (Regelvermutung). | 6 | 0 |
| `fr-serious-feigned-insurance` | Der Betrug ist vollendet; ein Versicherungsfall wird nach Brandlegung, Zerstörung oder Versenkung/Strandung eines Schiffs vorgetäuscht. | Betrug (§ 263 Abs. 1): Wer in der Absicht, sich oder einem Dritten einen rechtswidrigen Vermögensvorteil zu verschaffen, das Vermögen eines anderen dadurch beschädigt, daß er durch Vorspiegelung falscher oder durch Entstellung oder Unterdrückung wahrer Tatsachen einen Irrtum erregt oder unterhält, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. · Besonders schwerer Fall des Betrugs (§ 263 Abs. 3): Freiheitsstrafe von sechs Monaten bis zu zehn Jahren; ein besonders schwerer Fall liegt in der Regel vor, wenn ein Regelbeispiel erfüllt ist (Regelvermutung). | 6 | 0 |
| `fr-gang-commercial` | Der Betrug wird als Mitglied einer zur fortgesetzten Begehung von Straftaten nach den §§ 263 bis 264 oder 267 bis 269 verbundenen Bande gewerbsmäßig begangen; ein minder schwerer Fall ist nicht festgestellt. | Betrug (§ 263 Abs. 1): Wer in der Absicht, sich oder einem Dritten einen rechtswidrigen Vermögensvorteil zu verschaffen, das Vermögen eines anderen dadurch beschädigt, daß er durch Vorspiegelung falscher oder durch Entstellung oder Unterdrückung wahrer Tatsachen einen Irrtum erregt oder unterhält, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. · Gewerbsmäßiger Betrug als Mitglied einer Bande (§ 263 Abs. 5): Freiheitsstrafe von einem Jahr bis zu zehn Jahren. | 6 | 0 |
| `fr-gang-commercial-lesser` | Der Betrug wird als Mitglied einer Bande gewerbsmäßig begangen; ein minder schwerer Fall ist festgestellt. | Betrug (§ 263 Abs. 1): Wer in der Absicht, sich oder einem Dritten einen rechtswidrigen Vermögensvorteil zu verschaffen, das Vermögen eines anderen dadurch beschädigt, daß er durch Vorspiegelung falscher oder durch Entstellung oder Unterdrückung wahrer Tatsachen einen Irrtum erregt oder unterhält, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. · Minder schwerer Fall des gewerbsmäßigen Bandenbetrugs: Freiheitsstrafe von sechs Monaten bis zu fünf Jahren (§ 263 Abs. 5). | 6 | 0 |
| `fr-computer-program-design` | Das Ergebnis eines Datenverarbeitungsvorgangs wird durch unrichtige Gestaltung des Programms beeinflusst; Vermögensschaden, Bereicherungsabsicht mit rechtswidrigem Vorteil sind festgestellt, eine Täuschungskette nicht. | Computerbetrug (§ 263a Abs. 1): Wer in der Absicht, sich oder einem Dritten einen rechtswidrigen Vermögensvorteil zu verschaffen, das Vermögen eines anderen dadurch beschädigt, daß er das Ergebnis eines Datenverarbeitungsvorgangs durch unrichtige Gestaltung des Programms, durch Verwendung unrichtiger oder unvollständiger Daten, durch unbefugte Verwendung von Daten oder sonst durch unbefugte Einwirkung auf den Ablauf beeinflußt, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. | 7 | 0 |
| `fr-computer-incorrect-data` | Das Ergebnis eines Datenverarbeitungsvorgangs wird durch Verwendung unrichtiger oder unvollständiger Daten beeinflusst; Vermögensschaden und Bereicherungsabsicht sind festgestellt, eine Täuschungskette nicht. | Computerbetrug (§ 263a Abs. 1): Wer in der Absicht, sich oder einem Dritten einen rechtswidrigen Vermögensvorteil zu verschaffen, das Vermögen eines anderen dadurch beschädigt, daß er das Ergebnis eines Datenverarbeitungsvorgangs durch unrichtige Gestaltung des Programms, durch Verwendung unrichtiger oder unvollständiger Daten, durch unbefugte Verwendung von Daten oder sonst durch unbefugte Einwirkung auf den Ablauf beeinflußt, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. | 7 | 0 |
| `fr-computer-unauthorized-data-use` | Das Ergebnis eines Datenverarbeitungsvorgangs wird durch unbefugte Verwendung von Daten beeinflusst; Vermögensschaden und Bereicherungsabsicht sind festgestellt, eine Täuschungskette nicht. | Computerbetrug (§ 263a Abs. 1): Wer in der Absicht, sich oder einem Dritten einen rechtswidrigen Vermögensvorteil zu verschaffen, das Vermögen eines anderen dadurch beschädigt, daß er das Ergebnis eines Datenverarbeitungsvorgangs durch unrichtige Gestaltung des Programms, durch Verwendung unrichtiger oder unvollständiger Daten, durch unbefugte Verwendung von Daten oder sonst durch unbefugte Einwirkung auf den Ablauf beeinflußt, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. | 7 | 0 |
| `fr-computer-unauthorized-intervention` | Das Ergebnis eines Datenverarbeitungsvorgangs wird sonst durch unbefugte Einwirkung auf den Ablauf beeinflusst; Vermögensschaden und Bereicherungsabsicht sind festgestellt, eine Täuschungskette nicht. | Computerbetrug (§ 263a Abs. 1): Wer in der Absicht, sich oder einem Dritten einen rechtswidrigen Vermögensvorteil zu verschaffen, das Vermögen eines anderen dadurch beschädigt, daß er das Ergebnis eines Datenverarbeitungsvorgangs durch unrichtige Gestaltung des Programms, durch Verwendung unrichtiger oder unvollständiger Daten, durch unbefugte Verwendung von Daten oder sonst durch unbefugte Einwirkung auf den Ablauf beeinflußt, wird mit Freiheitsstrafe bis zu fünf Jahren oder mit Geldstrafe bestraft. | 7 | 0 |
| `fr-computer-no-interference` | Vermögensschaden und Bereicherungsabsicht sind festgestellt, aber keine Einwirkung auf einen Datenverarbeitungsvorgang und keine Täuschungskette. | — | 8 | 0 |
| `fr-computer-attempt` | Unmittelbares Ansetzen zu einem Computerbetrug ist festgestellt; Vollendungsglieder sind nicht festgestellt. | Der Versuch des Computerbetrugs ist strafbar (§ 263a Abs. 2 i.V.m. § 263 Abs. 2). | 7 | 0 |
| `fr-preparation-programs` | Computerprogramme, deren Zweck die Begehung eines Computerbetrugs ist, werden hergestellt oder verschafft; eine Täuschungskette ist nicht festgestellt. | Vorbereitung eines Computerbetrugs (§ 263a Abs. 3): Freiheitsstrafe bis zu drei Jahren oder Geldstrafe. | 7 | 0 |
| `fr-preparation-passwords` | Passwörter oder sonstige Sicherungscodes, die zur Begehung eines Computerbetrugs geeignet sind, werden hergestellt oder verschafft; eine Täuschungskette ist nicht festgestellt. | Vorbereitung eines Computerbetrugs (§ 263a Abs. 3): Freiheitsstrafe bis zu drei Jahren oder Geldstrafe. | 7 | 0 |

## Mord, Totschlag und minder schwerer Fall des Totschlags (§§ 211–213 StGB)

[Quellenzuordnung](../sources/stgb-packages/homicide.json) · [Lean-Modul](../GermanLegalLean/Statutes/StGB/Homicide.lean)

| Fundstelle | Modelliert | Mit gestütztem und widerlegtem Fallbefund | Prämisse | Offen | Aussageninventar |
|---|---:|---:|---:|---:|---|
| § 211 | 10 | 9 | 0 | 0 | als vollständig ausgewiesen |
| § 212 | 2 | 1 | 0 | 0 | als vollständig ausgewiesen |
| § 213 | 2 | 2 | 0 | 0 | als vollständig ausgewiesen |

### Modellgrenzen

- Tötung, jedes Mordmerkmal, die Provokations-Alternative und der sonstige minder schwere Fall sind Fallfeststellungen; die Auslegung unbestimmter Merkmale (etwa heimtückisch, grausam oder niedrige Beweggründe) wird nicht aus Tatsachen abgeleitet.
- §211 Abs. 2 enthält im Quelltext keine nummerierte Liste. Die Mordmerkmal-Aussagen folgen der Aufzählungsreihenfolge im Satz und sind in der Aussagenkennung nummeriert (2.1 bis 2.8); das Nummer-Feld ist deshalb null und jeder Ausschnitt ein wörtlicher Teilausschnitt des Satzes.
- Die Ermöglichungs- und Verdeckungsabsicht (§211 Abs. 2) ist eine einzige Feststellung mit zwei Zwecalternativen; sie werden nicht getrennt ausgewiesen. Die Beweggrund-Gruppe (Mordlust, Geschlechtstrieb, Habgier, sonstige niedrige Beweggründe), die Ausführungs-Gruppe (heimtückisch, grausam, gemeingefährliche Mittel) und die Absicht können je ein Mordmerkmal begründen.
- Die Provokations-Alternative des §213 ist eine zusammengesetzte Feststellung (ohne eigene Schuld, Mißhandlung oder schwere Beleidigung gegen Täter oder Angehörige, Zorn durch den getöteten Menschen, Hingerissensein auf der Stelle) und wird nicht in ihre Einzelelemente zerlegt.
- §212 Abs. 2 (besonders schwerer Fall, lebenslange Freiheitsstrafe) ist kein eigener Zweig: Die besonders schwere Fallgestaltung wird weder festgestellt noch verneint, und der Totschlag-Zweig gibt die Grundstrafe des Abs. 1 aus. Die Abs.-2-Aussage ist an diesem Zweig gebunden und im Ergebnistext als nicht gesondert ausgewiesen kenntlich gemacht.
- Der Totschlag-Zweig bleibt auch bei festgestelltem minder schwerem Fall gestützt; §213 mildert nur den Strafrahmen. Rechtswidrigkeit, Schuld, Versuch, Unterlassung, Beteiligung und Strafzumessung sind nicht Gegenstand dieses Pakets.

| Ausgeführter Fall | Sachverhalt | Gestützte Ergebnisse | Widerlegt | Offen |
|---|---|---|---:|---:|
| `ho-murder-lust` | Eine Person tötet einen anderen aus Mordlust; die übrigen Mordmerkmale und ein minder schwerer Fall liegen nicht vor. | Mord (§ 211 Abs. 1 und 2): Wer aus Mordlust, zur Befriedigung des Geschlechtstriebs, aus Habgier oder sonst aus niedrigen Beweggründen, heimtückisch oder grausam oder mit gemeingefährlichen Mitteln oder um eine andere Straftat zu ermöglichen oder zu verdecken, einen Menschen tötet, wird mit lebenslanger Freiheitsstrafe bestraft. | 2 | 0 |
| `ho-sexual-gratification` | Eine Person tötet einen anderen zur Befriedigung des Geschlechtstriebs; die übrigen Mordmerkmale und ein minder schwerer Fall liegen nicht vor. | Mord (§ 211 Abs. 1 und 2): Wer aus Mordlust, zur Befriedigung des Geschlechtstriebs, aus Habgier oder sonst aus niedrigen Beweggründen, heimtückisch oder grausam oder mit gemeingefährlichen Mitteln oder um eine andere Straftat zu ermöglichen oder zu verdecken, einen Menschen tötet, wird mit lebenslanger Freiheitsstrafe bestraft. | 2 | 0 |
| `ho-greed` | Eine Person tötet einen anderen aus Habgier; die übrigen Mordmerkmale und ein minder schwerer Fall liegen nicht vor. | Mord (§ 211 Abs. 1 und 2): Wer aus Mordlust, zur Befriedigung des Geschlechtstriebs, aus Habgier oder sonst aus niedrigen Beweggründen, heimtückisch oder grausam oder mit gemeingefährlichen Mitteln oder um eine andere Straftat zu ermöglichen oder zu verdecken, einen Menschen tötet, wird mit lebenslanger Freiheitsstrafe bestraft. | 2 | 0 |
| `ho-low-motives` | Eine Person tötet einen anderen sonst aus niedrigen Beweggründen; die übrigen Mordmerkmale und ein minder schwerer Fall liegen nicht vor. | Mord (§ 211 Abs. 1 und 2): Wer aus Mordlust, zur Befriedigung des Geschlechtstriebs, aus Habgier oder sonst aus niedrigen Beweggründen, heimtückisch oder grausam oder mit gemeingefährlichen Mitteln oder um eine andere Straftat zu ermöglichen oder zu verdecken, einen Menschen tötet, wird mit lebenslanger Freiheitsstrafe bestraft. | 2 | 0 |
| `ho-insidious` | Eine Person tötet einen anderen heimtückisch; die übrigen Mordmerkmale und ein minder schwerer Fall liegen nicht vor. | Mord (§ 211 Abs. 1 und 2): Wer aus Mordlust, zur Befriedigung des Geschlechtstriebs, aus Habgier oder sonst aus niedrigen Beweggründen, heimtückisch oder grausam oder mit gemeingefährlichen Mitteln oder um eine andere Straftat zu ermöglichen oder zu verdecken, einen Menschen tötet, wird mit lebenslanger Freiheitsstrafe bestraft. | 2 | 0 |
| `ho-cruel` | Eine Person tötet einen anderen grausam; die übrigen Mordmerkmale und ein minder schwerer Fall liegen nicht vor. | Mord (§ 211 Abs. 1 und 2): Wer aus Mordlust, zur Befriedigung des Geschlechtstriebs, aus Habgier oder sonst aus niedrigen Beweggründen, heimtückisch oder grausam oder mit gemeingefährlichen Mitteln oder um eine andere Straftat zu ermöglichen oder zu verdecken, einen Menschen tötet, wird mit lebenslanger Freiheitsstrafe bestraft. | 2 | 0 |
| `ho-common-dangerous-means` | Eine Person tötet einen anderen mit gemeingefährlichen Mitteln; die übrigen Mordmerkmale und ein minder schwerer Fall liegen nicht vor. | Mord (§ 211 Abs. 1 und 2): Wer aus Mordlust, zur Befriedigung des Geschlechtstriebs, aus Habgier oder sonst aus niedrigen Beweggründen, heimtückisch oder grausam oder mit gemeingefährlichen Mitteln oder um eine andere Straftat zu ermöglichen oder zu verdecken, einen Menschen tötet, wird mit lebenslanger Freiheitsstrafe bestraft. | 2 | 0 |
| `ho-enable-or-conceal` | Eine Person tötet einen anderen, um eine andere Straftat zu ermöglichen oder zu verdecken; die übrigen Mordmerkmale und ein minder schwerer Fall liegen nicht vor. | Mord (§ 211 Abs. 1 und 2): Wer aus Mordlust, zur Befriedigung des Geschlechtstriebs, aus Habgier oder sonst aus niedrigen Beweggründen, heimtückisch oder grausam oder mit gemeingefährlichen Mitteln oder um eine andere Straftat zu ermöglichen oder zu verdecken, einen Menschen tötet, wird mit lebenslanger Freiheitsstrafe bestraft. | 2 | 0 |
| `ho-plain-manslaughter` | Eine Person tötet einen anderen; kein Mordmerkmal und kein minder schwerer Fall liegt vor. | Totschlag (§ 212 Abs. 1): Wer einen Menschen tötet, ohne Mörder zu sein, wird als Totschläger mit Freiheitsstrafe nicht unter fünf Jahren bestraft; ein besonders schwerer Fall (§ 212 Abs. 2) wird in diesem Zweig nicht gesondert ausgewiesen. | 2 | 0 |
| `ho-less-serious-provocation` | Eine Person tötet einen anderen ohne Mordmerkmal; sie war ohne eigene Schuld durch Mißhandlung oder schwere Beleidigung zum Zorn gereizt und auf der Stelle zur Tat hingerissen. | Totschlag (§ 212 Abs. 1): Wer einen Menschen tötet, ohne Mörder zu sein, wird als Totschläger mit Freiheitsstrafe nicht unter fünf Jahren bestraft; ein besonders schwerer Fall (§ 212 Abs. 2) wird in diesem Zweig nicht gesondert ausgewiesen. · Minder schwerer Fall des Totschlags (§ 213): Die Strafe ist Freiheitsstrafe von einem Jahr bis zu zehn Jahren. | 1 | 0 |
| `ho-less-serious-other` | Eine Person tötet einen anderen ohne Mordmerkmal; sonst liegt ein minder schwerer Fall vor. | Totschlag (§ 212 Abs. 1): Wer einen Menschen tötet, ohne Mörder zu sein, wird als Totschläger mit Freiheitsstrafe nicht unter fünf Jahren bestraft; ein besonders schwerer Fall (§ 212 Abs. 2) wird in diesem Zweig nicht gesondert ausgewiesen. · Minder schwerer Fall des Totschlags (§ 213): Die Strafe ist Freiheitsstrafe von einem Jahr bis zu zehn Jahren. | 1 | 0 |
| `ho-feature-open` | Eine Person tötet einen anderen; Habgier ist ungeklärt, alle übrigen Mordmerkmale liegen nicht vor, ein minder schwerer Fall liegt nicht vor. | — | 1 | 2 |
| `ho-no-killing` | Eine Person tötet keinen anderen Menschen; Mordmerkmale und minder schwerer Fall liegen nicht vor. | — | 3 | 0 |
| `ho-killing-open` | Ob eine Person einen anderen Menschen getötet hat, ist ungeklärt; Mordmerkmale und minder schwerer Fall liegen nicht vor. | — | 2 | 1 |
| `ho-less-serious-open` | Eine Person tötet einen anderen ohne Mordmerkmal; die Provokation auf der Stelle ist ungeklärt, ein sonstiger minder schwerer Fall liegt nicht vor. | Totschlag (§ 212 Abs. 1): Wer einen Menschen tötet, ohne Mörder zu sein, wird als Totschläger mit Freiheitsstrafe nicht unter fünf Jahren bestraft; ein besonders schwerer Fall (§ 212 Abs. 2) wird in diesem Zweig nicht gesondert ausgewiesen. | 1 | 1 |
| `ho-murder-not-less-serious` | Eine Person tötet einen anderen heimtückisch und war zuvor auf der Stelle zur Tat hingerissen worden. | Mord (§ 211 Abs. 1 und 2): Wer aus Mordlust, zur Befriedigung des Geschlechtstriebs, aus Habgier oder sonst aus niedrigen Beweggründen, heimtückisch oder grausam oder mit gemeingefährlichen Mitteln oder um eine andere Straftat zu ermöglichen oder zu verdecken, einen Menschen tötet, wird mit lebenslanger Freiheitsstrafe bestraft. | 2 | 0 |

## Beleidigung, üble Nachrede, Verleumdung, politische Personen und berechtigte Interessen (§§ 185–188, 193 StGB)

[Quellenzuordnung](../sources/stgb-packages/insult.json) · [Lean-Modul](../GermanLegalLean/Statutes/StGB/Insult.lean)

| Fundstelle | Modelliert | Mit gestütztem und widerlegtem Fallbefund | Prämisse | Offen | Aussageninventar |
|---|---:|---:|---:|---:|---|
| § 185 | 2 | 1 | 0 | 0 | als vollständig ausgewiesen |
| § 186 | 3 | 3 | 0 | 0 | als vollständig ausgewiesen |
| § 187 | 4 | 3 | 0 | 0 | als vollständig ausgewiesen |
| § 188 | 3 | 3 | 0 | 0 | als vollständig ausgewiesen |
| § 193 | 6 | 6 | 0 | 0 | als vollständig ausgewiesen |

### Modellgrenzen

- Der Begriff der Beleidigung als Kundgabe der Missachtung oder Geringschätzung steht nicht im Wortlaut des gepinnten § 185, der nur die Strafdrohung enthält. Missachtung und Geringschätzung sind daher zwei getrennte, als Alternative verknüpfte Fallprämissen (Evidence) und werden nicht aus Wortlaut, Ton oder sonstigem Verhalten der Äußerung abgeleitet. Auch die Abgrenzung zu Meinungsäußerungen und Tatsachenbehauptungen wird nicht modelliert.
- Öffentlich, in einer Versammlung, durch Verbreiten eines Inhalts (§ 11 Absatz 3) und mittels einer Tätlichkeit sind getrennte Feststellungen. Ob ein Inhalt im Sinne des § 11 Absatz 3 vorliegt, wird nicht aus dem Übermittlungsweg abgeleitet. Die Tätlichkeit ist nur Qualifikationsmodus des § 185, nicht der §§ 186, 187 und 188.
- §§ 186 und 187 verlangen je eine Tatsache, die in Beziehung auf einen anderen behauptet oder verbreitet wird. Behaupten und Verbreiten sind zwei als Alternative verknüpfte Feststellungen. Die Eignung, verächtlich zu machen oder in der öffentlichen Meinung herabzuwürdigen, ist bei beiden Normen eine eigene Feststellung; die Eignung, den Kredit zu gefährden, ist nur Feststellung des § 187.
- Bei § 186 ist „nicht erweislich wahr“ als Verneinung der gesonderten Feststellung „erweislich wahr“ modelliert. Der Wahrheitsbeweis durch ein rechtskräftiges Strafurteil (§ 190) und der Ausschluss des Wahrheitsbeweises nach Freispruch sind nicht Gegenstand dieses Pakets und werden nicht aus einer Verurteilung oder einem Freispruch abgeleitet; Beweislastfragen, insbesondere im Rahmen des § 186, werden nicht modelliert.
- Bei § 187 sind Unwahrheit der Tatsache und Handeln wider besseres Wissen zwei getrennte Feststellungen und werden weder aus der Feststellung „erweislich wahr“ des § 186 noch aus Vorsatz oder Kenntnis des Täters abgeleitet. Tatsachen, die zugleich die Voraussetzungen des § 186 und des § 187 erfüllen, können beide Tatbestandszweige stützen; Spezialität, Konkurrenz und Strafzumessung werden nicht modelliert. Die Qualifikationszweige schließen die Grundzweige mit ein.
- § 188 verlangt festgestellte Eignung zur erheblichen Erschwerung des öffentlichen Wirkens, stellungsbezogene Beweggründe und einen der drei Modi öffentlich, Versammlung oder Verbreiten eines Inhalts (§ 11 Absatz 3). Die Eignung wird nicht aus der Schwere der Äußerung abgeleitet. Absatz 2 übernimmt diese Voraussetzungen („unter den gleichen Voraussetzungen“) und verbindet sie mit dem jeweiligen Kern des § 186 beziehungsweise § 187. Das politische Leben bis zur kommunalen Ebene (Absatz 1 Satz 2) ist eine Reichweitenklarstellung ohne eigene Feststellung; die Feststellung zum politischen Leben muss auch für kommunale Amtsträger getroffen werden.
- Der Katalog des § 193 ist eine Alternative aus den im einzigen Satz genannten Fallgruppen. Für Äußerungen oder Tathandlungen nach § 192a müssen zusätzlich die Vornahme zur Ausführung oder Verteidigung von Rechten oder zur Wahrnehmung berechtigter Interessen festgestellt werden. Der Tatbestand des § 192a selbst wird nicht modelliert. Medienberichte sind im gepinnten Wortlaut nicht als eigene Fallgruppe genannt; sie können nur über die Feststellung eines ähnlichen Falls erfasst werden und werden nicht als solcher abgeleitet. Kritik an wissenschaftlichen, künstlerischen oder gewerblichen Leistungen ist nur die Fallgruppe der tadelnden Urteile.
- Abweichung zum Arbeitsauftrag: Der gepinnte § 193 besteht aus einem einzigen Satz ohne den früheren Satz über Tätlichkeiten („Tätlichkeiten sind auch dann strafbar, wenn …“). Dieser Satz wird nicht modelliert. Maßgeblich ist allein die Grenze, dass Katalogfälle nur insofern strafbar sind, als eine Beleidigung aus der Form der Äußerung oder aus den Umständen hervorgeht. Die beiden §-193-Zweige bilden diese Grenze zweizeitig ab: ohne festgestellte Beleidigung aus Form oder Umständen stützt der Katalogfall den Nichtstrafbarkeitszweig, mit einer solchen Feststellung den Strafbarkeitszweig. Rechtswidrigkeit, Schuld und Antrags- oder Ermächtigungsfragen (§§ 194 ff.) sind nicht Gegenstand dieses Pakets.

| Ausgeführter Fall | Sachverhalt | Gestützte Ergebnisse | Widerlegt | Offen |
|---|---|---|---:|---:|
| `in-insult-basic` | Die Äußerung bekundet Missachtung; ein öffentlicher, versammlungsbezogener, inhaltsverbreitender oder tätlicher Modus ist nicht festgestellt. | Beleidigung (§ 185): Freiheitsstrafe bis zu einem Jahr oder Geldstrafe, wenn eine Missachtung oder Geringschätzung bekundet wird (Begriffsprämisse). | 10 | 0 |
| `in-insult-contempt` | Die Äußerung bekundet Geringschätzung; ein Qualifikationsmodus ist nicht festgestellt. | Beleidigung (§ 185): Freiheitsstrafe bis zu einem Jahr oder Geldstrafe, wenn eine Missachtung oder Geringschätzung bekundet wird (Begriffsprämisse). | 10 | 0 |
| `in-insult-basis-open` | Ob die Äußerung Missachtung bekundet, ist ungeklärt; Geringschätzung ist ausdrücklich nicht festgestellt. | — | 10 | 1 |
| `in-insult-qualified-public` | Die Geringschätzung bekundende Beleidigung wird öffentlich begangen. | Beleidigung (§ 185): Freiheitsstrafe bis zu einem Jahr oder Geldstrafe, wenn eine Missachtung oder Geringschätzung bekundet wird (Begriffsprämisse). · Beleidigung öffentlich, in einer Versammlung, durch Verbreiten eines Inhalts (§ 11 Absatz 3) oder mittels einer Tätlichkeit (§ 185): Freiheitsstrafe bis zu zwei Jahren oder Geldstrafe. | 9 | 0 |
| `in-insult-qualified-physical-attack` | Die Missachtung bekundende Beleidigung wird mittels einer Tätlichkeit begangen; eine Tatsachenbehauptung ist nicht festgestellt. | Beleidigung (§ 185): Freiheitsstrafe bis zu einem Jahr oder Geldstrafe, wenn eine Missachtung oder Geringschätzung bekundet wird (Begriffsprämisse). · Beleidigung öffentlich, in einer Versammlung, durch Verbreiten eines Inhalts (§ 11 Absatz 3) oder mittels einer Tätlichkeit (§ 185): Freiheitsstrafe bis zu zwei Jahren oder Geldstrafe. | 9 | 0 |
| `in-defamation-basic` | Eine Tatsache über einen anderen wird behauptet; sie ist geeignet, ihn in der öffentlichen Meinung herabzuwürdigen, und erweislich wahr ist sie nicht festgestellt. | Üble Nachrede (§ 186): Freiheitsstrafe bis zu einem Jahr oder Geldstrafe, wenn eine Tatsache über einen anderen behauptet oder verbreitet wird, die verächtlich zu machen oder in der öffentlichen Meinung herabzuwürdigen geeignet ist und nicht erweislich wahr ist. | 10 | 0 |
| `in-defamation-provably-true` | Eine herabwürdigungsgeeignete Tatsache über einen anderen wird behauptet, ist aber erweislich wahr. | — | 11 | 0 |
| `in-defamation-truth-open` | Eine herabwürdigungsgeeignete Tatsache über einen anderen wird behauptet; ob sie erweislich wahr ist, ist ungeklärt. | — | 10 | 1 |
| `in-defamation-qualified-content` | Eine verächtlichmachungsgeeignete Tatsache über einen anderen wird durch Verbreiten eines Inhalts (§ 11 Absatz 3) verbreitet; erweisliche Wahrheit ist nicht festgestellt. | Üble Nachrede (§ 186): Freiheitsstrafe bis zu einem Jahr oder Geldstrafe, wenn eine Tatsache über einen anderen behauptet oder verbreitet wird, die verächtlich zu machen oder in der öffentlichen Meinung herabzuwürdigen geeignet ist und nicht erweislich wahr ist. · Üble Nachrede öffentlich, in einer Versammlung oder durch Verbreiten eines Inhalts (§ 11 Absatz 3) (§ 186): Freiheitsstrafe bis zu zwei Jahren oder Geldstrafe. | 9 | 0 |
| `in-defamation-physical-attack-not-qualified` | Eine herabwürdigungsgeeignete Tatsache wird behauptet und zugleich eine Tätlichkeit festgestellt; ein öffentlicher, versammlungsbezogener oder inhaltsverbreitender Modus der Tatsachenbehauptung ist nicht festgestellt. | Üble Nachrede (§ 186): Freiheitsstrafe bis zu einem Jahr oder Geldstrafe, wenn eine Tatsache über einen anderen behauptet oder verbreitet wird, die verächtlich zu machen oder in der öffentlichen Meinung herabzuwürdigen geeignet ist und nicht erweislich wahr ist. | 10 | 0 |
| `in-slander-credit-basic` | Wider besseres Wissen wird eine unwahre Tatsache über einen anderen verbreitet, die geeignet ist, dessen Kredit zu gefährden; Verächtlichmachung oder Herabwürdigung sind nicht festgestellt. | Verleumdung (§ 187): Freiheitsstrafe bis zu zwei Jahren oder Geldstrafe, wenn wider besseres Wissen eine unwahre Tatsache über einen anderen behauptet oder verbreitet wird, die verächtlich zu machen, in der öffentlichen Meinung herabzuwürdigen oder dessen Kredit zu gefährden geeignet ist. | 10 | 0 |
| `in-slander-without-better-knowledge` | Eine kreditgefährdungsgeeignete unwahre Tatsache wird verbreitet; Handeln wider besseres Wissen ist nicht festgestellt. | — | 11 | 0 |
| `in-slander-qualified-assembly` | Wider besseres Wissen wird eine herabwürdigungsgeeignete unwahre Tatsache über einen anderen in einer Versammlung verbreitet. | Üble Nachrede (§ 186): Freiheitsstrafe bis zu einem Jahr oder Geldstrafe, wenn eine Tatsache über einen anderen behauptet oder verbreitet wird, die verächtlich zu machen oder in der öffentlichen Meinung herabzuwürdigen geeignet ist und nicht erweislich wahr ist. · Üble Nachrede öffentlich, in einer Versammlung oder durch Verbreiten eines Inhalts (§ 11 Absatz 3) (§ 186): Freiheitsstrafe bis zu zwei Jahren oder Geldstrafe. · Verleumdung (§ 187): Freiheitsstrafe bis zu zwei Jahren oder Geldstrafe, wenn wider besseres Wissen eine unwahre Tatsache über einen anderen behauptet oder verbreitet wird, die verächtlich zu machen, in der öffentlichen Meinung herabzuwürdigen oder dessen Kredit zu gefährden geeignet ist. · Verleumdung öffentlich, in einer Versammlung oder durch Verbreiten eines Inhalts (§ 11 Absatz 3) (§ 187): Freiheitsstrafe bis zu fünf Jahren oder Geldstrafe. | 7 | 0 |
| `in-political-insult` | Öffentlich wird eine Missachtung bekundende Beleidigung gegen eine im politischen Leben stehende Person aus mit ihrer öffentlichen Stellung zusammenhängenden Beweggründen begangen; sie ist geeignet, ihr öffentliches Wirken erheblich zu erschweren. | Beleidigung (§ 185): Freiheitsstrafe bis zu einem Jahr oder Geldstrafe, wenn eine Missachtung oder Geringschätzung bekundet wird (Begriffsprämisse). · Beleidigung öffentlich, in einer Versammlung, durch Verbreiten eines Inhalts (§ 11 Absatz 3) oder mittels einer Tätlichkeit (§ 185): Freiheitsstrafe bis zu zwei Jahren oder Geldstrafe. · Gegen eine im politischen Leben des Volkes stehende Person öffentlich, in einer Versammlung oder durch Verbreiten eines Inhalts (§ 11 Absatz 3) aus der Stellung im öffentlichen Leben zusammenhängenden Beweggründen begangene Beleidigung, geeignet, ihr öffentliches Wirken erheblich zu erschweren (§ 188 Abs. 1): Freiheitsstrafe bis zu drei Jahren oder Geldstrafe. | 8 | 0 |
| `in-political-insult-not-impeding` | Öffentliche Beleidigung gegen eine im politischen Leben stehende Person aus stellungsbezogenen Beweggründen; eine Eignung zur erheblichen Erschwerung ihres öffentlichen Wirkens ist nicht festgestellt. | Beleidigung (§ 185): Freiheitsstrafe bis zu einem Jahr oder Geldstrafe, wenn eine Missachtung oder Geringschätzung bekundet wird (Begriffsprämisse). · Beleidigung öffentlich, in einer Versammlung, durch Verbreiten eines Inhalts (§ 11 Absatz 3) oder mittels einer Tätlichkeit (§ 185): Freiheitsstrafe bis zu zwei Jahren oder Geldstrafe. | 9 | 0 |
| `in-political-insult-impeding-open` | Öffentliche Beleidigung gegen eine im politischen Leben stehende Person aus stellungsbezogenen Beweggründen; ob sie geeignet ist, ihr öffentliches Wirken erheblich zu erschweren, ist ungeklärt. | Beleidigung (§ 185): Freiheitsstrafe bis zu einem Jahr oder Geldstrafe, wenn eine Missachtung oder Geringschätzung bekundet wird (Begriffsprämisse). · Beleidigung öffentlich, in einer Versammlung, durch Verbreiten eines Inhalts (§ 11 Absatz 3) oder mittels einer Tätlichkeit (§ 185): Freiheitsstrafe bis zu zwei Jahren oder Geldstrafe. | 8 | 1 |
| `in-political-defamation` | Durch Verbreiten eines Inhalts wird eine herabwürdigungsgeeignete, nicht erweislich wahre Tatsache über eine im politischen Leben stehende Person verbreitet; stellungsbezogene Beweggründe und Eignung zur erheblichen Erschwerung ihres öffentlichen Wirkens sind festgestellt. | Üble Nachrede (§ 186): Freiheitsstrafe bis zu einem Jahr oder Geldstrafe, wenn eine Tatsache über einen anderen behauptet oder verbreitet wird, die verächtlich zu machen oder in der öffentlichen Meinung herabzuwürdigen geeignet ist und nicht erweislich wahr ist. · Üble Nachrede öffentlich, in einer Versammlung oder durch Verbreiten eines Inhalts (§ 11 Absatz 3) (§ 186): Freiheitsstrafe bis zu zwei Jahren oder Geldstrafe. · Üble Nachrede gegen eine im politischen Leben des Volkes stehende Person unter den Voraussetzungen des § 188 Abs. 1 (§ 188 Abs. 2 i.V.m. § 186): Freiheitsstrafe von drei Monaten bis zu fünf Jahren. | 8 | 0 |
| `in-political-slander` | In einer Versammlung wird wider besseres Wissen eine verächtlichmachungsgeeignete unwahre Tatsache über eine im politischen Leben stehende Person verbreitet; stellungsbezogene Beweggründe und Eignung zur erheblichen Erschwerung ihres öffentlichen Wirkens sind festgestellt. | Üble Nachrede (§ 186): Freiheitsstrafe bis zu einem Jahr oder Geldstrafe, wenn eine Tatsache über einen anderen behauptet oder verbreitet wird, die verächtlich zu machen oder in der öffentlichen Meinung herabzuwürdigen geeignet ist und nicht erweislich wahr ist. · Üble Nachrede öffentlich, in einer Versammlung oder durch Verbreiten eines Inhalts (§ 11 Absatz 3) (§ 186): Freiheitsstrafe bis zu zwei Jahren oder Geldstrafe. · Verleumdung (§ 187): Freiheitsstrafe bis zu zwei Jahren oder Geldstrafe, wenn wider besseres Wissen eine unwahre Tatsache über einen anderen behauptet oder verbreitet wird, die verächtlich zu machen, in der öffentlichen Meinung herabzuwürdigen oder dessen Kredit zu gefährden geeignet ist. · Verleumdung öffentlich, in einer Versammlung oder durch Verbreiten eines Inhalts (§ 11 Absatz 3) (§ 187): Freiheitsstrafe bis zu fünf Jahren oder Geldstrafe. · Üble Nachrede gegen eine im politischen Leben des Volkes stehende Person unter den Voraussetzungen des § 188 Abs. 1 (§ 188 Abs. 2 i.V.m. § 186): Freiheitsstrafe von drei Monaten bis zu fünf Jahren. · Verleumdung gegen eine im politischen Leben des Volkes stehende Person unter den Voraussetzungen des § 188 Abs. 1 (§ 188 Abs. 2 i.V.m. § 187): Freiheitsstrafe von sechs Monaten bis zu fünf Jahren. | 5 | 0 |
| `in-legitimate-interest-critical-judgement` | Ein tadelndes Urteil über eine wissenschaftliche Leistung liegt vor; eine Beleidigung geht weder aus der Form noch aus den Umständen hervor. | Katalogfall des § 193, aus dessen Form oder Begleitumständen keine Beleidigung hervorgeht: nur insofern strafbar, als eine Beleidigung aus der Form der Äußerung oder aus den Umständen hervorgeht; geht sie daraus nicht hervor, ist die Tat nach § 193 nicht strafbar. | 10 | 0 |
| `in-legitimate-interest-form-insult` | Ein tadelndes Urteil über eine wissenschaftliche Leistung liegt vor, aber eine Beleidigung geht aus der Form der Äußerung hervor. | Katalogfall des § 193, aus dessen Form der Äußerung oder den Begleitumständen eine Beleidigung hervorgeht: insoweit strafbar (§ 193). | 10 | 0 |
| `in-legitimate-interest-superior-reprimand` | Ein Vorgesetzter rügt einen Untergebenen; eine Beleidigung geht weder aus der Form noch aus den Umständen hervor. | Katalogfall des § 193, aus dessen Form oder Begleitumständen keine Beleidigung hervorgeht: nur insofern strafbar, als eine Beleidigung aus der Form der Äußerung oder aus den Umständen hervorgeht; geht sie daraus nicht hervor, ist die Tat nach § 193 nicht strafbar. | 10 | 0 |
| `in-legitimate-interest-192a-for-rights` | Eine Äußerung nach § 192a wird zur Verteidigung von Rechten vorgenommen; eine Beleidigung geht weder aus der Form noch aus den Umständen hervor. | Katalogfall des § 193, aus dessen Form oder Begleitumständen keine Beleidigung hervorgeht: nur insofern strafbar, als eine Beleidigung aus der Form der Äußerung oder aus den Umständen hervorgeht; geht sie daraus nicht hervor, ist die Tat nach § 193 nicht strafbar. | 10 | 0 |
| `in-legitimate-interest-official-report` | Eine dienstliche Anzeige eines Beamten liegt vor; eine Beleidigung geht weder aus der Form noch aus den Umständen hervor. | Katalogfall des § 193, aus dessen Form oder Begleitumständen keine Beleidigung hervorgeht: nur insofern strafbar, als eine Beleidigung aus der Form der Äußerung oder aus den Umständen hervorgeht; geht sie daraus nicht hervor, ist die Tat nach § 193 nicht strafbar. | 10 | 0 |
| `in-legitimate-interest-similar-case` | Ein ähnlicher Fall im Sinne des § 193 liegt vor; eine Beleidigung geht weder aus der Form noch aus den Umständen hervor. | Katalogfall des § 193, aus dessen Form oder Begleitumständen keine Beleidigung hervorgeht: nur insofern strafbar, als eine Beleidigung aus der Form der Äußerung oder aus den Umständen hervorgeht; geht sie daraus nicht hervor, ist die Tat nach § 193 nicht strafbar. | 10 | 0 |
| `in-legitimate-interest-form-open` | Ein tadelndes Urteil über eine wissenschaftliche Leistung liegt vor; ob eine Beleidigung aus der Form hervorgeht, ist ungeklärt, und aus den Umständen geht sie nicht hervor. | — | 9 | 2 |

## Vorsatz, Irrtum und Schuldfähigkeit nach §§ 15–21 StGB

[Quellenzuordnung](../sources/stgb-packages/intent-mistake-and-culpability.json) · [Lean-Modul](../GermanLegalLean/Statutes/StGB/IntentMistakeAndCulpability.lean)

| Fundstelle | Modelliert | Mit gestütztem und widerlegtem Fallbefund | Prämisse | Offen | Aussageninventar |
|---|---:|---:|---:|---:|---|
| § 15 | 1 | 1 | 0 | 0 | als vollständig ausgewiesen |
| § 16 | 3 | 3 | 0 | 0 | als vollständig ausgewiesen |
| § 17 | 2 | 2 | 0 | 0 | als vollständig ausgewiesen |
| § 18 | 1 | 1 | 0 | 0 | als vollständig ausgewiesen |
| § 19 | 1 | 1 | 0 | 0 | als vollständig ausgewiesen |
| § 20 | 1 | 1 | 0 | 0 | als vollständig ausgewiesen |
| § 21 | 1 | 1 | 0 | 0 | als vollständig ausgewiesen |

### Modellgrenzen

- Vorsatz, Fahrlässigkeit, Vermeidbarkeit eines Irrtums, seelische Störung sowie Aufhebung oder erhebliche Verminderung der Einsichts- und Steuerungsfähigkeit sind festgestellte Fallprämissen. Das Modell leitet nur die Rechtsfolgen aus ihnen ab.
- Das Alter nach § 19 wird aus Geburts- und Tattag nach § 187 Abs. 2 Satz 2 und § 188 Abs. 2 BGB berechnet. Fehlt das Geburtsdatum, bleibt die Schuldunfähigkeit offen. Die Strafmündigkeit nach dem JGG ist nicht Teil des Pakets.
- Ob eine Fahrlässigkeitsstrafbarkeit ausdrücklich angeordnet ist, wird je Tatbestand festgestellt; das Paket führt keinen Katalog der Fahrlässigkeitsdelikte.
- Der Erlaubnistatbestandsirrtum, die actio libera in causa und § 323a sind nicht modelliert. § 21 wird nur geprüft, wenn die Fähigkeit nicht nach § 20 aufgehoben ist.

| Ausgeführter Fall | Sachverhalt | Gestützte Ergebnisse | Widerlegt | Offen |
|---|---|---|---:|---:|
| `stgb-16-hunter` | Ein Jäger hält eine Person im Gebüsch für ein Wildschwein; fahrlässige Tötung ist strafbar. | Eine Strafbarkeit wegen fahrlässiger Begehung kommt in Betracht | 2 | 0 |
| `stgb-15-negligence-not-punishable` | Der Täter hält einen fremden Schirm für seinen eigenen; fahrlässige Zueignung ist nicht strafbar. | — | 2 | 0 |
| `stgb-16-2-milder-law` | Der Täter nimmt irrig Umstände an, die nur ein milderes Delikt verwirklichen würden. | Der Täter handelt vorsätzlich · Wegen vorsätzlicher Begehung kann nur nach dem milderen Gesetz bestraft werden | 1 | 0 |
| `stgb-17-unavoidable` | Der Täter verlässt sich auf eine falsche Auskunft der zuständigen Behörde. | Der Täter handelt wegen unvermeidbaren Verbotsirrtums ohne Schuld | 1 | 0 |
| `stgb-17-avoidable` | Der Täter hätte das Verbot durch eine einfache Nachfrage erkennen können. | Die Strafe kann nach § 49 Abs. 1 gemildert werden | 1 | 0 |
| `stgb-17-avoidability-open` | Ob der Täter den Irrtum vermeiden konnte, ist nicht festgestellt. | — | 0 | 2 |
| `stgb-18-negligent-death` | Der Tod des Opfers war für den Täter vorhersehbar. | Die schwerere Strafe für die besondere Tatfolge trifft den Täter | 0 | 0 |
| `stgb-18-unforeseeable-death` | Der Tod beruht auf einer für niemanden erkennbaren Vorerkrankung. | — | 1 | 0 |
| `stgb-19-day-before-birthday` | Die Tat geschieht am Tag vor dem vierzehnten Geburtstag. | Der Täter ist als Kind schuldunfähig | 2 | 0 |
| `stgb-19-on-birthday` | Die Tat geschieht am vierzehnten Geburtstag. | — | 3 | 0 |
| `stgb-19-birthday-unknown` | Das Geburtsdatum des Täters ist nicht festgestellt. | — | 2 | 1 |
| `stgb-20-psychosis` | Die Täterin kann im akuten Wahn das Unrecht der Tat nicht einsehen. | Der Täter handelt wegen einer seelischen Störung ohne Schuld | 2 | 0 |
| `stgb-21-diminished` | Die Steuerungsfähigkeit der Täterin ist durch Alkohol erheblich vermindert, aber nicht aufgehoben. | Die Strafe kann wegen erheblich verminderter Schuldfähigkeit nach § 49 Abs. 1 gemildert werden | 2 | 0 |

## Verfolgungsverjährung nach §§ 78–78c StGB

[Quellenzuordnung](../sources/stgb-packages/limitation.json) · [Lean-Modul](../GermanLegalLean/Statutes/StGB/Limitation.lean)

| Fundstelle | Modelliert | Mit gestütztem und widerlegtem Fallbefund | Prämisse | Offen | Aussageninventar |
|---|---:|---:|---:|---:|---|
| § 78 | 8 | 2 | 0 | 0 | Teilinventar |
| § 78a | 2 | 0 | 0 | 0 | als vollständig ausgewiesen |
| § 78b | 1 | 1 | 0 | 0 | Teilinventar |
| § 78c | 3 | 0 | 0 | 0 | Teilinventar |

### Modellgrenzen

- Die Frist beginnt am Tag der Beendigung oder des späteren Erfolgs und endet mit Ablauf des Vortags des entsprechenden Jahrestags; nach einer Unterbrechung beginnt sie am Tag der Unterbrechungshandlung neu. Die Unterbrechungshandlungen nach § 78c Abs. 1 und ihr Zeitpunkt nach Abs. 2 sind festgestellt.
- Das Ruhen nach § 78b Abs. 1, 2 und 4–6, § 78 Abs. 1 Satz 2, § 78c Abs. 5 und die Vollstreckungsverjährung (§§ 79 ff.) sind nicht modelliert; die Paragraphen sind deshalb nur teilweise inventarisiert.
- Die Frist richtet sich nach dem Höchstmaß des Regelstrafrahmens; Sonderstrafrahmen bleiben nach § 78 Abs. 4 außer Betracht (Lean-Satz).

| Ausgeführter Fall | Sachverhalt | Gestützte Ergebnisse | Widerlegt | Offen |
|---|---|---|---:|---:|
| `stgb-78-theft-barred` | Ein Diebstahl vom 10. März 2020 wird am 10. März 2025 erstmals verfolgt. | Die Verjährungsfrist beträgt 5 Jahre · Die Verfolgungsverjährung beginnt am 2020-03-10 und endet mit Ablauf des 2025-03-09 · Die Verjährung schließt die Ahndung der Tat und die Anordnung von Maßnahmen aus | 0 | 0 |
| `stgb-78-theft-last-day` | Die Verfolgung beginnt am 9. März 2025. | Die Verjährungsfrist beträgt 5 Jahre · Die Verfolgungsverjährung beginnt am 2020-03-10 und endet mit Ablauf des 2025-03-09 | 1 | 0 |
| `stgb-78c-interrupted` | Die erste Vernehmung im Januar 2024 unterbricht die Verjährung; geprüft wird im März 2029. | Die Verjährungsfrist beträgt 5 Jahre · Die Verfolgungsverjährung beginnt am 2020-03-10 und endet mit Ablauf des 2029-01-14 · Die Verjährung schließt die Ahndung der Tat und die Anordnung von Maßnahmen aus | 0 | 0 |
| `stgb-78c-absolute` | Eine Anklage 2028 würde die Frist bis 2033 verlängern, die absolute Grenze endet aber im März 2030. | Die Verjährungsfrist beträgt 5 Jahre · Die Verfolgungsverjährung beginnt am 2020-03-10 und endet mit Ablauf des 2030-03-09 · Die Verjährung schließt die Ahndung der Tat und die Anordnung von Maßnahmen aus | 0 | 0 |
| `stgb-78c-4-other-accused` | Nur die Mitbeschuldigte wurde vernommen. | Die Verjährungsfrist beträgt 5 Jahre · Die Verfolgungsverjährung beginnt am 2020-03-10 und endet mit Ablauf des 2025-03-09 · Die Verjährung schließt die Ahndung der Tat und die Anordnung von Maßnahmen aus | 0 | 0 |
| `stgb-78a-later-result` | Der zum Tatbestand gehörende Erfolg tritt erst über ein Jahr nach der Handlung ein. | Die Verjährungsfrist beträgt 5 Jahre · Die Verfolgungsverjährung beginnt am 2021-08-01 und endet mit Ablauf des 2026-07-31 | 1 | 0 |
| `stgb-78-3-1-robbery-death` | Raub mit Todesfolge ist mit lebenslanger Freiheitsstrafe bedroht. | Die Verjährungsfrist beträgt 30 Jahre · Die Verfolgungsverjährung beginnt am 2020-03-10 und endet mit Ablauf des 2050-03-09 | 1 | 0 |
| `stgb-78-3-2-manslaughter` | Totschlag ist im Höchstmaß mit fünfzehn Jahren bedroht. | Die Verjährungsfrist beträgt 20 Jahre · Die Verfolgungsverjährung beginnt am 2020-03-10 und endet mit Ablauf des 2040-03-09 | 1 | 0 |
| `stgb-78-3-3-dangerous-assault` | Gefährliche Körperverletzung ist im Höchstmaß mit zehn Jahren bedroht. | Die Verjährungsfrist beträgt 10 Jahre · Die Verfolgungsverjährung beginnt am 2020-03-10 und endet mit Ablauf des 2030-03-09 | 1 | 0 |
| `stgb-78-3-5-trespass` | Hausfriedensbruch ist im Höchstmaß mit einem Jahr bedroht. | Die Verjährungsfrist beträgt 3 Jahre · Die Verfolgungsverjährung beginnt am 2020-03-10 und endet mit Ablauf des 2023-03-09 · Die Verjährung schließt die Ahndung der Tat und die Anordnung von Maßnahmen aus | 0 | 0 |
| `stgb-78-2-murder` | Ein Mord wird nach fünfzig Jahren verfolgt. | — | 3 | 0 |
| `stgb-78b-3-judgment` | Vor Fristablauf ist ein erstinstanzliches Urteil ergangen. | Die Verjährungsfrist beträgt 5 Jahre · Die Verfolgungsverjährung beginnt am 2020-03-10 und endet mit Ablauf des 2025-03-09 | 1 | 0 |

## Dauer freiheitsentziehender Maßregeln und der Führungsaufsicht nach §§ 67d, 68c StGB

[Quellenzuordnung](../sources/stgb-packages/measure-duration.json) · [Lean-Modul](../GermanLegalLean/Statutes/StGB/MeasureDuration.lean)

| Fundstelle | Modelliert | Mit gestütztem und widerlegtem Fallbefund | Prämisse | Offen | Aussageninventar |
|---|---:|---:|---:|---:|---|
| § 67d | 7 | 3 | 0 | 0 | Teilinventar |
| § 68c | 3 | 1 | 0 | 0 | Teilinventar |

### Modellgrenzen

- Vollzogene Dauer, Anrechnung, Fluchtzeiten und Gefahrprognose sind Eingaben; Dauern in vollen Monaten, Fristende am Tag vor dem entsprechenden Kalendertag, Fluchttage werden angehängt.
- Aussetzung zur Bewährung (§ 67d Abs. 2), Erledigung bei Wegfall der Voraussetzungen (§ 67d Abs. 5, Abs. 6 Satz 1) und der Nichteintritt der Führungsaufsicht sind nicht modelliert.
- Die Gründe für unbefristete Führungsaufsicht (§ 68c Abs. 2, 3) sind als eine Eingabe zusammengefasst; der Beginn nach § 68c Abs. 4 Satz 1 ist Eingabe.

| Ausgeführter Fall | Sachverhalt | Gestützte Ergebnisse | Widerlegt | Offen |
|---|---|---|---:|---:|
| `stgb-67d-1-addiction` | Entziehungsanstalt seit 1. Februar 2025, zehn Monate vollzogen. | Die Höchstfrist der Unterbringung endet mit Ablauf des 2027-01-31 | 2 | 0 |
| `stgb-67d-4-release` | Zwei Jahre Entziehungsanstalt sind vollzogen. | Die Höchstfrist der Unterbringung endet mit Ablauf des 2027-01-31 · Der Untergebrachte wird entlassen; Führungsaufsicht tritt ein | 1 | 0 |
| `stgb-67d-1-extension` | Vorwegvollzug neben 30 Monaten Freiheitsstrafe, 20 Monate werden angerechnet. | Die Höchstfrist der Unterbringung endet mit Ablauf des 2028-09-30 | 2 | 0 |
| `stgb-67d-3-ten-years` | Zehn Jahre Sicherungsverwahrung, keine Gefahr schwerer Taten. | Die Maßregel ist für erledigt zu erklären | 2 | 0 |
| `stgb-67d-3-danger` | Zehn Jahre Sicherungsverwahrung, Gefahr schwerer Taten besteht. | — | 3 | 0 |
| `stgb-67d-6-six-years` | Sechs Jahre psychiatrisches Krankenhaus, keine Gefahr schwerer Taten. | Die Maßregel ist für erledigt zu erklären | 2 | 0 |
| `stgb-67d-6-ten-years` | Zehn Jahre psychiatrisches Krankenhaus, keine Gefahr schwerer Taten. | Die Maßregel ist für erledigt zu erklären | 2 | 0 |
| `stgb-68c-three-years` | Drei Jahre Führungsaufsicht ab 1. Februar 2027. | Die Führungsaufsicht endet mit Ablauf des 2030-01-31 | 0 | 0 |
| `stgb-68c-4-fugitive` | Die verurteilte Person war 30 Tage flüchtig. | Die Führungsaufsicht endet mit Ablauf des 2030-03-02 | 0 | 0 |
| `stgb-68c-too-long` | Sechs Jahre befristete Führungsaufsicht. | — | 1 | 0 |
| `stgb-68c-2-unlimited` | Unbefristete Führungsaufsicht nach verweigerter Einwilligung. | Unbefristete Führungsaufsicht | 0 | 0 |

## Maßregeln der Besserung und Sicherung: Katalog, Verhältnismäßigkeit, Unterbringung und Sicherungsverwahrung (§§ 61 bis 67h)

[Quellenzuordnung](../sources/stgb-packages/measures.json) · [Lean-Modul](../GermanLegalLean/Statutes/StGB/Measures.lean)

| Fundstelle | Modelliert | Mit gestütztem und widerlegtem Fallbefund | Prämisse | Offen | Aussageninventar |
|---|---:|---:|---:|---:|---|
| § 61 | 1 | 1 | 0 | 0 | als vollständig ausgewiesen |
| § 62 | 1 | 1 | 0 | 0 | als vollständig ausgewiesen |
| § 63 | 2 | 2 | 0 | 0 | als vollständig ausgewiesen |
| § 64 | 2 | 2 | 0 | 0 | als vollständig ausgewiesen |
| § 66 | 3 | 2 | 0 | 0 | Teilinventar |
| § 66a | 2 | 0 | 0 | 0 | Teilinventar |
| § 66b | 0 | 0 | 1 | 0 | Teilinventar |
| § 67 | 2 | 2 | 0 | 0 | Teilinventar |
| § 67a | 0 | 0 | 1 | 0 | Teilinventar |
| § 67b | 0 | 0 | 1 | 0 | Teilinventar |
| § 67c | 0 | 0 | 1 | 0 | Teilinventar |
| § 67d | 1 | 1 | 1 | 0 | Teilinventar |
| § 67e | 0 | 0 | 1 | 0 | Teilinventar |
| § 67f | 0 | 0 | 1 | 0 | als vollständig ausgewiesen |
| § 67g | 0 | 0 | 1 | 0 | Teilinventar |
| § 67h | 0 | 0 | 1 | 0 | Teilinventar |

### Modellgrenzen

- § 65 ist in der gepinnten Fassung als (weggefallen) ohne Normtext ausgewiesen und wird nicht als Paragraphenakte geführt; die Lücke zwischen §§ 64 und 66 ist quellenbedingt.
- Gesamtwürdigungen und Prognosen (§§ 63, 64, 66 Absatz 1 Satz 1 Nummer 4, 66b Nummer 2, 67d Absatz 2), die Tatartkataloge des § 66 Absatz 1 Satz 1 Nummer 1 und Absatz 3, des § 66a Absatz 2 und des § 66b, die Kausalwörter 'im Zustand' (§ 63) und 'überwiegend auf ihren Hang zurückgeht' (§ 64) sowie Verweisungen (§§ 12 Absatz 3, 57, 66c, 68b) sind benannte Feststellungen oder zusammengefasste Prämissen; das Paket stellt Diagnosen, Prognosen und Katalogeinordnungen nicht selbst.
- § 62 wirkt als Sperrprämisse in den Anordnungsregeln der §§ 63, 64 und 66: Ohne entscheidende Gegenfeststellung (Evidence .no) zum außer Verhältnis Stehen bleibt auch eine sonst begründete Anordnung offen, statt sie stillschweigend als verhältnismäßig zu behandeln.
- § 64 der gepinnten Fassung enthält nur die Sätze 1 und 2; eine Mindestdauer der Unterbringung ('mindestens ein Jahr') steht dort nicht. Rechenbar ist allein die Höchstfrist des § 67d Absatz 1 (zwei Jahre, 24 Monate). § 64 ist ein 'soll', §§ 66 Absatz 2 und 3, 66a und 66b sind 'kann'-Regeln; das Ermessen wird nicht berechnet, die jeweiligen Voraussetzungen sind die Prämissen.
- Nicht als eigene Zweige modelliert sind: § 66 Absatz 3 Satz 2 und Absatz 4 (Gesamtstrafe, Anrechnung, Fünf- und Fünfzehnjahresfristen, Auslandstaten), § 66a Absatz 3, § 67 Absatz 2 Sätze 2 bis 4 und Absätze 3 bis 6, § 67a Absätze 2 bis 4, § 67b Absatz 2, § 67c Absatz 2, § 67d Absatz 1 Sätze 2 und 3, Absatz 2 Satz 2 und Absätze 3 bis 6, § 67e Absätze 2 bis 4 (Prüfungsfristen von sechs Monaten, einem Jahr und neun Monaten), § 67g Absätze 2 bis 6 und § 67h Absatz 2. Die §§ 67c, 67g und 67h sind in zusammengefassten Prämissen enthalten.
- Die Führungsaufsicht als Folge von Aussetzung oder Entlassung (§§ 67b Absatz 2, 67c, 67d) und die Maßregeln Führungsaufsicht, Entziehung der Fahrerlaubnis und Berufsverbot (§§ 68 ff.) werden nur im Katalog des § 61 benannt und inhaltlich nicht geprüft.
- Tat- und Entscheidungszeiten sind nur Beobachtungsprämissen (höchstens zum Bezugspunkt). Fristen der §§ 66 Absatz 4, 67c Absatz 2, 67d Absatz 6 und 67e werden nicht aus Tick-Differenzen berechnet.
- § 63 Satz 1 nennt als Zustand nur die Schuldunfähigkeit (§ 20) und die verminderte Schuldfähigkeit (§ 21); die Schuldunfähigkeit des Kindes (§ 19) steht nicht im Wortlaut des § 63 und wird nicht als dritte Zustandsalternative ergänzt.

| Ausgeführter Fall | Sachverhalt | Gestützte Ergebnisse | Widerlegt | Offen |
|---|---|---|---:|---:|
| `me-catalogue-kind-two` | Die Maßregel ist die Nummer zwei des Katalogs des § 61; weitere Feststellungen folgen der Ausgangslage. | Maßregeln der Besserung und Sicherung sind die Unterbringung in einem psychiatrischen Krankenhaus, die Unterbringung in einer Entziehungsanstalt, die Unterbringung in der Sicherungsverwahrung, die Führungsaufsicht, die Entziehung der Fahrerlaubnis und das Berufsverbot (§ 61). | 20 | 0 |
| `me-catalogue-kind-outside` | Die angegebene Maßregelnummer liegt außerhalb des Katalogs des § 61. | — | 21 | 0 |
| `me-no-findings-base` | Keine Maßregelnummer und keine Voraussetzung ist festgestellt; die Verhältnismäßigkeit ist verneint. | — | 20 | 1 |
| `me-disproportionate-bar-psychiatric` | Alle Voraussetzungen des § 63 liegen vor, die Maßregel steht aber außer Verhältnis. | Die Maßregel darf nicht angeordnet werden, weil sie zur Bedeutung der begangenen und zu erwartenden Taten sowie zu dem Grad der ausgehenden Gefahr außer Verhältnis steht (§ 62). | 19 | 1 |
| `me-psychiatric-section20` | Rechtswidrige Tat im Zustand der Schuldunfähigkeit (§ 20); Gesamtwürdigung, Prognose erheblicher Taten und Gefährlichkeit sind festgestellt, die Begangtat ist erheblich und die Maßregel ist nicht unverhältnismäßig. | Das Gericht ordnet die Unterbringung in einem psychiatrischen Krankenhaus an (§ 63). | 19 | 1 |
| `me-psychiatric-section21-special` | Rechtswidrige Tat im Zustand der verminderten Schuldfähigkeit (§ 21); die Begangtat ist nicht erheblich, besondere Umstände rechtfertigen jedoch die Erwartung weiterer erheblicher Taten. | Das Gericht ordnet die Unterbringung in einem psychiatrischen Krankenhaus an (§ 63). | 19 | 1 |
| `me-psychiatric-not-significant-no-special` | Rechtswidrige Tat im Zustand der Schuldunfähigkeit (§ 20) mit Gesamtwürdigung und Prognose; die Begangtat ist nicht erheblich und besondere Umstände sind nicht festgestellt. | — | 20 | 1 |
| `me-psychiatric-prognosis-open` | Ob erhebliche rechtswidrige Taten zu erwarten sind, ist ungeklärt; die übrigen Voraussetzungen des § 63 liegen vor. | — | 19 | 2 |
| `me-addiction-placement` | Hang mit Substanzkonsumstörung, überwiegend auf dem Hang beruhende Tat, Gefahr erheblicher Taten infolge des Hanges und konkrete Aussicht auf Heilung oder Bewahrung vor Rückfall sind festgestellt; die Dauer beträgt vierundzwanzig Monate. | Das Gericht soll die Unterbringung in einer Entziehungsanstalt anordnen (§ 64 Satz 1). · Die Unterbringung in einer Entziehungsanstalt übersteigt zwei Jahre nicht (§ 67d Abs. 1 Satz 1). | 18 | 1 |
| `me-addiction-no-prospect` | Hang, Tatbezug und Gefahr des § 64 liegen vor; eine konkrete Aussicht auf Heilung oder Bewahrung vor Rückfall ist nicht festgestellt. | — | 20 | 1 |
| `me-addiction-duration-over-cap` | Die Unterbringung in einer Entziehungsanstalt ist angeordnet und dauert fünfundzwanzig Monate. | — | 20 | 1 |
| `me-preventive-abs1` | Neue vorsätzliche Tat mit sechsunddreißig Monaten, zweimalige Vorverurteilung zu je mindestens einem Jahr, mindestens zwei Jahre Vorvollzug und Hangprognose des § 66 Absatz 1 sind festgestellt. | Das Gericht ordnet neben der Strafe die Sicherungsverwahrung an (§ 66 Abs. 1). | 19 | 1 |
| `me-preventive-abs2` | Drei Taten mit je mindestens einem Jahr Verwirkung, Verurteilung zu sechsunddreißig Monaten und Hangprognose liegen vor; frühere Verurteilungen oder Freiheitsentziehungen sind nicht festgestellt. | Das Gericht kann neben der Strafe die Sicherungsverwahrung auch ohne frühere Verurteilung oder Freiheitsentziehung anordnen (§ 66 Abs. 2). | 19 | 1 |
| `me-preventive-abs3` | Tat des § 66 Absatz 3 Satz 1 mit vierundzwanzig Monaten, frühere Verurteilung zu mindestens drei Jahren, Vorvollzug und Hangprognose sind festgestellt. | Das Gericht kann neben der Strafe die Sicherungsverwahrung anordnen (§ 66 Abs. 3). | 19 | 1 |
| `me-reservation-abs1` | Verurteilung wegen einer Tat des § 66 Absatz 3 Satz 1 und die übrigen Voraussetzungen des § 66 Absatz 3 liegen vor; Nummer 4 ist nicht mit hinreichender Sicherheit feststellbar, aber wahrscheinlich. | Das Gericht kann im Urteil die Anordnung der Sicherungsverwahrung vorbehalten (§ 66a Abs. 1). | 19 | 1 |
| `me-reservation-abs2` | Verurteilung zu sechzig Monaten wegen schwerer Verbrechen, § 66 ist nicht erfüllt und Nummer 4 ist mit hinreichender Sicherheit feststellbar oder zumindest wahrscheinlich. | Das Gericht kann im Urteil einen Vorbehalt der Sicherungsverwahrung aussprechen (§ 66a Abs. 2). | 19 | 1 |
| `me-subsequent-66b` | Die Unterbringung nach § 63 ist für erledigt erklärt worden, weil der Zustand nicht bestanden hat; die Vorgeschichte des § 66b Nummer 1 und die hohe Wahrscheinlichkeit erheblicher Taten sind festgestellt. | Das Gericht kann die Unterbringung in der Sicherungsverwahrung nachträglich anordnen (§ 66b). | 19 | 1 |
| `me-measure-before-sentence` | Die Unterbringung nach §§ 63 und 64 wird neben einer Freiheitsstrafe angeordnet; eine Bestimmung, die Strafe zuerst zu vollziehen, ist nicht festgestellt. | Die Maßregel wird vor der Strafe vollzogen (§ 67 Abs. 1). | 19 | 1 |
| `me-sentence-before-measure` | Die Unterbringung wird neben einer Freiheitsstrafe angeordnet und der Zweck der Maßregel wird leichter erreicht, wenn die Strafe oder ein Teil vorher vollzogen wird. | Die Strafe oder ein Teil der Strafe ist vor der Maßregel zu vollziehen, weil der Zweck der Maßregel dadurch leichter erreicht wird (§ 67 Abs. 2 Satz 1). | 19 | 1 |
| `me-suspension-transfer-review` | Institutionelle Unterbringung ist angeordnet; Überweisung, gleichzeitige Aussetzung zur Bewährung, Aussetzung der weiteren Vollstreckung und fällige Prüfung sind festgestellt, eine noch zu verbüßende Freiheitsstrafe ist verneint. | Das Gericht kann die untergebrachte Person nachträglich in den Vollzug der anderen Maßregel überweisen, wenn ihre Resozialisierung dadurch besser gefördert werden kann (§ 67a Abs. 1). · Das Gericht setzt zugleich die Vollstreckung der Unterbringung zur Bewährung aus, wenn besondere Umstände die Erwartung rechtfertigen, dass der Zweck der Maßregel auch dadurch erreicht werden kann (§ 67b Abs. 1). · Das Gericht setzt die weitere Vollstreckung der Unterbringung zur Bewährung aus, wenn zu erwarten ist, dass der Untergebrachte außerhalb des Maßregelvollzugs keine erheblichen rechtswidrigen Taten mehr begehen wird (§ 67d Abs. 2 Satz 1). · Das Gericht prüft, ob die weitere Vollstreckung der Unterbringung zur Bewährung auszusetzen oder für erledigt zu erklären ist (§ 67e Abs. 1). | 16 | 1 |
| `me-later-revocation-crisis` | Späterer Beginn, frühere Entziehungsanordnung, Widerrufsgrund und Krisenintervention sind festgestellt. | Das Gericht setzt die Vollstreckung der Unterbringung zur Bewährung aus (§ 67c Abs. 1). · Eine frühere Anordnung der Unterbringung in einer Entziehungsanstalt ist erledigt (§ 67f). · Das Gericht widerruft die Aussetzung einer Unterbringung (§ 67g Abs. 1). · Das Gericht kann die ausgesetzte Unterbringung für eine Dauer von höchstens drei Monaten wieder in Vollzug setzen, um einen Widerruf zu vermeiden (§ 67h Abs. 1). | 15 | 2 |

## Strafrahmen und besondere gesetzliche Milderungsgründe nach §§ 38, 40, 49 StGB

[Quellenzuordnung](../sources/stgb-packages/mitigation.json) · [Lean-Modul](../GermanLegalLean/Statutes/StGB/Mitigation.lean)

| Fundstelle | Modelliert | Mit gestütztem und widerlegtem Fallbefund | Prämisse | Offen | Aussageninventar |
|---|---:|---:|---:|---:|---|
| § 38 | 2 | 2 | 0 | 0 | als vollständig ausgewiesen |
| § 40 | 1 | 1 | 0 | 0 | Teilinventar |
| § 49 | 4 | 4 | 0 | 0 | als vollständig ausgewiesen |

### Modellgrenzen

- Strafrahmen werden in vollen Monaten Freiheitsstrafe und Tagessätzen erfasst; bei drei Vierteln des Höchstmaßes werden Bruchteile eines Monats abgerundet. Wochen und Tage nach § 39 sind nicht erfasst.
- Erfasst ist allein angedrohte lebenslange oder zeitige Freiheitsstrafe, jeweils mit oder ohne Geldstrafe. Wahlweise lebenslange oder zeitige Freiheitsstrafe und Strafrahmenverschiebungen durch mehrere Milderungsgründe sind nicht modelliert.
- Ob eine Milderung vorgeschrieben oder zugelassen ist, ergibt sich aus der verweisenden Vorschrift (etwa §§ 13, 17, 21, 23, 27, 28, 30, 35). Die Höhe des Tagessatzes nach § 40 Abs. 2–4 ist nicht Teil des Pakets.

| Ausgeführter Fall | Sachverhalt | Gestützte Ergebnisse | Widerlegt | Offen |
|---|---|---|---:|---:|
| `stgb-49-murder` | Mord: lebenslange Freiheitsstrafe, etwa Beihilfe (§ 27 Abs. 2). | Gemilderter Strafrahmen nach § 49 Abs. 1: Freiheitsstrafe von 3 Jahren bis 15 Jahren · Ermessensmilderung nach § 49 Abs. 2: Freiheitsstrafe von 1 Monat bis 15 Jahren oder Geldstrafe von 5 bis 360 Tagessätzen | 0 | 0 |
| `stgb-49-manslaughter` | Totschlag: fünf bis fünfzehn Jahre. | Gemilderter Strafrahmen nach § 49 Abs. 1: Freiheitsstrafe von 2 Jahren bis 11 Jahren und 3 Monaten · Ermessensmilderung nach § 49 Abs. 2: Freiheitsstrafe von 1 Monat bis 15 Jahren oder Geldstrafe von 5 bis 360 Tagessätzen | 0 | 0 |
| `stgb-49-robbery` | Raub: ein bis fünfzehn Jahre. | Gemilderter Strafrahmen nach § 49 Abs. 1: Freiheitsstrafe von 3 Monaten bis 11 Jahren und 3 Monaten · Ermessensmilderung nach § 49 Abs. 2: Freiheitsstrafe von 1 Monat bis 15 Jahren oder Geldstrafe von 5 bis 360 Tagessätzen | 0 | 0 |
| `stgb-49-aggravated-robbery` | Schwerer Raub: drei bis fünfzehn Jahre. | Gemilderter Strafrahmen nach § 49 Abs. 1: Freiheitsstrafe von 6 Monaten bis 11 Jahren und 3 Monaten · Ermessensmilderung nach § 49 Abs. 2: Freiheitsstrafe von 1 Monat bis 15 Jahren oder Geldstrafe von 5 bis 360 Tagessätzen | 0 | 0 |
| `stgb-49-theft` | Diebstahl: bis fünf Jahre oder Geldstrafe. | Gemilderter Strafrahmen nach § 49 Abs. 1: Freiheitsstrafe von 1 Monat bis 3 Jahren und 9 Monaten oder Geldstrafe von 5 bis 270 Tagessätzen · Ermessensmilderung nach § 49 Abs. 2: Freiheitsstrafe von 1 Monat bis 5 Jahren oder Geldstrafe von 5 bis 360 Tagessätzen | 0 | 0 |
| `stgb-49-assault` | Gefährliche Körperverletzung: sechs Monate bis zehn Jahre. | Gemilderter Strafrahmen nach § 49 Abs. 1: Freiheitsstrafe von 1 Monat bis 7 Jahren und 6 Monaten · Ermessensmilderung nach § 49 Abs. 2: Freiheitsstrafe von 1 Monat bis 10 Jahren oder Geldstrafe von 5 bis 360 Tagessätzen | 0 | 0 |
| `stgb-38-invalid-range` | Ein Strafrahmen von zwanzig Jahren überschreitet § 38 Abs. 2. | — | 2 | 0 |

## Unterlassen, Handeln für einen anderen und parlamentarische Äußerungen nach §§ 13, 14, 36, 37 StGB

[Quellenzuordnung](../sources/stgb-packages/omission-agency-and-parliament.json) · [Lean-Modul](../GermanLegalLean/Statutes/StGB/OmissionAgencyAndParliament.lean)

| Fundstelle | Modelliert | Mit gestütztem und widerlegtem Fallbefund | Prämisse | Offen | Aussageninventar |
|---|---:|---:|---:|---:|---|
| § 13 | 2 | 2 | 0 | 0 | als vollständig ausgewiesen |
| § 14 | 9 | 6 | 0 | 0 | als vollständig ausgewiesen |
| § 36 | 2 | 2 | 0 | 0 | als vollständig ausgewiesen |
| § 37 | 1 | 1 | 0 | 0 | als vollständig ausgewiesen |

### Modellgrenzen

- Garantenstellung, Entsprechungsklausel, Vertretungs- oder Auftragsstellung, Handeln in dieser Eigenschaft und die Einordnung eines Merkmals als besonderes persönliches Merkmal sind festgestellte Wertungen. Die Möglichkeit und Zumutbarkeit der Erfolgsabwendung sowie die Kausalität des Unterlassens sind nicht eigens modelliert.
- Ein Lean-Satz zeigt, dass unwirksame Bestellung (§ 14 Abs. 3), Unternehmen statt Betrieb (Abs. 2 Satz 2) und Stellen der öffentlichen Verwaltung (Abs. 2 Satz 3) das Ergebnis nicht ändern.
- § 36 betrifft nur die Verantwortung außerhalb der Körperschaft; Ordnungsmaßnahmen des Parlaments und die Immunität nach Art. 46 Abs. 2 GG sind nicht Teil des Pakets.

| Ausgeführter Fall | Sachverhalt | Gestützte Ergebnisse | Widerlegt | Offen |
|---|---|---|---:|---:|
| `stgb-13-lifeguard` | Die diensthabende Rettungsschwimmerin lässt einen Badegast ertrinken. | Der Unterlassende ist nach dem Strafgesetz strafbar · Die Strafe kann nach § 49 Abs. 1 gemildert werden | 0 | 0 |
| `stgb-13-passer-by` | Ein Spaziergänger ohne Einstandspflicht hilft nicht. | — | 2 | 0 |
| `stgb-14-director` | Die Geschäftsführerin einer GmbH führt Sozialversicherungsbeiträge nicht ab. | Das Gesetz mit dem besonderen persönlichen Merkmal ist auch auf den Handelnden anzuwenden | 0 | 0 |
| `stgb-14-plant-manager` | Der beauftragte Werksleiter eines Unternehmens handelt auf Grund des Auftrags. | Das Gesetz mit dem besonderen persönlichen Merkmal ist auch auf den Handelnden anzuwenden | 0 | 0 |
| `stgb-14-partner` | Ein vertretungsberechtigter Gesellschafter einer OHG handelt für die Gesellschaft. | Das Gesetz mit dem besonderen persönlichen Merkmal ist auch auf den Handelnden anzuwenden | 0 | 0 |
| `stgb-14-legal-representative` | Die Mutter handelt als gesetzliche Vertreterin ihres Kindes. | Das Gesetz mit dem besonderen persönlichen Merkmal ist auch auf den Handelnden anzuwenden | 0 | 0 |
| `stgb-14-delegate` | Die Sicherheitsbeauftragte ist ausdrücklich mit Aufgaben des Inhabers in eigener Verantwortung betraut. | Das Gesetz mit dem besonderen persönlichen Merkmal ist auch auf den Handelnden anzuwenden | 0 | 0 |
| `stgb-14-invalid-appointment` | Die Bestellung der Geschäftsführerin ist unwirksam. | Das Gesetz mit dem besonderen persönlichen Merkmal ist auch auf den Handelnden anzuwenden | 0 | 0 |
| `stgb-14-private-capacity` | Die Geschäftsführerin handelt rein privat. | — | 1 | 0 |
| `stgb-36-speech` | Eine Abgeordnete äußert sich im Plenum scharf über einen Minister. | Das Mitglied darf deswegen zu keiner Zeit außerhalb der Körperschaft zur Verantwortung gezogen werden | 0 | 0 |
| `stgb-36-defamation` | Die Äußerung im Plenum ist eine verleumderische Beleidigung. | — | 1 | 0 |
| `stgb-37-report` | Eine Zeitung berichtet wahrheitsgetreu über die öffentliche Sitzung. | Der Bericht bleibt von jeder Verantwortlichkeit frei | 0 | 0 |
| `stgb-37-distorted` | Der Bericht über die Sitzung ist entstellt. | — | 1 | 0 |

## Täterschaft, Teilnahme und Versuch der Beteiligung nach §§ 25–31 StGB

[Quellenzuordnung](../sources/stgb-packages/participation.json) · [Lean-Modul](../GermanLegalLean/Statutes/StGB/Participation.lean)

| Fundstelle | Modelliert | Mit gestütztem und widerlegtem Fallbefund | Prämisse | Offen | Aussageninventar |
|---|---:|---:|---:|---:|---|
| § 25 | 2 | 2 | 0 | 0 | als vollständig ausgewiesen |
| § 26 | 1 | 1 | 0 | 0 | als vollständig ausgewiesen |
| § 27 | 2 | 2 | 0 | 0 | als vollständig ausgewiesen |
| § 28 | 2 | 2 | 0 | 0 | als vollständig ausgewiesen |
| § 29 | 1 | 1 | 0 | 0 | als vollständig ausgewiesen |
| § 30 | 3 | 3 | 0 | 0 | als vollständig ausgewiesen |
| § 31 | 4 | 4 | 0 | 0 | als vollständig ausgewiesen |

### Modellgrenzen

- Abgrenzung von Täterschaft und Teilnahme (gemeinsamer Tatplan, wesentlicher Tatbeitrag, Werkzeugstellung des Vordermanns), Bestimmen, Hilfeleisten, Vorsatz und Freiwilligkeit sind festgestellte Wertungen. Das Paket entscheidet nicht zwischen Tatherrschaftslehre und subjektiver Theorie.
- Ob ein Merkmal besonderes persönliches Merkmal ist und ob es strafbegründend oder strafändernd wirkt, wird je Tatbestand festgestellt.
- § 30 setzt ein Verbrechen nach § 12 voraus; die Einteilung stammt aus dem Paket zu §§ 12, 22–24. Kettenanstiftung, Exzess des Haupttäters und notwendige Teilnahme sind nicht modelliert.

| Ausgeführter Fall | Sachverhalt | Gestützte Ergebnisse | Widerlegt | Offen |
|---|---|---|---:|---:|
| `stgb-25-gunman` | Der Täter bedroht die Kassiererin selbst mit einer Waffe. | Der Beteiligte wird als Täter bestraft · Der Beteiligte wird ohne Rücksicht auf die Schuld des anderen nach seiner Schuld bestraft | 4 | 0 |
| `stgb-25-2-lookout` | Die Mittäterin steht nach gemeinsamem Plan Schmiere und ist für das Gelingen wesentlich. | Der Beteiligte wird als Täter bestraft · Der Beteiligte wird ohne Rücksicht auf die Schuld des anderen nach seiner Schuld bestraft | 4 | 0 |
| `stgb-25-2-minor-role` | Die Beteiligte steht Schmiere, ihr Beitrag ist aber nicht wesentlich. | — | 6 | 0 |
| `stgb-26-instigator` | Der Anstifter überredet einen anderen zum Raub. | Der Beteiligte wird als Anstifter gleich einem Täter bestraft · Der Beteiligte wird ohne Rücksicht auf die Schuld des anderen nach seiner Schuld bestraft | 4 | 0 |
| `stgb-26-no-intentional-principal` | Der Angestiftete handelt ohne Vorsatz. | — | 6 | 0 |
| `stgb-29-guiltless-principal` | Der Angestiftete handelt vorsätzlich und rechtswidrig, aber ohne Schuld. | Der Beteiligte wird als Anstifter gleich einem Täter bestraft · Der Beteiligte wird ohne Rücksicht auf die Schuld des anderen nach seiner Schuld bestraft | 4 | 0 |
| `stgb-27-driver` | Der Fahrer bringt die Täter zum Tatort. | Der Beteiligte wird als Gehilfe bestraft, die Strafe ist nach § 49 Abs. 1 zu mildern · Der Beteiligte wird ohne Rücksicht auf die Schuld des anderen nach seiner Schuld bestraft | 4 | 0 |
| `stgb-28-1-embezzlement-aider` | Ein Außenstehender hilft einem Vermögensbetreuer bei der Untreue. | Der Beteiligte wird als Gehilfe bestraft, die Strafe ist nach § 49 Abs. 1 zu mildern · Die Strafe des Teilnehmers ist wegen des fehlenden strafbegründenden Merkmals nach § 49 Abs. 1 zu mildern · Der Beteiligte wird ohne Rücksicht auf die Schuld des anderen nach seiner Schuld bestraft | 3 | 0 |
| `stgb-28-2-own-mark` | Nur beim Gehilfen liegt ein strafschärfendes persönliches Merkmal vor. | Der Beteiligte wird als Gehilfe bestraft, die Strafe ist nach § 49 Abs. 1 zu mildern · Das strafändernde persönliche Merkmal gilt für diesen Beteiligten · Der Beteiligte wird ohne Rücksicht auf die Schuld des anderen nach seiner Schuld bestraft | 3 | 0 |
| `stgb-30-hired-killer` | Die Täterin versucht, einen Auftragsmörder anzuwerben, und zieht den Auftrag rechtzeitig zurück. | Der Beteiligte wird nach den Vorschriften über den Versuch des Verbrechens bestraft, die Strafe ist nach § 49 Abs. 1 zu mildern · Der Beteiligte wird nach § 30 nicht bestraft | 1 | 0 |
| `stgb-30-gang-leaves` | Ein Mitglied verabredet einen Raub und erscheint dann einfach nicht. | Der Beteiligte wird nach den Vorschriften über den Versuch des Verbrechens bestraft, die Strafe ist nach § 49 Abs. 1 zu mildern | 2 | 0 |
| `stgb-31-gang-prevents` | Das Mitglied verhindert den verabredeten Raub durch eine Warnung. | Der Beteiligte wird nach den Vorschriften über den Versuch des Verbrechens bestraft, die Strafe ist nach § 49 Abs. 1 zu mildern · Der Beteiligte wird nach § 30 nicht bestraft | 1 | 0 |
| `stgb-31-readiness-abandoned` | Ein Beteiligter erklärt sich zu einem Raub bereit und gibt das Vorhaben freiwillig auf. | Der Beteiligte wird nach den Vorschriften über den Versuch des Verbrechens bestraft, die Strafe ist nach § 49 Abs. 1 zu mildern · Der Beteiligte wird nach § 30 nicht bestraft | 1 | 0 |
| `stgb-30-theft-agreement` | Die Beteiligten verabreden einen Diebstahl. | — | 3 | 0 |

## Sondervorschriften für Jugendliche und Heranwachsende und Personen- und Sachbegriffe (§§ 10, 11 StGB)

[Quellenzuordnung](../sources/stgb-packages/personal-concepts.json) · [Lean-Modul](../GermanLegalLean/Statutes/StGB/PersonalConcepts.lean)

| Fundstelle | Modelliert | Mit gestütztem und widerlegtem Fallbefund | Prämisse | Offen | Aussageninventar |
|---|---:|---:|---:|---:|---|
| § 10 | 1 | 1 | 0 | 0 | als vollständig ausgewiesen |
| § 11 | 18 | 4 | 0 | 0 | als vollständig ausgewiesen |

### Modellgrenzen

- § 10 nennt selbst keine Altersgrenzen. Die Bänder Jugendlicher (14 bis unter 18 Jahre) und Heranwachsender (18 bis unter 21 Jahre) folgen den Begriffen des Jugendgerichtsgesetzes, auf das § 10 verweist, und werden als Nat-Prüfung auf die festgestellten vollendeten Lebensjahre zur Tatzeit angewendet. Ohne Altersfeststellung bleibt die §-10-Frage offen; der Inhalt des Jugendgerichtsgesetzes wird nicht geprüft, sondern nur festgestellt, ob es für die Tat etwas anderes bestimmt.
- Die Kataloge des § 11 Abs. 1 Nr. 1, 2, 2a und 4 werden elementweise als Evidence-Prämissen modelliert. Verwandtschaftsgrade, Ehe, Lebenspartnerschaft oder ein Amtsverhältnis werden nicht aus Registern abgeleitet. Der gepinnte Wortlaut der Nr. 1a enthält keine Grad- oder Haushaltsgrenzen; solche Grenzen werden nicht ergänzt.
- Die Fortgeltungsklausel der Nr. 1a (Ende der Ehe oder Lebenspartnerschaft beziehungsweise Erlöschen der Verwandtschaft oder Schwägerschaft) ist ein eigener Zweig und setzt die festgestellte begründende Beziehung voraus.
- Nr. 5 bestimmt nur, dass eine rechtswidrige Tat den Tatbestand eines Strafgesetzes verwirklicht; Rechtswidrigkeit und Schuld der konkreten Tat entscheidet dieses Flag nicht. Bei § 11 Abs. 2 sind Verwirklichung, Handlungsvorsatz, verursachte besondere Folge und das Genügenlassen von Fahrlässigkeit getrennt festzustellen.
- Bei § 11 Abs. 3 sind Trägervarianten und die Übertragung unabhängig von einer Speicherung getrennt festzustellen; ob eine andere Vorschrift auf diesen Absatz verweist, wird nicht geprüft.

| Ausgeführter Fall | Sachverhalt | Gestützte Ergebnisse | Widerlegt | Offen |
|---|---|---|---:|---:|
| `pc-youth-jgg-otherwise` | Die Tat wurde von einer 16-jährigen Person begangen; das Jugendgerichtsgesetz bestimmt etwas anderes. | Für Taten von Jugendlichen und Heranwachsenden gilt das StGB nur, soweit im Jugendgerichtsgesetz nichts anderes bestimmt ist; das Jugendgerichtsgesetz bestimmt hier etwas anderes (§ 10). | 26 | 0 |
| `pc-young-adult-stgb-applies` | Die Tat wurde von einer 20-jährigen Person begangen; eine abweichende Bestimmung im Jugendgerichtsgesetz ist nicht festgestellt. | Für Taten von Jugendlichen und Heranwachsenden gilt das StGB, soweit im Jugendgerichtsgesetz nichts anderes bestimmt ist; eine abweichende Bestimmung ist nicht festgestellt (§ 10). | 26 | 0 |
| `pc-adult-at-twentyone` | Die Person war zur Tatzeit 21 Jahre alt; das Jugendgerichtsgesetz bestimmt nach der Feststellung etwas anderes. | — | 27 | 0 |
| `pc-under-fourteen` | Die Person war zur Tatzeit 13 Jahre alt; das Jugendgerichtsgesetz bestimmt nach der Feststellung etwas anderes. | — | 27 | 0 |
| `pc-age-undetermined` | Das Alter zur Tatzeit und eine abweichende Bestimmung im Jugendgerichtsgesetz sind nicht festgestellt. | — | 25 | 2 |
| `pc-relative-direct-line` | Die Person ist Verwandte oder Verschwägerte gerader Linie. | Angehöriger: Verwandte und Verschwägerte gerader Linie (§ 11 Abs. 1 Nr. 1a). | 26 | 0 |
| `pc-relative-spouse-or-partner` | Die Person ist Ehegatte oder Lebenspartner. | Angehöriger: Ehegatte oder Lebenspartner (§ 11 Abs. 1 Nr. 1a). | 26 | 0 |
| `pc-relative-former-spouse-persists` | Die Ehe, welche die Beziehung begründet hat, besteht nicht mehr; die Person war Ehegatte. | Angehöriger: Ehegatte oder Lebenspartner (§ 11 Abs. 1 Nr. 1a). · Angehöriger bleibt es auch dann, wenn die Ehe oder Lebenspartnerschaft, welche die Beziehung begründet hat, nicht mehr besteht, oder wenn die Verwandtschaft oder Schwägerschaft erloschen ist (§ 11 Abs. 1 Nr. 1a). | 25 | 0 |
| `pc-relative-fiance` | Die Person ist Verlobte. | Angehöriger: Verlobte (§ 11 Abs. 1 Nr. 1a). | 26 | 0 |
| `pc-relative-sibling` | Die Person ist Geschwister. | Angehöriger: Geschwister (§ 11 Abs. 1 Nr. 1a). | 26 | 0 |
| `pc-relative-siblings-spouse-or-partner` | Die Person ist Ehegatte oder Lebenspartner der Geschwister. | Angehöriger: Ehegatten oder Lebenspartner der Geschwister (§ 11 Abs. 1 Nr. 1a). | 26 | 0 |
| `pc-relative-spouse-partners-sibling` | Die Person ist Geschwister der Ehegatten oder Lebenspartner. | Angehöriger: Geschwister der Ehegatten oder Lebenspartner (§ 11 Abs. 1 Nr. 1a). | 26 | 0 |
| `pc-relative-membership-open` | Ob die Person Ehegatte oder Lebenspartner ist, ist nicht festgestellt. | — | 26 | 1 |
| `pc-foster-parent` | Die Person ist Pflegeelternteil. | Angehöriger: Pflegeeltern (§ 11 Abs. 1 Nr. 1b). | 26 | 0 |
| `pc-foster-child` | Die Person ist Pflegekind. | Angehöriger: Pflegekinder (§ 11 Abs. 1 Nr. 1b). | 26 | 0 |
| `pc-official-civil-servant-or-judge` | Die Person ist nach deutschem Recht Beamter oder Richter. | Amtsträger: Beamter oder Richter nach deutschem Recht (§ 11 Abs. 1 Nr. 2a). | 26 | 0 |
| `pc-official-other-public-law-relation` | Die Person steht in einem sonstigen öffentlich-rechtlichen Amtsverhältnis. | Amtsträger: sonstiges öffentlich-rechtliches Amtsverhältnis (§ 11 Abs. 1 Nr. 2b). | 26 | 0 |
| `pc-official-appointed-for-admin` | Die Person ist sonst dazu bestellt, Aufgaben der öffentlichen Verwaltung wahrzunehmen. | Amtsträger: sonst dazu bestellt, Aufgaben der öffentlichen Verwaltung wahrzunehmen (§ 11 Abs. 1 Nr. 2c). | 26 | 0 |
| `pc-european-official-member` | Die Person ist Mitglied einer aufgeführten Institution der Europäischen Union. | Europäischer Amtsträger: Mitglied einer aufgeführten Institution der Europäischen Union (§ 11 Abs. 1 Nr. 2aa). | 26 | 0 |
| `pc-european-official-employee` | Die Person ist Beamter oder sonstiger Bediensteter der Europäischen Union oder einer EU-Einrichtung. | Europäischer Amtsträger: Beamter oder sonstiger Bediensteter der Europäischen Union oder einer EU-Einrichtung (§ 11 Abs. 1 Nr. 2ab). | 26 | 0 |
| `pc-european-official-commissioned` | Die Person ist mit der Wahrnehmung von Aufgaben der Europäischen Union beauftragt. | Europäischer Amtsträger: mit Wahrnehmung von Aufgaben der Europäischen Union oder einer EU-Einrichtung beauftragt (§ 11 Abs. 1 Nr. 2ac). | 26 | 0 |
| `pc-judge-professional` | Die Person ist Berufsrichter nach deutschem Recht. | Richter: Berufsrichter oder ehrenamtlicher Richter nach deutschem Recht (§ 11 Abs. 1 Nr. 3). | 26 | 0 |
| `pc-specially-obligated-at-authority` | Die Person ist ohne Amtsträger zu sein bei einer Behörde beschäftigt und förmlich verpflichtet. | Für den öffentlichen Dienst besonders Verpflichteter: ohne Amtsträger zu sein, bei Behörde oder sonstiger Stelle der öffentlichen Verwaltung beschäftigt oder tätig und förmlich verpflichtet (§ 11 Abs. 1 Nr. 4a). | 26 | 0 |
| `pc-specially-obligated-via-body` | Die Person ist ohne Amtsträger zu sein über einen Betrieb für eine Behörde tätig und förmlich verpflichtet. | Für den öffentlichen Dienst besonders Verpflichteter: über Verband, Zusammenschluss, Betrieb oder Unternehmen für eine Behörde tätig und förmlich verpflichtet (§ 11 Abs. 1 Nr. 4b). | 26 | 0 |
| `pc-specially-obligated-is-official` | Die Person ist Amtsträger; Tätigkeit bei einer Behörde und förmliche Verpflichtung sind festgestellt. | — | 27 | 0 |
| `pc-specially-obligated-open` | Ob die Person ohne Amtsträger zu sein tätig ist, ist nicht festgestellt; Tätigkeit über einen Betrieb und förmliche Verpflichtung sind festgestellt. | — | 26 | 1 |
| `pc-act-attempt-and-remuneration` | Die Tat verwirklicht den Tatbestand eines Strafgesetzes, liegt im Versuch und die Gegenleistung besteht in einem Vermögensvorteil. | Rechtswidrige Tat im Sinne des § 11 Abs. 1 Nr. 5 ist nur eine solche, die den Tatbestand eines Strafgesetzes verwirklicht. · Unternehmen einer Tat: deren Versuch und deren Vollendung (§ 11 Abs. 1 Nr. 6). · Entgelt im Sinne des § 11 Abs. 1 Nr. 9 ist jede in einem Vermögensvorteil bestehende Gegenleistung. | 24 | 0 |
| `pc-court-and-measure` | Die Stelle ist ein Gericht und es geht um die Einziehung. | Behörde im Sinne des § 11 Abs. 1 Nr. 7 ist auch ein Gericht. · Maßnahme im Sinne des § 11 Abs. 1 Nr. 8: jede Maßregel der Besserung und Sicherung, die Einziehung und die Unbrauchbarmachung. | 25 | 0 |
| `pc-intent-special-consequence` | Der Tatbestand setzt für die Handlung Vorsatz voraus, lässt für die durch die Tat verursachte besondere Folge jedoch Fahrlässigkeit ausreichen. | Rechtswidrige Tat im Sinne des § 11 Abs. 1 Nr. 5 ist nur eine solche, die den Tatbestand eines Strafgesetzes verwirklicht. · Vorsätzlich ist eine Tat auch dann, wenn sie einen Tatbestand verwirklicht, der hinsichtlich der Handlung Vorsatz, hinsichtlich einer dadurch verursachten besonderen Folge aber Fahrlässigkeit genügen lässt (§ 11 Abs. 2). | 25 | 0 |
| `pc-content-transmitted` | Der Inhalt wird unabhängig von einer Speicherung mittels Informations- oder Kommunikationstechnik übertragen. | Inhalte im Sinne der auf § 11 Abs. 3 verweisenden Vorschriften sind die in Verkörperungen enthaltenen oder unabhängig von Speicherung mittels Informations- oder Kommunikationstechnik übertragenen Inhalte (§ 11 Abs. 3). | 26 | 0 |

## Strafaussetzung und Aussetzung des Strafrestes nach §§ 56, 56a, 57, 57a StGB

[Quellenzuordnung](../sources/stgb-packages/probation.json) · [Lean-Modul](../GermanLegalLean/Statutes/StGB/Probation.lean)

| Fundstelle | Modelliert | Mit gestütztem und widerlegtem Fallbefund | Prämisse | Offen | Aussageninventar |
|---|---:|---:|---:|---:|---|
| § 56 | 3 | 3 | 0 | 0 | Teilinventar |
| § 56a | 1 | 1 | 0 | 0 | Teilinventar |
| § 57 | 3 | 3 | 0 | 0 | Teilinventar |
| § 57a | 2 | 2 | 0 | 0 | Teilinventar |

### Modellgrenzen

- Strafen, Verbüßung und Bewährungszeit werden in vollen Monaten erfasst; zwei Drittel und die Hälfte werden exakt ohne Rundung verglichen.
- Prognose, Sicherheitsinteresse, Einwilligung, besondere Umstände, Verteidigung der Rechtsordnung und besondere Schwere der Schuld sind Eingaben.
- Auflagen und Weisungen (§§ 56b–56d), Widerruf (§§ 56f, 56g), Anrechnung (§ 57 Abs. 4, § 57a Abs. 2), Sperrfristen (§ 57 Abs. 7, § 57a Abs. 4) und Bewährungshilfe sind nicht modelliert.

| Ausgeführter Fall | Sachverhalt | Gestützte Ergebnisse | Widerlegt | Offen |
|---|---|---|---:|---:|
| `stgb-56-1-eight-months` | Acht Monate, günstige Prognose. | Das Gericht setzt die Vollstreckung zur Bewährung aus | 1 | 0 |
| `stgb-56-3-defence` | Acht Monate, aber die Verteidigung der Rechtsordnung gebietet die Vollstreckung. | — | 2 | 0 |
| `stgb-56-2-twenty-months` | Zwanzig Monate, günstige Prognose und besondere Umstände. | Das Gericht kann die Vollstreckung zur Bewährung aussetzen | 1 | 0 |
| `stgb-56-2-no-special` | Zwanzig Monate ohne besondere Umstände. | — | 2 | 0 |
| `stgb-56a-too-short` | Bewährungszeit von einem Jahr. | — | 2 | 0 |
| `stgb-57-1-two-thirds` | Drei Jahre, 24 Monate verbüßt. | Das Gericht setzt den Strafrest zur Bewährung aus | 1 | 1 |
| `stgb-57-1-too-early` | Drei Jahre, 23 Monate verbüßt. | — | 2 | 1 |
| `stgb-57-2-first-sentence` | Erstverbüßung von zwei Jahren, ein Jahr verbüßt. | Das Gericht kann den Strafrest schon zur Halbstrafe aussetzen | 2 | 0 |
| `stgb-57-2-under-six-months` | Erstverbüßung von zehn Monaten, fünf verbüßt. | — | 3 | 0 |
| `stgb-57-3-remainder` | Zehn Jahre, 80 Monate verbüßt, Bewährungszeit drei Jahre unter dem Strafrest. | — | 3 | 0 |
| `stgb-57a-fifteen-years` | Lebenslang, fünfzehn Jahre verbüßt. | Das Gericht setzt den Rest der lebenslangen Freiheitsstrafe zur Bewährung aus | 2 | 0 |
| `stgb-57a-gravity` | Lebenslang, besondere Schwere der Schuld festgestellt. | — | 3 | 0 |

## Notwehr und Notstand nach §§ 32–35 StGB

[Quellenzuordnung](../sources/stgb-packages/self-defence-and-necessity.json) · [Lean-Modul](../GermanLegalLean/Statutes/StGB/SelfDefenceAndNecessity.lean)

| Fundstelle | Modelliert | Mit gestütztem und widerlegtem Fallbefund | Prämisse | Offen | Aussageninventar |
|---|---:|---:|---:|---:|---|
| § 32 | 2 | 2 | 0 | 0 | als vollständig ausgewiesen |
| § 33 | 1 | 1 | 0 | 0 | als vollständig ausgewiesen |
| § 34 | 2 | 2 | 0 | 0 | als vollständig ausgewiesen |
| § 35 | 4 | 3 | 0 | 0 | als vollständig ausgewiesen |

### Modellgrenzen

- Gegenwärtigkeit, Rechtswidrigkeit, Erforderlichkeit, Gebotenheit, Interessenabwägung und Zumutbarkeit sind Wertungen am Einzelfall und gehen als festgestellte Fallprämissen ein. Das Modell leitet nur ab, was aus ihnen nach dem Wortlaut folgt.
- § 33 ist für das Überschreiten der Erforderlichkeit bei bestehender Notwehrlage modelliert. Ob auch der zeitliche (extensive) Exzess und das Überschreiten der Gebotenheit erfasst sind, ist streitig und hier nicht entschieden.
- Tatbestand, Vorsatz, Verteidigungs- und Rettungswille als subjektives Element, Erlaubnistatbestandsirrtum zu §§ 32 und 34 sowie die Strafzumessung nach § 49 Abs. 1 liegen außerhalb des Pakets.
- Ob die Rechtfertigung nach § 32 an der Gebotenheit oder die Entschuldigung nach § 35 an der Zumutbarkeit scheitert, wird getrennt ausgewiesen. Eine Strafmilderung nach § 35 Abs. 1 Satz 2 erscheint nur, wenn die Hinnahmepflicht nicht auf einem besonderen Rechtsverhältnis beruht.

| Ausgeführter Fall | Sachverhalt | Gestützte Ergebnisse | Widerlegt | Offen |
|---|---|---|---:|---:|
| `stgb-32-self-defence` | Ein gegenwärtiger rechtswidriger Angriff wird durch einen erforderlichen und gebotenen Faustschlag abgewehrt. | Die Tat ist durch Notwehr gerechtfertigt und nicht rechtswidrig | 0 | 0 |
| `stgb-32-not-present` | Der Angriff ist bereits beendet, als der Täter zuschlägt. | — | 1 | 0 |
| `stgb-32-necessity-open` | Ob ein milderes gleich wirksames Mittel zur Verfügung stand, ist nicht festgestellt. | — | 0 | 1 |
| `stgb-32-not-commanded` | Die erforderliche Verteidigung ist nach den Umständen nicht geboten. | — | 1 | 0 |
| `stgb-33-excess-from-fear` | Aus Furcht verteidigt sich der Täter mit einem nicht erforderlichen Messerstich. | Der Täter wird wegen Überschreitung der Notwehr aus Verwirrung, Furcht oder Schrecken nicht bestraft | 1 | 0 |
| `stgb-33-excess-from-anger` | Der Täter überschreitet die Erforderlichkeit aus Wut, nicht aus Verwirrung, Furcht oder Schrecken. | — | 2 | 0 |
| `stgb-34-justified` | Zur Rettung eines Hundes aus einem überhitzten Auto wird die Scheibe eingeschlagen. | Die Tat ist durch Notstand gerechtfertigt und nicht rechtswidrig | 0 | 0 |
| `stgb-34-inadequate-means` | Das geschützte Interesse überwiegt wesentlich, die Tat ist aber kein angemessenes Mittel. | — | 1 | 0 |
| `stgb-34-otherwise-avertable` | Die Gefahr hätte sich auf andere Weise abwenden lassen. | — | 1 | 0 |
| `stgb-35-excused` | Um das eigene Leben zu retten, stößt die Täterin einen Dritten vom einzigen Rettungsboot. | Der Täter handelt nach § 35 Abs. 1 ohne Schuld | 1 | 0 |
| `stgb-35-property-only` | Die Gefahr droht nur dem Eigentum der Täterin. | — | 2 | 0 |
| `stgb-35-special-relationship` | Ein Feuerwehrmann hat die Gefahr aufgrund seines Dienstverhältnisses hinzunehmen. | — | 2 | 0 |
| `stgb-35-self-caused` | Die Täterin hat die Gefahr selbst verursacht und hätte sie hinnehmen müssen. | Die Strafe kann nach § 49 Abs. 1 gemildert werden | 1 | 0 |
| `stgb-35-2-unavoidable-mistake` | Die Täterin nimmt eine Rettungslage unvermeidbar irrig an. | Der Täter wird wegen unvermeidbaren Irrtums über entschuldigende Umstände nicht bestraft | 1 | 0 |
| `stgb-35-2-avoidable-mistake` | Die Täterin hätte bei gebotener Prüfung erkannt, dass keine Gefahr bestand. | Der Täter wird bestraft, die Strafe ist nach § 49 Abs. 1 zu mildern | 1 | 0 |

## Schwellen der Strafzumessung nach §§ 46a, 47, 59, 60 StGB

[Quellenzuordnung](../sources/stgb-packages/sentencing-thresholds.json) · [Lean-Modul](../GermanLegalLean/Statutes/StGB/SentencingThresholds.lean)

| Fundstelle | Modelliert | Mit gestütztem und widerlegtem Fallbefund | Prämisse | Offen | Aussageninventar |
|---|---:|---:|---:|---:|---|
| § 46a | 1 | 1 | 0 | 0 | als vollständig ausgewiesen |
| § 47 | 3 | 3 | 0 | 0 | als vollständig ausgewiesen |
| § 59 | 2 | 2 | 0 | 0 | Teilinventar |
| § 60 | 2 | 2 | 0 | 0 | als vollständig ausgewiesen |

### Modellgrenzen

- Die verwirkte Strafe ist Eingabe, ebenso alle Wertungen: Unerlässlichkeit der kurzen Freiheitsstrafe, Täter-Opfer-Ausgleich, Prognose, besondere Umstände, Verteidigung der Rechtsordnung und Schwere der Tatfolgen.
- Ob das Gericht von einer Kannvorschrift (§ 46a, § 59) Gebrauch macht, ist nicht modelliert; das Paket stellt nur fest, dass die Voraussetzungen vorliegen.
- Einziehung neben der Verwarnung (§ 59 Abs. 1 Satz 2, Abs. 2 Satz 1) und die weiteren Vorschriften zur Verwarnung (§§ 59a–59c) sind nicht modelliert.

| Ausgeführter Fall | Sachverhalt | Gestützte Ergebnisse | Widerlegt | Offen |
|---|---|---|---:|---:|
| `stgb-47-1-short` | Drei Monate verwirkt, keine besonderen Umstände. | — | 6 | 0 |
| `stgb-47-1-indispensable` | Drei Monate, die Freiheitsstrafe ist unerlässlich. | Die Freiheitsstrafe darf verhängt werden | 5 | 0 |
| `stgb-47-2-fine` | Das Gesetz droht nur Freiheitsstrafe ab drei Monaten an; drei Monate sind verwirkt. | Das Gericht verhängt Geldstrafe von mindestens 90 Tagessätzen | 5 | 0 |
| `stgb-46a-dispense` | Ein Jahr verwirkt, Täter-Opfer-Ausgleich gelungen. | Die Freiheitsstrafe darf verhängt werden · Die Strafe kann nach § 49 Abs. 1 gemildert werden · Das Gericht kann nach § 46a von Strafe absehen | 3 | 0 |
| `stgb-46a-too-high` | Dreizehn Monate verwirkt, Täter-Opfer-Ausgleich gelungen. | Die Freiheitsstrafe darf verhängt werden · Die Strafe kann nach § 49 Abs. 1 gemildert werden | 4 | 0 |
| `stgb-59-warning` | 90 Tagessätze, günstige Prognose und besondere Umstände. | Das Gericht kann verwarnen und die Verurteilung vorbehalten | 5 | 0 |
| `stgb-59-too-high` | 181 Tagessätze verwirkt. | — | 6 | 0 |
| `stgb-59-2-measure` | Neben der Verwarnung ist eine Maßregel angeordnet. | — | 6 | 0 |
| `stgb-60-dispense` | Der Täter wurde bei dem von ihm verschuldeten Unfall schwer verletzt; ein Jahr verwirkt. | Die Freiheitsstrafe darf verhängt werden · Das Gericht sieht von Strafe ab | 4 | 0 |
| `stgb-60-too-high` | Dreizehn Monate verwirkt. | Die Freiheitsstrafe darf verhängt werden | 5 | 0 |

## Grundsätze der Strafzumessung, Täter-Opfer-Ausgleich, Kronzeugenregelung und kurze Freiheitsstrafe (§§ 46, 46a, 46b, 47 StGB)

[Quellenzuordnung](../sources/stgb-packages/sentencing.json) · [Lean-Modul](../GermanLegalLean/Statutes/StGB/Sentencing.lean)

| Fundstelle | Modelliert | Mit gestütztem und widerlegtem Fallbefund | Prämisse | Offen | Aussageninventar |
|---|---:|---:|---:|---:|---|
| § 46 | 3 | 3 | 0 | 0 | als vollständig ausgewiesen |
| § 46a | 1 | 1 | 0 | 0 | als vollständig ausgewiesen |
| § 46b | 3 | 3 | 0 | 0 | als vollständig ausgewiesen |
| § 47 | 2 | 2 | 0 | 0 | als vollständig ausgewiesen |

### Modellgrenzen

- Ein § 47a ist im gepinnten StGB nicht vorhanden; das Paket umfasst §§ 46, 46a, 46b und 47.
- Die Zumessung im Einzelnen ist richterliche Würdigung und bleibt Prämisse: Schuld (§ 46 Abs. 1), Abwägung und die Kataloggruppen des § 46 Abs. 2 werden als festgestellte Berücksichtigungen eingegeben; eine konkrete Strafe wird nicht berechnet.
- § 46 Abs. 2 wird in sechs Gruppen gebündelt (Beweggründe und Ziele einschließlich der menschenverachtenden Beweggründe; Gesinnung und aufgewendeter Wille; Maß der Pflichtwidrigkeit; Art der Ausführung und verschuldete Auswirkungen; Vorleben sowie persönliche und wirtschaftliche Verhältnisse; Verhalten nach der Tat einschließlich Wiedergutmachungs- und Ausgleichsbemühen). Die Gewichtung der Gruppen bleibt gerichtliche Würdigung.
- Ob ein Umstand schon Merkmal des gesetzlichen Tatbestandes ist (§ 46 Abs. 3), ist eine eigene Feststellung; das Paket prüft kein Tatbestandsmerkmal selbst.
- § 46a: Ganz oder zum überwiegenden Teil, ernsthaftes Erstrebens und erhebliche persönliche Leistungen oder persönlicher Verzicht sind Feststellungen. Die verwirkte Strafe wird getrennt in Monaten (Freiheitsstrafe) und Tagessätzen (Geldstrafe) eingegeben; fehlt eine Feststellung, bleibt der zugehörige Absehenszweig offen, statt die Strafart zu vermuten. Der Milderungsrahmen des § 49 Abs. 1 wird nicht modelliert.
- § 46b: Der Katalog des § 100a Abs. 2 StPO wird nicht abgebildet; die bedrohte Tat, die Offenbarung und die Aufklärungswirkung sind Feststellungen. Die Einordnung als Straftat mit im Mindestmaß erhöhter Freiheitsstrafe (§ 46b Abs. 1 Satz 2: nur Schärfungen für besonders schwere Fälle, keine Milderungen) wird als Prämisse eingegeben und nicht aus Strafrahmen abgeleitet. Der Beitrag über den eigenen Tatbeitrag hinaus wird nur verlangt, wenn der Täter an der Tat beteiligt war. Die an die Stelle lebenslanger Freiheitsstrafe tretende Dauer und die verwirkte Dauer in Monaten sind Zahleingaben.
- § 47: Die festgesetzte Freiheitsstrafe wird in ganzen Monaten eingegeben. Besondere Umstände in Tat oder Persönlichkeit und die Unerläßlichkeit zur Einwirkung oder zur Verteidigung der Rechtsordnung sind Feststellungen; die Umrechnung des § 47 Abs. 2 Satz 2 (dreißig Tagessätze je Monat) wird nur geprüft, wenn beide Zahlen festgestellt sind.

| Ausgeführter Fall | Sachverhalt | Gestützte Ergebnisse | Widerlegt | Offen |
|---|---|---|---:|---:|
| `se-guilt-weighing-full-catalogue` | Die Schuld ist festgestellt; die Wirkungen auf das künftige Leben, die Abwägung und sämtliche Umstände des § 46 Abs. 2 sind berücksichtigt. | Die Schuld des Täters ist die Grundlage für die Zumessung der Strafe (§ 46 Abs. 1 Satz 1). · Die Wirkungen, die von der Strafe für das künftige Leben des Täters in der Gesellschaft zu erwarten sind, sind berücksichtigt (§ 46 Abs. 1 Satz 2). · Die Umstände, die für und gegen den Täter sprechen, sind gegeneinander abgewogen (§ 46 Abs. 2 Satz 1). · Die Beweggründe und Ziele des Täters, besonders auch rassistische, fremdenfeindliche, antisemitische, geschlechtsspezifische, gegen die sexuelle Orientierung gerichtete oder sonstige menschenverachtende, sind berücksichtigt (§ 46 Abs. 2). · Die Gesinnung, die aus der Tat spricht, und der bei der Tat aufgewendete Wille sind berücksichtigt (§ 46 Abs. 2). · Das Maß der Pflichtwidrigkeit ist berücksichtigt (§ 46 Abs. 2). · Die Art der Ausführung und die verschuldeten Auswirkungen der Tat sind berücksichtigt (§ 46 Abs. 2). · Das Vorleben des Täters und seine persönlichen und wirtschaftlichen Verhältnisse sind berücksichtigt (§ 46 Abs. 2). · Das Verhalten des Täters nach der Tat, besonders sein Bemühen, den Schaden wiedergutzumachen, sowie sein Bemühen, einen Ausgleich mit dem Verletzten zu erreichen, sind berücksichtigt (§ 46 Abs. 2). | 13 | 0 |
| `se-catalogue-partial-and-open` | Schuld und die Gruppen Beweggründe, Gesinnung und Vorleben sind festgestellt; Pflichtwidrigkeit und Nachtatverhalten sind ungeklärt, Art der Ausführung ist nicht berücksichtigt. | Die Schuld des Täters ist die Grundlage für die Zumessung der Strafe (§ 46 Abs. 1 Satz 1). · Die Beweggründe und Ziele des Täters, besonders auch rassistische, fremdenfeindliche, antisemitische, geschlechtsspezifische, gegen die sexuelle Orientierung gerichtete oder sonstige menschenverachtende, sind berücksichtigt (§ 46 Abs. 2). · Die Gesinnung, die aus der Tat spricht, und der bei der Tat aufgewendete Wille sind berücksichtigt (§ 46 Abs. 2). · Das Vorleben des Täters und seine persönlichen und wirtschaftlichen Verhältnisse sind berücksichtigt (§ 46 Abs. 2). | 15 | 3 |
| `se-tatbestand-features-excluded` | Die Schuld ist festgestellt; ein berücksichtigter Umstand ist schon Merkmal des gesetzlichen Tatbestandes. | Die Schuld des Täters ist die Grundlage für die Zumessung der Strafe (§ 46 Abs. 1 Satz 1). · Umstände, die schon Merkmale des gesetzlichen Tatbestandes sind, dürfen bei der Zumessung nicht berücksichtigt werden (§ 46 Abs. 3). | 20 | 0 |
| `se-settlement-reparation-mitigation-open-waiver` | Der Täter hat sich im Bemühen um einen Ausgleich mit dem Verletzten um Ausgleich bemüht und seine Tat überwiegend wiedergutgemacht; eine verwirkte Obergrenze ist nicht festgestellt. | Das Gericht kann die Strafe nach § 49 Abs. 1 mildern (§ 46a). | 19 | 2 |
| `se-settlement-waiver-prison-twelve-months` | Der Täter hat sich um Ausgleich bemüht und die Wiedergutmachung ernsthaft erstrebt; verwirkt ist eine Freiheitsstrafe von zwölf Monaten. | Das Gericht kann die Strafe nach § 49 Abs. 1 mildern (§ 46a). · Das Gericht kann von Strafe absehen, wenn keine höhere Strafe als Freiheitsstrafe bis zu einem Jahr oder Geldstrafe bis zu dreihundertsechzig Tagessätzen verwirkt ist (§ 46a). | 19 | 1 |
| `se-compensation-waiver-fine-360-rates` | Die Wiedergutmachung erforderte erhebliche persönliche Leistungen; das Opfer ist überwiegend entschädigt und verwirkt ist eine Geldstrafe von dreihundertsechzig Tagessätzen. | Das Gericht kann die Strafe nach § 49 Abs. 1 mildern (§ 46a). · Das Gericht kann von Strafe absehen, wenn keine höhere Strafe als Freiheitsstrafe bis zu einem Jahr oder Geldstrafe bis zu dreihundertsechzig Tagessätzen verwirkt ist (§ 46a). | 19 | 1 |
| `se-reparation-over-waiver-limits` | Ausgleichsbemühen und überwiegende Wiedergutmachung liegen vor; verwirkt sind vierundzwanzig Monate Freiheitsstrafe beziehungsweise dreihunderteinundsechzig Tagessätze. | Das Gericht kann die Strafe nach § 49 Abs. 1 mildern (§ 46a). | 21 | 0 |
| `se-crown-detection-beyond-own-contribution` | Der Täter einer mit erhöhtem Mindestmaß bedrohten Tat war beteiligt, hat sein Wissen freiwillig offenbart, wesentlich zur Aufdeckung beigetragen und sich über den eigenen Tatbeitrag hinaus betätigt; offenbart wurde vor der Eröffnung des Hauptverfahrens. | Das Gericht kann die Strafe nach § 49 Abs. 1 mildern (§ 46b Abs. 1). | 21 | 0 |
| `se-crown-prevention-life-ten-years` | Der Täter hat rechtzeitig freiwillig eine geplante Tat nach § 100a Abs. 2 StPO verhindert; ausschließlich lebenslange Freiheitsstrafe ist angedroht, einhundertzwanzig Monate treten an ihre Stelle und die Faktoren des Absatzes 2 sind berücksichtigt. | Das Gericht kann die Strafe nach § 49 Abs. 1 mildern (§ 46b Abs. 1). · An die Stelle ausschließlich angedrohter lebenslanger Freiheitsstrafe tritt eine Freiheitsstrafe nicht unter zehn Jahren (§ 46b Abs. 1 Satz 1). · Bei der Entscheidung sind Art und Umfang der offenbarten Tatsachen, Zeitpunkt, Unterstützung der Strafverfolgungsbehörden und Schwere der bezogenen Tat sowie ihr Verhältnis zur Schwere der Straftat und Schuld des Täters zu berücksichtigen (§ 46b Abs. 2). | 19 | 0 |
| `se-crown-life-under-ten-years` | Wie im Fall der rechtzeitigen Verhinderung mit ausschließlich angedrohter lebenslanger Freiheitsstrafe, jedoch beträgt die Ersatzfreiheitsstrafe nur einhundertneunzehn Monate. | Das Gericht kann die Strafe nach § 49 Abs. 1 mildern (§ 46b Abs. 1). | 21 | 0 |
| `se-crown-waiver-three-years` | Der Täter hat rechtzeitig freiwillig eine geplante Tat verhindert; die Straftat ist ausschließlich mit zeitiger Freiheitsstrafe bedroht und er hat sechsunddreißig Monate verwirkt. | Das Gericht kann die Strafe nach § 49 Abs. 1 mildern (§ 46b Abs. 1). · Anstelle einer Milderung kann das Gericht von Strafe absehen, wenn die Straftat ausschließlich mit zeitiger Freiheitsstrafe bedroht ist und keine Freiheitsstrafe von mehr als drei Jahren verwirkt ist (§ 46b Abs. 1 Satz 4). | 20 | 0 |
| `se-crown-excluded-after-opening-proceedings` | Der beteiligte Täter hat sein Wissen wesentlich zur Aufdeckung beigetragen, jedoch erst, nachdem die Eröffnung des Hauptverfahrens gegen ihn beschlossen worden war. | Milderung und Absehen von Strafe sind ausgeschlossen, weil das Wissen erst nach der beschlossenen Eröffnung des Hauptverfahrens offenbart wurde (§ 46b Abs. 3). | 21 | 0 |
| `se-crown-participant-without-beyond-contribution` | Der an der Tat beteiligte Täter hat durch freiwillige Offenbarung zur Aufdeckung beigetragen, sein Beitrag erstreckt sich jedoch nicht über den eigenen Tatbeitrag hinaus. | — | 22 | 0 |
| `se-short-prison-five-months-exceptional` | Eine Freiheitsstrafe von fünf Monaten ist verhängt; besondere Umstände in Tat oder Persönlichkeit machen sie zur Einwirkung auf den Täter unerläßlich. | Eine Freiheitsstrafe unter sechs Monaten ist nur verhängt, wenn besondere Umstände in der Tat oder der Persönlichkeit des Täters sie zur Einwirkung auf den Täter oder zur Verteidigung der Rechtsordnung unerläßlich machen (§ 47 Abs. 1). | 21 | 0 |
| `se-short-prison-six-months-not-short` | Eine Freiheitsstrafe von sechs Monaten ist verhängt; besondere Umstände und Unerläßlichkeit sind festgestellt. | — | 22 | 0 |
| `se-fine-instead-of-short-prison` | Das Gesetz droht keine Geldstrafe an, eine Freiheitsstrafe von sechs Monaten oder darüber kommt nicht in Betracht und eine kurze Freiheitsstrafe nach Absatz 1 ist nicht unerläßlich. | Droht das Gesetz keine Geldstrafe an und kommt eine Freiheitsstrafe von sechs Monaten oder darüber nicht in Betracht, ist eine Geldstrafe zu verhängen, wenn eine Freiheitsstrafe nach Absatz 1 nicht unerläßlich ist (§ 47 Abs. 2 Satz 1). | 21 | 0 |
| `se-fine-minimum-thirty-per-month` | Das Gesetz droht ein erhöhtes Mindestmaß von drei Monaten ohne Geldstrafe an; das Mindestmaß der Geldstrafe beträgt neunzig Tagessätze und eine kurze Freiheitsstrafe ist nicht unerläßlich. | Droht das Gesetz keine Geldstrafe an und kommt eine Freiheitsstrafe von sechs Monaten oder darüber nicht in Betracht, ist eine Geldstrafe zu verhängen, wenn eine Freiheitsstrafe nach Absatz 1 nicht unerläßlich ist (§ 47 Abs. 2 Satz 1). · Bei einem erhöhten Mindestmaß bestimmt sich das Mindestmaß der Geldstrafe nach dem Mindestmaß der angedrohten Freiheitsstrafe, wobei dreißig Tagessätze einem Monat Freiheitsstrafe entsprechen (§ 47 Abs. 2 Satz 2). | 20 | 0 |
| `se-fine-minimum-wrong-conversion` | Das Gesetz droht ein erhöhtes Mindestmaß von drei Monaten ohne Geldstrafe an; das Mindestmaß der Geldstrafe beträgt sechzig Tagessätze und eine kurze Freiheitsstrafe ist nicht unerläßlich. | Droht das Gesetz keine Geldstrafe an und kommt eine Freiheitsstrafe von sechs Monaten oder darüber nicht in Betracht, ist eine Geldstrafe zu verhängen, wenn eine Freiheitsstrafe nach Absatz 1 nicht unerläßlich ist (§ 47 Abs. 2 Satz 1). | 21 | 0 |

## Strafaussetzung zur Bewährung, Auflagen, Weisungen, Widerruf, Strafrestaussetzung und Verwarnung mit Strafvorbehalt (§§ 56 bis 59c StGB)

[Quellenzuordnung](../sources/stgb-packages/suspension.json) · [Lean-Modul](../GermanLegalLean/Statutes/StGB/Suspension.lean)

| Fundstelle | Modelliert | Mit gestütztem und widerlegtem Fallbefund | Prämisse | Offen | Aussageninventar |
|---|---:|---:|---:|---:|---|
| § 56 | 4 | 3 | 0 | 0 | als vollständig ausgewiesen |
| § 56a | 1 | 1 | 1 | 0 | als vollständig ausgewiesen |
| § 56b | 3 | 1 | 0 | 0 | als vollständig ausgewiesen |
| § 56c | 4 | 0 | 0 | 0 | als vollständig ausgewiesen |
| § 56d | 0 | 0 | 2 | 0 | als vollständig ausgewiesen |
| § 56e | 0 | 0 | 1 | 0 | als vollständig ausgewiesen |
| § 56f | 5 | 0 | 1 | 0 | als vollständig ausgewiesen |
| § 56g | 0 | 0 | 2 | 0 | als vollständig ausgewiesen |
| § 57 | 2 | 2 | 5 | 0 | als vollständig ausgewiesen |
| § 57a | 0 | 0 | 4 | 0 | als vollständig ausgewiesen |
| § 57b | 0 | 0 | 1 | 0 | als vollständig ausgewiesen |
| § 58 | 0 | 0 | 2 | 0 | als vollständig ausgewiesen |
| § 59 | 3 | 1 | 0 | 0 | als vollständig ausgewiesen |
| § 59a | 0 | 0 | 2 | 0 | als vollständig ausgewiesen |
| § 59b | 0 | 0 | 2 | 0 | als vollständig ausgewiesen |
| § 59c | 0 | 0 | 2 | 0 | als vollständig ausgewiesen |

### Modellgrenzen

- §§ 56d, 56e, 56g, 57a, 57b, 58, 59a, 59b und 59c werden als Prämissenaussagen geführt (status premise): Ihre Voraussetzungen sind gebündelte Evidence-Feststellungen an eigenen Regeln, keine Ableitung aus Einzelumständen, Kalendermonaten oder Gesamtstrafenbildung. Voll modelliert (status modeled) sind §§ 56, 56a Abs. 1, 56b, 56c, 56f Abs. 1 und 2, 57 Abs. 1, 2 und 4 sowie 59.
- Sozialprognose, Erwägungsgrundlagen (§ 56 Abs. 1 Satz 2, § 57 Abs. 1 Satz 2), besondere Umstände, Gesamtwürdigungen, Sicherheitsinteresse, Zumutbarkeit, Angemessenheit und Einwilligungen sind Evidence-Prämissen. Sie werden nicht aus Persönlichkeit, Vorleben, Tatumständen, Nachtatverhalten oder Vollzugsverhalten berechnet.
- Alle Zeit- und Strafmaße sind ganze Monate (Tagessätze bei § 59). § 57 Abs. 1 wird exakt als served*3 ≥ total*2 ∧ served ≥ 2 und § 57 Abs. 2 als served*2 ≥ total ∧ served ≥ 6 geprüft; Kalenderdaten, angefangene Monate und Tagesbruchteile werden nicht modelliert. Angerechnete Untersuchungshaft (§ 56 Abs. 4 Satz 2, § 57 Abs. 4, § 57a Abs. 2) ist in den festgestellten Monaten eingeschlossen und wird nicht gesondert angerechnet.
- § 56 Abs. 3 ist doppelt geführt: als eigene Sperrregel und als in beide Aussetzungsregeln eingearbeitete Any-Guard, die unter sechs Monaten nicht eingreift und sonst ein ausdrückliches negatives Rechtsordnungsfeststellungs verlangt.
- Die Kataloge des § 56b Abs. 2 Nr. 1 bis 4, des § 56c Abs. 2 Nr. 1 bis 6 und des § 59a Abs. 2 Nr. 1 bis 7 sind jeweils eine gebündelte Auswahlfeststellung. Die konkrete Auflage oder Weisung, ihre Höhe, Dauer oder ihr Inhalt wird nicht modelliert; Zumutbarkeit, Wiedergutmachungskonflikt, Einwilligung und Verhältnismäßigkeit sind, soweit im Absatz genannt, eigene oder gebündelte Prämissen.
- § 57a Abs. 1 Nr. 1 (fünfzehn Jahre einer lebenslangen Strafe) hat kein Gesamtmaß in Monaten und wird daher als gebündelte Feststellung geführt; § 57a Abs. 3 (fünfjährige Bewährungszeit) und Abs. 4 (Zweijahresfrist) sind Prämissen an derselben Regel. § 58 Abs. 2 rechnet abgelaufene Bewährungszeit und die Einjahresuntergrenze nicht aus § 55 heraus.
- § 56f Abs. 2 Nr. 2 wird mit extension*2 ≤ probationMonths in ganzen Monaten begrenzt; eine Verlängerung der Unterstellungszeit statt der Bewährungszeit ist in der gebündelten Milderungsprämisse eingeschlossen. § 56g Abs. 2 bündelt Strafmaß (mindestens sechs Monate) und beide Widerrufsfristen.
- § 59 betrifft nur verwirkte Geldstrafen bis zu 180 Tagessätzen (nicht Freiheitsstrafen); die Tagessatzbestimmung nach § 40 bleibt der Paket Penalties vorbehalten. Die Bildung von Gesamtstrafen nach den §§ 53 bis 55 wird nur als Prämisse in den §§ 58, 59c berührt.

| Ausgeführter Fall | Sachverhalt | Gestützte Ergebnisse | Widerlegt | Offen |
|---|---|---|---:|---:|
| `su-suspension-twelve-months-prognosis` | Die Freiheitsstrafe beträgt zwölf Monate; die günstige Sozialprognose und ihre Erwägungsgrundlage sind festgestellt, die Verteidigung der Rechtsordnung gebietet die Aussetzung nicht. | Die Vollstreckung einer Freiheitsstrafe von nicht mehr als einem Jahr wird zur Bewährung ausgesetzt, wenn die günstige Erwartung und ihre Erwägungsgrundlage festgestellt sind und die Verteidigung der Rechtsordnung die Aussetzung nicht gebietet (§ 56 Abs. 1 und 3). | 39 | 2 |
| `su-suspension-thirteen-months-special-required` | Die Freiheitsstrafe beträgt dreizehn Monate; besondere Umstände für eine Aussetzung über ein Jahr sind nicht festgestellt. | — | 40 | 2 |
| `su-suspension-twentyfour-special-circumstances` | Die Freiheitsstrafe beträgt vierundzwanzig Monate; günstige Prognose und besondere Umstände nach Gesamtwürdigung sind festgestellt. | Die Vollstreckung einer Freiheitsstrafe bis zu zwei Jahren kann zur Bewährung ausgesetzt werden, wenn die Voraussetzungen des Absatzes 1, besondere Umstände nach Gesamtwürdigung und die Rechtsordnungsgrenze vorliegen (§ 56 Abs. 2 und 3). | 39 | 2 |
| `su-suspension-twentyfive-over-two-years` | Die Freiheitsstrafe beträgt fünfundzwanzig Monate; besondere Umstände sind festgestellt, die Zweijahresgrenze ist jedoch überschritten. | — | 40 | 2 |
| `su-suspension-defence-bar` | Die Freiheitsstrafe beträgt acht Monate; günstige Prognose liegt vor, aber die Verteidigung der Rechtsordnung gebietet die Nichtaussetzung. | Die Vollstreckung wird nicht ausgesetzt, weil bei einer Freiheitsstrafe von mindestens sechs Monaten die Verteidigung der Rechtsordnung sie gebietet (§ 56 Abs. 3). | 39 | 2 |
| `su-suspension-defence-below-six-months` | Die Freiheitsstrafe beträgt drei Monate; günstige Prognose liegt vor und die Rechtsordnung würde die Aussetzung gebieten, die Sechsmonatsgrenze des Absatzes 3 ist jedoch nicht erreicht. | Die Vollstreckung einer Freiheitsstrafe von nicht mehr als einem Jahr wird zur Bewährung ausgesetzt, wenn die günstige Erwartung und ihre Erwägungsgrundlage festgestellt sind und die Verteidigung der Rechtsordnung die Aussetzung nicht gebietet (§ 56 Abs. 1 und 3). | 39 | 2 |
| `su-suspension-prognosis-open` | Die Freiheitsstrafe beträgt zwölf Monate; ihre Erwägungsgrundlage ist festgestellt, die günstige Sozialprognose ist jedoch ungeklärt. | — | 39 | 3 |
| `su-partial-or-credit` | Eine Beschränkung der Strafaussetzung auf einen Teil der Strafe wird vorgeschlagen. | Die Strafaussetzung kann nicht auf einen Teil der Strafe beschränkt werden; eine Anrechnung von Untersuchungshaft oder anderer Freiheitsentziehung schließt sie nicht aus (§ 56 Abs. 4). | 39 | 2 |
| `su-probation-sixty-months` | Die bestimmte Bewährungszeit beträgt sechzig Monate. | Die Bewährungszeit beträgt mindestens zwei und höchstens fünf Jahre (§ 56a Abs. 1). | 40 | 1 |
| `su-probation-sixtyone-months` | Die bestimmte Bewährungszeit beträgt einundsechzig Monate. | — | 41 | 1 |
| `su-probation-begin-adjustment` | Die Bewährungszeit von sechsunddreißig Monaten beginnt mit der Rechtskraft; eine Anpassung im Rahmen ist festgestellt. | Die Bewährungszeit beträgt mindestens zwei und höchstens fünf Jahre (§ 56a Abs. 1). · Die Bewährungszeit beginnt mit der Rechtskraft und kann nachträglich bis zum Mindestmaß verkürzt oder vor Ablauf bis zum Höchstmaß verlängert werden (§ 56a Abs. 2). | 39 | 1 |
| `su-conditions-and-directions` | Auflagen zur Genugtuung ohne unzumutbare Anforderungen und eine katalogisierte Auflage ohne Wiedergutmachungskonflikt sowie Weisungen mit katalogisierter Weisung sind festgestellt. | Das Gericht kann Auflagen zur Genugtuung für das begangene Unrecht erteilen, wenn keine unzumutbaren Anforderungen gestellt werden (§ 56b Abs. 1). · Eine Auflage aus dem Katalog ist zulässig, soweit ihre Erfüllung einer Schadenswiedergutmachung nicht entgegensteht (§ 56b Abs. 2). · Das Gericht erteilt Weisungen für die Bewährungszeit, wenn der Verurteilte ihrer Hilfe bedarf und keine unzumutbaren Anforderungen gestellt werden (§ 56c Abs. 1). · Eine Weisung aus dem Katalog des Absatzes 2 kann erteilt werden (§ 56c Abs. 2). | 36 | 2 |
| `su-condition-conflict-offer-promise` | Eine katalogisierte Auflage steht der Wiedergutmachung entgegen; zugleich liegt ein angemessenes Anerbieten mit erwarteter Erfüllung und eine Weisungszusage mit erwarteter Einhaltung vor. | Das Gericht sieht in der Regel vorläufig von Auflagen ab, wenn ein angemessenes Anerbieten zu erwarten ist (§ 56b Abs. 3). · Das Gericht sieht in der Regel vorläufig von Weisungen ab, wenn die Einhaltung entsprechender Zusagen zu erwarten ist (§ 56c Abs. 4). | 38 | 2 |
| `su-consent-direction` | Eine einwilligungsbedürftige Weisung nach § 56c Abs. 3 ist ausgewählt und die Einwilligung des Verurteilten liegt vor. | Eine Weisung mit körperlichem Eingriff, Entziehungskur oder Heim- beziehungsweise Anstaltsaufenthalt darf nur mit Einwilligung erteilt werden (§ 56c Abs. 3). | 39 | 2 |
| `su-revocation-new-offence` | In der Bewährungszeit wird eine Straftat begangen, durch die sich die der Strafaussetzung zugrunde liegende Erwartung nicht erfüllt. | Das Gericht widerruft die Strafaussetzung bei den festgestellten Widerrufsgründen (§ 56f Abs. 1). | 39 | 2 |
| `su-revocation-and-refrain` | Gröbliche oder beharrliche Verstöße gegen Auflagen und Weisungen liegen vor, aber weitere Auflagen, Weisungen oder Bewährungshilfe reichen aus. | Das Gericht widerruft die Strafaussetzung bei den festgestellten Widerrufsgründen (§ 56f Abs. 1). · Das Gericht sieht vom Widerruf ab, wenn weitere Auflagen oder Weisungen, insbesondere Bewährungshilfe, ausreichen (§ 56f Abs. 2 Nr. 1). | 37 | 2 |
| `su-extension-within-half` | Statt eines Widerrufs wird die zunächst sechsunddreißig Monate betragende Bewährungszeit um achtzehn Monate verlängert. | Die Bewährungszeit beträgt mindestens zwei und höchstens fünf Jahre (§ 56a Abs. 1). · Die Verlängerung statt eines Widerrufs übersteigt nicht die Hälfte der zunächst bestimmten Bewährungszeit (§ 56f Abs. 2 Nr. 2 und Satz 2). | 39 | 1 |
| `su-performance-credit-and-remission` | Leistungen zu einer Geldauflage sind erbracht und werden angerechnet; die Strafaussetzung wird nicht widerrufen und die Bewährungszeit ist abgelaufen. | Erbrachte Leistungen werden nicht erstattet; das Gericht kann Leistungen zu Auflagen nach § 56b Abs. 2 Nr. 2 bis 4 bei einem Widerruf auf die Strafe anrechnen (§ 56f Abs. 3). · Widerruft das Gericht nicht, so erlässt es die Strafe nach Ablauf der Bewährungszeit (§ 56g Abs. 1). | 38 | 2 |
| `su-rest-two-thirds-exact` | Von einer sechsunddreißigmonatigen Strafe sind vierundzwanzig Monate verbüßt; Sicherheitsverantwortung und Einwilligung liegen vor. | Der Rest einer zeitigen Freiheitsstrafe wird ausgesetzt, wenn zwei Drittel, mindestens jedoch zwei Monate, verbüßt sind, dies sicherheitsverantwortbar ist und die Person einwilligt (§ 57 Abs. 1 und 4). | 39 | 2 |
| `su-rest-two-thirds-just-under` | Von einer sechsunddreißigmonatigen Strafe sind dreiundzwanzig Monate verbüßt; Sicherheitsverantwortung und Einwilligung liegen vor. | — | 40 | 2 |
| `su-rest-half-exact` | Von einer vierundzwanzigmonatigen Strafe sind zwölf Monate verbüßt; die Halbstrafe-Alternative sowie Sicherheitsverantwortung und Einwilligung liegen vor. | Der Rest kann schon nach der Hälfte, mindestens jedoch sechs Monaten, verbüßt ausgesetzt werden, wenn eine Alternative des Absatzes 2 und die übrigen Voraussetzungen vorliegen (§ 57 Abs. 2 und 4). | 39 | 2 |
| `su-rest-half-below-six-months-minimum` | Von einer zehnmonatigen Strafe sind fünf Monate verbüßt; die Halbstrafe-Alternative sowie Sicherheitsverantwortung und Einwilligung liegen vor, das Sechsmonatsmindestmaß ist nicht erreicht. | — | 40 | 2 |
| `su-rest-corresponding-false-info-deadline` | Vierundzwanzig Monate sind verbüßt; die entsprechende Anwendung für den Strafrest ist festgestellt, falsche Angaben zu Taterträgen liegen vor und eine Antragsfrist ist gesetzt. | Für den Strafrest gelten die §§ 56a bis 56e entsprechend; die Bewährungszeit unterschreitet den Strafrest nicht und nach einem verbüßten Jahr ist Bewährungshilfe in der Regel anzuordnen (§ 57 Abs. 3). · Das Gericht kann von der Strafrestaussetzung absehen, wenn unzureichende oder falsche Angaben über einziehungsunterliegende Taterträge gemacht werden (§ 57 Abs. 6). · Vor Ablauf einer festgesetzten Frist von höchstens sechs Monaten ist ein neuer Antrag auf Strafrestaussetzung unzulässig (§ 57 Abs. 7). | 37 | 2 |
| `su-warning-180-rates` | Verwirkt sind einhundertachtzig Tagessätze; Prognose, besondere Umstände und das fehlende Gebot der Rechtsordnung liegen vor. | Neben dem Schuldspruch kann verwarnt, die Geldstrafe bis zu einhundertachtzig Tagessätzen bestimmt und die Verurteilung vorbehalten werden, wenn die Nummern 1 bis 3 vorliegen (§ 59 Abs. 1). | 39 | 2 |
| `su-warning-181-rates` | Verwirkt sind einhunderteinundachtzig Tagessätze; Prognose und besondere Umstände liegen vor, die Bewährungszeit bei Verwarnung beträgt fünfundzwanzig Monate. | — | 41 | 1 |
| `su-warning-measures-and-forfeiture` | Verwirkt sind neunzig Tagessätze und die Voraussetzungen der Verwarnung liegen vor; daneben sind Einziehung und eine Maßregel im Gespräch. | Neben dem Schuldspruch kann verwarnt, die Geldstrafe bis zu einhundertachtzig Tagessätzen bestimmt und die Verurteilung vorbehalten werden, wenn die Nummern 1 bis 3 vorliegen (§ 59 Abs. 1). · Neben der Verwarnung kann auf Einziehung oder Unbrauchbarmachung erkannt werden (§ 59 Abs. 2 Satz 1). · Neben Maßregeln der Besserung und Sicherung ist die Verwarnung mit Strafvorbehalt nicht zulässig (§ 59 Abs. 2 Satz 2). | 37 | 2 |
| `su-remission-revocation-premise` | Die gebündelten Voraussetzungen für einen Widerruf des Straferlasses nach einer vorsätzlichen Tat in der Bewährungszeit und innerhalb der Fristen liegen vor. | Der Straferlass kann unter den gebündelt festgestellten Voraussetzungen der Nummer 2 widerrufen werden (§ 56g Abs. 2). | 39 | 2 |
| `su-supervision-later-and-officer-role` | Bewährungshilfe ist angezeigt, ihre Aufgaben nach Absatz 3 sind festgestellt und eine nachträgliche Entscheidung nach § 56e ist zu treffen. | Die verurteilte Person wird der Aufsicht und Leitung einer Bewährungshelferin oder eines Bewährungshelfers unterstellt, wenn dies angezeigt oder der Regelfall des Absatzes 2 festgestellt ist (§ 56d Abs. 1 und 2). · Die Bewährungshilfe steht helfend und betreuend zur Seite, überwacht Auflagen, Weisungen, Anerbieten und Zusagen und teilt gröbliche oder beharrliche Verstöße dem Gericht mit (§ 56d Abs. 3). · Das Gericht kann Entscheidungen nach den §§ 56b bis 56d auch nachträglich treffen, ändern oder aufheben (§ 56e). | 37 | 2 |
| `su-life-aggregate-premises` | Bei lebenslanger Strafe sind fünfzehn Jahre verbüßt, die besondere Schwere gebietet die weitere Vollstreckung nicht, Sicherheitsverantwortung und Einwilligung liegen vor; Einzeltaten und Gesamtstrafe sind als Prämissen festgestellt. | Der Rest einer lebenslangen Freiheitsstrafe wird nach fünfzehn verbüßten Jahren ausgesetzt, wenn nicht die besondere Schwere der Schuld die weitere Vollstreckung gebietet und die Voraussetzungen des § 57 Abs. 1 Nr. 2 und 3 vorliegen (§ 57a). · Bei lebenslanger Gesamtstrafe werden die Einzeltaten für die besondere Schwere der Schuld zusammenfassend gewürdigt (§ 57b). · Bei mehreren Straftaten ist für die Strafaussetzung nach § 56 die Höhe der Gesamtstrafe maßgebend (§ 58 Abs. 1). · In den Fällen des § 55 Abs. 1 verkürzt sich das Mindestmaß der neuen Bewährungszeit um die abgelaufene Zeit, jedoch nicht unter ein Jahr (§ 58 Abs. 2). | 35 | 3 |
| `su-warning-probation-and-reserved-premises` | Die Bewährungszeit bei Verwarnung beträgt achtzehn Monate; eine katalogisierte Weisung, die entsprechende Verurteilung zur vorbehaltenen Strafe, die Feststellung nach Ablauf, die Gesamtstrafenregeln und die nachträgliche Gesamtstrafe sind als Prämissen festgestellt. | Die Bewährungszeit bei Verwarnung mit Strafvorbehalt beträgt mindestens ein und höchstens zwei Jahre (§ 59a Abs. 1). · Eine Weisung aus dem Katalog des § 59a Abs. 2 kann erteilt werden, wenn die allgemeinen Grenzen für Verwarnte gewahrt sind. · Für die Verurteilung zu der vorbehaltenen Strafe gilt § 56f entsprechend (§ 59b Abs. 1). · Wird nicht zu der vorbehaltenen Strafe verurteilt, stellt das Gericht nach Ablauf der Bewährungszeit fest, dass es bei der Verwarnung sein Bewenden hat (§ 59b Abs. 2). · Bei mehreren Straftaten sind für die Bestimmung der vorbehaltenen Strafe die §§ 53 bis 55 entsprechend anzuwenden (§ 59c Abs. 1). · Bei nachträglicher Gesamtstrafenbildung steht die vorbehaltene Strafe in Fällen des § 55 einer erkannten Strafe gleich (§ 59c Abs. 2). | 35 | 1 |

## Räumliche und zeitliche Geltung des Strafrechts (§§ 3 bis 9 StGB)

[Quellenzuordnung](../sources/stgb-packages/territorial-scope.json) · [Lean-Modul](../GermanLegalLean/Statutes/StGB/TerritorialScope.lean)

| Fundstelle | Modelliert | Mit gestütztem und widerlegtem Fallbefund | Prämisse | Offen | Aussageninventar |
|---|---:|---:|---:|---:|---|
| § 3 | 1 | 1 | 0 | 0 | als vollständig ausgewiesen |
| § 4 | 1 | 1 | 0 | 0 | als vollständig ausgewiesen |
| § 5 | 20 | 19 | 0 | 0 | als vollständig ausgewiesen |
| § 6 | 8 | 8 | 0 | 0 | als vollständig ausgewiesen |
| § 7 | 4 | 4 | 0 | 0 | als vollständig ausgewiesen |
| § 8 | 2 | 2 | 0 | 0 | als vollständig ausgewiesen |
| § 9 | 3 | 3 | 0 | 0 | als vollständig ausgewiesen |

### Modellgrenzen

- Tatort, Handlungs- und Erfolgsort, die Berechtigung zur Führung der Bundesflagge oder des Staatszugehörigkeitszeichens (§ 4) sowie das Tatortrecht (Strafdrohung am Tatort oder fehlende Strafgewalt am Tatort, § 7) sind benannte Evidence-Feststellungen. Das Paket nimmt keine eigene tatörtliche, registerrechtliche oder auslandsrechtliche Prüfung vor.
- Die Katalogzugehörigkeit in den §§ 5 und 6 wird je Nummer als eine Gesamtfeststellung eingegeben. Die in den Nummern enthaltenen Untervoraussetzungen — etwa die Buchstaben-Unterfälle in § 5 Nr. 3, 5, 5a, 6, 9, 9a, 15 und 16, Täter- oder Opfereigenschaften wie Deutscher oder Lebensgrundlage im Inland, die ausschließliche Wirtschaftszone und die Übereinkommen in § 5 Nr. 11 sowie das zwischenstaatliche Abkommen in § 6 Nr. 9 — sind Teil dieser Feststellung und werden nicht gesondert zerlegt oder berechnet. Nummer 1 ist in § 5 und § 6 weggefallen und nicht modelliert.
- Die Auslieferungsblockade des § 7 Abs. 2 Nr. 2 ist eine zusammengesetzte Feststellung (Ausländer zur Tatzeit, im Inland betroffen, Auslieferung nach der Art der Tat zulässig, aber kein oder abgelehntes Ersuchen innerhalb angemessener Frist oder nicht ausführbare Auslieferung).
- § 9 Abs. 2 Satz 2 setzt keine Feststellung zur Strafbarkeit am Tatort voraus: Inlandshandlung des Teilnehmers an einer Auslandstat genügt für die Geltung gegenüber der Teilnahme.
- Das Paket gibt nur Geltungs- und Zuordnungsfolgen (§§ 8, 9) aus den Feststellungen aus; ob die konkrete Tat rechtswidrig und schuldhaft ist und ob eine Strafbarkeit im Übrigen eingreift, bleibt gesondert zu prüfen.

| Ausgeführter Fall | Sachverhalt | Gestützte Ergebnisse | Widerlegt | Offen |
|---|---|---|---:|---:|
| `ts-inland-action` | Der Täter hat im Inland gehandelt; der Handlungsort ist festgestellt. | Das deutsche Strafrecht gilt für die im Inland begangene Tat (§ 3). · Die Tat ist an diesem Ort begangen (§ 9 Abs. 1). | 40 | 0 |
| `ts-inland-result` | Der zum Tatbestand gehörende Erfolg ist im Inland eingetreten; der Erfolgsort ist festgestellt. | Das deutsche Strafrecht gilt für die im Inland begangene Tat (§ 3). · Die Tat ist an diesem Ort begangen (§ 9 Abs. 1). | 40 | 0 |
| `ts-inland-open` | Ob der Täter im Inland gehandelt oder im Falle des Unterlassens im Inland handeln musste, ist ungeklärt. | — | 41 | 1 |
| `ts-ship-german-flag` | Die Tat wurde auf einem Schiff begangen, das zur Führung der Bundesflagge berechtigt ist. | Das deutsche Strafrecht gilt für die Tat auf dem zur Bundesflagge oder zum Staatszugehörigkeitszeichen berechtigten Schiff oder Luftfahrzeug (§ 4). | 41 | 0 |
| `ts-ship-no-flag-refuted` | Die Tat wurde auf einem Schiff begangen, das nicht zur Führung der Bundesflagge berechtigt ist. | — | 42 | 0 |
| `ts-aircraft-mark-open` | Die Tat wurde in einem Luftfahrzeug begangen; ob es zur Führung des Staatszugehörigkeitszeichens berechtigt ist, ist ungeklärt. | — | 41 | 1 |
| `ts-aircraft-german-mark` | Die Tat wurde in einem Luftfahrzeug begangen, das zur Führung des Staatszugehörigkeitszeichens der Bundesrepublik Deutschland berechtigt ist. | Das deutsche Strafrecht gilt für die Tat auf dem zur Bundesflagge oder zum Staatszugehörigkeitszeichen berechtigten Schiff oder Luftfahrzeug (§ 4). | 41 | 0 |
| `ts-s5-state-protection` | Die im Ausland begangenen Taten fallen unter die Nummern 2, 3 und 4 des § 5 (Hochverrat, Gefährdung des demokratischen Rechtsstaates einschließlich der Buchstaben a bis e, Landesverrat). | Das deutsche Strafrecht gilt, unabhängig vom Recht des Tatorts, für diese Auslandstat mit besonderem Inlandsbezug (§ 5). | 39 | 0 |
| `ts-s5-defence-resistance-freedom` | Die im Ausland begangenen Taten fallen unter die Nummern 5, 5a und 6 des § 5 (Landesverteidigung, Widerstand gegen die Staatsgewalt und öffentliche Ordnung, persönliche Freiheit, jeweils einschließlich der Buchstaben). | Das deutsche Strafrecht gilt, unabhängig vom Recht des Tatorts, für diese Auslandstat mit besonderem Inlandsbezug (§ 5). | 39 | 0 |
| `ts-s5-secrets-sexual-life-body` | Die im Ausland begangenen Taten fallen unter die Nummern 7, 8, 9 und 9a des § 5 (Betriebsgeheimnisse, sexuelle Selbstbestimmung, Leben, körperliche Unversehrtheit, jeweils einschließlich der genannten Voraussetzungen). | Das deutsche Strafrecht gilt, unabhängig vom Recht des Tatorts, für diese Auslandstat mit besonderem Inlandsbezug (§ 5). | 38 | 0 |
| `ts-s5-testimony-sport-environment` | Die im Ausland begangenen Taten fallen unter die Nummern 10, 10a, 11 und 11a des § 5 (falsche Aussage und Meineid, Sportwettbetrug, Umweltstraftaten in der ausschließlichen Wirtschaftszone, § 328). | Das deutsche Strafrecht gilt, unabhängig vom Recht des Tatorts, für diese Auslandstat mit besonderem Inlandsbezug (§ 5). | 38 | 0 |
| `ts-s5-officials-mandates-organs` | Die im Ausland begangenen Taten fallen unter die Nummern 12 bis 17 des § 5 (deutsche und ausländische Amtsträger, Taten gegen Amtsträger und Soldaten, Straftaten im Amt, Mandatsträgerbestechung, Organ- und Gewebehandel). | Das deutsche Strafrecht gilt, unabhängig vom Recht des Tatorts, für diese Auslandstat mit besonderem Inlandsbezug (§ 5). | 36 | 0 |
| `ts-s5-catalog-open` | Die Tat wurde im Ausland begangen; ob sie unter Nummer 6 des § 5 fällt, ist ungeklärt. | — | 41 | 1 |
| `ts-s6-nuclear-traffic` | Die im Ausland begangenen Taten fallen unter die Nummern 2 und 3 des § 6 (Kernenergie-, Sprengstoff- und Strahlungsverbrechen, Angriffe auf den Luft- und Seeverkehr). | Das deutsche Strafrecht gilt weiter, unabhängig vom Recht des Tatorts, für diese im Ausland begangene Tat gegen ein international geschütztes Rechtsgut (§ 6). | 40 | 0 |
| `ts-s6-trafficking-falsification-subsidy` | Die im Ausland begangenen Taten fallen unter die Nummern 4 bis 9 des § 6 (Menschenhandel, Betäubungsmittelvertrieb, pornographische Inhalte, Fälschung, Subventionsbetrug, zwischenstaatliche Abkommen). | Das deutsche Strafrecht gilt weiter, unabhängig vom Recht des Tatorts, für diese im Ausland begangene Tat gegen ein international geschütztes Rechtsgut (§ 6). | 36 | 0 |
| `ts-foreign-against-german-punishable-at-locus` | Die Tat wurde im Ausland gegen einen Deutschen begangen und ist am Tatort mit Strafe bedroht. | Das deutsche Strafrecht gilt für die im Ausland gegen einen Deutschen begangene Tat (§ 7 Abs. 1). | 41 | 0 |
| `ts-foreign-against-german-no-jurisdiction` | Die Tat wurde im Ausland gegen einen Deutschen begangen; der Tatort unterliegt keiner Strafgewalt. | Das deutsche Strafrecht gilt für die im Ausland gegen einen Deutschen begangene Tat (§ 7 Abs. 1). | 41 | 0 |
| `ts-foreign-against-german-not-punishable-refuted` | Die Tat wurde im Ausland gegen einen Deutschen begangen, ist am Tatort nicht mit Strafe bedroht und der Tatort unterliegt einer Strafgewalt. | — | 42 | 0 |
| `ts-foreign-against-german-locus-open` | Die Tat wurde im Ausland gegen einen Deutschen begangen; ob sie am Tatort mit Strafe bedroht ist, ist ungeklärt, und eine fehlende Strafgewalt am Tatort ist nicht belegt. | — | 41 | 1 |
| `ts-abroad-german-offender` | Die andere Tat wurde im Ausland begangen, ist am Tatort mit Strafe bedroht, und der Täter war zur Zeit der Tat Deutscher oder ist es nach der Tat geworden. | Das deutsche Strafrecht gilt für die andere im Ausland begangene Tat (§ 7 Abs. 2 Nr. 1). | 41 | 0 |
| `ts-abroad-foreigner-extradition-blocked` | Die andere Tat wurde im Ausland begangen und ist am Tatort mit Strafe bedroht; der zur Zeit der Tat ausländische Täter ist im Inland betroffen und wird trotz zulässiger Auslieferung nicht ausgeliefert. | Das deutsche Strafrecht gilt für die andere im Ausland begangene Tat (§ 7 Abs. 2 Nr. 2). | 41 | 0 |
| `ts-time-by-action` | Der Täter hat zu der festgestellten Handlungszeit gehandelt. | Die Tat ist zu der Zeit begangen, zu welcher der Täter oder der Teilnehmer gehandelt hat oder im Falle des Unterlassens hätte handeln müssen (§ 8 Satz 1). | 41 | 0 |
| `ts-time-by-omission-result-later` | Der Täter hätte im Falle des Unterlassens zu der festgestellten Zeit handeln müssen; der Erfolg ist erst später zu einem festgestellten Zeitpunkt eingetreten. | Die Tat ist zu der Zeit begangen, zu welcher der Täter oder der Teilnehmer gehandelt hat oder im Falle des Unterlassens hätte handeln müssen (§ 8 Satz 1). · Wann der Erfolg eintritt, ist für die Zeit der Tat nicht maßgebend (§ 8 Satz 2). | 40 | 0 |
| `ts-locus-intended-result` | Der Erfolg sollte nach der Vorstellung des Täters an einem feststehenden Ort eintreten; ein im Inland liegender Erfolgsort ist nicht festgestellt. | Die Tat ist an diesem Ort begangen (§ 9 Abs. 1). | 41 | 0 |
| `ts-participation-locus-and-inland-action` | Der Teilnehmer hat an einem feststehenden Ort an der im Ausland begangenen Haupttat im Inland gehandelt. | Die Teilnahme ist an diesem Ort begangen (§ 9 Abs. 2 Satz 1). · Für die Teilnahme gilt das deutsche Strafrecht, auch wenn die Auslandstat nach dem Recht des Tatorts nicht mit Strafe bedroht ist (§ 9 Abs. 2 Satz 2). | 40 | 0 |

## Diebstahl, besonders schwerer Fall, qualifizierter Diebstahl und Antragserfordernis nach §§ 242–244, 248a StGB

[Quellenzuordnung](../sources/stgb-packages/theft.json) · [Lean-Modul](../GermanLegalLean/Statutes/StGB/Theft.lean)

| Fundstelle | Modelliert | Mit gestütztem und widerlegtem Fallbefund | Prämisse | Offen | Aussageninventar |
|---|---:|---:|---:|---:|---|
| § 242 | 2 | 2 | 0 | 0 | als vollständig ausgewiesen |
| § 243 | 3 | 2 | 0 | 0 | Teilinventar |
| § 244 | 3 | 0 | 0 | 0 | Teilinventar |
| § 248a | 1 | 1 | 0 | 0 | als vollständig ausgewiesen |

### Modellgrenzen

- Tatbestandsmerkmale, Geringwertigkeit, verwirklichte Regelbeispiele und Qualifikationsmerkmale sind Eingaben; die Wertgrenze der Geringwertigkeit ist gesetzlich nicht bestimmt.
- Ob ein unbenannter besonders schwerer Fall vorliegt, ist nicht modelliert; die Regelwirkung kann als widerlegt eingegeben werden.
- Unterschlagung (§ 246), Haus- und Familiendiebstahl (§ 247) und die Einzelheiten der Regelbeispiele und Qualifikationen sind nicht Teil des Pakets.

| Ausgeführter Fall | Sachverhalt | Gestützte Ergebnisse | Widerlegt | Offen |
|---|---|---|---:|---:|
| `stgb-242-shoplifting` | Ladendiebstahl einer Tafel Schokolade. | Diebstahl: Freiheitsstrafe von 1 Monat bis 5 Jahren oder Geldstrafe von 5 bis 360 Tagessätzen · Die Tat wird nur auf Antrag verfolgt | 2 | 0 |
| `stgb-248a-public-interest` | Geringwertige Sache, die Staatsanwaltschaft bejaht das öffentliche Interesse. | Diebstahl: Freiheitsstrafe von 1 Monat bis 5 Jahren oder Geldstrafe von 5 bis 360 Tagessätzen | 3 | 0 |
| `stgb-242-attempt` | Der Täter wird vor der Wegnahme gestellt. | Versuchter Diebstahl: Freiheitsstrafe von 1 Monat bis 5 Jahren oder Geldstrafe von 5 bis 360 Tagessätzen | 3 | 0 |
| `stgb-242-borrowing` | Der Täter will das Fahrrad nur kurz benutzen und zurückbringen. | — | 4 | 0 |
| `stgb-243-break-in` | Einbruch in einen Geschäftsraum. | Diebstahl: Freiheitsstrafe von 1 Monat bis 5 Jahren oder Geldstrafe von 5 bis 360 Tagessätzen · Besonders schwerer Fall des Diebstahls: Freiheitsstrafe von 3 Monaten bis 10 Jahren | 2 | 0 |
| `stgb-243-2-petty` | Einbruch in einen Geschäftsraum, erbeutet wird nur eine geringwertige Sache. | Diebstahl: Freiheitsstrafe von 1 Monat bis 5 Jahren oder Geldstrafe von 5 bis 360 Tagessätzen · Die Tat wird nur auf Antrag verfolgt | 2 | 0 |
| `stgb-243-7-weapon` | Diebstahl einer erlaubnispflichtigen Handfeuerwaffe von geringem Wert. | Diebstahl: Freiheitsstrafe von 1 Monat bis 5 Jahren oder Geldstrafe von 5 bis 360 Tagessätzen · Besonders schwerer Fall des Diebstahls: Freiheitsstrafe von 3 Monaten bis 10 Jahren · Die Tat wird nur auf Antrag verfolgt | 1 | 0 |
| `stgb-244-weapon` | Der Ladendieb führt ein Messer bei sich. | Diebstahl: Freiheitsstrafe von 1 Monat bis 5 Jahren oder Geldstrafe von 5 bis 360 Tagessätzen · Diebstahl mit Waffen, Bandendiebstahl oder Wohnungseinbruchdiebstahl: Freiheitsstrafe von 6 Monaten bis 10 Jahren | 2 | 0 |
| `stgb-244-4-flat` | Einbruch in eine dauerhaft genutzte Privatwohnung. | Diebstahl: Freiheitsstrafe von 1 Monat bis 5 Jahren oder Geldstrafe von 5 bis 360 Tagessätzen · Diebstahl mit Waffen, Bandendiebstahl oder Wohnungseinbruchdiebstahl: Freiheitsstrafe von 1 Jahr bis 10 Jahren | 2 | 0 |
| `stgb-244-3-less-severe` | Einbruch in eine leerstehende Ferienwohnung, minder schwerer Fall. | Diebstahl: Freiheitsstrafe von 1 Monat bis 5 Jahren oder Geldstrafe von 5 bis 360 Tagessätzen · Diebstahl mit Waffen, Bandendiebstahl oder Wohnungseinbruchdiebstahl: Freiheitsstrafe von 3 Monaten bis 5 Jahren | 2 | 0 |

## Gesetzlichkeit, zeitliche und örtliche Geltung nach §§ 1–4, 8, 9 StGB

[Quellenzuordnung](../sources/stgb-packages/time-and-place.json) · [Lean-Modul](../GermanLegalLean/Statutes/StGB/TimeAndPlace.lean)

| Fundstelle | Modelliert | Mit gestütztem und widerlegtem Fallbefund | Prämisse | Offen | Aussageninventar |
|---|---:|---:|---:|---:|---|
| § 1 | 1 | 1 | 0 | 0 | als vollständig ausgewiesen |
| § 2 | 7 | 3 | 0 | 0 | als vollständig ausgewiesen |
| § 3 | 1 | 1 | 0 | 0 | als vollständig ausgewiesen |
| § 4 | 1 | 1 | 0 | 0 | als vollständig ausgewiesen |
| § 8 | 2 | 2 | 0 | 0 | als vollständig ausgewiesen |
| § 9 | 3 | 1 | 0 | 0 | als vollständig ausgewiesen |

### Modellgrenzen

- Die Fassungen einer Strafvorschrift werden mit Inkrafttreten und einem festgestellten Rang der Strafdrohung erfasst; welche Fassung milder ist, ist eine Wertung im Einzelfall und geht als Rang ein. Rang 0 bedeutet, dass die Tat nicht mehr mit Strafe bedroht ist.
- § 1 wird gegen die beim Beginn der Handlung geltende Fassung geprüft. Ob eine Vorschrift ein Zeitgesetz ist und ob ein Gesetz nach § 2 Abs. 4 Satz 2 etwas anderes bestimmt, ist festgestellt.
- Die Örtlichkeit nach §§ 3, 4 und 9 beruht auf festgestellten Handlungs- und Erfolgsorten. Die Auslandstaten nach §§ 5–7 sind nicht Teil des Pakets.

| Ausgeführter Fall | Sachverhalt | Gestützte Ergebnisse | Widerlegt | Offen |
|---|---|---|---:|---:|
| `stgb-2-milder-later` | Nach der Tat wird die Strafdrohung erst verschärft und vor dem Urteil gemildert. | Die Tat kann bestraft werden · Strafe, Nebenfolgen und Einziehung richten sich nach der Fassung F2026 · Über Maßregeln wird nach der Fassung F2026 entschieden | 0 | 0 |
| `stgb-2-harsher-later` | Die Strafdrohung wird nach der Tat verschärft. | Die Tat kann bestraft werden · Strafe, Nebenfolgen und Einziehung richten sich nach der Fassung F2020 · Über Maßregeln wird nach der Fassung F2025 entschieden | 0 | 0 |
| `stgb-2-2-continuing` | Die Tat dauert über eine Verschärfung hinaus an. | Die Tat kann bestraft werden · Strafe, Nebenfolgen und Einziehung richten sich nach der Fassung F2025 · Über Maßregeln wird nach der Fassung F2025 entschieden | 0 | 0 |
| `stgb-2-3-repealed` | Die Strafvorschrift wird vor dem Urteil aufgehoben. | Strafe, Nebenfolgen und Einziehung richten sich nach der Fassung Aufhebung2026 · Über Maßregeln wird nach der Fassung Aufhebung2026 entschieden | 1 | 0 |
| `stgb-1-retroactive` | Die Handlung lag vor dem Inkrafttreten der Strafvorschrift. | — | 3 | 0 |
| `stgb-2-4-temporary` | Verstoß gegen ein befristetes Gesetz, das vor dem Urteil ausläuft. | Die Tat kann bestraft werden · Strafe, Nebenfolgen und Einziehung richten sich nach der Fassung Zeitgesetz2025 · Über Maßregeln wird nach der Fassung Auslaufen2025 entschieden | 0 | 0 |
| `stgb-2-4-exception` | Das Auslaufgesetz bestimmt, dass Altfälle nicht mehr verfolgt werden. | Strafe, Nebenfolgen und Einziehung richten sich nach der Fassung Auslaufen2025 · Über Maßregeln wird nach der Fassung Auslaufen2025 entschieden | 1 | 0 |
| `stgb-9-1-result-in-germany` | Ein Schuss über die Grenze trifft im Inland. | Das deutsche Strafrecht gilt für die Tat | 0 | 0 |
| `stgb-4-flag` | Die Tat geschieht im Ausland an Bord eines Schiffs unter deutscher Flagge. | Das deutsche Strafrecht gilt für die Tat | 0 | 0 |
| `stgb-3-foreign` | Handlung und Erfolg liegen vollständig im Ausland. | — | 1 | 0 |
| `stgb-9-2-domestic-helper` | Ein Gehilfe unterstützt von Köln aus eine Auslandstat, die am Tatort straflos ist. | Das deutsche Strafrecht gilt für die Teilnahme | 0 | 0 |
