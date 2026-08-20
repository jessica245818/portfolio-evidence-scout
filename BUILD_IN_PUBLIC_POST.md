# Build-in-public post draft

I built a small personal agent called Portfolio Evidence Scout.

Its job is narrow: read three public sources from my portfolio repository, compare the visible claims with the evidence, and return a source-linked review packet. It cannot edit or publish anything. If the evidence does not support a stronger claim, it says “No supported update.”

One decision shaped the whole build: I replaced broad web access with an exact three-URL allow-list. The first run chose the wrong retrieval path and failed. The second hit a network restriction. I preserved both failures, tightened the instructions, and changed only the execution permission needed for public read access. The third run completed end to end.

The limitation is just as important: this MVP checks one repository and three textual sources. It cannot judge visual quality, inspect private evidence, or prove business impact. A person still reviews every recommendation.

I built it with Codex as my AI partner. AI helped draft and critique the workflow and documentation; I defined the boundary, ran the tests, inspected the evidence, and kept publication human-controlled.

Live portfolio: https://jessica245818.github.io/jessica-portfolio/
