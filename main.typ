#import "config/metadata.typ"
#import "config/estilos.typ": *

#show: formato_abnt

// PRE-TEXTUAIS
#include "config/capa.typ"
#pagebreak()

//#include "pretextuais/teca.pdf"
//#pagebreak()

#include "config/rosto.typ"
#pagebreak()

//#include "pretextuais/ficha_cat.pdf"
//pagebreak()

// //#include "pretextuais/ata_defesa.pdf"
//pagebreak()

#include "pretextuais/dedicat.typ"
#pagebreak()

#include "pretextuais/resumos.typ"
#pagebreak()

#include "pretextuais/listas.typ"
#pagebreak()

#outline(title: "Sumário", depth: 3)
#pagebreak(weak: true)

#counter(heading).update(1)

// TEXTUAIS
#set page(
  header: context {
    let loc = here()
    let page-num = counter(page).display()

    let h1-all = query(heading.where(level: 1))
    let h1-this-page = h1-all.filter(h => h.location().page() == loc.page())

    if h1-this-page.len() > 0 {
      align(right)[#text(size: 10pt, style: "normal", weight: "regular")[#page-num]]
    } else {
      let h1-before = query(heading.where(level: 1).before(loc))

      if h1-before.len() > 0 {
        let current-h1 = h1-before.last()
        let num = if current-h1.numbering != none {
          counter(heading).at(current-h1.location()).first()
        } else { none }

        let prefix = if num != none { [Capítulo #num. ] } else { [] }

        block[
          #set text(font: "Times New Roman", size: 10pt, style: "italic")
          #prefix #current-h1.body
          #h(1fr)
          #text(style: "normal")[#page-num]
          #v(0.4em)
          #line(length: 100%, stroke: 0.5pt)
        ]
      } else {
        align(right)[#text(size: 10pt)[#page-num]]
      }
    }
  },
)

#include "capitulos/cap1.typ"
#include "capitulos/cap2.typ"
#include "capitulos/cap3.typ"
#include "capitulos/cap4.typ"
#include "capitulos/conclusao.typ"

// PÓS-TEXTUAIS
#state("is-post", false).update(true)

// REFERÊNCIAS
#pagebreak(weak: true)
#heading(numbering: none)[Referências]
#bibliography("referencias.bib", title: none, style: "associacao-brasileira-de-normas-tecnicas")

// APÊNDICES
#pagebreak(weak: true)

#counter(heading).update(0)
#set heading(numbering: (..nums) => {
  let n = nums.pos()
  if n.len() == 1 {
    return "APÊNDICE " + numbering("A", n.first()) + " – "
  } else {
    return numbering("A.1", ..n) + " "
  }
})
#include "apendices/apendice.typ"

// ANEXOS
#pagebreak(weak: true)
#counter(heading).update(0)
#set heading(numbering: (..nums) => {
  let n = nums.pos()
  if n.len() == 1 {
    return "ANEXO " + numbering("A", n.first()) + " – "
  } else {
    return numbering("A.1", ..n) + " "
  }
})
#include "anexos/anexos.typ"
