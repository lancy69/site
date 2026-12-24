#let metadata = (
  title: [Lancy],
  description: "Welcome, fellow travelers.",
)

#import "/src/lib/lists.typ": posts
#html.ul(class: "post-list", {
  for p in posts {
    import "/src/pages/blog/" + p + "/index.typ": metadata
    html.li(class: "post-meta", {
      html.time(metadata.date.display())
      html.div({
        link("/blog/" + p, metadata.title)
        html.p(metadata.description)
      })
    })
  }
})
