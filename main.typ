// Grafico a nodi (organigramma): richiede il pacchetto Fletcher, scaricato
// automaticamente al primo uso da https://packages.typst.org
#import "@preview/fletcher:0.6.0" as fletcher: diagram, node, edge

// ============================================================================
// CONFIGURAZIONE E STILE DEL LIBRETTO
// ============================================================================

// PAGINA DI COPERTINA: niente piè di pagina e niente numero di pagina
#set page(
  paper: "a5",
  margin: (top: 1.4cm, bottom: 2.2cm, left: 1.3cm, right: 1.3cm),
  footer-descent: 0.7cm,
  numbering: none,
  footer: none,
)

#set text(
  font: ("Liberation Sans", "DejaVu Sans"),
  size: 11pt,
  lang: "it",
  fill: luma(30)
)

#set par(justify: false, leading: 0.6em)

// Palette colori CNGEI / Scout
#let verde-scout = rgb("#1b5e20")
#let verde-chiaro = rgb("#e8f5e9")
#let bordo-grigio = luma(180)
#let sfondo-appunti = luma(251)

// Organigramma della Sezione (fonte: Regolamento Nazionale 2024, RSEZ)
// Nota: in Fletcher la larghezza di una colonna e' il massimo dei nodi in essa:
// tutti i riquadri restano quindi entro tre colonne da ~37mm (pag. A5 = 122mm utili)
#let organigramma-sezione = {
  set text(size: 7.5pt)
  fletcher.diagram(
    spacing: (3mm, 8mm),
    node-stroke: 0.6pt + luma(140),
    node-fill: luma(252),
    node-corner-radius: 3pt,
    node-inset: 4pt,
    edge-stroke: 0.65pt + luma(110),
    fletcher.node((0, 0), block(width: 33mm, align(center)[
      #text(size: 8pt, weight: "bold", fill: verde-scout)[Assemblea di Sezione] \
      tutti gli associati \
      massimo organo deliberante
    ]), fill: verde-chiaro, stroke: 0.8pt + verde-scout),
    fletcher.edge((0, 0), (-1, 1)),
    fletcher.edge((0, 0), (0, 1), [elegge ogni 3 anni]),
    fletcher.edge((0, 0), (1, 1)),
    fletcher.node((-1, 1), block(width: 33mm, align(center)[
      #text(size: 8pt, weight: "bold")[Presidente di Sezione] \
      legale rappresentante, \
      presiede il CoS
    ])),
    fletcher.node((0, 1), block(width: 33mm, align(center)[
      #text(size: 8pt, weight: "bold")[Commissario di Sezione] \
      metodo scout e tradizioni, \
      presiede CoSez e RiCa
    ])),
    fletcher.node((1, 1), block(width: 33mm, align(center)[
      #text(size: 8pt, weight: "bold")[Comitato di Sezione] \
      PSez (presidente), CdS \
      e 3–7 membri eletti
    ])),
    fletcher.edge((-1, 1), (0, 2), "o-"),
    fletcher.edge((0, 1), (0, 2), "-"),
    fletcher.node((0, 2), block(width: 33mm, align(center)[
      #text(size: 8pt, weight: "bold")[Incarichi e strutture] \
      *Capo Gruppo* → i Gruppi \
      (Branco · Reparto · Compagnia) \
      *Coordinatore Senior* → il Clan \
      (comunità degli adulti) \
      *Capi Unità* → le singole unità
    ])),
    // Il Consiglio di Sezione (CoSez) non e' un organo eletto ma una struttura
    // di coordinamento: e' presieduto dal CdS e ne fanno parte i titolari di
    // incarico (art. COSEZ.1, RSEZ)
    fletcher.edge((0, 1), (1, 2), [presiede]),
    fletcher.edge((0, 2), (1, 2)),
    fletcher.node((1, 2), block(width: 33mm, align(center)[
      #text(size: 8pt, weight: "bold")[Consiglio di Sezione] \
      CdS (presiede), CG, \
      CoordS, VCdS e VCG \
      (se nominati) coordina \
      metodo e programmi
    ])),
  )
}

// Stile dei titoli di capitolo (ogni capitolo inizia su una nuova pagina)
#show heading.where(level: 2): it => {
  // pagebreak(weak: true)
  block(
    width: 100%,
    below: 0.6em,
    [
      #text(size: 13.5pt, weight: "bold", fill: verde-scout)[#it.body]
      #v(-0.5em)
      #line(length: 100%, stroke: 1pt + verde-scout)
    ]
  )
}

// Funzione per la scheda contenuti / obiettivi con checkbox
#let scheda(intestazione, voci) = {
  block(
    width: 100%,
    stroke: 0.6pt + bordo-grigio,
    radius: 3pt,
    clip: true,
    breakable: true,
    [
      // Intestazione tabella
      #block(
        width: 100%,
        fill: verde-chiaro,
        inset: (x: 8pt, y: 5pt),
        stroke: (bottom: 0.6pt + bordo-grigio),
        grid(
          columns: (2.2em, 1fr),
          align: (center, left),
          text(size: 7.5pt, weight: "bold", fill: verde-scout)[],
          text(size: 12pt, weight: "bold", fill: verde-scout)[#intestazione]
        )
      )
      // Righe delle voci
      #for (idx, (titolo, corpo)) in voci.enumerate() {
        block(
          width: 100%,
          inset: (x: 8pt, y: 6pt),
          stroke: if idx < voci.len() - 1 { (bottom: 0.4pt + luma(220)) } else { none },
          grid(
            columns: (2.2em, 1fr),
            align: (center + top, left + top),
            text(size: 11pt, fill: verde-scout)[☐],
            [
              #text(weight: "bold")[#titolo] \
              #v(1pt)
              #corpo
            ]
          )
        )
      }
    ]
  )
}

#let box-appunti(titolo, pagine: 1) = {
  if pagine == none or pagine < 1 { return }

  v(0.5em)

  let pattern-righe = tiling(size: (4pt, 18pt))[
    #place(bottom, line(length: 2pt, stroke: (paint: luma(195), thickness: 0.5pt)))
  ]

  let disegna-riquadro(intestazione) = block(
    width: 100%,
    radius: 3pt,
    stroke: 0.6pt + bordo-grigio,
    fill: sfondo-appunti,
    clip: true,
    grid(
      columns: 1fr,
      rows: (auto, 1fr),
      grid.cell(
        inset: (x: 9pt, top: 7pt, bottom: 4pt),
        text(size: 8pt, weight: "bold", fill: luma(70))[#intestazione]
      ),
      grid.cell(
        inset: (x: 9pt, bottom: 7pt),
        fill: pattern-righe,
        []
      )
    )
  )

  // 1. Riempie esattamente lo spazio residuo fino al margine inferiore della pagina corrente
  disegna-riquadro(titolo)

  // 2. Eventuali pagine aggiuntive intere
  for _ in range(pagine - 1) {
    pagebreak()
    disegna-riquadro([#titolo (continua)])
  }
}

// ============================================================================
// COPERTINA / INTESTAZIONE INIZIALE
// ============================================================================

#block(
  width: 100%,
  fill: verde-chiaro,
  stroke: 1pt + verde-scout,
  radius: 4pt,
  inset: 12pt,
  align(center)[
    #text(size: 8pt, weight: "bold", tracking: 1.5pt, fill: verde-scout)[CNGEI · Sezione di Torino] \
    #v(2pt)
    #text(size: 17pt, weight: "bold", fill: luma(20))[Percorso Senior] \
    #v(2pt)
    #text(size: 9pt, style: "italic", fill: luma(60))[
      Taccuino personale: i fondamenti dello scautismo, le tappe e le tue riflessioni
    ]
  ]
)

#v(0.6em)

// SPAZIO PER LA FOTO DI COPERTINA -------------------------------------------

#block(
  width: 100%,
  align(center)[
    #v(1fr)
    #image(
      "gdj-cowboys-8005806.svg",
      width: 85%,
      height: 10.5cm,
      fit: "cover",
      alt: "Sagome di escursionisti al tramonto",
    )
    #v(1fr)
    #block(
      width: 100%,
      stroke: 0.6pt + bordo-grigio,
      radius: 3pt,
      inset: 8pt,
      grid(
        columns: (1fr, 1.3fr),
        gutter: 10pt,
        [*Anno Associativo:* \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_],
        [*Il tuo Nome e Cognome:* \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_]
      )
    )
  ]
)

#pagebreak()

// PAGINE INTERNE: riprende il piè di pagina e la numerazione parte da qui.
#set page(
  paper: "a5",
  margin: (top: 1.4cm, bottom: 2.2cm, left: 1.3cm, right: 1.3cm),
  footer-descent: 0.7cm,
  numbering: "1 / 1",
  footer: context [
    #set text(size: 7.5pt, fill: luma(130))
    CNGEI Torino - Percorso Senior - (materiale non ufficiale)
    #h(1fr)
    Pag. #counter(page).display("1 / 1", both: true)
  ]
)
#counter(page).update(1)

// ============================================================================
// CAPITOLO 1
// ============================================================================

Benvenutə nel Percorso Senior! Questo taccuino è pensato per accompagnarti passo dopo passo: troverai le tappe operative del cammino e, soprattutto, schede dedicate ai contenuti scout con un po' di spazio per appuntare idee, domande, dubbi e scoperte personali.

== 1. Accoglienza e patto iniziale

#scheda("Momenti operativi di avvio", (
  (
    "Benvenuto e accoglienza",
    [Conoscenza reciproca e creazione del gruppo dei percorsisti per condividere motivazioni e aspettative.]
  ),
  (
    "Struttura del percorso",
    [Panoramica delle tappe: gli incontri, il bivacco formativo, la sperimentazione con tutor e la verifica finale.]
  ),
  (
    "Patto di Percorso Senior",
    [Accordo reciproco tra percorsisti e staff su impegni, ascolto, trasparenza e partecipazione attiva.]
  ),
))

#box-appunti("I miei appunti su accoglienza e patto:", pagine: 1)

// ============================================================================
// CAPITOLO 2
// ============================================================================

== 2. Identità CNGEI: Scopi, Principi e Scelte

#scheda("Contenuto Scout · Le radici della nostra proposta educativa", (
  (
    "Scopi, principi e scelte",
    [
      Il CNGEI è un'associazione di educazione non formale che punta allo sviluppo civico, fisico, morale, spirituale e intellettuale dei giovani (8–19 anni). Aderisce ai principi mondiali WOSM/WAGGGS#footnote[Fonti: WOSM, #emph[Costituzione], cap. I e #emph[Fundamental Principles] (1992); WAGGGS, #emph[The Original Promise and Law]. «Ricerca spirituale» è la resa laica CNGEI del «Dovere verso Dio». Riferimenti in cap. 10, «Risorse e fonti».] (Dovere verso Dio/ricerca spirituale, verso gli altri e verso sé stessi) e si caratterizza per quattro scelte fondamentali#footnote[Fonte: CNGEI, «Noi Scout CNGEI» (cngei.it/chi-siamo); cfr. Regolamento Nazionale 2024, RTB, Premessa. Riferimenti in cap. 10, «Risorse e fonti».]:
      - *Laicità:* apertura al pluralismo, dialogo e libertà di coscienza e di ricerca personale.
      - *Partecipazione democratica:* educazione al confronto, alle regole condivise e alla responsabilità.
      - *Crescere insieme:* coeducazione tra generi e valorizzazione delle diversità come ricchezza.
      - *Cittadinanza attiva e responsabile:* impegno concreto per la comunità, i diritti e l'ambiente.
    ]
  ),
))

#box-appunti("I miei appunti · Cosa mi colpisce degli scopi, della laicità e delle quattro scelte:", pagine: 1)

// ============================================================================
// CAPITOLO 3
// ============================================================================

== 3. Valori e simboli: Legge, Promessa e Uniforme

#scheda("Contenuto Scout · Impegno personale e appartenenza", (
  (
    "Legge e Promessa",
    [Sono la bussola etica dello scautismo#footnote[Fonti: WOSM, #emph[Costituzione], cap. I; WAGGGS, #emph[The Original Promise and Law]; testo CNGEI: Regolamento Nazionale 2024, art. B.3.2. Riferimenti in cap. 10, «Risorse e fonti».]: traducono i principi in scelte quotidiane di lealtà, solidarietà, rispetto, responsabilità e miglioramento di sé. Per un adulto, pronunciare la Promessa significa impegnarsi consapevolmente a testimoniare questi valori con il proprio esempio.]
  ),
  (
    "Uniforme",
    [Camicia verde e pantaloni cachi, fazzolettone e distintivi (CNGEI, FIS, WOSM/WAGGGS): l'uniforme esprime uguaglianza al di là delle differenze sociali, spirito di fraternità mondiale e disponibilità al servizio verso gli altri.]
  ),
))

#box-appunti("I miei appunti · Cosa significa per me la Promessa da adulto e portare l'uniforme:", pagine: 1)

// ============================================================================
// CAPITOLO 4
// ============================================================================

== 4. L'Adulto Volontario e la Sezione

#scheda("Contenuto Scout · Il nostro ruolo nella comunità", (
  (
    "Adulto volontario",
    [Nel CNGEI tutti gli adulti sono volontari che affiancano i giovani nel loro percorso di crescita attraverso il metodo scout, oppure sostengono l'associazione con il servizio logistico, organizzativo e gestionale. Un impegno gratuito, in equilibrio con la vita personale e sostenuto da formazione continua.]
  ),
  (
    "Struttura associativa e persone in sezione",
    [La democrazia associativa dal basso: l'Assemblea di Sezione (tutti gli associati) è il massimo organo deliberante locale ed elegge ogni tre anni Presidente, Commissario di Sezione e Comitato di Sezione. La Sezione è composta da uno o più Gruppi e da un Clan (comunità degli adulti); ogni Gruppo (Branco, Reparto e Compagnia) è coordinato dal Capo Gruppo ed è la minima entità educativa, gestionale e di rapporto con il territorio.]
  ),
))

#box-appunti("I miei appunti · Come funziona la Sezione, ruoli e persone di riferimento:", pagine: 1)

// ============================================================================
// CAPITOLO 5
// ============================================================================

== 5. Il Metodo Scout

#scheda("Contenuto Scout · Come educhiamo nel CNGEI", (
  (
    "Strumenti del metodo scout",
    [
      Un sistema di autoeducazione progressiva in cui i giovani sono protagonisti attivi e l'adulto accompagna come guida. Si realizza attraverso sette strumenti integrati#footnote[Fonte: Regolamento Nazionale 2024, artt. B.3.1–B.3.8; a livello internazionale, WOSM, #emph[Costituzione], cap. I. Riferimenti in cap. 10, «Risorse e fonti».]:
      - *Legge e Promessa:* adesione libera a un codice di valori.
      - *Appartenenza a un Gruppo di Pari:* crescita, confronto e responsabilità condivisa.
      - *Programmi progressivi e stimolanti:* percorsi su misura per ogni età.
      - *Imparare facendo (learning by doing):* esperienza diretta e conquista dell'autonomia.
      - *Simbolismo e tradizioni:* linguaggio evocativo che dà senso alle esperienze.
      - *Servizio:* attenzione concreta agli altri e al bene comune.
      - *Vita all'aria aperta:* la natura come ambiente educativo privilegiato.
    ]
  ),
))

#box-appunti("I miei appunti · I 7 strumenti del metodo e il ruolo educativo dell'adulto:", pagine: 1)

// ============================================================================
// CAPITOLO 6
// ============================================================================

== 6. La Branca L · Lupetti e Lupette (8–12 anni)

#scheda("Contenuto Scout · L'età del gioco e della scoperta", (
  (
    "Branca L · Lupetti e Lupette (8–12 anni)",
    [
      *Unità:* Branco · *Motto:* "Del nostro meglio". Bambini e bambine crescono attraverso il gioco nell'ambiente fantastico del _Libro della Giungla_ di Kipling, guidati dai Vecchi Lupi. Gli elementi chiave della proposta sono:
      - *Ambiente fantastico:* i racconti della Giungla offrono modelli positivi e simboli comprensibili.
      - *Famiglia Felice:* clima sereno e accogliente in cui sentirsi parte di un gruppo.
      - *Pista e Specialità:* un percorso personale di crescita e scoperta dei propri talenti.
      - *Buona Azione e trapasso delle nozioni:* attenzione agli altri e aiuto reciproco tra grandi e piccoli.
    ]
  ),
))

#box-appunti("I miei appunti · Il Branco, il gioco e i Lupetti/e:", pagine: 1)

// ============================================================================
// CAPITOLO 7
// ============================================================================

== 7. La Branca E · Esploratori ed Esploratrici (12–16 anni)

#scheda("Contenuto Scout · L'età dell'avventura e della Pattuglia", (
  (
    "Branca E · Esploratori ed Esploratrici (12–16 anni)",
    [
      *Unità:* Reparto · *Motto:* "Sii preparato". Il motore educativo è l'avventura nella natura vissuta in piccoli gruppi autonomi, dove ragazzi e ragazze sperimentano responsabilità reali:
      - *Sistema delle Pattuglie:* piccoli gruppi guidati da un Capo Pattuglia, con incarichi precisi per ciascuno.
      - *Vita all'aria aperta e tecnica scout:* campeggio, pionieristica, orientamento, cucina da campo e fuoco.
      - *Impresa di Reparto:* progettazione e realizzazione collettiva di grandi sfide e attività.
      - *Sentiero e Brevetti:* progressione individuale sulle competenze tecniche e relazionali.
    ]
  ),
))

#box-appunti("I miei appunti · Il Reparto, le Pattuglie e l'avventura:", pagine: 1)

// ============================================================================
// CAPITOLO 8
// ============================================================================

== 8. La Branca R · Rover (16–19 anni)

#scheda("Contenuto Scout · I giovani adulti verso le scelte di vita", (
  (
    "Branca R · Rover (16–19 anni)",
    [
      *Unità:* Compagnia · *Motto:* "Prepararsi a servire". Accompagnati da un solo capo adulto che funge da facilitatore, i giovani adulti praticano l'autoprogrammazione intorno a tre pilastri:
      - *Il Cammino (Strada):* mettersi in viaggio, affrontare l'essenzialità e ricercare la propria direzione.
      - *La Comunità:* confronto critico, condivisione e costruzione di relazioni autentiche.
      - *Il Servizio:* impegno volontario gratuito e responsabile verso la società e l'associazione.
    ]
  ),
))

#box-appunti("I miei appunti · La Compagnia, Strada, Comunità e Servizio:", pagine: 1)

// ============================================================================
// CAPITOLO 9
// ============================================================================

== 9. Esperienza sul campo e avvio sperimentazione

#scheda("Momenti operativi e di condivisione", (
  (
    "Aiuto all'unità · incontro e servizio",
    [Primo momento di incontro e di servizio con le unità di un Gruppo: affiancamento pratico durante un'attività in sede per osservare le dinamiche sul campo.]
  ),
  (
    "Condivisione esperienze",
    [Dialogo aperto con gli adulti della Sezione già attivi per ascoltare racconti reali, sfide e soddisfazioni del servizio.]
  ),
  (
    "Patto e regole",
    [Verifica degli impegni reciproci presi all'inizio del percorso in vista della fase pratica.]
  ),
  (
    "Passi futuri e assegnazione tutor",
    [Definizione operativa della sperimentazione sul campo e abbinamento al tuo Tutor di riferimento.]
  ),
))

#box-appunti("I miei riferimenti per la sperimentazione (Tutor, Unità/Ambito, obiettivi):", pagine: 1)

// ============================================================================
// CAPITOLO 10 - RISORSE E FONTI
// ============================================================================

== 10. Risorse e fonti

Qui trovi le fonti ufficiali dei contenuti richiamati nel taccuino, per approfondire direttamente i documenti originali.

- *Illustrazione di copertina:* GDJ, [Cowboys silhouette, sunset hike](https://pixabay.com/vectors/cowboys-silhouette-sunset-hike-8005806/) (Pixabay Content License).
- *WOSM – Organizzazione Mondiale dello Scoutismo* (#link("https://www.scout.org")[scout.org]): #emph[Costituzione del Movimento Scout Mondiale], cap. I (definizione, scopo, principi e metodo, formulazione adottata dalla 26ª Conferenza Mondiale, Montreal 1977); #emph[Fundamental Principles] (World Scout Bureau, 1992): i tre principi – Dovere verso Dio, verso gli altri e verso sé stessi – con le relative definizioni.
- *WOSM – GPS Handbook* (#link("https://gps.scout.org")[gps.scout.org]): capitolo «Section Methods» con gli elementi del metodo scout nella formulazione internazionale attuale.
- *WAGGGS – Associazione Mondiale Guide ed Esploratrici* (#link("https://www.wagggs.org/en/about-us/our-history/original-promise-and-law")[wagggs.org]): pagina #emph[The Original Promise and Law] con la Promessa originale e la Legge delle Guide in 10 punti.
- *CNGEI – Noi Scout CNGEI* (#link("https://www.cngei.it/chi-siamo")[cngei.it/chi-siamo]): le quattro scelte associative – laicità, partecipazione democratica, crescere insieme, cittadinanza attiva e responsabile – e l'adesione a WOSM e WAGGGS.
- *CNGEI – Regolamento Nazionale 2024*, Regolamento Tecnico delle Branche: art. B.2.1 (fasce d'età 8–19), artt. B.3.1–B.3.8 (i sette strumenti del metodo), motti e strutture delle Branche; Regolamento Generale di Sezione (RSEZ): art. ORGS.1 (organi sociali e incarichi in Sezione), Titolo II (ASez, PSez, CdS, CoS), artt. SEZ.1–SEZ.2 (definizione e composizione della Sezione), COSEZ.1 (Consiglio di Sezione) e GRU.1 (Gruppo: definizione e organi).

// Organigramma della Sezione: il grafico è definito nel blocco #let in testa al file
#v(0.6em)
#align(center, organigramma-sezione)

#text(size: 8pt, style: "italic", fill: luma(60))[
  Organigramma della Sezione: gli organi sociali sono eletti dall'Assemblea ogni tre anni; il PSez e il CdS nominano gli incarichi, ciascuno per il proprio ambito (Capo Gruppo, Coordinatore Senior, Capi Unità); il Consiglio di Sezione (CoSez), presieduto dal CdS, riunisce CG, CoordS e i vice incaricati (VCdS e VCG, se nominati) per coordinare metodo e programmi; la Riunione dei Capi (RiCa), convocata dal CdS, è invece consultiva e aperta a tutti i Capi e ai Senior in servizio in Unità. Fonte: Regolamento Nazionale 2024, Regolamento Generale di Sezione (RSEZ), artt. COSEZ.1 e RICA.1, v. sopra.
]

#text(size: 9pt, style: "italic", fill: luma(60))[Risorse on-line consultate il 24/11/2026.]
