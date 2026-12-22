#let page(
  title: [Untitled],
  author: "Lancy",
  description: "",
  keywords: (),
  date: datetime(year: 2026, month: 9, day: 3),
  body,
) = {
  html.html(lang: "zh", {
    html.head({
      html.meta(charset: "utf-8")
      html.meta(name: "viewport", content: "width=device-width, initial-scale=1")

      html.title(title)
      html.meta(name: "author", content: author)
      html.meta(name: "description", content: description)

      // Ref: https://fonts.zeoseven.com/docs/fontsapi/use
      let preload-font-css(url) = {
        // reserved keyword, temporary trick
        html.elem("link", attrs: (
          rel: "preload",
          "as": "stylesheet",
          href: url,
          onload: "this.rel='stylesheet'",
          crossorigin: "",
        ))
        html.noscript({
          html.link(rel: "stylesheet", href: url)
        })
      }
      preload-font-css("https://fontsapi.zeoseven.com/5/main/result.css")
      // preload-font-css("https://fontsapi.zeoseven.com/285/main/result.css")
      // preload-font-css("https://fontsapi.zeoseven.com/442/main/result.css")

      html.link(rel: "icon", href: "/favicon.ico")
      html.link(rel: "stylesheet", href: "/styles.css")
    })
    html.body({
      html.header({
        html.a(class: "brand", href: "/")[
          #image("/assets/images/pelagia.png", width: 2em)
          *Lancy*
        ]
        html.nav({
          link("/blog")[Blog]
          link("/rss.xml")[RSS]
        })
      })
      html.main(body)
      html.footer[
        #sym.copyright 2026 Lancy. All rights reserved.

        Handcrafted from scratch by a 2B carbon-based small model.
      ]
    })
  })
}
