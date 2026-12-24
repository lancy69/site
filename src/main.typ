#asset("favicon.ico", read("/assets/favicon.ico", encoding: none))
#asset("styles.css", read("/assets/styles.css", encoding: none))

#import "/src/lib/lists.typ": posts
#let pages = ("index", "blog/index") + posts.map(p => "blog/" + p + "/index")

#import "/src/lib/templates.typ": page
#for p in pages {
  document(p + ".html")[
    #import "/src/pages/" + p + ".typ" as mod
    #let metadata = dictionary(mod).at("metadata", default: (:))

    #set raw(theme: "/assets/pelagia.tmTheme")

    #page(..metadata)[
      #include "/src/pages/" + p + ".typ"
    ]
  ]
}
