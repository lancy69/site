#let posts = {
  read("/src/.index/posts.txt")
    .trim()
    .split("\n")
    .rev()
    .filter(p => {
      import "/src/pages/blog/" + p + "/index.typ": metadata
      not metadata.at("draft", default: false)
    })
}
