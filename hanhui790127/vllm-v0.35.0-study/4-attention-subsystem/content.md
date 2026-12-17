# Attention Subsystem

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/4-attention-subsystem
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Attention Subsystem

Relevant source files

- [cmake/external\_projects/vllm\_flash\_attn.cmake](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/external_projects/vllm_flash_attn.cmake)
- [docs/design/attention\_backends.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/attention_backends.md?plain=1)
- [tests/kernels/attention/test\_attention\_selector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_attention_selector.py)
- [tests/kernels/attention/test\_flash\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_flash_attn.py)
- [tests/kernels/attention/test\_flash\_attn\_interface.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_flash_attn_interface.py)
- [tests/kernels/attention/test\_triton\_unified\_attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_triton_unified_attention.py)
- [tests/kernels/attention/test\_use\_trtllm\_attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_use_trtllm_attention.py)
- [tests/models/quantization/test\_fp8.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/quantization/test_fp8.py)
- [tests/quantization/test\_per\_token\_kv\_cache.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/quantization/test_per_token_kv_cache.py)
- [tests/v1/attention/test\_attention\_backends.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_attention_backends.py)
- [tests/v1/attention/test\_flashinfer\_dcp\_spec\_reorder.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_flashinfer_dcp_spec_reorder.py)
- [tests/v1/attention/test\_flashinfer\_mla\_sparse\_sm90.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_flashinfer_mla_sparse_sm90.py)
- [tests/v1/attention/test\_mm\_prefix.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_mm_prefix.py)
- [tests/v1/attention/test\_triton\_attn\_metadata\_builder.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_triton_attn_metadata_builder.py)
- [tests/v1/attention/test\_triton\_attn\_segments.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_triton_attn_segments.py)
- [tests/v1/attention/test\_trtllm\_attention\_integration.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_trtllm_attention_integration.py)
- [vllm/model\_executor/layers/quantization/kv\_cache.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/kv_cache.py)
- [vllm/v1/attention/backend.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backend.py)
- [vllm/v1/attention/backends/composite.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/composite.py)
- [vllm/v1/attention/backends/fa\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/fa_utils.py)
- [vllm/v1/attention/backends/flash\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/flash_attn.py)
- [vllm/v1/attention/backends/flash\_attn\_diffkv.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/flash_attn_diffkv.py)
- [vllm/v1/attention/backends/flashinfer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/flashinfer.py)
- [vllm/v1/attention/backends/mla/flashinfer\_mla\_sparse\_sm90.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/flashinfer_mla_sparse_sm90.py)
- [vllm/v1/attention/backends/registry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/registry.py)
- [vllm/v1/attention/backends/triton\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/triton_attn.py)
- [vllm/v1/attention/backends/triton\_flash\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/triton_flash_attn.py)
- [vllm/v1/attention/backends/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/utils.py)
- [vllm/v1/attention/ops/int4\_per\_token\_head.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/ops/int4_per_token_head.py)
- [vllm/v1/attention/ops/triton\_attention\_helpers.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/ops/triton_attention_helpers.py)
- [vllm/v1/attention/ops/triton\_reshape\_and\_cache\_flash.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/ops/triton_reshape_and_cache_flash.py)
- [vllm/v1/attention/ops/triton\_unified\_attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/ops/triton_unified_attention.py)
- [vllm/vllm\_flash\_attn/flash\_attn\_interface.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/vllm_flash_attn/flash_attn_interface.py)

## Purpose and Scope

The Attention Subsystem manages execution paths for standard, multi-head latent (MLA), sparse, and linear/recurrent attention mechanisms across diverse hardware backends (CUDA, ROCm, XPU, CPU) within vLLM's V1 engine architecture. It provides an extensible interface through `AttentionBackend`, dynamic selector logic via `AttentionBackendEnum`, metadata builders for batch scheduling, and specialized kernels optimized for memory-bound decoding and compute-bound prefilling.

This is a parent page providing a high-level architectural overview. For deep technical details, see the child pages:

- [Attention Backends and Selection](/hanhui790127/vllm-v0.35.0-study/4.1-attention-backends-and-selection)
- [MLA and Sparse Attention](/hanhui790127/vllm-v0.35.0-study/4.2-mla-and-sparse-attention)
- [Linear / Recurrent Attention (Mamba, GDN, KDA)](/hanhui790127/vllm-v0.35.0-study/4.3-linear-recurrent-attention-(mamba-gdn-kda))

---

## Architectural Overview: Natural Language to Code Entity Space

The subsystem bridges high-level attention abstractions (standard multi-head attention, DeepSeek-style MLA, sparse top-k routing, and recurrent state updates) to underlying execution kernels and Python wrapper classes.

```
![架构图/流程图 1](figures/fig_001.svg)
```

*Sources: [vllm/v1/attention/backend.py57-108](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backend.py#L57-L108) [vllm/v1/attention/backends/registry.py34-165](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/registry.py#L34-L165) [docs/design/attention\_backends.md1-181](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/attention_backends.md?plain=1#L1-L181)*

---

## 4.1 Attention Backends and Selection

The `AttentionBackend` base class defines the protocol for attention implementations, requiring concrete subclasses to provide an implementation class (`AttentionImpl`), a metadata builder (`AttentionMetadataBuilder`), and configuration validation hooks [vllm/v1/attention/backend.py57-108](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backend.py#L57-L108) The backend selector evaluates device capabilities, model configurations, and memory layouts against registry priorities (`AttentionBackendEnum`) to resolve the optimal execution path [vllm/v1/attention/backends/registry.py34-165](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/registry.py#L34-L165)

Major backends include FlashAttention (FA2/FA3/FA4 variants), FlashInfer (native, XQA, and trtllm-gen paths), and high-performance Triton kernels (`TritonAttentionBackend`) supporting features like chunked prefill, paged KV caches, and multimodal prefix (PrefixLM) routing [docs/design/attention\_backends.md57-181](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/attention_backends.md?plain=1#L57-L181)

For details, see [Attention Backends and Selection](/hanhui790127/vllm-v0.35.0-study/4.1-attention-backends-and-selection).

*Sources: [vllm/v1/attention/backend.py57-206](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backend.py#L57-L206) [vllm/v1/attention/backends/registry.py34-165](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/registry.py#L34-L165) [docs/design/attention\_backends.md57-181](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/attention_backends.md?plain=1#L57-L181)*

---

## 4.2 MLA and Sparse Attention

Multi-head Latent Attention (MLA) reduces KV cache memory footprint by compressing keys and values into low-rank latent vectors. The subsystem integrates specialized MLA implementations such as `FlashInferMLABackend`, `FlashMLABackend`, and sparse variants (`FlashInferMLASparseBackend`, `FlashMLASparseSM90Backend`) [vllm/v1/attention/backends/registry.py79-138](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/registry.py#L79-L138)

Sparse attention indexing (DSA, HiSparse, and Dynamic Sparse Attention) interfaces with top-k token routing to dynamically filter KV cache access during decoding and prefill. Decode Context Parallelism (DCP) and Prefix Context Parallelism (PCP) support distributing attention across tensor and context parallel ranks.

For details, see [MLA and Sparse Attention](/hanhui790127/vllm-v0.35.0-study/4.2-mla-and-sparse-attention).

*Sources: [vllm/v1/attention/backends/registry.py79-138](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/registry.py#L79-L138) [vllm/v1/attention/backends/mla/flashinfer\_mla\_sparse\_sm90.py1-181](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/flashinfer_mla_sparse_sm90.py#L1-L181)*, [docs/design/attention\_backends.md146-152](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/attention_backends.md?plain=1#L146-L152)

---

## 4.3 Linear / Recurrent Attention (Mamba, GDN, KDA)

Linear and recurrent models (such as Mamba state-space models, Gated Delta Networks, and Kimi's KDA) bypass traditional quadratic attention by employing linear recurrence, state-space mixers, and short convolutions. The subsystem coordinates state checkpointing, recurrent hidden states management, and automatic prefix caching tailored for linear/recurrent layers.

For details, see [Linear / Recurrent Attention (Mamba, GDN, KDA)](/hanhui790127/vllm-v0.35.0-study/4.3-linear-recurrent-attention-(mamba-gdn-kda)).

*Sources: [vllm/v1/kv\_cache\_interface.py31-33](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_cache_interface.py#L31-L33)*, [vllm/v1/attention/backends/registry.py139-156](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/registry.py#L139-L156)

---

## Backend Selection & Dispatch Workflow

```
![架构图/流程图 2](figures/fig_002.svg)
```

*Sources: [vllm/v1/attention/backend.py57-206](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backend.py#L57-L206) [vllm/v1/attention/backends/registry.py18-42](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/registry.py#L18-L42) [tests/kernels/attention/test\_attention\_selector.py:36-40]*
