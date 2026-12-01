// Maps the YAML header of your .qmd file onto the poster() function in
// typst-template.typ. You should not need to edit this file.
#show: doc => poster(
$if(title)$
  title: [$title$],
$endif$
$if(subtitle)$
  subtitle: [$subtitle$],
$endif$
$if(by-author)$
  authors: (
$for(by-author)$
    (
      name: [$it.name.literal$],
$if(it.affiliations)$
      affiliation: [$for(it.affiliations)$$it.name$$sep$, $endfor$],
$endif$
    ),
$endfor$
  ),
$endif$
$if(poster.logo)$
  logo: "$poster.logo$",
$endif$
$if(poster.logo-width)$
  logo-width: $poster.logo-width$,
$endif$
$if(poster.footer)$
  footer: [$poster.footer$],
$endif$
$if(poster.contact)$
  contact: [$poster.contact$],
$endif$
$if(poster.size)$
  paper: "$poster.size$",
$endif$
$if(poster.landscape)$
  flipped: true,
$endif$
$if(poster.margin)$
  margin: $poster.margin$,
$endif$
$if(poster.fontsize)$
  fontsize: $poster.fontsize$,
$endif$
$if(poster.title-size)$
  title-size: $poster.title-size$,
$endif$
$if(poster.header-colour)$
  header-colour: galway.at("$poster.header-colour$"),
$endif$
$if(poster.accent-colour)$
  accent-colour: galway.at("$poster.accent-colour$"),
$endif$
$if(poster.heading-colour)$
  heading-colour: galway.at("$poster.heading-colour$"),
$endif$
  doc,
)
