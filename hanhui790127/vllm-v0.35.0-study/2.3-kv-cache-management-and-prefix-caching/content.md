# KV Cache Management and Prefix Caching

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/2.3-kv-cache-management-and-prefix-caching
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# KV Cache Management and Prefix Caching

Relevant source files

- [csrc/hisparse\_kernels.cu](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/hisparse_kernels.cu)
- [docs/design/hisparse.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/hisparse.md?plain=1)
- [docs/features/automatic\_prefix\_caching.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/automatic_prefix_caching.md?plain=1)
- [docs/mkdocs/gen\_files/generate\_metrics.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/mkdocs/gen_files/generate_metrics.py)
- [docs/usage/metrics.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/usage/metrics.md?plain=1)
- [tests/v1/attention/test\_flashinfer\_sparse\_mla\_sm120\_api.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_flashinfer_sparse_mla_sm120_api.py)
- [tests/v1/core/prefix\_cache/test\_partial\_prefix\_cache\_hits.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/core/prefix_cache/test_partial_prefix_cache_hits.py)
- [tests/v1/core/test\_kv\_cache\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/core/test_kv_cache_utils.py)
- [tests/v1/core/test\_mamba\_align\_chunk\_split.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/core/test_mamba_align_chunk_split.py)
- [tests/v1/core/test\_prefix\_caching.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/core/test_prefix_caching.py)
- [tests/v1/core/test\_single\_type\_kv\_cache\_manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/core/test_single_type_kv_cache_manager.py)
- [tests/v1/kv\_connector/unit/test\_hisparse\_connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/test_hisparse_connector.py)
- [tests/v1/kv\_connector/unit/test\_hisparse\_stats.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/test_hisparse_stats.py)
- [tests/v1/worker/test\_attn\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_attn_utils.py)
- [tests/v1/worker/test\_kv\_block\_zeroer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_kv_block_zeroer.py)
- [tests/v1/worker/test\_kv\_cache\_allocation\_scope.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_kv_cache_allocation_scope.py)
- [tests/v1/worker/test\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_utils.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/hisparse/connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/hisparse/connector.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/hisparse/stats.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/hisparse/stats.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/hisparse/worker.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/hisparse/worker.py)
- [vllm/v1/attention/backends/mla/flashinfer\_mla\_sparse\_sm120.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/flashinfer_mla_sparse_sm120.py)
- [vllm/v1/attention/backends/mla/index\_group.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/index_group.py)
- [vllm/v1/core/block\_pool.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/block_pool.py)
- [vllm/v1/core/kv\_cache\_coordinator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/kv_cache_coordinator.py)
- [vllm/v1/core/kv\_cache\_manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/kv_cache_manager.py)
- [vllm/v1/core/kv\_cache\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/kv_cache_utils.py)
- [vllm/v1/core/single\_type\_kv\_cache\_manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/single_type_kv_cache_manager.py)
- [vllm/v1/hisparse/binding.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/hisparse/binding.py)
- [vllm/v1/hisparse/coordinator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/hisparse/coordinator.py)
- [vllm/v1/hisparse/runtime.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/hisparse/runtime.py)
- [vllm/v1/hisparse/types.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/hisparse/types.py)
- [vllm/v1/kv\_cache\_interface.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_cache_interface.py)
- [vllm/v1/worker/gpu/attn\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/attn_utils.py)
- [vllm/v1/worker/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/utils.py)

## Purpose and Scope

This document details the KV cache management and automatic prefix caching (APC) architecture in the vLLM V1 engine. It covers physical memory pool allocation (`BlockPool`), coordination across heterogeneous attention layers (`KVCacheCoordinator`), single-type memory managers (`SingleTypeKVCacheManager` subclasses), automatic prefix caching with block hashing, and hierarchical sparse caching (`HiSparse`) tiering.

Sources: `vllm/v1/core/kv_cache_manager.py:1-178()`, `vllm/v1/core/kv_cache_coordinator.py:83-145()`

---

## 1. BlockPool and Block Hashing Architecture

The `BlockPool` manages physical device KV cache blocks (`KVCacheBlock`), tracks reference counts, handles deferred frees, and maintains the automatic prefix caching index (`BlockHashToBlockMap`).

### Physical Block Representation and Free Queues

Blocks are indexed from `0` to `num_gpu_blocks - 1`. `KVCacheBlock` tracks its reference count (`ref_cnt`), pool reference (`pool`), and block hash metadata (`block_hash`, `block_hash_num_tokens`) [vllm/v1/core/kv\_cache\_utils.py160-178](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/kv_cache_utils.py#L160-L178) Free blocks are organized into doubly linked lists (`FreeKVCacheBlockQueue`) to ensure $O(1)$ allocation and recycling.

### Block Hashing and Prefix Caching Keys

To support automatic prefix caching across requests, blocks containing filled token slots are hashed.

- `BlockHash` is a distinct `NewType` over `bytes` to prevent misuse [vllm/v1/core/kv\_cache\_utils.py42-45](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/kv_cache_utils.py#L42-L45)
- `BlockHashWithGroupId` packs a `BlockHash` and a 4-bit big-endian group identifier into a single compact byte string [vllm/v1/core/kv\_cache\_utils.py47-68](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/kv_cache_utils.py#L47-L68)
- `NONE_HASH` serves as the initial seed hash for the first block of any prompt prefix sequence, initialized via `init_none_hash` [vllm/v1/core/kv\_cache\_utils.py88-156](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/kv_cache_utils.py#L88-L156)

Sources: `vllm/v1/core/kv_cache_utils.py:42-178()`, `tests/v1/core/test_kv_cache_utils.py:54-80()`

---

## 2. KVCacheManager and Coordinators

The V1 engine abstracts multi-layer KV cache topologies through a hybrid coordinator pattern (`KVCacheCoordinator` and `HybridKVCacheCoordinator`) that dispatches operations to specialized single-type managers.

### Coordinator Architecture

`KVCacheCoordinator` owns the global `BlockPool` and instantiates a tuple of `SingleTypeKVCacheManager` instances—one for each distinct attention or state group in the model [vllm/v1/core/kv\_cache\_coordinator.py83-133](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/kv_cache_coordinator.py#L83-L133) It enforces scheduler block size alignment, ensuring that the scheduling granularity is a multiple of the hash block size and all group block sizes [vllm/v1/core/kv\_cache\_coordinator.py104-107](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/kv_cache_coordinator.py#L104-L107)

Sources: `vllm/v1/core/kv_cache_coordinator.py:83-133()`, `vllm/v1/core/kv_cache_manager.py:132-176()`

---

## 3. Single-Type KV Cache Managers

Different layer types (Full Attention, Sliding Window, Mamba State, Cross-Attention) manage their block tables and prefix caching rules via subclasses of `SingleTypeKVCacheManager`.

| Manager Class | Target Layer Spec | Prefix Caching Support | Special Behavior |
| --- | --- | --- | --- |
| `FullAttentionManager` | `AttentionSpec` | Yes (Dense) | Dense block hashing at block boundaries. |
| `SlidingWindowManager` | `AttentionSpec` (sliding window) | Yes (Sparse/Retained) | Trims blocks outside the sliding window reach. |
| `MambaManager` | `MambaSpec` | Yes (With Checkpoints) | Manages linear attention recurrence states and prefill checkpoints. |
| `CrossAttentionManager` | `AttentionSpec` (cross-attn) | No | Allocates encoder KV blocks keyed on prompt lengths. |

Sources: `vllm/v1/core/single_type_kv_cache_manager.py:48-184()`, `vllm/v1/core/kv_cache_coordinator.py:14-20()`

---

## 4. Automatic Prefix Caching (APC) and Partial Hits

Automatic prefix caching accelerates prefill phases by matching computed block hashes against the global `BlockPool` index.

### Fine-Grained Partial Prefix Hits

For hybrid architectures (such as Full Attention combined with Mamba recurrence states), prefix hits can occur at boundaries finer than a full block. `Scheduler._get_local_prefix_cache_hit` evaluates whether connectors support divergent local hybrid hits (`supports_divergent_local_hybrid_hits`), invoking `get_computed_blocks_for_connector` to fetch per-group block allocations [tests/v1/core/prefix\_cache/test\_partial\_prefix\_cache\_hits.py48-86](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/core/prefix_cache/test_partial_prefix_cache_hits.py#L48-L86) When a partial hit occurs, Copy-on-Write (CoW) semantics duplicate or fork modified prefix blocks while sharing immutable historical segments.

Sources: `tests/v1/core/prefix_cache/test_partial_prefix_cache_hits.py:48-86()`, `vllm/v1/core/kv_cache_coordinator.py:86-103()`

---

## 5. HiSparse Tiering and Advanced Layouts

HiSparse introduces hierarchical sparse caching tiering to support ultra-long context models (such as DeepSeek MLA variants and Kimi K3) by dividing KV states across resident, hot, and source tiers.

### HiSparse Tier Components

- `HiSparseSourceManager`: Manages source KV caches on host or offloaded storage.
- `HiSparseResidentManager`: Manages resident sparse page specifications (`HiSparsePageSpec`) [tests/v1/core/test\_kv\_cache\_utils.py121-135](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/core/test_kv_cache_utils.py#L121-L135)
- `HiSparseHotManager`: Manages active hot buffer pages on device with per-request block budgeting [tests/v1/core/test\_kv\_cache\_utils.py136-140](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/core/test_kv_cache_utils.py#L136-L140)
- `HiSparseCoordinator`: Orchestrates page transfers (`SparseKVPageTransfer`) and offload commands (`SparseKVOffloadCommand`) between device memory and host/resident tiers [tests/v1/core/test\_prefix\_caching.py30-34](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/core/test_prefix_caching.py#L30-L34)

```
![架构图/流程图 1](figures/fig_001.svg)
```

Sources: `tests/v1/core/test_prefix_caching.py:30-34()`, `tests/v1/core/test_kv_cache_utils.py:109-142()`, `vllm/v1/hisparse/coordinator.py`
