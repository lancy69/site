#let metadata = (
  title: [用 Typst 写博客],
  author: "Lancy",
  description: "竹杖芒鞋轻胜马，谁怕？一蓑烟雨任平生．",
  keywords: ("typst"),
  date: datetime(year: 2026, month: 9, day: 3),
)

= 为什么要写博客？

+ 同很多人一样，我有表达自己想法的欲望，偶尔闪过的一些念头，和差劲的记忆力．我需要把一些东西写下来．

+ 写作可以锻炼思维，而在这个信息时代，博客是一种非常好的写作方式．用屏幕和键盘写出来的东西比用纸和笔更加简洁美观，且便于分享传播．也许有一天我会再拿起纸和笔，但在那之前，总还是有东西要写的．

+ 互联网上从古至今一直充斥着各种各样的 #link("https://en.wikipedia.org/wiki/AI_slop")[slop]．近年来，随着 AI 的发展，人们产出 slop 的速度大大加快，如果没有与之相匹配的优质内容产出，我们将淹没在 slop 的海洋里．当然，我不敢说我写的内容有多么优质，但它一定带着我真实的人格．

= 为什么要用 Typst？

为什么不呢？#link("https://typst.app")[Typst] 是一门新兴的排版系统，有着#link("https://typst.app/docs/tutorial/writing-in-typst")[简洁如 Markdown 的基础语法]和#link("https://typst.app/docs/reference/scripting")[强大的脚本功能]，可编译成 PDF、HTML 等格式．其中，编译成 HTML 为实验性功能，部分支持尚未完善，然而对于本站这样极简设计、内容优先的网站来说，这部分实验性功能便足矣．得益于#link("https://github.com/typst/typst/blob/main/docs/dev/architecture.md#compilation")[增量编译]等特性，Typst 能实现毫秒级实时预览，编写体验绝佳．我认为 Typst 终有一日会#link("https://blog.github.com/news-insights/octoverse/octoverse-a-new-developer-joins-github-every-second-as-ai-leads-typescript-to-1/#the-fastest-growing-languages-by-percentage-growth")[取代 LaTeX]，引「竹杖芒鞋轻胜马」一句作题记，是以前者为我之竹杖芒鞋，而以后者为顽马也．

== 代码

Typst 集成了 Rust 的 #link("https://crates.io/crates/syntect")[`syntect`] 库作为语法高亮引擎，使用 Sublime Text 格式的规则来定义语法，默认支持 #link("https://crates.io/crates/two-face")[`two-face`] 库提供的语法和主题．除了 Markdown 式的行内代码和行间代码块，Typst 还支持带高亮的行间代码块．此处以一例演示．

#link("https://en.wikipedia.org/wiki/Quine_(computing)")[Quine] 指不读取任何输入却能输出自身的程序，以逻辑学家、哲学家 #link("https://en.wikipedia.org/wiki/Willard_Van_Orman_Quine")[Willard Van Orman Quine] 命名，得名自 #link("https://en.wikipedia.org/wiki/Quine%27s_paradox")[Quine's paradox]：

#quote(block: true)[
  "yields falsehood when preceded by its quotation" yields falsehood when preceded by its quotation.

  「前面加上自身的引文便为假命题」前面加上自身的引文便为假命题．
]

其构造方式便与此句有关．例如，已知最短的 Python (3.x) quine 是 ```py s='s=%r;print(s%%s)';print(s%s)```，和 Quine's paradox 的形式颇为相似．事实上，我们可以按照一定规律，在这段程序后面添加几乎任何内容：

```py
s='s=%r;print(s%%s)# yields falsehood when preceded by its quotation.';print(s%s)# yields falsehood when preceded by its quotation.
```

== 公式

Typst 在导出为 HTML 时，会将数学公式渲染为 #link("https://developer.mozilla.org/en-US/docs/Web/MathML")[MathML] 代码．其格式被各主流浏览器广泛接受，且相较于 #link("https://www.mathjax.org")[MathJax]、#link("https://katex.org")[KaTeX] 等方案，有加载快、集成自然、兼容性广等优点．此处亦以一例演示．
