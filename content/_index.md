---
title: "觅巷寻踪"
layout: hextra-home
---

<div class="hx:mt-6 hx:mb-6">
{{< hextra/hero-headline >}}
  MiXion{{< icon "cat-title" >}}
{{< /hextra/hero-headline >}}
</div>

<div class="hx:mb-12">
{{< hextra/hero-subtitle >}}
  Keep thinking and Keep writing.
{{< /hextra/hero-subtitle >}}
</div>

<div class="hx:mb-6">
{{< hextra/hero-button text="全部文章" link="posts" >}}
<!-- {{< hextra/hero-button text="关于本站" link="about" >}} -->
</div>

{{< hextra/hero-section heading="h3" >}}最新文章{{< /hextra/hero-section >}}

{{< latest-posts count=6 >}}

{{< hextra/hero-section heading="h3" >}}分类{{< /hextra/hero-section >}}

{{< cards >}}
  {{< card link="/categories/" title="全部分类" icon="collection" subtitle="按分类浏览所有文章" >}}
  {{< card link="/tags/" title="标签" icon="hashtag" subtitle="按标签浏览所有文章" >}}
  {{< card link="/posts/index.xml" title="RSS 订阅" icon="rss" subtitle="使用阅读器订阅本站更新" >}}
{{< /cards >}}
