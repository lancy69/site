#let metadata = (
  title: [Lancy],
  description: "Welcome, fellow travelers.",
)

#html.div(class: "blog-motto")[
  我之思想倾泻于此．

  My thoughts are dumped here.
]

#import "/src/lib/lists.typ": posts
#html.ul(class: "blog-posts", {
  for p in posts {
    import "/src/pages/blog/" + p + "/index.typ": metadata
    html.li({
      html.time(metadata.date.display())
      html.div({
        link("/blog/" + p, metadata.title)
        html.p(metadata.description)
      })
    })
  }
})
