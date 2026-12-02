#import "@preview/grape-suite:4.0.0": seminar-paper, colors

#set text(lang: "it")
#let authors = ("Matteo Boscherini", "Alessandro Campedelli", "Francesco Maria Fuligni")
#set document(
  title: [Help People Help People: CUPweb],
  author: authors,
  keywords: ("HPHP", "CUPweb", "usabilità", "user experience design"),
)

#show: seminar-paper.project.with(
  title: [Help People Help People],
  subtitle: [Riprogettazione dell'esperienza di prenotazione e pagamento delle prestazioni sanitarie online su CUPweb],
  university: [Università di Bologna],
  faculty: none,
  institute: none,
  seminar: [Usability & User Experience Design],
  instructor: none,
  semester: [Anno accademico 2025-2026],
  date: none,
  submit-to: [Corso],
  submit-by: [Team Ctrl+Salute],
  author: authors.map(author => [#author]).join(linebreak()),
  email: none,
  address: none,
  header-left: [HPHP · CUPweb],
  header-right: align(right)[Team Ctrl+Salute],
  format-links: false,
  show-todolist: false,
  show-declaration-of-independent-work: false,
  text-font: "Libertinus Serif",
  page-margins: (x: 2.5cm, y: 2.5cm),
)

// Keep the inline quotations and multipage tables used in the report.
#set quote(block: false)
#set par(leading: 0.82em, spacing: 1.2em, first-line-indent: 0pt)
#set list(tight: false, spacing: 0.85em)
#set enum(tight: false, spacing: 0.85em)
// Course sections, document titles and fields use distinct visual levels.
#show heading: it => {
  let document = repr(it.body).contains("Documento ")
  let size = if it.level == 1 { 19pt } else if document { 12pt } else if it.outlined and it.level == 2 { 16pt } else if it.outlined and it.level == 3 { 13.5pt } else if it.level >= 5 { 10pt } else { 11pt }
  let title = if it.numbering == none { it.body } else { it }
  block(sticky: true)[
    #if document {
      line(length: 100%, stroke: 0.45pt + luma(175))
    }
    #block[
      #show regex("^(Documento [0-9]+[a-z]?:( [0-9]+(\\.[0-9]+)+)?|[0-9]+(\\.[0-9]+)*\\.?) "): prefix => text(
        size: 0.88em,
        weight: "regular",
        fill: colors.purple.lighten(22%),
        prefix,
      )
      #text(size: size, weight: "bold", fill: if it.level == 1 { colors.purple } else { black }, title)
    ]
  ]
}
#show figure.where(kind: table): set block(breakable: true)
#show table.cell: set par(first-line-indent: 0pt, leading: 0.65em)
#set figure(gap: 0.65em)

#heading(outlined: false, numbering: none)[Abstract]

Il progetto #emph[Help People Help People] riprogetta la prenotazione e la
disdetta online di prestazioni sanitarie su CUPweb, il portale della Regione
Emilia-Romagna. Il pagamento è un percorso accessorio. Il redesign privilegia
l'uso da computer e prevede un adattamento responsive secondario per smartphone.
L'obiettivo è ridurre le barriere di accesso e permettere ai caregiver
familiari di aiutare gli utenti anziani a mantenere la propria autonomia.

Le interviste qualitative, l'ispezione con linee guida e i test preliminari
di usabilità su CUPweb e MioDottore hanno orientato i requisiti, le personas,
gli scenari, l'architettura dell'informazione e i 19 wireframe. La valutazione
ha combinato un'ispezione interna e un test del prototipo con cinque
partecipanti, che hanno completato 15 compiti su 15. Nei tre partecipanti
valutati in entrambe le fasi, il SUS medio è passato da 39,17 a 84,17.
L'elaborato presenta la ricerca e la valutazione del servizio, lo studio di
fattibilità, la proposta progettuale e la valutazione del redesign.

// Integrazione dei rami: A/B provengono da phase-b (main 9dd9364);
// C/D dalla linea phase-c-start (prima del merge: b10d2d6).
#pagebreak(weak: true)
#include "phase-a/phase-a.typ"
#pagebreak(weak: true)
#include "phase-b/phase-b.typ"
#pagebreak(weak: true)
#include "phase-c/phase-c.typ"
#pagebreak(weak: true)
#include "phase-d/phase-d.typ"

#pagebreak(weak: true)
#show bibliography: set text(size: 10pt)
#show bibliography: set par(leading: 0.65em, justify: false, first-line-indent: 0pt)

#heading(level: 1, numbering: none)[Fonti]

#bibliography(
  ("references/references.bib", "references/web-references.bib"),
  title: none,
  style: "references/fonti.csl",
)
