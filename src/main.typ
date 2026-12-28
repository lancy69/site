#import "/src/lib/templates.typ": *

#asset("favicon.ico", read("/assets/favicon.ico", encoding: none))

#asset("reset.css", read("/assets/reset.css", encoding: none))
#asset("styles.css", read("/assets/styles.css", encoding: none))

#asset("images/pelagia.webp", read("/assets/images/pelagia.webp", encoding: none))

#let pages = (
  "index",
  "about/index",
  "blog/index",
  "credits/index",
)
#for p in pages {
  import "/src/pages/" + p + ".typ" as mod
  let m = dictionary(mod).at("metadata", default: (:))

  document(
    p + ".html",
    metadata: m,
  )[
    #page(metadata: m)[
      #include "/src/pages/" + p + ".typ"
    ]
  ]
}

#import "/src/lib/lists.typ": posts
#for p in posts {
  import "/src/pages/blog/" + p + "/index.typ" as mod
  let m = dictionary(mod).at("metadata", default: (:))

  document(
    "blog/" + p + "/index.html",
    metadata: m,
  )[
    #show figure: it => html.figure(html.frame(it))

    #set raw(theme: "../assets/pelagia.tmTheme")

    #post(metadata: m)[
      #include "/src/pages/blog/" + p + "/index.typ"
    ]
  ]
}
