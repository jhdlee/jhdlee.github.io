---
layout: page
permalink: /publications/
title: Publications
description: "* denotes equal contribution"
nav: true
nav_order: 3
---

<style>
  .post-header h1, .post-title { font-size: 2rem; }  /* slightly smaller page title, same as the home page */
  /* Years in a left column, aligned with the first paper of each year */
  .publications h2.bibliography {
    float: left; clear: both; width: 4rem;
    margin: 0; padding: 0; border: none;
    color: var(--global-text-color);
    text-align: left; font-size: 1.1rem; font-weight: 400; line-height: 1.6;
  }
  .publications ol.bibliography { margin-left: 5.5rem; margin-bottom: 2rem; }
</style>

<!-- _pages/publications.md -->

<!-- Bibsearch Feature -->

{% include bib_search.liquid %}

<div class="publications">

{% bibliography %}

</div>
