# Attention Backends and Selection

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/4.1-attention-backends-and-selection
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Attention Backends and Selection

Relevant source files

- [benchmarks/kernels/benchmark\_rocm\_gqa\_verify.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/kernels/benchmark_rocm_gqa_verify.py)
- [cmake/external\_projects/vllm\_flash\_attn.cmake](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/external_projects/vllm_flash_attn.cmake)
- [docs/design/attention\_backends.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/attention_backends.md?plain=1)
- [tests/compile/passes/test\_rocm\_aiter\_qk\_norm\_rope\_kvcache\_fusion.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/compile/passes/test_rocm_aiter_qk_norm_rope_kvcache_fusion.py)
- [tests/compile/passes/test\_rope\_kvcache\_fusion.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/compile/passes/test_rope_kvcache_fusion.py)
- [tests/kernels/attention/test\_attention\_selector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_attention_selector.py)
- [tests/kernels/attention/test\_flash\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_flash_attn.py)
- [tests/kernels/attention/test\_flash\_attn\_interface.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_flash_attn_interface.py)
- [tests/kernels/attention/test\_rocm\_aiter\_fa.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_rocm_aiter_fa.py)
- [tests/kernels/attention/test\_rocm\_aiter\_unified\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_rocm_aiter_unified_attn.py)
- [tests/kernels/attention/test\_segmented\_attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_segmented_attention.py)
- [tests/kernels/attention/test\_triton\_unified\_attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_triton_unified_attention.py)
- [tests/kernels/attention/test\_use\_trtllm\_attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_use_trtllm_attention.py)
- [tests/kernels/quantization/test\_rocm\_fp8.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/quantization/test_rocm_fp8.py)
- [tests/models/quantization/test\_fp8.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/quantization/test_fp8.py)
- [tests/models/test\_muse\_spark\_rocm\_loading.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/test_muse_spark_rocm_loading.py)
- [tests/quantization/test\_per\_token\_kv\_cache.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/quantization/test_per_token_kv_cache.py)
- [tests/v1/attention/test\_attention\_backends.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_attention_backends.py)
- [tests/v1/attention/test\_flashinfer\_dcp\_spec\_reorder.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_flashinfer_dcp_spec_reorder.py)
- [tests/v1/attention/test\_flashinfer\_mla\_sparse\_sm90.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_flashinfer_mla_sparse_sm90.py)
- [tests/v1/attention/test\_mm\_prefix.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_mm_prefix.py)
- [tests/v1/attention/test\_rocm\_attention\_backends\_selection.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_rocm_attention_backends_selection.py)
- [tests/v1/attention/test\_rocm\_gqa\_verify.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_rocm_gqa_verify.py)
- [tests/v1/attention/test\_triton\_attn\_metadata\_builder.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_triton_attn_metadata_builder.py)
- [tests/v1/attention/test\_triton\_attn\_segments.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_triton_attn_segments.py)
- [tests/v1/attention/test\_trtllm\_attention\_integration.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_trtllm_attention_integration.py)
- [vllm/compilation/passes/fusion/qk\_norm\_rope\_kvcache\_fusion.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/compilation/passes/fusion/qk_norm_rope_kvcache_fusion.py)
- [vllm/compilation/passes/fusion/rope\_kvcache\_fusion.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/compilation/passes/fusion/rope_kvcache_fusion.py)
- [vllm/model\_executor/layers/quantization/kv\_cache.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/kv_cache.py)
- [vllm/model\_executor/warmup/rocm\_segmented\_attn\_autotune\_warmup.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/warmup/rocm_segmented_attn_autotune_warmup.py)
- [vllm/v1/attention/backend.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backend.py)
- [vllm/v1/attention/backends/composite.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/composite.py)
- [vllm/v1/attention/backends/fa\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/fa_utils.py)
- [vllm/v1/attention/backends/flash\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/flash_attn.py)
- [vllm/v1/attention/backends/flash\_attn\_diffkv.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/flash_attn_diffkv.py)
- [vllm/v1/attention/backends/flashinfer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/flashinfer.py)
- [vllm/v1/attention/backends/mla/flashinfer\_mla\_sparse\_sm90.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/flashinfer_mla_sparse_sm90.py)
- [vllm/v1/attention/backends/registry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/registry.py)
- [vllm/v1/attention/backends/rocm\_aiter\_fa.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/rocm_aiter_fa.py)
- [vllm/v1/attention/backends/rocm\_aiter\_unified\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/rocm_aiter_unified_attn.py)
- [vllm/v1/attention/backends/rocm\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/rocm_attn.py)
- [vllm/v1/attention/backends/rocm\_segmented\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/rocm_segmented_attn.py)
- [vllm/v1/attention/backends/triton\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/triton_attn.py)
- [vllm/v1/attention/backends/triton\_flash\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/triton_flash_attn.py)
- [vllm/v1/attention/backends/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/utils.py)
- [vllm/v1/attention/ops/flydsl\_kernels/gqa\_verify.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/ops/flydsl_kernels/gqa_verify.py)
- [vllm/v1/attention/ops/int4\_per\_token\_head.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/ops/int4_per_token_head.py)
- [vllm/v1/attention/ops/rocm\_gqa\_verify.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/ops/rocm_gqa_verify.py)
- [vllm/v1/attention/ops/segmented\_attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/ops/segmented_attention.py)
- [vllm/v1/attention/ops/segmented\_attention\_config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/ops/segmented_attention_config.py)
- [vllm/v1/attention/ops/triton\_attention\_helpers.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/ops/triton_attention_helpers.py)
- [vllm/v1/attention/ops/triton\_reshape\_and\_cache\_flash.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/ops/triton_reshape_and_cache_flash.py)
- [vllm/v1/attention/ops/triton\_unified\_attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/ops/triton_unified_attention.py)
- [vllm/vllm\_flash\_attn/flash\_attn\_interface.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/vllm_flash_attn/flash_attn_interface.py)

## Purpose and Scope

This page details the attention subsystem architecture in vLLM's V1 engine, focusing on the `AttentionBackend` abstract interface, concrete implementations (`FlashAttention`, `FlashInfer`, `Triton`, and composite backends), attention metadata builders, and the selector/registry framework that resolves and validates backends at runtime [vllm/v1/attention/backend.py57-106](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backend.py#L57-L106) [docs/design/attention\_backends.md1-125](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/attention_backends.md?plain=1#L1-L125)

---

## 1. The `AttentionBackend` Interface and Protocol

The attention abstraction layer decouples model layers from kernel-specific execution. The core contract is defined by `AttentionBackend`, which dictates supported dtypes, block sizes, head dimensions, and associated implementation and builder classes [vllm/v1/attention/backend.py57-106](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backend.py#L57-L106)

```
![架构图/流程图 1](figures/fig_001.svg)
```

*Sources: [vllm/v1/attention/backend.py57-166](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backend.py#L57-L166)*

Key classes and protocols in `vllm/v1/attention/backend.py`:

- `AttentionBackend`: Base abstract class managing capability queries (`supports_dtype`, `supports_block_size`, `supports_head_size`) [vllm/v1/attention/backend.py57-206](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backend.py#L57-L206)
- `AttentionType`: String enum (`decoder`, `encoder`, `encoder_only`, `encoder_decoder`) compatible with `torch.compile` [vllm/v1/attention/backend.py34-48](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backend.py#L34-L48)
- `AttentionMetadataBuilder`: Responsible for constructing step-dependent metadata tensors (block tables, slot mappings, sequence lengths) from `CommonAttentionMetadata`.

---

## 2. Concrete Attention Backends

### FlashAttention (`flash_attn.py`)

Supports FlashAttention versions 2, 3, and 4. On Blackwell and Hopper architectures, `FA4DenseAttentionKernel` utilizes JIT-compiled CuteDSL and `flash_attn_varlen_func` routines [vllm/v1/attention/backends/flash\_attn.py99-125](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/flash_attn.py#L99-L125) It handles standard causal masking, windowed attention, and logit soft-capping.

### FlashInfer (`flashinfer.py`)

Provides wrappers for batch decoding and prefill with paged KV caches, including `BatchPrefillWithPagedKVCacheWrapper`, `BatchDecodeWithPagedKVCacheWrapper`, and TensorRT-LLM decode/prefill integration paths (`trtllm_batch_decode_with_kv_cache`) [vllm/v1/attention/backends/flashinfer.py13-28](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/flashinfer.py#L13-L28) It also supports advanced modes such as NVFP4 KV cache page layouts and multimodal prefix ranges via `_native_mm_prefix` [vllm/v1/attention/backends/flashinfer.py127-151](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/flashinfer.py#L127-L151)

### Triton Attention (`triton_attn.py`)

A high-performance Triton-only attention backend implementing 2D and 3D launch grids, split-K softmax reduction, and per-token/per-head KV dequantization [vllm/v1/attention/backends/triton\_attn.py38-46](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/triton_attn.py#L38-L46)

### Composite Backends (`composite.py`)

For multimodal models requiring bidirectional image attention alongside causal text decoding (e.g., Gemma 4), vLLM instantiates composite backends like `TRITON_FLASH_ATTN` or `TRITON_FLASHINFER` [docs/design/attention\_backends.md59-106](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/attention_backends.md?plain=1#L59-L106) These delegate bidirectional prompt token blocks to Triton kernels while running causal text tokens through FlashAttention or FlashInfer.

```
![架构图/流程图 2](figures/fig_002.svg)
```

*Sources: [vllm/v1/attention/backends/flash\_attn.py3-125](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/flash_attn.py#L3-L125) [vllm/v1/attention/backends/flashinfer.py3-28](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/flashinfer.py#L3-L28) [vllm/v1/attention/backends/triton\_attn.py3-46](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/triton_attn.py#L3-L46) [docs/design/attention\_backends.md59-106](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/attention_backends.md?plain=1#L59-L106)*

---

## 3. Metadata Builders and Request State Management

Attention metadata builders marshal batch scheduling outputs into the tensor shapes required by underlying kernels.

For instance, `TritonAttentionMetadataBuilder` initializes scaling factors, 3D query thresholds (`seq_threshold_3D`), and parallel softmax segment buffers [vllm/v1/attention/backends/triton\_attn.py96-150](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/triton_attn.py#L96-L150) For multimodal prefix language models, helper functions such as `fill_mm_prefix_query_ranges` map token positions to bidirectional attention intervals without materializing dense masks [vllm/v1/attention/backends/utils.py139-168](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/utils.py#L139-L168)

```
![架构图/流程图 3](figures/fig_003.svg)
```

*Sources: [vllm/v1/attention/backend.py57-106](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backend.py#L57-L106) [vllm/v1/attention/backends/triton\_attn.py63-95](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/triton_attn.py#L63-L95)*

---

## 4. Selector and Registry Mechanism

When no attention backend is explicitly requested via `--attention-backend` or `AttentionConfig`, vLLM evaluates available backends against the hardware compute capability, model data type, KV cache quantization mode, and head size in priority order [docs/design/attention\_backends.md125-134](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/attention_backends.md?plain=1#L125-L134)

1. **Validation**: Each backend checks capability constraints (e.g., `supports_head_size()`, `supports_dtype()`) [vllm/v1/attention/backend.py113-134](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backend.py#L113-L134)
2. **Selection**: The first compatible backend in the registry priority list is chosen [docs/design/attention\_backends.md125-134](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/attention_backends.md?plain=1#L125-L134)
3. **Manual Override**: Explicitly setting `--attention-backend FLASH_ATTN` bypasses automatic discovery and raises an incompatibility `ValueError` if hardware requirements are unmet [docs/design/attention\_backends.md108-124](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/attention_backends.md?plain=1#L108-L124)

---

## 5. FlexAttention and Alternative Backends

vLLM integrates PyTorch's `flex_attention` (`vllm/v1/attention/backends/flex_attention.py`) for experimental block-mask research and testing [tests/v1/attention/test\_attention\_backends.py11-59](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_attention_backends.py#L11-L59) Additionally, ROCm platforms utilize specialized Aiter backends such as `RocmAiterUnifiedAttentionBackend` (`vllm/v1/attention/backends/rocm_aiter_unified_attn.py`) which route paged attention blocks through optimized ROCm Triton and custom C++ kernels [vllm/v1/attention/backends/rocm\_aiter\_unified\_attn.py68-125](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/rocm_aiter_unified_attn.py#L68-L125)

Sources: [tests/v1/attention/test\_attention\_backends.py11-59](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_attention_backends.py#L11-L59) [vllm/v1/attention/backends/rocm\_aiter\_unified\_attn.py68-125](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/rocm_aiter_unified_attn.py#L68-L125)
