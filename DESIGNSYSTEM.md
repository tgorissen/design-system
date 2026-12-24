# Designsystem documenten — v0.9

Gedeelde huisstijl voor alle afdrukbare HTML-documenten uit de AI-projecten
(werkplekinstructiekaarten, risicoanalyses, rapporten, samenvattingen).

| Bestand | Rol |
|---|---|
| `documenten.css` | Het systeem: tokens, layout, componenten, thema's. Enige bron van waarheid. |
| `designsystem.html` | Visuele referentie: alle tokens en componenten live, met kopieerbare code. |
| `parking.html` | Ideeën die niet in het systeem zitten: vijftien visualisaties van een risiconiveau, met zelf te kiezen waarden. |
| `voorbeeld.html` | Sjablonen: vaste A4-pagina in elk thema en een doorlopend document. |
| `sjabloon-vik.html` | Eerste doelbeeld van de VIK (v0.5, verouderd). De actuele uitwerking is `../Vic, de VIK-verbeteraar/template.html`. |
| `DESIGNSYSTEM.md` | Dit bestand: afspraken voor mensen en agents. |

## Gebruik in een project

Elk project linkt naar de **online versie**; nooit een kopie van de stijl of
een pad naar deze map. Zo werkt de opmaak overal (ook in een kopie, een bijlage
of een voorbeeldvenster) en volgen alle projecten automatisch elke wijziging.

```html
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@tabler/icons-webfont@3.61.0/dist/tabler-icons.min.css">
<link rel="stylesheet" href="https://tgorissen.github.io/design-system/documenten.css">
<!-- alleen bij een ander formaat dan A4 staand, marge 0: -->
<style>@page { size: A3 landscape; margin: 12mm; }</style>
```

Thema: `data-thema="gevaar"`, `"gebod"` of `"verbod"` op `html`, `body` of één `.doc-sheet`.

## Publicatie en versiebeheer

| | |
|---|---|
| Repository | https://github.com/tgorissen/design-system (openbaar) |
| Online | https://tgorissen.github.io/design-system/ — stylesheet: `documenten.css` |
| Bron | deze map (`AI/Huisstijl`); `backups/` gaat niet mee online |

Bijwerken: wijzig in deze map, verhoog de versie (zie "Uitbreiden") en dubbelklik op
`Zet online.command` (of `git add -A && git commit -m "…" && git push`). GitHub Pages zet de nieuwe versie
binnen een à twee minuten online; elk project volgt vanzelf. Een wijziging aan
de stylesheet raakt dus meteen alle documenten: controleer `designsystem.html`
en `voorbeeld.html` visueel vóór de push.

## Regels

0. **Nooit kopiëren.** Geen stijldefinities of tokenblokken uit
   `documenten.css` overnemen in een project; altijd linken naar de online
   versie. Projectcss bevat alleen wat projecteigen is, met tokens.
1. **Geen eigen kleuren, lettergroottes of afrondingen.** Geen hexwaarden,
   pt/px-groottes of radius-waarden in project- of componentcss; alleen de
   tokens hieronder. Nieuwe tinten ontstaan nooit los, enkel via de mengstappen.
2. **Status loopt via een toonklasse:** `is-ok`, `is-warn`, `is-crit`,
   `is-info`, `is-accent`. Op het component of een omhullend element. Nooit
   eigen klassen als `.rood`, `.high`, `.level-high`.
   **Vijfpuntsschaal** (risiconiveau, kans, ernstgraad, blootstelling,
   blootgestelden, blootstellingsperiode, omstandigheden): waarde *n* →
   `is-schaal-n`. 5 zeer groot = rood · 4 groot = oranje · 3 matig = geel ·
   2 klein = groen · 1 zeer klein = lichtgrijs. Niet ingeschaald → geen toon.
   Een project vertaalt een waarde nooit zelf naar een kleur of een
   tussencategorie (hoog/middel/laag); het geeft alleen het getal door.
   **Label:** links staat altijd het aspect, rechts altijd het resultaat
   (`Risico › Groot`), nooit omgekeerd. Op de vaste schaal van vijf alleen het
   woord, geen cijfer en geen "op 5". Een maximum staat er alleen bij een schaal
   met een eigen lengte (EMKG: inademing 4 stappen, huid en ogen 3), en dan
   zonder kleur.
3. **Componenten hebben geen buitenmarge.** Afstand komt van `.doc-body`
   (verticaal) en `.doc-grid` / `.doc-split` (naast elkaar). Geen losse
   marge-uitzonderingen per pagina; past een vaste pagina niet, dan inkorten
   of over twee pagina's verdelen.
4. **Naamgeving:** `doc-blok`, `doc-blok__deel`, `doc-blok--variant`.
   Projectspecifieke klassen krijgen een eigen prefix (bv. `vik-`, `ra-`).
5. **Overschrijven:** eerst een token (`--split`, `--deflist-k`, `--flow-max`,
   `--page-pad`), pas daarna een componentregel in projectcss. Projectcss
   buiten een `@layer` wint altijd; `!important` is niet nodig.
6. **Print is de norm.** Maten in pt/mm. Schermextra's krijgen
   `.doc-screen-only` of verdwijnen in `@media print`.
7. **Vaste pagina's (`.doc-sheet`) snijden af wat niet past.** Controleer elke
   pagina visueel vóór oplevering.
8. **Placeholders (`.doc-ph`) mogen niet in een definitieve versie staan.**

## Cascadelagen

`tokens → basis → layout → componenten → thema → hulp` — een latere laag wint
ongeacht specificiteit. Thema-decor (band, sectiemarkering) staat dus altijd boven
componentstijl; hulpklassen boven alles in het systeem.

## Tokens (samenvatting)

Het systeem is bewust beperkt. Wie iets nodig heeft dat hier niet in staat,
past het ontwerp aan, niet het systeem.

**Kleur — 8 waarden.** `--navy`, `--oranje`, `--geel`, `--groen`, `--rood`,
`--blauw`, `--zwart`, `--wit`. Elke tint wordt afgeleid met drie vaste
mengstappen: achtergrond (`--mix-bg`, 12% op wit), lijn (`--mix-line`, 30% op
wit) en tekst (`--mix-ink`, 55% op zwart), plus de rand van een label
(`--mix-rand`, 60% op wit). Neutralen zijn mengsels van navy.

| Groep | Tokens |
|---|---|
| Accent (thema) | `--accent`, `--accent-soft`, `--accent-line`, `--accent-ink`, `--accent-on` |
| Toon (status) | `--tone`, `--tone-bg`, `--tone-line`, `--tone-ink`, `--tone-rand`, `--tone-on` — gezet door `is-ok` (groen), `is-warn` (geel), `is-crit` (rood), `is-info` (blauw), `is-accent` |
| Toon (schaal) | dezelfde tokens, gezet door `is-schaal-1` (lichtgrijs: `--faint`) … `is-schaal-5` (rood); oranje = `--oranje`, gelijk aan het standaardaccent |
| Tekst | `--ink` (titels), `--ink-2` (lopende tekst), `--muted`, `--faint`, `--on-dark`, `--on-dark-2`, `--on-dark-3` |
| Vlakken | `--page-bg`, `--surface`, `--surface-2`, `--line`, `--line-2`, `--brand`, `--brand-2`, `--on-dark-bg`, `--on-dark-line` |

**Lettergrootte — 5 stappen.**

| Token | Maat | Gebruik |
|---|---|---|
| `--fs-xs` | 7pt | Labels in kapitalen, bijschriften, tabelkop, documentregel |
| `--fs-s` | 8pt | Secundaire tekst, beschrijvingen, tabelinhoud, pills |
| `--fs-base` | 9.5pt | Lopende tekst, titels van kaarten en stappen |
| `--fs-l` | 12pt | Waarden, signaalwoord, afzender, iconen |
| `--fs-xl` | 24pt | Documenttitel, grote getallen, stapnummers |

Hiërarchie binnen dezelfde grootte maak je met gewicht (500/700/800),
kapitalen en kleur, niet met een tussenmaat.

**Afronding — 2 stappen + label en pil.** `--radius-s` (4px: mini-icoon, markering,
subkader) · `--radius-label` (6px: schaallabel, zindeel) · `--radius` (10px: al de rest) · `--radius-pill`.

**Iconen – Tabler.** Eén set voor alle projecten (beslissing van Toon,
23/12/2026): [Tabler Icons](https://tabler.io/icons), lijnversie, licentie MIT.
`<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@tabler/icons-webfont@3.61.0/dist/tabler-icons.min.css">`,
daarna `<i class="ti ti-eye"></i>`. Geen eigen getekende iconen en geen tweede
set in hetzelfde document. GHS-symbolen en ISO 7010-borden vallen hier niet
onder: die blijven de officiële afbeeldingen. Een icoon dat zonder tekst staat,
krijgt altijd een `title` en een `aria-label`.
Rik, Vic en Xeno gebruiken Tabler (sinds 23/12/2026). Lijniconen ogen lichter dan
volle vormen: maak ze in een gekleurd bolletje groter (Vic: `calc(var(--fs-l) * 1.6)`).

**Ruimte.** `--sp-1` … `--sp-6` (4–36px), `--gap-block`, `--page-pad`, `--sec-mark` (markering sectiekop).

## Thema's

Volgen de categorieën van veiligheidssignalisatie (ISO 7010). Een thema zet
alleen `--accent`, `--accent-on`, `--band` en eventueel `--band-mini`; alle
componenten volgen vanzelf.

| Thema | Accent | Band | Gebruik |
|---|---|---|---|
| (geen) | oranje | oranje rand | Rapporten, risicoanalyses, overzichten |
| `gevaar` | geel, tekst zwart | zwart-geel diagonaal | Waarschuwing: productkaart, gevaarlijke stof, machinegevaar |
| `gebod` | blauw | effen blauw | Verplichte handeling: PBM, verplichte werkwijze |
| `verbod` | rood | rood-wit diagonaal | Wat niet mag: verboden handelingen, toegangsverbod |

Het signaalwoord (`.doc-signal`) neemt binnen een thema de themakleur aan.
Overlap met tonen is bewust: verbod-accent = `is-crit`, gebod-accent =
`is-info`. Gebruik dan het accent voor structuur en de toon alleen voor
echte statusinformatie (een neutrale callout in een verbodsdocument, geen
rode). Rood, blauw en geel zijn de huisstijltinten van de ISO 7010-signaalkleuren:
blauw rgb(0 65 100), rood rgb(150 35 40), geel rgb(245 195 60). De pictogrammen
zelf behouden hun eigen kleuren.

Een vierde thema (bv. `redding`, groen, voor EHBO en nooduitgangen) voeg je
toe met één tokenregel in de laag `tokens`; het decor werkt automatisch.

## Componenten

| Component | Klassen | Gebruik |
|---|---|---|
| Paginavorm | `doc-sheet` (`--a4-liggend`, `--a3-liggend`), `doc-flow` | Vaste pagina of doorlopend document |
| Inhoud | `doc-body`, `doc-grid--2…5` (`--ruim`, `--stretch`), `doc-split` | Ritmiek en kolommen |
| Header | `doc-header`, `__in`, `__aside`, `doc-kicker`, `doc-title`, `doc-sub`, `doc-tile` | Documentkop |
| Sectiekop | `doc-sec` | Opent elk blok; `h2`/`h3` |
| Pill | `doc-pills`, `doc-pill` (`--solid`, `--ghost`) + toon | Kort label, status |
| Schaallabel | `doc-label` (`--schaal`), `__naam`, `__waarde`, `__max` + `is-schaal-n` | Aspect en resultaat in één label; klikbaar als `button` |
| Zin | `doc-zin`, `__deel` (`--keuze`) + `is-schaal-n` | Opbouw van een niveau als leesbare zin |
| Signaalwoord | `doc-signal`, `__k`, `__v` | CLP-signaalwoord |
| Kerngegeven | `doc-kv` (`--outline`), `__k`, `__v` (`--groot`), `__d` | Label + waarde, tellers |
| Kaart | `doc-card` (`--tint`, `--icoon`), `__t`, `__d`, `doc-icon` (`--s`, `--rond`) | Afgebakend blok |
| Stappen | `doc-steps`, `doc-step`, `__n/__t/__d`, `doc-steps__sep` | Volgtijdelijke handeling |
| Lijsten | `doc-list` + toon, `doc-bullets` | Wel/niet, opsomming |
| Datatabel | `doc-table` (`--sticky`), `doc-table__groep`, `doc-table__sub` | Gestructureerde gegevens; `__sub` is een rij die bij de rij erboven hoort |
| Coderijen | `doc-deflist`, `__row` | H/P-zinnen, specificaties |
| Meter | `doc-meter` (`--sterk`) + optioneel `is-schaal-n` | Waarde op een vijfpuntsschaal als lengte: vijf blokjes, `data-aan` op de gevulde |
| Callout | `doc-callout` + toon, `__h`, `__item`, `doc-follow` | Veiligheid, incident, opmerking |
| Band | `doc-band` + toon | Reeks gelijke vakken (EHBO, opslag) |
| Media | `doc-media` (`--contain`), `__cap`, `__meer` | Altijd vierkante afbeelding |
| Footer | `doc-footer` (`--slank`), `__in`, `__grid`, `__naam`, `__tekst`, `__klein`, `__k`, `__v`, `__lijn` | Afzender, noodnummers |
| Rail-layout | `doc-rail`, `doc-rail__cel` (`--midden`), `__icoon`, `__label`, `__qr` | Donkere balk met sectie-iconen (VIK) |
| Zone | `doc-zone` + toon / `data-thema` | Sectie met eigen marge, optioneel getint |
| Lichte header/footer | `doc-header--licht`, `doc-footer--licht`, `doc-footer__logo` | Wit vlak; contrast van rail of band |
| Sectiekop met lijn | `doc-sec--lijn` | Kop doorgetrokken tot de rand |
| Kernboodschap | `doc-statement` | De ene zin die moet blijven hangen |
| Genummerde lijst | `doc-numlist` + toon | Korte controle in vaste volgorde |
| Pictogram | `doc-picto` (`--l`), `doc-card--staand` | ISO 7010-afbeeldingen; PBM-rij |
| Figuur | `doc-figure` (`--polaroid`, `--kantel`, `--zwevend`), `__label` | Illustratie met kader |
| Paginering | `doc-pagebreak`, `doc-ommezijde`, `doc-break` | Tweezijdig document |
| Schermlaag | `doc-ui-picker` (`__kop`, `__body`, `__lijst`, `__info`, `__sectie`), `doc-ui-seg`, `doc-ui-label`, `doc-ui-lightbox` (`__knop--vorige/--volgende/--sluit`) | Bediening, nooit op papier; toestand via `data-dicht`, `aria-current`, `aria-pressed`, `data-open`, `data-enkel` |
| Hulp | `doc-code`, `doc-mono`, `doc-muted`, `doc-klein`, `doc-leeg`, `doc-ph`, `doc-tekst`, `doc-stack`, `doc-screen-only`, `doc-print-only` | |

**Regelraster in tabellen.** Alle tekst in een rij staat op `--raster`. Een schaallabel beslaat
precies twee rasterregels: de tekst op de eerste (gelijk met de andere kolommen), de tweede is
witruimte.

Markup per component: zie `designsystem.html` (knop "Kopieer").

## Omzetting VIK-template (Vic, `template.html` v3)

| Template | Systeem | Opmerking |
|---|---|---|
| `.sheet` (grid 32mm + 1fr) | `.doc-flow` + `.doc-rail` | `--flow-max:210mm`; balk loopt door via achtergrond |
| `.rail-head-cell` + `.rail-qr-img` | `.doc-rail__cel--midden` + `.doc-rail__qr` | |
| `.rail-cell` + `.rail-icon` + `.rail-label` | `.doc-rail__cel` + `__icoon` + `__label` | Icoon wordt een gevulde cirkel in de themakleur i.p.v. gekleurd icoon op wit |
| `.rc-kern/-check/-gevaren/-bescherming/-werkfasen/-donts` (6 eigen kleuren) | `is-warn`, `is-ok`, `data-thema="gevaar"`, `"gebod"`, (geen), `"verbod"` | Cyaan en violet vervallen; gevaren/bescherming/niet doen vallen samen met de signalisatiethema's |
| `.header` (licht) | `.doc-header--licht` | `padding-right` voor de illustratie blijft projectcss |
| `.eyebrow` | `.doc-kicker` in lichte header | |
| `.meta-pill` | `.doc-pill` | |
| `.header-illustration` (+ `illus-sticker/-polaroid/-uitstekend`) | `.doc-figure--zwevend` (+ `--kantel`, `--polaroid`, negatieve `--figure-top`) | Uitsteken vraagt `overflow:visible` op de pagina |
| `section` | `.doc-zone` | |
| `.section-title` (vierkantje + lijn) | `.doc-sec.doc-sec--lijn` | Markering blijft een vierkantje (v0.6) |
| `.section-core` + `.core-message` (17pt) | `.doc-zone.is-warn` + `.doc-statement` (12pt) | 17pt valt buiten de schaal; nadruk via gewicht 900 |
| `.check-list` | `.doc-numlist` | |
| `.hazard-card` | `.doc-card--icoon` + `.doc-picto` | |
| `.symbol` | `.doc-card--staand` + `.doc-picto--l` | Label `--fs-s` met woordafbreking |
| `.phase` + `.phase-label` | `.doc-card.doc-stack` + `.doc-pill--solid.is-accent` + `.doc-bullets` | |
| `.section-donts` + `.dont-item` | `.doc-zone.is-crit[data-thema=verbod]` + `.doc-card--icoon` | Kaartrand volgt de toon |
| `.footer` | `.doc-footer--licht` + `.doc-footer__logo` | |
| `.p1-footer` / `.back-indicator` | `.doc-ommezijde` | Alleen op papier |
| `.page-break-indicator` + JS-detectie | `.doc-pagebreak` + `.doc-break` | Vaste breuk i.p.v. hoogtedetectie |
| `.vik-picker`, `.style-btn` | `.doc-ui-picker`, `.doc-ui-seg` | Toestand via attributen i.p.v. `.active`/`.collapsed` |

Getallen in de template: 10 lettergroottes → 5, 6 afrondingen → 2 + pil,
ca. 30 kleurwaarden (Tailwind-grijzen + 6 sectiekleuren) → 8.

### Bewuste afwijkingen in de VIK (v0.6)

Projectcss in `template.html`, uitsluitend met tokens:

- **Paginabreuk:** geen `.doc-pagebreak` in de layout. Een JS-pascontrole meet
  beide pagina's en toont een `.doc-callout.is-crit` als een pagina niet op A4 past;
  de schaarlijn (`.doc-pagebreak`, absoluut) ligt op de echte breuk. Marges `6mm 8mm`.
- **Illustratie:** alleen `.doc-figure--zwevend` zonder schaduw; JS past breedte en
  hoogte aan de verhouding van de afbeelding aan, met tekstomloop in de eerste zone.
- **Lettergrootte:** railtitels `--fs-s` (gelijk aan de sectiekop); alle inhoud in de
  rechterkolom `--fs-base`.
- **Kaarten:** gevaren, geboden en verboden als `.doc-card--tint` in hun thema.
- **Eerste zone:** `is-warn` met verloop van `--tone-bg` naar transparant.
- **Voettekst** op beide pagina's met 'zie ommezijde'; QR-code als svg in `.doc-rail__qr`.
- **Rail per pagina:** één `.doc-rail` per afgedrukte pagina (de tweede met `.doc-break`).
  Eén doorlopende rail over een gedwongen paginabreuk laat de balk op pagina 1 tot de
  onderrand van het blad doorlopen. Verloop in de balk: `--brand` → `--ink-2`.
- **Railicoon:** altijd wit, met een lichte ring (`--on-dark-line`) en een gloed in de
  inkttint uit scherpe tekstschaduwen; een vervaagde schaduw drukt af als een blok.
- **Ruimte:** zones boven en onder `--sp-4` i.p.v. `--sp-5`.

## Uitbreiden

1. Volstaat een bestaand component met een toon of variant? Dan geen nieuw component.
2. Nieuw component: in laag `componenten`, alleen betekenistokens, geen buitenmarge.
3. Documenteer het in `designsystem.html` (voorbeeld met `data-code`) en in de tabel hierboven.
4. Verhoog de versie in de kop van `documenten.css` en hieronder.

## Parking

`parking.html` bewaart visualisaties die Toon goed vond, maar die niet in gebruik zijn. Voor het
gesprek met de leerkracht koos hij op 24/12/2026 voor de zin, omdat die het eenvoudigst is. De
parking dient voor later, bijvoorbeeld een presentatie: kies de waarden en de grootte, en druk af
naar PDF voor scherpe beelden. Gebruik niets uit de parking in een project zonder dat Toon het
vraagt. Wordt een idee toch gebruikt, dan verhuist het eerst als component naar `documenten.css`.

## Versies

- **v0.9** (2026-12-24) — `doc-label` (schaallabel), `doc-zin` (opbouw als zin) en
  `doc-table__sub` (rij die bij de rij erboven hoort), met de tokens `--mix-rand`, `--tone-rand`,
  `--radius-label` en `--label-h`. Nieuw: `parking.html`. RA-viewer (Rik) gebruikt alle drie.

- **v0.8** (2026-12-05) — component `doc-meter`: vijfpuntswaarde als lengte
  (grijs, `--sterk` voor een tussenresultaat, toon optioneel). Voor dichte
  overzichten waar kleur of woorden per waarde te druk worden.
  Aangevuld op 07/12 en 08/12: vaste regelhoogte in tabellen (`--raster`),
  woordafbreking op `body` en randen van de plakkende tabelkop.
  Online sinds 22/12/2026. Werkplekinstructiekaart (Xeno) omgezet naar het systeem.

- **v0.7** (2026-12-05) — vijfpuntsschaal `is-schaal-1` … `is-schaal-5`
  (lichtgrijs, groen, geel, oranje, rood) voor risiconiveau en de
  inschalingsfactoren. Vervangt de vertaling hoog/middel/laag per project.

- **v0.6.1** (2026-12-05) — fout rechtgezet: de zebrastreep van `.doc-table`
  (`tr:nth-child(even)`) woog zwaarder dan `.doc-table__groep`, waardoor elke
  tweede groepsrij grijs werd i.p.v. accenttint. De zebrastreep staat nu in
  `:where()`. RA-viewer (Rik) omgezet naar het systeem. Online via GitHub Pages
  (tgorissen/design-system); Rik en Vic linken naar de online stylesheet.
  Pictogrammen en logo voor de voorbeeldpagina's staan nu in `assets/`.

- **v0.6** (2026-12-03) — signaalkleuren naar de huisstijltinten: blauw
  `#004164`, rood `#962328`, geel `#f5c33c`. Lettertype IBM Plex Sans i.p.v.
  Inter (Plex Sans kent geen 800/900; die gewichten tonen als 700). VIK-template
  (Vic) omgezet naar het systeem; zie de afwijkingen hieronder.
  Sectiekop: markering altijd een vierkantje (14px), ook zonder thema i.p.v. een streep;
  de markering volgt een toonklasse (`is-ok` …) op de kop of een omhullend element.
  Token `--sec-mark` (14px): maat van die markering; tekst die op de koptekst moet
  uitlijnen springt in met `calc(var(--sec-mark) + var(--sp-2))`.

- **v0.5** (2026-10-12) — onderdelen uit de VIK-template: rail-layout, zone,
  lichte header/footer, `doc-sec--lijn`, `doc-statement`, `doc-numlist`,
  `doc-picto`, `doc-card--staand`, `doc-figure`, paginering, `doc-stack`,
  `doc-break`; schermlaag `doc-ui-*` (keuzelijst, knoppengroep, galerij).
  Thema's werken ook per sectie. `doc-card` neemt de toon over in zijn rand.

- **v0.4** (2026-10-12) — thema's `gebod` (blauw) en `verbod` (rood) naast
  `gevaar`; themadecor generiek via `--band`/`--band-mini`; signaalwoord volgt
  het thema. Rood → `#c8202f`, blauw → `#005ca9` (signaalkleuren).
  Vervallen: `.doc--compact`, `--hazard`, `--hazard-mini`.

- **v0.3** (2026-10-12) — reductie: 50 → 8 kleurwaarden (tinten afgeleid via
  `color-mix` in 3 vaste stappen), 15 → 5 lettergroottes, 9 → 2 afrondingen + pil.
  Vervallen: `--fs-xxs`, `--fs-m`, `--fs-xxl`, `--radius-l`, `--surface-3`,
  `--tint`, `--tint-line`, `--accent-2`, `--ok/--warn/--crit/--info`-reeksen,
  genummerde basiskleuren. Nieuw: `--tone-ink`, `--tone-on`, `--accent-on`.

- **v0.2** (2026-10-12) — basiskleuren + betekenistokens, cascadelagen,
  documentatiepagina, `doc-footer__grid`, `doc-ph`-tokens.
- **v0.1** (2026-10-12) — eerste opzet op basis van VIK-css (Vic) en ra-viewer (Rik).

## Nog te doen

- Projectspecifieke delen van de oudere VIK-css (GHS-tegels, H/P-koppeling) beoordelen op opname.
