#asset("favicon.ico", read("/assets/favicon.ico", encoding: none))

#asset("reset.css", read("/assets/reset.css", encoding: none))
#asset("styles.css", read("/assets/styles.css", encoding: none))

#asset("images/pelagia.png", read("/assets/images/pelagia.png", encoding: none))

#import "/src/lib/lists.typ": posts
#let pages = ("index", "about/index", "blog/index", "credits/index") + posts.map(p => "blog/" + p + "/index")

#import "/src/lib/templates.typ": *
#for p in pages {
  import "/src/pages/" + p + ".typ" as mod
  let m = dictionary(mod).at("metadata", default: (:))

  document(
    p + ".html",
    metadata: m,
  )[
    #set raw(theme: "/assets/pelagia.tmTheme")

    #page(metadata: m)[
      #include "/src/pages/" + p + ".typ"
    ]
  ]
}
