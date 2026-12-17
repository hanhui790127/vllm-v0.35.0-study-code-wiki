# GPU Worker, Memory and KV Cache Allocation

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/3.2-gpu-worker-memory-and-kv-cache-allocation
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# GPU Worker, Memory and KV Cache Allocation

Relevant source files

- [csrc/hisparse\_kernels.cu](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/hisparse_kernels.cu)
- [docs/design/hisparse.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/hisparse.md?plain=1)
- [tests/distributed/test\_pp\_transport.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_pp_transport.py)
- [tests/entrypoints/openai/responses/test\_structured\_output.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/openai/responses/test_structured_output.py)
- [tests/models/language/pooling/test\_reward.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/language/pooling/test_reward.py)
- [tests/models/multimodal/generation/test\_memory\_leak.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/generation/test_memory_leak.py)
- [tests/utils\_/test\_mem\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/utils_/test_mem_utils.py)
- [tests/v1/attention/test\_flashinfer\_sparse\_mla\_sm120\_api.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_flashinfer_sparse_mla_sm120_api.py)
- [tests/v1/attention/test\_sparse\_mla\_kv\_cache\_layout.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_sparse_mla_kv_cache_layout.py)
- [tests/v1/core/test\_contiguous\_kv\_packing.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/core/test_contiguous_kv_packing.py)
- [tests/v1/core/test\_kv\_cache\_planning.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/core/test_kv_cache_planning.py)
- [tests/v1/engine/test\_init\_error\_messaging.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/engine/test_init_error_messaging.py)
- [tests/v1/kv\_connector/unit/test\_hisparse\_connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/test_hisparse_connector.py)
- [tests/v1/worker/test\_attn\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_attn_utils.py)
- [tests/v1/worker/test\_dsv4\_packed\_zeroer\_geometry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_dsv4_packed_zeroer_geometry.py)
- [tests/v1/worker/test\_extensible\_kv\_cache.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_extensible_kv_cache.py)
- [tests/v1/worker/test\_gpu\_draft\_lm\_head.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_draft_lm_head.py)
- [tests/v1/worker/test\_gpu\_worker.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_worker.py)
- [tests/v1/worker/test\_gpu\_worker\_weight\_transfer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_worker_weight_transfer.py)
- [tests/v1/worker/test\_kv\_block\_zeroer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_kv_block_zeroer.py)
- [tests/v1/worker/test\_kv\_cache\_allocation\_scope.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_kv_cache_allocation_scope.py)
- [tests/v1/worker/test\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_utils.py)
- [vllm/compilation/passes/fx\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/compilation/passes/fx_utils.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/hisparse/worker.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/hisparse/worker.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/lmcache\_integration/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/lmcache_integration/utils.py)
- [vllm/distributed/pp\_transport/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/pp_transport/__init__.py)
- [vllm/distributed/pp\_transport/copy\_engine.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/pp_transport/copy_engine.py)
- [vllm/distributed/pp\_transport/rocm\_sdma.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/pp_transport/rocm_sdma.py)
- [vllm/utils/hpc.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/utils/hpc.py)
- [vllm/utils/mem\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/utils/mem_utils.py)
- [vllm/v1/attention/backends/mla/flashinfer\_mla\_sparse\_sm120.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/flashinfer_mla_sparse_sm120.py)
- [vllm/v1/attention/backends/mla/index\_group.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/index_group.py)
- [vllm/v1/core/kv\_cache\_planning.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/kv_cache_planning.py)
- [vllm/v1/hisparse/binding.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/hisparse/binding.py)
- [vllm/v1/hisparse/layout.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/hisparse/layout.py)
- [vllm/v1/hisparse/runtime.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/hisparse/runtime.py)
- [vllm/v1/worker/extensible\_kv\_cache.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/extensible_kv_cache.py)
- [vllm/v1/worker/gpu/attn\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/attn_utils.py)
- [vllm/v1/worker/gpu/mm/encoder\_cache.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/mm/encoder_cache.py)
- [vllm/v1/worker/gpu/model\_states/mm\_pruning.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_states/mm_pruning.py)
- [vllm/v1/worker/gpu\_worker.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu_worker.py)
- [vllm/v1/worker/startup\_plan.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/startup_plan.py)
- [vllm/v1/worker/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/utils.py)

### Purpose and Scope

This page documents the worker-side execution architecture in vLLM V1, focusing on GPU worker initialization, memory profiling, KV cache planning, dynamic KV cache extension (`ExtensibleKVCache`), and weight loading/transfer protocols. The primary components reside in `vllm/v1/worker/gpu_worker.py`, `vllm/v1/worker/extensible_kv_cache.py`, and `vllm/v1/core/kv_cache_planning.py`.

Sources: [vllm/v1/worker/gpu\_worker.py1-150](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu_worker.py#L1-L150), [vllm/v1/worker/extensible\_kv\_cache.py1-50](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/extensible_kv_cache.py#L1-L50), [vllm/v1/core/kv\_cache\_planning.py1-55](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/kv_cache_planning.py#L1-L55)

---

## 1. GPU Worker Initialization and Lifecycle (`gpu_worker.py`)

The GPU worker orchestration is driven by the `Worker` class defined in `vllm/v1/worker/gpu_worker.py`. The worker manages device placement, tensor parallel and pipeline parallel communication groups, memory profiling, model loading, and graph capture.

During initialization, the worker validates device capabilities, requires Triton for model execution components, and sets up distributed environments:

- `gpu_worker.py` validates that Triton is active unless standalone CPU model runners are specified [tests/v1/worker/test\_gpu\_worker.py26-39](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_worker.py#L26-L39).
- Distributed coordination utilizes `init_distributed_environment` and `ensure_model_parallel_initialized` [vllm/v1/worker/gpu\_worker.py31-35](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu_worker.py#L31-L35).
- Weight transfer subsystems are initialized via `WeightTransferEngine` and `WeightTransferEngineFactory` [vllm/v1/worker/gpu\_worker.py70-73](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu_worker.py#L70-L73).

```
![架构图/流程图 1](figures/fig_001.svg)
```

Sources: `[vllm/v1/worker/gpu_worker.py:17-150]`, [tests/v1/worker/test\_gpu\_worker.py26-39](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_worker.py#L26-L39)

---

## 2. KV Cache Planning and Layout Resolution

KV cache structures are planned before backing allocation to determine physical block sizing, layer configuration bucketing, and residency roles (such as HiSparse or standard full attention).

- `get_kv_cache_layer_configs` inspects attention layers and queries each attention module for its configuration requirements [vllm/v1/worker/gpu/attn\_utils.py137-158](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/attn_utils.py#L137-L158).
- `_bucket_layers` greedily groups layers that share block tables, matching their manager policy, block size, and sharding configuration [vllm/v1/core/kv\_cache\_planning.py141-166](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/kv_cache_planning.py#L141-L166).
- `_check_enough_kv_cache_memory` validates that estimated peak memory usage fits within available device bounds, throwing a `ValueError` with troubleshooting hints if memory is exhausted [vllm/v1/core/kv\_cache\_planning.py99-140](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/kv_cache_planning.py#L99-L140).

Sources: `[vllm/v1/worker/gpu/attn_utils.py:137-158]`, [vllm/v1/core/kv\_cache\_planning.py99-166](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/kv_cache_planning.py#L99-L166)

---

## 3. Extensible KV Cache and Dynamic Backing Growth (`extensible_kv_cache.py`)

The extensible KV cache allows the KV cache backing allocation to grow after model warmup and initial profiling phases, avoiding premature out-of-memory errors while preserving captured CUDA graph validity.

- `ExtensibleKVCache` reserves address space for the maximum expected number of blocks (`kv_cache_config.num_blocks`) using `ExtensibleTensor`, committing sub-segments on demand [vllm/v1/worker/extensible\_kv\_cache.py77-134](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/extensible_kv_cache.py#L77-L134).
- Layout types (`KVCacheLayout.LBNHC`, `KVCacheLayout.BLNHC`) dictate whether segments are created per-layer (layer-outermost) or as a single unified allocation (block-outermost) [tests/v1/test\_extensible\_kv\_cache.py64-79](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/test_extensible_kv_cache.py#L64-L79).
- `commit()` increments the active block count without shifting base pointers, ensuring active PyTorch views and graph capture parameters remain valid [tests/v1/test\_extensible\_kv\_cache.py83-118](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/test_extensible_kv_cache.py#L83-L118).

```
![架构图/流程图 2](figures/fig_002.svg)
```

Sources: `[vllm/v1/worker/extensible_kv_cache.py:77-151]`, [tests/v1/test\_extensible\_kv\_cache.py64-118](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/test_extensible_kv_cache.py#L64-L118)

---

## 4. Memory Profiling Utilities and Margin Management

Memory management relies on profiling tools and headroom budgets to partition device memory between model weights, activations, compilation workspaces, and the KV cache.

- `memory_profiling` and `MemoryProfilingResult` capture device usage snapshots before and after execution phases [vllm/v1/worker/gpu\_worker.py108-113](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu_worker.py#L108-L113).
- `measure_kv_cache_bytes` calculates the safe KV cache allocation size considering current free memory, committed bytes, and headroom floors [tests/v1/test\_extensible\_kv\_cache.py168-185](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/test_extensible_kv_cache.py#L168-L185).
- Constants such as `KV_CACHE_MARGIN_FLOOR_BYTES`, `KV_CACHE_MARGIN_FRACTION`, and `KV_CACHE_NON_TORCH_RESERVE_BYTES` reserve unallocated headroom to absorb allocator fragmentation and transient activation spikes during prompt processing [vllm/v1/worker/extensible\_kv\_cache.py64-71](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/extensible_kv_cache.py#L64-L71).

Sources: `[vllm/v1/worker/gpu_worker.py:108-113]`, `[vllm/v1/worker/extensible_kv_cache.py:50-75]`, [tests/v1/test\_extensible\_kv\_cache.py168-185](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/test_extensible_kv_cache.py#L168-L185)

---

## 5. Weight Transfer on Worker

Model weights are loaded or updated on workers using pluggable loaders and transfer engines.

- `BaseModelLoader` and specialized loaders (e.g., `DefaultModelLoader`, `TensorizerLoader`) handle weight retrieval and tensor instantiation [vllm/v1/worker/gpu\_worker.py80-86](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu_worker.py#L80-L86).
- `WeightTransferEngine` and `WeightTransferEngineFactory` coordinate distributed weight synchronization across worker ranks via NCCL or IPC mechanisms [vllm/v1/worker/gpu\_worker.py70-73](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu_worker.py#L70-L73).
- During weight updates or cache adjustments, tensor validation utilities like `compute_tensor_digests` and `zero_weights` verify integrity across shards [vllm/v1/worker/gpu\_worker.py87-90](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu_worker.py#L87-L90).

Sources: [vllm/v1/worker/gpu\_worker.py70-90](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu_worker.py#L70-L90)
