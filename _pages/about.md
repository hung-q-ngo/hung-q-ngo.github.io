---
permalink: /
title: "Hung Q. Ngo"
author_profile: true
hide_title: true  # the name already shows in the menu bar and sidebar
redirect_from:
  - /about/
  - /about.html
---

## Summary

I am currently VP of Research at [relational<u>AI</u>](http://relational.ai),
where I have also been leading the design and implementation of the query optimizer since 2017.
I was a computer scientist at [LogicBlox](http://www.logicblox.com/) from 2015 to 2017.
From 2001 to 2017 I was on the faculty of the Department of [Computer Science and Engineering](http://www.cse.buffalo.edu/)
at the [State University of New York at Buffalo](http://www.buffalo.edu), as Assistant, then Associate, then Full Professor.
I received a Ph.D. in [Computer Science and Engineering](http://www.cs.umn.edu) and an M.S. in [Mathematics](http://www.math.umn.edu)
from the [University of Minnesota, Twin Cities](http://www.umn.edu) in 2001,
and a B.S. in [Computer Engineering](http://www.cse.hcmut.edu.vn) from [Ho Chi Minh City University of Technology](http://www.hcmut.edu.vn), Vietnam, in 1995.

I am interested in query optimization and declarative computation.
I am on the advisory board and am a contributor to [DBLib](https://databasetheory.github.io/DBLib/).
I have received multiple [best paper awards and test-of-time awards](/awards/) at ICDT and PODS.

## Selected or recent papers

See [Publications](/publications/) for the full list.

- Amir Shaikhha, Anna Herlihy, Hung Q. Ngo,
  "*Efficient Datalog Processing in Recursive SQL*",
  [[arXiv](https://arxiv.org/pdf/2612.37274)]
- Mahmoud Abo Khamis, Xiao Hu, Hung Q. Ngo, Dan Suciu,
  "*Instance-Sensitive Query Evaluation Algorithms*",
  [[arXiv](https://arxiv.org/abs/2612.09217)]
- Amir Shaikhha, Anna Herlihy, Hung Q. Ngo,
  "*Compiling Linear Datalog to SQL for Program Analysis*",
  [CGO 2027](https://conf.researchr.org/home/cgo-2027),
  [[arXiv](https://arxiv.org/pdf/2609.06301)]
- Vasileios Nakos, Hung Q. Ngo, Andreas Panayi,
  "*Listing Even Cycles Faster than the Submodular-Width Barrier*",
  Proc. ACM Manag. Data ([PODS 2027](https://2027.sigmod.org/)),
  [[arXiv](https://arxiv.org/abs/2605.30564)]
- Simon Frisk, Sungjin Im, Paraschos Koutris, Benjamin Moseley, Hung Ngo, Kirk Pruhs, Hangdong Zhao,
  "*Optimal Convergence of Iterative Methods for Datalog°*",
  Proc. ACM Manag. Data ([PODS 2027](https://2027.sigmod.org/)),
  [[arXiv](https://arxiv.org/abs/2610.04062)]
- Mahmoud Abo Khamis, Hung Q. Ngo, Dan Suciu,
  "*Query Optimization and Evaluation via Information Theory*",
  PODS Companion 2026 (companion article to the tutorial),
  [[arXiv](https://arxiv.org/abs/2604.04893)]
- Mahmoud Abo Khamis, Hung Q. Ngo, Dan Suciu,
  "*PANDAExpress: A Simpler and Faster PANDA Algorithm*",
  Proc. ACM Manag. Data 4(2) ([PODS 2026](https://2026.sigmod.org/)),
  [[arXiv](https://arxiv.org/abs/2512.10217)]
- Sungjin Im, Ben Moseley, Hung Q. Ngo, Kirk Pruhs,
  "*Efficient Algorithms for Cardinality Estimation and Conjunctive Query Evaluation With Simple Degree Constraints*",
  Proc. ACM Manag. Data 3(2) ([PODS 2025](https://2025.sigmod.org/)),
  [[arXiv](https://arxiv.org/abs/2504.02770)]
- Mahmoud Abo Khamis, Hung Q. Ngo, Dan Suciu,
  "*PANDA: Query Evaluation in Submodular Width*",
  TheoretiCS 4, Article 12 (2025),
  [[arXiv](https://arxiv.org/abs/2402.02001)]
- Hung Q. Ngo, "*On an Information Theoretic Approach to Cardinality Estimation*",
  companion article to the keynote talk at ICDT 2022,
  [[pdf](https://drops.dagstuhl.de/opus/volltexte/2022/15875/)]
- <span class="badge">Best paper award</span>
  Mahmoud Abo Khamis, Hung Q. Ngo, Reinhard Pichler, Dan Suciu, and Yisu Remy Wang,
  "*Convergence of Datalog over (Pre-) Semirings*",
  [PODS 2022](https://2022.sigmod.org/); journal version in J. ACM 71(2), 2024,
  [[arXiv](https://arxiv.org/abs/2105.14435)]
- <span class="badge">Best paper award</span>
  Ahmet Kara, Hung Ngo, Milos Nikolic, Dan Olteanu, and Haozhe Zhang,
  "*Counting Triangles under Updates in Worst-Case Optimal Time*",
  [ICDT 2019](http://edbticdt2019.inesc-id.pt/),
  [[arXiv](https://arxiv.org/abs/1804.02780)]
  [[journal version (arXiv)](https://arxiv.org/abs/2004.03716)]
- Hung Q. Ngo,
  "*Worst-case Optimal Join Algorithms: Techniques, Results, and Open Problems*",
  [PODS 2018](http://www.sigmod2018.org) <span class="badge">Invited</span>
  [[arXiv](https://arxiv.org/abs/1803.09930)]
- Mahmoud Abo Khamis, Hung Q. Ngo, Dan Suciu,
  "*What do Shannon-type inequalities, submodular width, and disjunctive datalog have to do with one another?*",
  [PODS 2017](http://www.sigmod2017.org),
  [[arXiv](https://arxiv.org/abs/1612.02503)]
  [[short slides](http://www.cse.buffalo.edu/~hungngo/papers/panda-slides.pdf)]
  [[longer slides](http://www.cse.buffalo.edu/~hungngo/papers/long-panda-slides.pdf)]
  <span class="badge">Invited to Journal of the ACM</span>
- <span class="badge">Best paper award</span>
  Mahmoud Abo Khamis, Hung Q. Ngo, Atri Rudra,
  "*FAQ: Questions Asked Frequently*",
  [PODS 2016](http://www.sigmod2016.org),
  [[arXiv](http://arxiv.org/abs/1504.04044)]
  [[talk slides](http://www.cse.buffalo.edu/~hungngo/papers/faq-slides.pdf)]

## Some quotes

<div class="quotes" id="quotes">
{% for quote in site.data.quotes %}
  <figure class="quote">
    <img src="{{ quote.image | relative_url }}" alt="{{ quote.author }}" loading="lazy">
    <div>
      <blockquote>“{{ quote.quote }}”</blockquote>
      <figcaption>
        — <a href="{{ quote.url }}">{{ quote.author }}</a>{% if quote.source %}, {{ quote.source }}{% endif %}
      </figcaption>
    </div>
  </figure>
{% endfor %}
  <div class="quotes__nav" hidden>
    <button type="button" class="quotes__btn" data-step="-1" aria-label="Previous quote">&lsaquo;</button>
    <span class="quotes__count" aria-live="polite"></span>
    <button type="button" class="quotes__btn" data-step="1" aria-label="Next quote">&rsaquo;</button>
  </div>
</div>

<script>
  (function () {
    var box = document.getElementById("quotes");
    if (!box) return;
    var quotes = box.querySelectorAll(".quote");
    var nav = box.querySelector(".quotes__nav");
    var count = box.querySelector(".quotes__count");
    if (quotes.length < 2) return;
    var i = 0;
    function show(n) {
      i = (n + quotes.length) % quotes.length;
      for (var k = 0; k < quotes.length; k++) quotes[k].hidden = (k !== i);
      count.textContent = (i + 1) + " / " + quotes.length;
    }
    box.classList.add("quotes--single");
    nav.hidden = false;
    nav.addEventListener("click", function (e) {
      var b = e.target.closest(".quotes__btn");
      if (b) show(i + Number(b.dataset.step));
    });
    show(0);
  })();
</script>
