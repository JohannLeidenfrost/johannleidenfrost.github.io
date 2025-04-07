# Why Do Transformers Work?
<p align="justify">
Transformers are an architecture that has revolutionised the field of natural language processing and is the backbone for generative AI tools like ChatGPT. In my Deep Learning class at Imperial College London, we learned about transformers, but mostly from a mechanistic perspective, i.e. what is the architecture, how many parameters are there, and the number of FLOPS for a forward and backward pass. However, while I understood how the attention mechanism works and am fairly comfortable with its interpretation, I did not understand this: Why are transformers so good?
</p>
<p align="justify">
So, I decided it would make sense to read some papers on this topic. A strong way to start is to understand how transformers are able to approximate any sequence-to-sequence function. This is what the paper "Are transformers universal approximators of sequence-to-sequence functions?" by Yun et al. (2019) covers. Here, I'll cover how this paper works by first giving an intuitive overview and then going into detail on the individual proofs. But first, let's cover the basics.
</p>

## Background

A Transformer block is a sequence-to-sequence function mapping $\mathbb{R}^{d \times n}$ to $\mathbb{R}^{d \times n}$. It consists of two layers: a self-attention layer and a token-wise feed-forward layer, with both layers having a skip connection. More concretely, for an input $\mathbf{X} \in \mathbb{R}^{d \times n}$ consisting of $d$-dimensional embeddings of $n$ tokens, a Transformer block with multiplicative or dot-product attention (Luong et al., 2015) consists of the following two layers$^1$:

$$
\text{Attn}(\mathbf{X}) = \mathbf{X} + \sum_{i=1}^{h} \mathbf{W}_O^i \mathbf{V}^i \sigma((\mathbf{W}_K^i)^\top \mathbf{X} \mathbf{W}_Q^i \mathbf{X}) \quad (1)
$$



$$
\text{FF}(\mathbf{X}) = \text{Attn}(\mathbf{X}) + \mathbf{W}_2 \cdot \text{ReLU}(\mathbf{W}_1 \cdot \text{Attn}(\mathbf{X}) + b_1 \mathbf{1}_n^\top) + b_2 \mathbf{1}_n^\top, \quad (2)
$$

where $\mathbf{W}_O^i \in \mathbb{R}^{d \times m}$, $\mathbf{W}_V^i, \mathbf{W}_K^i, \mathbf{W}_Q^i \in \mathbb{R}^{m \times d}$, $\mathbf{W}_2 \in \mathbb{R}^{d \times r}$, $\mathbf{W}_1 \in \mathbb{R}^{r \times d}$, $b_1 \in \mathbb{R}^{r}$, and $\text{FF}(\mathbf{X})$ is the output of the Transformer block. The number of heads $h$ and the head size $m$ are two main parameters of the attention layer; and $r$ denotes the hidden layer size of the feed-forward layer.



References:

Yun, C., Bhojanapalli, S., Rawat, A. S., Reddi, S. J., & Kumar, S. (2019). Are transformers universal approximators of sequence-to-sequence functions?. arXiv preprint arXiv:1912.10077.
<!-- (http-server -p 8000) -->