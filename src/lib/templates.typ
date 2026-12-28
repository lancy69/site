#import "/src/lib/snippets.typ": *

#let document(
  path,
  body,
  metadata: (:),
) = {
  let defaults = (
    title: [],
    author: "Lancy",
    description: "",
    keywords: (),
    date: datetime(year: 2026, month: 9, day: 3),
  )

  std.document(path, body, ..override(defaults, metadata))
}

#let page(
  body,
  metadata: (:),
) = {
  let m = override((
    title: [Untitled],
    author: "Lancy",
    description: "",
    keywords: (),
    date: datetime(year: 2026, month: 9, day: 3),
    html-head: none,
    html-body: (header: none, footer: none),
  ), metadata)

  html.html(lang: "zh", {
    // HTML <head>
    if m.html-head == none {
      html.head({
        html.meta(charset: "utf-8")
        html.meta(name: "viewport", content: "width=device-width, initial-scale=1")

        html.title(m.title)
        html.meta(name: "author", content: m.author)
        html.meta(name: "description", content: m.description)

        // Ref: https://fonts.zeoseven.com/docs/fontsapi/use
        let preload-font-css(url) = {
          html.elem("link", attrs: (
            rel: "preload",
            "as": "style", // reserved keyword, temporary trick
            href: url,
            onload: "this.rel='stylesheet'",
            crossorigin: "",
          ))
          html.noscript({
            html.link(rel: "stylesheet", href: url)
          })
        }
        preload-font-css("https://fontsapi.zeoseven.com/5/main/result.css")
        preload-font-css("https://fontsapi.zeoseven.com/442/main/result.css")

        html.link(rel: "icon", href: "/favicon.ico")
        html.link(rel: "stylesheet", href: "/styles.css")
      })
    } else { m.html-head }

    // HTML <body>
    html.body({
      // <header>
      if m.html-body.header == none {
        html.header(class: "default-header", {
          html.a(href: "/", {
            html.img(src: "/images/pelagia.webp", alt: "Pelagia")
            strong[Lancy]
          })
          html.nav({
            link("/about")[About]
            link("/blog")[Blog]
            link("/credits")[Credits]
          })
        })
      } else { m.html-body.header }

      // <main>
      html.main(body)

      // <footer>
      if m.html-body.footer == none {
        html.footer(class: "default-footer")[
          #sym.copyright 2026 Lancy. All rights reserved.

          Handcrafted from scratch by a 2B carbon-based small model.
        ]
      } else { m.html-body.footer }
    })
  })
}

#let post(
  body,
  metadata: (:),
) = {
  page(body, metadata: (
    html-body: (
      header: html.header(class: "post-header", {
        html.a(href: "/", html.img(src: "/images/pelagia.webp", alt: "Pelagia"))
        html.h1(metadata.title)
        html.p(metadata.description)
        html.time(datetime: metadata.date, metadata.date.display())
      }),
      footer: none,
    )
  ) + metadata)
}
