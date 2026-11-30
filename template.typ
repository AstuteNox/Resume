#let date(content) = text(weight: "regular", size: 10pt)[#content]
#let resume-header(
  name: "",
  location: none,
  email: none,
  linkedin: none,
  github: none,
) = {
  align(center)[
    #text(size: 18pt, weight: "bold")[#name]
    v(-0.4em)
    #let items = (
      location,
      if email != none { link( "mailto:" + email)[#email] },
      if linkedin != none { link("https://linkedin.com/in/" + linkedin)[#linkedin] },
      if github != none { link( "https://github.com" + github)[#github] },
    ).filter(x => x != none)
    #set text(size: 9.5pt)
    #items.join(" / ")
  ]
  v(0.4em)
}

#show heading.where(level: 1): it => {
  set text(size: 12pt , weight: "bold")
  block(below: 0.6em, above: 1.1em)[
    #upper(it.body)
    #v(-0.6em ) // Pulls the line slightly closer to the text baseline 
  #line(length: 100% , stroke: 0.6pt)
  ]
}    
#let resume-row(Left-top, right-top, left-sub: none, right-sub: none) = {
  grid(
    columns: (1fr, auto),
  row-gutter: 0.25em,
  [*#left-top*], [*#right-top*],
if left-sub != none { emph(left-sub) },
if right-sub != none{ align(right, emph(right-sub)) }
  )
}

#let project-item(title, tech: none, date: none, body) = {
  grid(
    columns: (1fr, auto),
    [
      *#title*
      #if tech != none [ - #emph(tech) ] 
    ],
    [#if date != none {date}]
    )
    v(-0.3em)
    body
}

#let template(body) = {
  set page("us-letter", margin: 0.25in)
  set text(font: "New Computer Modern", size: 11pt)
  set list(indent: 0.8em, body-indent: 0.4em)
  show link: set text(fill: rgb("#0B3B78"))
  show heading.where(level: 2): set block(above: 0.45em, below: 0.35em)
  show heading.where(level: 2): set text(size: 13pt)

  show heading.where(level: 1): it => { 
    set text(size: 12pt, weight: "bold")
    block(below: 0.5em, above: 1em)[
      #upper(it.body)
      #v(-0.65em)
      #line(length: 100%, stroke: 0.6pt)
    ]
  }
  body
}
