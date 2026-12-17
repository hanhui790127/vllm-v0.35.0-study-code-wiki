# DeepSeek Family (V2/V3.2/V4/V4.1)

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/6.2-deepseek-family-(v2v3.2v4v4.1)
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# DeepSeek Family (V2/V3.2/V4/V4.1)

Relevant source files

- [benchmarks/kernels/benchmark\_mhc\_flashinfer\_mega.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/kernels/benchmark_mhc_flashinfer_mega.py)
- [benchmarks/kernels/benchmark\_mhc\_seam\_rocm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/kernels/benchmark_mhc_seam_rocm.py)
- [csrc/fused\_deepseek\_v4\_qnorm\_rope\_kv\_insert\_kernel.cu](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/fused_deepseek_v4_qnorm_rope_kv_insert_kernel.cu)
- [docs/features/engram.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/engram.md?plain=1)
- [tests/distributed/test\_engram\_dp\_shard.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_engram_dp_shard.py)
- [tests/kernels/attention/test\_deepgemm\_attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_deepgemm_attention.py)
- [tests/kernels/attention/test\_flashmla\_sparse.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_flashmla_sparse.py)
- [tests/kernels/attention/test\_fused\_mqa\_topk.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_fused_mqa_topk.py)
- [tests/kernels/core/test\_fused\_q\_kv\_rmsnorm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/core/test_fused_q_kv_rmsnorm.py)
- [tests/kernels/mhc/test\_mhc\_flashinfer\_mega.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/mhc/test_mhc_flashinfer_mega.py)
- [tests/kernels/mhc/test\_mhc\_kernels.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/mhc/test_mhc_kernels.py)
- [tests/kernels/models/amd/test\_dsv41\_mxfp8\_input\_fusion.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/models/amd/test_dsv41_mxfp8_input_fusion.py)
- [tests/kernels/test\_engram.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/test_engram.py)
- [tests/kernels/test\_fused\_deepseek\_v4\_qnorm\_rope\_kv\_insert.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/test_fused_deepseek_v4_qnorm_rope_kv_insert.py)
- [tests/kernels/test\_fused\_indexer\_q\_rope\_quant.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/test_fused_indexer_q_rope_quant.py)
- [tests/kernels/test\_fused\_inv\_rope\_fp8\_quant.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/test_fused_inv_rope_fp8_quant.py)
- [tests/lora/test\_transformers\_model.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/lora/test_transformers_model.py)
- [tests/models/deepseek\_v32/test\_pp\_topk.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/deepseek_v32/test_pp_topk.py)
- [tests/models/deepseek\_v32/test\_sequence\_parallel.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/deepseek_v32/test_sequence_parallel.py)
- [tests/models/deepseek\_v32/test\_shardq\_sequence\_parallel.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/deepseek_v32/test_shardq_sequence_parallel.py)
- [tests/models/test\_deepseek\_v4\_aiter\_mega\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/test_deepseek_v4_aiter_mega_moe.py)
- [tests/models/test\_deepseek\_v4\_mega\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/test_deepseek_v4_mega_moe.py)
- [tests/models/test\_deepseek\_v4\_vl\_rocm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/test_deepseek_v4_vl_rocm.py)
- [tests/models/test\_dspark\_mla.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/test_dspark_mla.py)
- [tests/utils\_/test\_deep\_gemm\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/utils_/test_deep_gemm_utils.py)
- [tests/v1/attention/test\_indexer\_native\_next\_n.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_indexer_native_next_n.py)
- [tests/v1/spec\_decode/test\_dsv4\_mtp\_local\_argmax.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/spec_decode/test_dsv4_mtp_local_argmax.py)
- [vllm/config/engram.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/engram.py)
- [vllm/model\_executor/kernels/attention/dsa/sparse\_mqa\_logits.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/attention/dsa/sparse_mqa_logits.py)
- [vllm/model\_executor/kernels/mhc/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/mhc/__init__.py)
- [vllm/model\_executor/kernels/mhc/aiter.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/mhc/aiter.py)
- [vllm/model\_executor/kernels/mhc/flashinfer\_mega.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/mhc/flashinfer_mega.py)
- [vllm/model\_executor/kernels/mhc/triton.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/mhc/triton.py)
- [vllm/model\_executor/layers/mhc.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/mhc.py)
- [vllm/model\_executor/layers/mla.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/mla.py)
- [vllm/model\_executor/layers/sparse\_mqa\_indexer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/sparse_mqa_indexer.py)
- [vllm/model\_executor/models/deepseek\_mtp.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/deepseek_mtp.py)
- [vllm/model\_executor/models/deepseek\_v2.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/deepseek_v2.py)
- [vllm/models/common/ops/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/common/ops/__init__.py)
- [vllm/models/common/ops/fused\_qk\_rmsnorm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/common/ops/fused_qk_rmsnorm.py)
- [vllm/models/deepseek\_v32/amd/model.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v32/amd/model.py)
- [vllm/models/deepseek\_v32/amd/mtp.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v32/amd/mtp.py)
- [vllm/models/deepseek\_v32/nvidia/model.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v32/nvidia/model.py)
- [vllm/models/deepseek\_v32/nvidia/mtp.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v32/nvidia/mtp.py)
- [vllm/models/deepseek\_v4/amd/mega\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v4/amd/mega_moe.py)
- [vllm/models/deepseek\_v4/amd/model.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v4/amd/model.py)
- [vllm/models/deepseek\_v4/amd/mtp.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v4/amd/mtp.py)
- [vllm/models/deepseek\_v4/amd/rocm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v4/amd/rocm.py)
- [vllm/models/deepseek\_v4/amd/silu\_and\_mul\_mxfp8.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v4/amd/silu_and_mul_mxfp8.py)
- [vllm/models/deepseek\_v4/attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v4/attention.py)
- [vllm/models/deepseek\_v4/common/grouped\_wo\_a.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v4/common/grouped_wo_a.py)
- [vllm/models/deepseek\_v4/common/ops/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v4/common/ops/__init__.py)
- [vllm/models/deepseek\_v4/common/ops/cache\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v4/common/ops/cache_utils.py)
- [vllm/models/deepseek\_v4/common/ops/fused\_compress\_quant\_cache.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v4/common/ops/fused_compress_quant_cache.py)
- [vllm/models/deepseek\_v4/common/ops/fused\_indexer\_q.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v4/common/ops/fused_indexer_q.py)
- [vllm/models/deepseek\_v4/common/ops/fused\_inv\_rope\_fp8\_quant.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v4/common/ops/fused_inv_rope_fp8_quant.py)
- [vllm/models/deepseek\_v4/common/ops/fused\_mtp\_input\_rmsnorm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v4/common/ops/fused_mtp_input_rmsnorm.py)
- [vllm/models/deepseek\_v4/common/ops/save\_partial\_states.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v4/common/ops/save_partial_states.py)
- [vllm/models/deepseek\_v4/compressor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v4/compressor.py)
- [vllm/models/deepseek\_v4/nvidia/dspark.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v4/nvidia/dspark.py)
- [vllm/models/deepseek\_v4/nvidia/flashinfer\_sparse.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v4/nvidia/flashinfer_sparse.py)
- [vllm/models/deepseek\_v4/nvidia/flashmla.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v4/nvidia/flashmla.py)
- [vllm/models/deepseek\_v4/nvidia/model.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v4/nvidia/model.py)
- [vllm/models/deepseek\_v4/nvidia/mtp.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v4/nvidia/mtp.py)
- [vllm/models/deepseek\_v4/nvidia/ops/fused\_indexer\_q\_cutedsl.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v4/nvidia/ops/fused_indexer_q_cutedsl.py)
- [vllm/models/deepseek\_v4/nvidia/ops/o\_proj.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v4/nvidia/ops/o_proj.py)
- [vllm/models/deepseek\_v4/nvidia/ops/sparse\_attn\_compress\_cutedsl.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v4/nvidia/ops/sparse_attn_compress_cutedsl.py)
- [vllm/models/deepseek\_v4/sparse\_mla.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v4/sparse_mla.py)
- [vllm/models/deepseek\_v41/amd/mhc.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/amd/mhc.py)
- [vllm/models/deepseek\_v41/amd/model.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/amd/model.py)
- [vllm/models/deepseek\_v41/common/engram.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/common/engram.py)
- [vllm/models/deepseek\_v41/nvidia/dspark.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/nvidia/dspark.py)
- [vllm/models/deepseek\_v41/nvidia/model.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/nvidia/model.py)
- [vllm/models/deepseek\_v41/nvidia/ops/cute\_dsl/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/nvidia/ops/cute_dsl/__init__.py)
- [vllm/models/deepseek\_v41/nvidia/ops/cute\_dsl/all\_reduce\_mhc.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/nvidia/ops/cute_dsl/all_reduce_mhc.py)
- [vllm/models/deepseek\_v41/nvidia/ops/mega\_mhc.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/nvidia/ops/mega_mhc.py)
- [vllm/models/deepseek\_v41/nvidia/ops/mhc.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/nvidia/ops/mhc.py)
- [vllm/models/deepseek\_v41/nvidia/ops/mhc\_boundary.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/nvidia/ops/mhc_boundary.py)
- [vllm/models/dots3\_note/nvidia/model.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/dots3_note/nvidia/model.py)
- [vllm/models/kimi\_k3/nvidia/dspark\_mla.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/nvidia/dspark_mla.py)
- [vllm/utils/deep\_gemm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/utils/deep_gemm.py)
- [vllm/utils/math\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/utils/math_utils.py)
- [vllm/v1/attention/backends/mla/sparse\_indexer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/sparse_indexer.py)
- [vllm/v1/attention/backends/mla/sparse\_swa.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/sparse_swa.py)

## Purpose and Scope

This page details the implementation of the DeepSeek model family (DeepSeek-V2, V3.2, V4, and V4.1) within the vLLM codebase. It covers Multi-head Latent Attention (MLA) and sparse attention mechanisms, MoE routing layers (including MegaMoE), Multi-Token Prediction (MTP) speculative decoding, Engram n-gram hash gating, Manifold/Multi-head Hyper-Connection (MHC) operators, and platform-specific code paths separating NVIDIA (DeepGEMM, FlashMLA, FlashInfer) from AMD ROCm (AITER, FlyDSL, ROCm native kernels).

Sources: `[vllm/model_executor/models/deepseek_v2.py:1-186]`, `[vllm/models/deepseek_v4/attention.py:1-174]`, [vllm/models/deepseek\_v41/common/engram.py1-188](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/common/engram.py#L1-L188)

---

## 1. Multi-Head Latent Attention (MLA) and Sparse Attention Variants

DeepSeek replaces standard Multi-Head Attention (MHA) with Multi-head Latent Attention (MLA), compressing key and value states into low-rank joint latent vectors to drastically reduce KV cache memory footprint.

### Core Classes and Functions

- `DeepseekAttention`: Implements standard MHA used in early iterations or compatibility layers ([vllm/model\_executor/models/deepseek\_v2.py151-186](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/deepseek_v2.py#L151-L186)).
- `DeepseekV4Attention`: The abstract base class for DeepSeek-V4 MLA attention layers ([vllm/models/deepseek\_v4/attention.py137-174](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v4/attention.py#L137-L174)), handling projection matrices, KV compression via `DeepseekCompressor`, and attention metadata generation.
- `DeepseekSparseSWABackend` and `DeepseekV4SWACache`: Manage Sliding Window Attention (SWA) and sparse token indexers using compressed page blocks ([vllm/v1/attention/backends/mla/sparse\_swa.py76-179](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/sparse_swa.py#L76-L179)).

### Architecture Mapping Diagram

Sources: `[vllm/model_executor/models/deepseek_v2.py:1-186]`, `[vllm/models/deepseek_v4/attention.py:1-174]`, [vllm/v1/attention/backends/mla/sparse\_swa.py76-179](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/sparse_swa.py#L76-L179)

---

## 2. Mixture-of-Experts (MoE) and MegaMoE

DeepSeek models scale parameter count via fine-grained Mixture-of-Experts combined with shared experts. DeepSeek-V4 introduces MegaMoE layers optimized for high-throughput execution via Blackwell and Hopper native instruction paths.

### Key Implementations

- `DeepseekV4MLP`: Standard MLP or gate-up projection block supporting Sequence Parallelism ([vllm/models/deepseek\_v4/nvidia/model.py136-190](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v4/nvidia/model.py#L136-L190), [vllm/models/deepseek\_v4/amd/model.py150-195](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v4/amd/model.py#L150-L195)).
- `DeepseekV4MoE`: Routes tokens across routed experts using top-k scoring with bias corrections ([vllm/models/deepseek\_v41/nvidia/model.py147-197](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/nvidia/model.py#L147-L197)).
- `DeepGemmMegaMoEExperts`: Handles block-scaled FP8 MoE computations via DeepGEMM integration when running on supported NVIDIA device capabilities ([tests/models/test\_deepseek\_v4\_mega\_moe.py10-136](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/test_deepseek_v4_mega_moe.py#L10-L136)).

### MoE Forward Data Flow

```
![架构图/流程图 1](figures/fig_001.svg)
```

Sources: `[vllm/models/deepseek_v4/nvidia/model.py:1-190]`, `[vllm/models/deepseek_v41/nvidia/model.py:147-197]`, [tests/models/test\_deepseek\_v4\_mega\_moe.py10-136](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/test_deepseek_v4_mega_moe.py#L10-L136)

---

## 3. Multi-Token Prediction (MTP) and Speculative Decoding

DeepSeek-V3.2 and later models integrate Multi-Token Prediction (MTP) heads into the backbone architecture to facilitate draft-token generation during speculative decoding.

### Key Classes

- `DeepseekV32MultiTokenPredictorLayer`: Evaluates candidate draft tokens by combining embedding inputs and previous hidden states via `eh_proj`, followed by norm layers ([vllm/models/deepseek\_v32/nvidia/mtp.py59-167](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v32/nvidia/mtp.py#L59-L167)).
- `SharedHead`: Computes final output logits for the predicted token offset ([vllm/models/deepseek\_v32/nvidia/mtp.py87-89](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v32/nvidia/mtp.py#L87-L89)).

Sources: [vllm/models/deepseek\_v32/nvidia/mtp.py59-167](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v32/nvidia/mtp.py#L59-L167)

---

## 4. Engram and Manifold Hyper-Connection (MHC)

DeepSeek-V4.1 introduces advanced architectural features: **Engram** (n-gram hash lookups gated into the hyper-connection stream) and **MHC** (Manifold/Multi-head Hyper-Connection) operators.

### Implementation Details

- `Engram`: Maps chunked token histories via normalized compression maps (`build_compressed_token_map`) to perform parallel n-gram hash lookups ([vllm/models/deepseek\_v41/common/engram.py1-188](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/common/engram.py#L1-L188)).
- `MHCPreOp` / `MHCFusedPostPreOp`: Execute fused pre- and post-residual hyper-connection projections using TileLang or Triton kernels (`[vllm/models/deepseek_v41/nvidia/model.py:28-32]`, [vllm/models/deepseek\_v41/amd/model.py33-83](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/amd/model.py#L33-L83)).

Sources: `[vllm/models/deepseek_v41/common/engram.py:1-188]`, [vllm/models/deepseek\_v41/nvidia/model.py28-138](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/nvidia/model.py#L28-L138)

---

## 5. NVIDIA vs AMD Execution Paths

The DeepSeek codebase maintains distinct hardware-specific module trees for NVIDIA (`vllm/models/deepseek_v4/nvidia/`) and AMD ROCm (`vllm/models/deepseek_v4/amd/`).

### Hardware Dispatch Matrix

| Component | NVIDIA Path | AMD ROCm Path |
| --- | --- | --- |
| **Linear / GEMM** | DeepGEMM (`is_deep_gemm_supported`), TensorRT-LLM | AITER FlyDSL, Triton MXFP8 (`AiterFlyDSLMxfp8LinearKernel`) |
| **Attention / MLA** | `DeepseekV4FlashMLAAttention`, FlashInfer sparse | `DeepseekV4ROCMAiterMLAAttention`, ROCm Triton sparse |
| **MoE Backend** | `DeepGemmMegaMoEExperts` (SM90/SM100) | `rocm_aiter_fused_experts`, `DeepseekV4AiterMegaMoEExperts` |
| **Hyper-Connections** | TileLang MHC kernels (`mhc_pre_tilelang`) | ROCm stream overlaps (`MHCOverlapStream`) |

Sources: `[vllm/models/deepseek_v4/nvidia/model.py:1-134]`, `[vllm/models/deepseek_v4/amd/model.py:1-195]`, [vllm/models/deepseek\_v4/amd/rocm.py1-179](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v4/amd/rocm.py#L1-L179)
