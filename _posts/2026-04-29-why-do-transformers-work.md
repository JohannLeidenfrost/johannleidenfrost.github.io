---
layout: post
title: "Why Do Transformers Work? An Introduction"
date: 2026-04-29 10:00:00 +0000
categories: [Machine Learning, NLP]
tags: [transformers, attention, math]
math: true
---

This article explores the mechanisms of the Transformer architecture, based on the paper *Are transformers universal function approximators of sequence-to-sequence functions?* (Yun et al., 2019).

## The Core Concept: Self-Attention

Transformers rely heavily on the self-attention mechanism, which computes a weighted sum of the values $V$ based on the similarity between queries $Q$ and keys $K$.

Here is the fundamental equation for scaled dot-product attention:

$$
\text{Attention}(Q, K, V) = \text{softmax}\left(\frac{QK^T}{\sqrt{d_k}}\right)V
$$

As you can see, inline math like $x_i \in \mathbb{R}^d$ and block math work flawlessly.

## Visualizing the Architecture

We can use the custom figure snippet to include responsive images with centered captions. Note: I've moved your old assets to `_legacy`, so you'll want to move images you want to keep into the `assets/images/` folder.

{% include figure.html path="assets/images/TransformerBlock.png" caption="Figure 1: Diagram of a standard Transformer Block." %}

## References

1. Yun, C., Bhojanapalli, S., Rawat, A. S., Reddi, S. J., & Kumar, S. (2019). *Are transformers universal function approximators of sequence-to-sequence functions?* arXiv preprint arXiv:1912.10077.
2. Vaswani, A., Shazeer, N., Parmar, N., Uszkoreit, J., Jones, L., Gomez, A. N., ... & Polosukhin, I. (2017). *Attention is all you need*. Advances in neural information processing systems, 30.
