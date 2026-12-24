#let override(defaults, values) = {
  defaults + values
    .pairs()
    .filter(((k, v)) => k in defaults)
    .to-dict()
}
