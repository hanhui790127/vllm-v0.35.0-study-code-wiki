# MLA and Sparse Attention

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/4.2-mla-and-sparse-attention
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# MLA and Sparse Attention

Relevant source files

- [benchmarks/kernels/benchmark\_dsv41\_mega\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/kernels/benchmark_dsv41_mega_attn.py)
- [cmake/external\_projects/flashmla.cmake](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/external_projects/flashmla.cmake)
- [tests/kernels/attention/test\_dcp\_indexer\_rocm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_dcp_indexer_rocm.py)
- [tests/kernels/attention/test\_flashinfer\_mla\_decode.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_flashinfer_mla_decode.py)
- [tests/kernels/attention/test\_rocm\_aiter\_candidate\_mask.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_rocm_aiter_candidate_mask.py)
- [tests/kernels/attention/test\_rocm\_aiter\_flydsl\_sparse\_mla.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_rocm_aiter_flydsl_sparse_mla.py)
- [tests/kernels/attention/test\_rocm\_aiter\_mla\_causal\_verify\_mask.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_rocm_aiter_mla_causal_verify_mask.py)
- [tests/kernels/attention/test\_rocm\_aiter\_mla\_fp8\_prefill.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_rocm_aiter_mla_fp8_prefill.py)
- [tests/kernels/attention/test\_rocm\_aiter\_mla\_fp8\_support.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_rocm_aiter_mla_fp8_support.py)
- [tests/kernels/attention/test\_rocm\_aiter\_mla\_head\_padding.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_rocm_aiter_mla_head_padding.py)
- [tests/kernels/attention/test\_rocm\_aiter\_mla\_op\_registration.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_rocm_aiter_mla_op_registration.py)
- [tests/kernels/attention/test\_rocm\_triton\_attn\_dsv4.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_rocm_triton_attn_dsv4.py)
- [tests/kernels/conftest.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/conftest.py)
- [tests/kernels/quantization/test\_aiter\_hipb\_mm\_linear\_kernel.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/quantization/test_aiter_hipb_mm_linear_kernel.py)
- [tests/kernels/quantization/test\_quant\_op\_schema.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/quantization/test_quant_op_schema.py)
- [tests/kernels/quantization/test\_rocm\_aiter\_grouped\_quant.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/quantization/test_rocm_aiter_grouped_quant.py)
- [tests/kernels/test\_compressor\_kv\_cache.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/test_compressor_kv_cache.py)
- [tests/kernels/test\_dsv41\_mega\_attn\_layouts.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/test_dsv41_mega_attn_layouts.py)
- [tests/kernels/test\_flex\_attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/test_flex_attention.py)
- [tests/kernels/test\_fused\_deepseek\_v32\_norm\_rope.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/test_fused_deepseek_v32_norm_rope.py)
- [tests/model\_executor/layers/test\_mla\_short\_prefill\_indexer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/layers/test_mla_short_prefill_indexer.py)
- [tests/models/deepseek\_v41/nvidia/specialized\_decode/test\_all\_gather.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/deepseek_v41/nvidia/specialized_decode/test_all_gather.py)
- [tests/models/deepseek\_v41/nvidia/specialized\_decode/test\_decode\_topk.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/deepseek_v41/nvidia/specialized_decode/test_decode_topk.py)
- [tests/models/deepseek\_v41/nvidia/specialized\_decode/test\_sparse\_mla\_cute.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/deepseek_v41/nvidia/specialized_decode/test_sparse_mla_cute.py)
- [tests/models/deepseek\_v41/nvidia/test\_swapab\_decode.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/deepseek_v41/nvidia/test_swapab_decode.py)
- [tests/models/hy\_v4/test\_shardq\_sinks.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/hy_v4/test_shardq_sinks.py)
- [tests/models/kimi\_k3/test\_amd\_kda\_adaptive\_verification.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/kimi_k3/test_amd_kda_adaptive_verification.py)
- [tests/models/kimi\_k3/test\_amd\_kda\_fused\_conv1d.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/kimi_k3/test_amd_kda_fused_conv1d.py)
- [tests/models/test\_deepseek\_v41\_pcp.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/test_deepseek_v41_pcp.py)
- [tests/v1/attention/test\_deepseek\_v4\_rocm\_adaptive.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_deepseek_v4_rocm_adaptive.py)
- [tests/v1/attention/test\_deepseek\_v4\_swa\_visible.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_deepseek_v4_swa_visible.py)
- [tests/v1/attention/test\_dspark\_noncausal\_sparse\_mla.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_dspark_noncausal_sparse_mla.py)
- [tests/v1/attention/test\_expand\_page\_indices.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_expand_page_indices.py)
- [tests/v1/attention/test\_flashinfer\_mla\_dcp.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_flashinfer_mla_dcp.py)
- [tests/v1/attention/test\_flashmla\_nope\_sm90\_backend\_selection.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_flashmla_nope_sm90_backend_selection.py)
- [tests/v1/attention/test\_indexer\_dcp\_localize.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_indexer_dcp_localize.py)
- [tests/v1/attention/test\_indexer\_deepseek\_v4\_slot\_mapping.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_indexer_deepseek_v4_slot_mapping.py)
- [tests/v1/attention/test\_mla\_backends.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_mla_backends.py)
- [tests/v1/attention/test\_rocm\_aiter\_mla\_dcp\_cprr.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_rocm_aiter_mla_dcp_cprr.py)
- [tests/v1/attention/test\_rocm\_aiter\_mla\_dcp\_cprr\_numerics.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_rocm_aiter_mla_dcp_cprr_numerics.py)
- [tests/v1/attention/test\_rocm\_aiter\_mla\_dcp\_verify\_gfx942.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_rocm_aiter_mla_dcp_verify_gfx942.py)
- [tests/v1/attention/test\_rocm\_aiter\_mla\_fp8\_decode\_routing.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_rocm_aiter_mla_fp8_decode_routing.py)
- [tests/v1/attention/test\_rocm\_aiter\_mla\_mtp\_split.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_rocm_aiter_mla_mtp_split.py)
- [tests/v1/attention/test\_rocm\_mla\_dcp\_context.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_rocm_mla_dcp_context.py)
- [tests/v1/attention/test\_shardq.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_shardq.py)
- [tests/v1/attention/test\_sparse\_mla\_backends.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_sparse_mla_backends.py)
- [vllm/config/attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/attention.py)
- [vllm/model\_executor/kernels/attention/dsa/dcp\_indexer\_cutedsl.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/attention/dsa/dcp_indexer_cutedsl.py)
- [vllm/model\_executor/layers/attention/mla\_attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/attention/mla_attention.py)
- [vllm/model\_executor/layers/attention/sparse\_mla\_attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/attention/sparse_mla_attention.py)
- [vllm/model\_executor/layers/sparse\_attn\_indexer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/sparse_attn_indexer.py)
- [vllm/models/common/ops/moe\_tail\_fusion/primitives.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/common/ops/moe_tail_fusion/primitives.py)
- [vllm/models/deepseek\_v32/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v32/__init__.py)
- [vllm/models/deepseek\_v32/amd/rocm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v32/amd/rocm.py)
- [vllm/models/deepseek\_v32/attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v32/attention.py)
- [vllm/models/deepseek\_v32/common/kernels.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v32/common/kernels.py)
- [vllm/models/deepseek\_v4/nvidia/ops/dequant\_gather\_k\_cutedsl.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v4/nvidia/ops/dequant_gather_k_cutedsl.py)
- [vllm/models/deepseek\_v41/amd/rocm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/amd/rocm.py)
- [vllm/models/deepseek\_v41/attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/attention.py)
- [vllm/models/deepseek\_v41/common/ops/cache\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/common/ops/cache_utils.py)
- [vllm/models/deepseek\_v41/common/ops/fused\_compress\_quant\_cache.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/common/ops/fused_compress_quant_cache.py)
- [vllm/models/deepseek\_v41/common/ops/fused\_layout.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/common/ops/fused_layout.py)
- [vllm/models/deepseek\_v41/compressor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/compressor.py)
- [vllm/models/deepseek\_v41/nvidia/flash\_mla\_mega\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/nvidia/flash_mla_mega_attn.py)
- [vllm/models/deepseek\_v41/nvidia/flashinfer\_sparse.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/nvidia/flashinfer_sparse.py)
- [vllm/models/deepseek\_v41/nvidia/flashmla.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/nvidia/flashmla.py)
- [vllm/models/deepseek\_v41/nvidia/ops/swapab\_decode\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/nvidia/ops/swapab_decode_attn.py)
- [vllm/models/deepseek\_v41/sparse\_mla.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/sparse_mla.py)
- [vllm/models/hy\_v4/nvidia/flashmla\_sparse.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/hy_v4/nvidia/flashmla_sparse.py)
- [vllm/models/kimi\_k3/amd/kda\_metadata.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/amd/kda_metadata.py)
- [vllm/models/kimi\_k3/amd/ops/kda\_checkpoint.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/amd/ops/kda_checkpoint.py)
- [vllm/v1/attention/backends/flex\_attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/flex_attention.py)
- [vllm/v1/attention/backends/mla/compressor\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/compressor_utils.py)
- [vllm/v1/attention/backends/mla/cutlass\_mla.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/cutlass_mla.py)
- [vllm/v1/attention/backends/mla/flashattn\_mla.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/flashattn_mla.py)
- [vllm/v1/attention/backends/mla/flashattn\_mla\_sparse.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/flashattn_mla_sparse.py)
- [vllm/v1/attention/backends/mla/flashinfer\_mla.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/flashinfer_mla.py)
- [vllm/v1/attention/backends/mla/flashinfer\_mla\_sparse.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/flashinfer_mla_sparse.py)
- [vllm/v1/attention/backends/mla/flashmla.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/flashmla.py)
- [vllm/v1/attention/backends/mla/flashmla\_sparse.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/flashmla_sparse.py)
- [vllm/v1/attention/backends/mla/indexer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/indexer.py)
- [vllm/v1/attention/backends/mla/rocm\_aiter\_mla.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/rocm_aiter_mla.py)
- [vllm/v1/attention/backends/mla/sparse\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/sparse_utils.py)
- [vllm/v1/attention/backends/mla/tokenspeed\_mla.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/tokenspeed_mla.py)
- [vllm/v1/attention/ops/metadata.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/ops/metadata.py)
- [vllm/v1/attention/ops/rocm\_aiter\_mla\_merge.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/ops/rocm_aiter_mla_merge.py)
- [vllm/v1/attention/ops/rocm\_aiter\_mla\_prefill.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/ops/rocm_aiter_mla_prefill.py)
- [vllm/v1/attention/ops/rocm\_aiter\_mla\_sparse.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/ops/rocm_aiter_mla_sparse.py)
- [vllm/v1/attention/ops/shardq.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/ops/shardq.py)
- [vllm/v1/attention/selector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/selector.py)

## Purpose and Scope

This document covers the technical design and implementation of Multi-head Latent Attention (MLA) and sparse attention mechanisms within the vLLM V1 engine. It details the `MLAAttention` layers, the DeepSeek Sparse Attention (DSA) indexer, quantized index-K caches (FP8/MXFP4), sparse attention backends (`FlashMLASparseBackend`, `FlashInferMLASparseTRTLLMBackend`, and ROCm AITER sparse backends), query sharding (`ShardQ`), Decode/Prefill Context Parallelism (DCP/PCP), and the HiSparse hierarchical tiering subsystem.

---

## 1. MLAAttention Architecture and Execution Paths

DeepSeek's Multi-head Latent Attention (MLA) reduces KV cache memory consumption by projecting hidden states into compressed latent vectors (`kv_c`) and decoupled position embeddings (`k_pe`) [vllm/model\_executor/layers/attention/mla\_attention.py25-42](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/attention/mla_attention.py#L25-L42) vLLM implements two distinct execution paths to balance data movement and computational efficiency:

- **Compute-Friendly Approach (`forward_mha`)**: Used primarily during prefill where sequence length ratios (`Sq / Skv`) are large [vllm/model\_executor/layers/attention/mla\_attention.py12-16](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/attention/mla_attention.py#L12-L16) It uncompresses key-values into full multi-head representations (`W_UK`, `W_UV`) prior to standard scaled dot-product attention [vllm/model\_executor/layers/attention/mla\_attention.py65-85](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/attention/mla_attention.py#L65-L85)
- **Data-Movement-Friendly Approach (`forward_mqa`)**: Used during decode phases where sequence ratios are small [vllm/model\_executor/layers/attention/mla\_attention.py12-16](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/attention/mla_attention.py#L12-L16) It simulates Multi-Query Attention (MQA) by projecting queries against compressed latents directly, reducing memory bandwidth pressure [vllm/model\_executor/layers/attention/mla\_attention.py93-118](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/attention/mla_attention.py#L93-L118)

For chunked prefill, `plan_mla_context_chunks` splits context requests to maintain bounded workspace memory usage during attention accumulation [vllm/model\_executor/layers/attention/mla\_attention.py129-143](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/attention/mla_attention.py#L129-L143)

```
![架构图/流程图 1](figures/fig_001.svg)
```

Sources: [vllm/model\_executor/layers/attention/mla\_attention.py3-172](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/attention/mla_attention.py#L3-L172) [tests/v1/attention/test\_mla\_backends.py28-36](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_mla_backends.py#L28-L36)

---

## 2. Sparse Attention Indexer (DSA) and Index-K Cache

Sparse attention models (such as DeepSeek-V3.2, V4, and MiniMax M3) bypass full KV cache reads by using a dedicated sparse indexer (`SparseAttnIndexer`) to select top-$K$ key blocks per query [vllm/model\_executor/layers/sparse\_attn\_indexer.py3-48](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/sparse_attn_indexer.py#L3-L48)

The indexer manages a specialized index-K cache (`DeepseekV32IndexerCache`) containing quantized keys (FP8 `ue8m0` or Blackwell/gfx950 MXFP4 formats) [vllm/v1/attention/backends/mla/indexer.py61-110](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/indexer.py#L61-L110) During forward execution:

1. Compressed queries are projected and scored against the index-K cache using MQA logits kernels (`fp8_fp4_mqa_logits` or DeepGEMM routines) [vllm/model\_executor/layers/sparse\_attn\_indexer.py62-67](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/sparse_attn_indexer.py#L62-L67)
2. Top-$K$ token indices are retrieved using `deep_select_topk` or CUDA/Triton sort operators [vllm/model\_executor/layers/sparse\_attn\_indexer.py44-48](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/sparse_attn_indexer.py#L44-L48)
3. Under Distributed Context Parallelism (DCP), local top-$K$ indices are merged globally via `_merge_dcp_topk_global` across ranks [vllm/model\_executor/layers/sparse\_attn\_indexer.py145-175](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/sparse_attn_indexer.py#L145-L175)

```
![架构图/流程图 2](figures/fig_002.svg)
```

Sources: [vllm/model\_executor/layers/sparse\_attn\_indexer.py3-175](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/sparse_attn_indexer.py#L3-L175) [vllm/v1/attention/backends/mla/indexer.py57-110](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/indexer.py#L57-L110)

---

## 3. FlashMLA and FlashInfer MLA Sparse Backends

Once sparse indexer token locations are resolved, vLLM routes attention execution to hardware-accelerated sparse backends:

- **`FlashMLASparseBackend`**: Utilizes FlashMLA kernels (`flash_mla_sparse_fwd`) tailored for Hopper/Blackwell architectures [vllm/v1/attention/backends/mla/flashmla\_sparse.py51-54](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/flashmla_sparse.py#L51-L54) It parses packed metadata and manages mixed-batch configurations where small head counts run via decode kernels [vllm/v1/attention/backends/mla/flashmla\_sparse.py75-103](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/flashmla_sparse.py#L75-L103)
- **`FlashInferMLASparseTRTLLMBackend`**: Integrates FlashInfer and TensorRT-LLM sparse primitives for optimized ragged batch sparse execution [tests/v1/attention/test\_sparse\_mla\_backends.py101-104](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_sparse_mla_backends.py#L101-L104)
- **`ROCMAiterMLASparseBackend`**: Provides AMD ROCm CDNA-specific sparse prefill (`pa_sparse_prefill_opus`) and decode dispatch using AITER operators [vllm/v1/attention/ops/rocm\_aiter\_mla\_sparse.py73-84](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/ops/rocm_aiter_mla_sparse.py#L73-L84)

```
![架构图/流程图 3](figures/fig_003.svg)
```

Sources: [tests/v1/attention/test\_sparse\_mla\_backends.py37-162](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_sparse_mla_backends.py#L37-L162) [vllm/v1/attention/backends/mla/flashmla\_sparse.py16-58](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/flashmla_sparse.py#L16-L58) [vllm/v1/attention/ops/rocm\_aiter\_mla\_sparse.py72-106](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/ops/rocm_aiter_mla_sparse.py#L72-L106)

---

## 4. ShardQ and Context Parallelism (DCP/PCP)

To handle massive sequence lengths and large multi-head dimensions, vLLM splits query and context workloads across devices:

- **`ShardQ`**: Implemented in `vllm/v1/attention/ops/shardq.py`, `ShardQ` shards query tensors across tensor-parallel or context-parallel workers (`shard_q`, `unshard_out`) to maintain balanced per-device memory footprints [vllm/models/deepseek\_v32/attention.py43-47](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v32/attention.py#L43-L47)
- **Decode Context Parallelism (DCP)**: Managed by `MLADCPManager`, DCP shards the KV cache and sparse index pages across rank groups (`get_dcp_group`), synchronizing partial attention outputs using low-latency symmetric memory or custom communication primitives [vllm/model\_executor/layers/attention/sparse\_mla\_attention.py54-61](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/attention/sparse_mla_attention.py#L54-L61)
- **Prefill Context Parallelism (PCP)**: Coordinates parallel prefill execution stages and chunk re-assembly (`maybe_gather_mla_latent_cache_inputs`) [vllm/models/deepseek\_v32/attention.py43-46](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v32/attention.py#L43-L46)

Sources: [vllm/model\_executor/layers/attention/sparse\_mla\_attention.py54-61](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/attention/sparse_mla_attention.py#L54-L61) [vllm/models/deepseek\_v32/attention.py43-47](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v32/attention.py#L43-L47)

---

## 5. HiSparse KV Tiering and Host Mirroring

`HiSparse` provides hierarchical KV cache tiering and host-side mirroring for sparse attention models to mitigate memory pressure under ultra-long contexts [vllm/config/attention.py21-38](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/attention.py#L21-L38)

Configured via `HiSparseConfig`, the subsystem controls:

- `device_buffer_size`: Defines per-request GPU hot-buffer row capacities, rounded up to physical block sizes [vllm/config/attention.py24-30](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/attention.py#L24-L30)
- `eager_host_mirror`: When enabled (`True`), decode-written KV rows are mirrored to host memory asynchronously during forward passes, ensuring page spills execute without blocking device data movement [vllm/config/attention.py32-37](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/attention.py#L32-L37)

Runtime state management is handled by `HiSparseRuntime` and `HiSparseConnectorWorker` to coordinate tier promotions and cache invalidations [tests/v1/attention/test\_sparse\_mla\_backends.py37-39](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_sparse_mla_backends.py#L37-L39) [vllm/v1/hisparse/runtime.py130-135](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/hisparse/runtime.py#L130-L135)

Sources: [vllm/config/attention.py21-38](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/attention.py#L21-L38) [tests/v1/attention/test\_sparse\_mla\_backends.py37-39](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_sparse_mla_backends.py#L37-L39) [vllm/v1/hisparse/runtime.py130-135](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/hisparse/runtime.py#L130-L135)
