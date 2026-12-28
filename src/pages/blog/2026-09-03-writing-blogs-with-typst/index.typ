#let metadata = (
  title: [用 Typst 写博客],
  author: "Lancy",
  description: "竹杖芒鞋轻胜马，谁怕？一蓑烟雨任平生．",
  keywords: ("typst"),
  date: datetime(year: 2026, month: 9, day: 3),
  draft: false,
)

= 为什么要写博客？

+ 同很多人一样，我有表达自己想法的欲望，偶尔闪过的一些念头，和差劲的记忆力．我需要把一些东西写下来．

+ 写作可以锻炼思维，而在这个信息时代，博客是一种非常好的写作方式．用屏幕和键盘写出来的东西比用纸和笔更加简洁美观，且便于分享传播．也许有一天我会再拿起纸和笔，但在那之前，总还是有东西要写的．

+ 互联网上从古至今一直充斥着各种各样的 #link("https://en.wikipedia.org/wiki/AI_slop")[slop]．近年来，随着 AI 的发展，人们产出 slop 的速度大大加快，如果没有与之相匹配的优质内容产出，我们将淹没在 slop 的海洋里．当然，我不敢说我写的内容有多么优质，但它一定带着我真实的人格．

我曾多次尝试搭建博客，使用过 #link("https://hexo.io")[Hexo]、#link("https://gohugo.io")[Hugo]、#link("https://astro.build")[Astro] 等 #link("https://en.wikipedia.org/wiki/Static_site_generator")[SSG]，但都没有坚持下来．一是因为我当时写东西，只是出于「我应该写点什么」的念头，却没有相匹配的内容，只是把学到的一些东西草草复述一遍．长此以往，自然没有坚持写作的动力．二是因为我不甚了解这些 SSG 的内部原理．对我而言，代码仓里除了一小部分是我自己撰写的内容之外，其余都是 SSG、模板自带的代码．而我的 JavaScript、TypeScript、Go 都只有 hello world 水平，也难以把它们拆开来细看，可谓「着实榔槺，不遂我意」，直到——

= 为什么要用 Typst？

为什么不呢？#link("https://typst.app")[Typst] 是一门新兴（2022）的排版系统，有着#link("https://typst.app/docs/tutorial/writing-in-typst")[简洁如 Markdown 的基础语法]和#link("https://typst.app/docs/reference/scripting")[强大的脚本功能]，可编译成 PDF、HTML 等格式．其中，编译成 HTML 为实验性功能，部分支持尚未完善，然而对于本站这样极简设计、内容优先的网站来说，这部分实验性功能便足矣．得益于#link("https://github.com/typst/typst/blob/main/docs/dev/architecture.md#compilation")[增量编译]等特性，Typst 能实现毫秒级实时预览，编写体验绝佳．我认为 Typst 终有一日会#link("https://blog.github.com/news-insights/octoverse/octoverse-a-new-developer-joins-github-every-second-as-ai-leads-typescript-to-1/#the-fastest-growing-languages-by-percentage-growth")[取代 LaTeX]，引「竹杖芒鞋轻胜马」一句作题记，是以前者为我之竹杖芒鞋，而以后者为顽马也．

== 代码

Typst 借助 Rust 的 #link("https://crates.io/crates/syntect")[`syntect`] 库为代码着色，使用 Sublime Text 格式的语法规则，默认支持 #link("https://crates.io/crates/two-face")[`two-face`] 库提供的语法和主题．本网站的语法高亮主题便是将配色方案转换成对应格式，作为自定义主题导入．除了 Markdown 式的行内代码和行间代码块，Typst 还支持带高亮的行间代码块．此处以一例演示．

#link("https://en.wikipedia.org/wiki/Quine_(computing)")[Quine] 指不读取任何输入却能输出自身的程序，以逻辑学家、哲学家 #link("https://en.wikipedia.org/wiki/Willard_Van_Orman_Quine")[Willard Van Orman Quine] 命名，得名自 #link("https://en.wikipedia.org/wiki/Quine%27s_paradox")[Quine's paradox]：

#quote(block: true)[
  "yields falsehood when preceded by its quotation" yields falsehood when preceded by its quotation.

  「前面加上自身的引文便为假命题」前面加上自身的引文便为假命题．
]

其构造方式便与此句有关．例如，已知最短的 Python (3.x) quine 是 ```py s='s=%r;print(s%%s)';print(s%s)```，和 Quine's paradox 的形式颇为相似．事实上，我们可以按照一定规律，在这段程序后面添加几乎任何内容，而使其仍是 quine：

```py
s='s=%r;print(s%%s)# yields falsehood when preceded by its quotation.';print(s%s)# yields falsehood when preceded by its quotation.
```

运行 `python3` 打开 Python REPL，再在其中运行上面两段代码，便可以验证它们的输出与各自本身相同．

== 公式

Typst 在导出为 HTML 时，会将数学公式渲染为 #link("https://developer.mozilla.org/en-US/docs/Web/MathML")[MathML] 代码．其格式被各主流浏览器广泛接受，且相较于 #link("https://www.mathjax.org")[MathJax]、#link("https://katex.org")[KaTeX] 等方案，有加载快、集成自然、兼容性广等优点．此处亦以一例演示．

数学家 #link("https://en.wikipedia.org/wiki/Paul_Erd%C5%91s")[Paul Erdős] 常谈及一本「天书」，称其中记载着上帝本人写出的，最好、最优雅的数学证明．这启发了 Martin Aigner 和 Günter Ziegler 编纂了《数学天书中的证明》一书．我们引其中的第一个命题「素数有无穷多个」的前两条证明，来展示 Typst 的数学公式排版能力．

#quote(block: true)[
  *Euclid 的证明．*对于任意有限素数集 ${p_1, ..., p_r}$，考虑 $n = p_1 p_2 ... p_r + 1$．$n$ 有一个素因子 $p$．但 $p$ 不能是某个 $p_i$：否则 $p$ 可以整除 $n$ 和乘积 $p_1 p_2 ... p_r$，进而整除它们的差 $n - p_1 p_2 ... p_r = 1$，而这是不可能的．因此一个有限素数集 ${p_1, ... p_r}$ 不可能是所有素数的集合．

  #math.qed
]

#quote(block: true)[
  *第二种证明．*我们首先考察 Fermat 数 $F_n = 2^(2^n) + 1$．我们将证明，任意两个 Fermat 数都互素，由此可推出素数有无穷多个．为此，我们先验证下面的递推关系：
  $
    product_(k = 0)^(n - 1) F_k = F_n - 2 quad (n >= 1),
  $
  由此可以立即得到我们的结论．是的，如果 $m$ 是某个 $F_k$ 和 $F_n$（其中 $k < n$）的公约数，则 $m$ 必定整除 $2$，也即 $m = 1$ 或 $2$．但由于所有费马数都是奇数，$m = 2$ 是不可能的．

  为了证明上述递推关系，我们对 $n$ 使用数学归纳法．对于 $n = 1$，我们有 $F_0 = 3$ 和 $F_1 - 2 = 3$．根据归纳假设，我们得到
  $
    product_(k = 0)^n F_k &= (product_(k = 0)^(n - 1) F_k) F_n \
      &= (F_n - 2) F_n \
      &= (2^(2^n) - 1)(2^(2^n) + 1) \
      &= 2^(2^(n + 1) - 1) \
      &= F_(n + 1) - 2.
  $

  #math.qed
]

== 绘图

Typst 本身并不具有复杂的绘图功能，但是社区提供的众多扩展包弥补了这一点．如前文所述，由于导出为 HTML 尚属实验性功能，各扩展包的支持程度不尽相同．不过至少基础的绘图还是可以胜任的．以下图片即为 Typst 绘制，为 #link("https://typst.app/universe/package/cetz")[`cetz` 包的样例 2]．

#figure(caption: [Pacioli's construction of the icosahedron])[
  // Example by @samuelireson
  #import "@preview/cetz:0.5.3": canvas, draw

  #canvas(length: 2cm, {
    import draw: *
    let phi = (1 + calc.sqrt(5)) / 2

    ortho(flatten: true, {
      hide({
        line(
          (-phi, -1, 0), (-phi, 1, 0), (phi, 1, 0), (phi, -1, 0), close: true, name: "xy",
        )
        line(
          (-1, 0, -phi), (1, 0, -phi), (1, 0, phi), (-1, 0, phi), close: true, name: "xz",
        )
        line(
          (0, -phi, -1), (0, -phi, 1), (0, phi, 1), (0, phi, -1), close: true, name: "yz",
        )
      })

      intersections("a", "yz", "xy")
      intersections("b", "xz", "yz")
      intersections("c", "xy", "xz")

      set-style(stroke: (thickness: 0.5pt, cap: "round", join: "round"))
      line((0, 0, 0), "c.1", (phi, 1, 0), (phi, -1, 0), "c.3")
      line("c.0", (-phi, 1, 0), "a.2")
      line((0, 0, 0), "b.1", (1, 0, phi), (-1, 0, phi), "b.3")
      line("b.0", (1, 0, -phi), "c.2")
      line((0, 0, 0), "a.1", (0, phi, 1), (0, phi, -1), "a.3")
      line("a.0", (0, -phi, 1), "b.2")

      anchor("A", (0, phi, 1))
      content("A", [$A$], anchor: "south", padding: .1)
      anchor("B", (-1, 0, phi))
      content("B", [$B$], anchor: "east", padding: .1)
      anchor("C", (1, 0, phi))
      content("C", [$C$], anchor: "north", padding: .1)
      line("A", "B", stroke: (dash: "dashed"))
      line("A", "C", stroke: (dash: "dashed"))
    })
  })
]
