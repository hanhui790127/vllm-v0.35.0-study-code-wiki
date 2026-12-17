# Model Loading and Weight Management

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/5.4-model-loading-and-weight-management
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Model Loading and Weight Management

Relevant source files

- [docs/features/preload.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/preload.md?plain=1)
- [examples/rl/rlhf\_sharded\_rdt\_small\_ep.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/rl/rlhf_sharded_rdt_small_ep.py)
- [tests/distributed/test\_sharded\_rdt\_plan.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_sharded_rdt_plan.py)
- [tests/distributed/test\_sharded\_rdt\_producer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_sharded_rdt_producer.py)
- [tests/distributed/test\_sharded\_rdt\_trainer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_sharded_rdt_trainer.py)
- [tests/kernels/mamba/test\_short\_conv\_checkpoint.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/mamba/test_short_conv_checkpoint.py)
- [tests/model\_executor/model\_loader/instanttensor\_loader/test\_weight\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/model_loader/instanttensor_loader/test_weight_utils.py)
- [tests/model\_executor/model\_loader/test\_filter\_duplicate\_safetensors.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/model_loader/test_filter_duplicate_safetensors.py)
- [tests/model\_executor/model\_loader/test\_gpt\_oss\_weight\_loading.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/model_loader/test_gpt_oss_weight_loading.py)
- [tests/model\_executor/model\_loader/test\_modelexpress\_loader.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/model_loader/test_modelexpress_loader.py)
- [tests/model\_executor/model\_loader/test\_registry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/model_loader/test_registry.py)
- [tests/model\_executor/model\_loader/test\_reload.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/model_loader/test_reload.py)
- [tests/model\_executor/model\_loader/test\_weight\_cache.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/model_loader/test_weight_cache.py)
- [tests/model\_executor/test\_weight\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/test_weight_utils.py)
- [tests/models/qwen4\_exp/test\_ple.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/qwen4_exp/test_ple.py)
- [vllm/config/load.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/load.py)
- [vllm/distributed/weight\_transfer/sharded\_rdt\_common.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/sharded_rdt_common.py)
- [vllm/distributed/weight\_transfer/sharded\_rdt\_engine.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/sharded_rdt_engine.py)
- [vllm/distributed/weight\_transfer/sharded\_rdt\_trainer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/sharded_rdt_trainer.py)
- [vllm/entrypoints/cli/preload.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/cli/preload.py)
- [vllm/model\_executor/model\_loader/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/__init__.py)
- [vllm/model\_executor/model\_loader/default\_loader.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/default_loader.py)
- [vllm/model\_executor/model\_loader/dummy\_loader.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/dummy_loader.py)
- [vllm/model\_executor/model\_loader/modelexpress\_loader.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/modelexpress_loader.py)
- [vllm/model\_executor/model\_loader/reload/inplace.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/reload/inplace.py)
- [vllm/model\_executor/model\_loader/reload/layerwise.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/reload/layerwise.py)
- [vllm/model\_executor/model\_loader/reload/meta.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/reload/meta.py)
- [vllm/model\_executor/model\_loader/reload/types.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/reload/types.py)
- [vllm/model\_executor/model\_loader/reload/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/reload/utils.py)
- [vllm/model\_executor/model\_loader/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/utils.py)
- [vllm/model\_executor/model\_loader/weight\_cache/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/weight_cache/__init__.py)
- [vllm/model\_executor/model\_loader/weight\_cache/daemon.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/weight_cache/daemon.py)
- [vllm/model\_executor/model\_loader/weight\_cache/ipc\_backends/base.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/weight_cache/ipc_backends/base.py)
- [vllm/model\_executor/model\_loader/weight\_cache/ipc\_backends/memfd\_storage.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/weight_cache/ipc_backends/memfd_storage.py)
- [vllm/model\_executor/model\_loader/weight\_cache/ipc\_backends/torch\_ipc.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/weight_cache/ipc_backends/torch_ipc.py)
- [vllm/model\_executor/model\_loader/weight\_cache/ipc\_backends/vmm\_ipc.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/weight_cache/ipc_backends/vmm_ipc.py)
- [vllm/model\_executor/model\_loader/weight\_cache/ipc\_loader.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/weight_cache/ipc_loader.py)
- [vllm/model\_executor/model\_loader/weight\_cache/protocol.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/weight_cache/protocol.py)
- [vllm/model\_executor/model\_loader/weight\_cache/transport.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/weight_cache/transport.py)
- [vllm/model\_executor/model\_loader/weight\_cache/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/weight_cache/utils.py)
- [vllm/model\_executor/model\_loader/weight\_cache/weight\_seed/loader.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/weight_cache/weight_seed/loader.py)
- [vllm/model\_executor/model\_loader/weight\_cache/weight\_seed/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/weight_cache/weight_seed/utils.py)
- [vllm/model\_executor/model\_loader/weight\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/weight_utils.py)
- [vllm/model\_executor/models/gpt\_oss.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/gpt_oss.py)
- [vllm/models/qwen4\_exp/amd/ple\_layer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/amd/ple_layer.py)
- [vllm/models/qwen4\_exp/common/ngram\_embedding.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/common/ngram_embedding.py)
- [vllm/models/qwen4\_exp/common/ple.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/common/ple.py)
- [vllm/models/qwen4\_exp/nvidia/ngram\_embedding.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/nvidia/ngram_embedding.py)
- [vllm/models/qwen4\_exp/nvidia/ple\_layer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/nvidia/ple_layer.py)
- [vllm/v1/attention/backends/short\_conv\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/short_conv_attn.py)

## Purpose and Scope

This page covers vLLM's model loading architecture, serialization utilities, weight cache daemons for fast IPC preloading, layerwise/inplace weight reloading mechanisms, and weight tying. These subsystems control how checkpoint tensors are fetched from disk, transformed for tensor/pipeline/expert parallelism, mapped via zero-copy GPU inter-process communication, or updated dynamically during runtime.

---

## 1. Model Loaders (`BaseModelLoader` and Implementations)

vLLM abstracts model weight initialization behind the `BaseModelLoader` interface (`vllm/model_executor/model_loader/base_loader.py`), allowing various strategies for loading weights into memory.

- **`DefaultModelLoader`** (`vllm/model_executor/model_loader/default_loader.py`): The primary loader for standard checkpoints (`.safetensors`, PyTorch `.pt`, weight indices). It supports multi-threaded loading and sharding [vllm/model\_executor/model\_loader/default\_loader.py:58-63].
- **`DummyModelLoader`** (`vllm/model_executor/model_loader/dummy_loader.py`): Initializes models using random or empty weights, heavily utilized during memory profiling, warmups, and testing.
- **`IpcModelLoader`** (`vllm/model_executor/model_loader/weight_cache/ipc_loader.py`): Implements zero-copy weight mapping by connecting to a running weight cache daemon over a Unix domain socket [vllm/model\_executor/model\_loader/weight\_cache/ipc\_loader.py:66-89].
- **`ModelExpressLoader`**: Optimized loader for high-speed custom model express formats.

```
![架构图/流程图 1](figures/fig_001.svg)
```

*Sources: `vllm/model_executor/model_loader/base_loader.py`, `vllm/model_executor/model_loader/default_loader.py`, `vllm/model_executor/model_loader/dummy_loader.py`, `vllm/model_executor/model_loader/ipc_loader.py`, `vllm/model_executor/model_loader/modelexpress_loader.py`*

---

## 2. Weight Utilities and Serialization (`weight_utils.py`)

The `weight_utils` module (`vllm/model_executor/model_loader/weight_utils.py`) manages downloading files via HuggingFace or ModelScope, parsing sharded index files (`SAFE_WEIGHTS_INDEX_NAME`), shuffling weights [vllm/model\_executor/model\_loader/weight\_utils.py:125-132], and applying checkpoint patches (`checkpoint_weight_patch.py`). It exposes iterators for safetensors files and handles model-specific parameter mapping during loading.

Sources: `vllm/model_executor/model_loader/weight_utils.py`

---

## 3. Weight Cache Daemon and IPC Preload (`weight_cache/`)

To bypass slow disk reads and costly model quantization steps during engine cold starts, vLLM provides a preload daemon (`vllm/model_executor/model_loader/weight_cache/daemon.py`).

### Architecture and Data Flow

1. **`vllm preload`** CLI command [vllm/entrypoints/cli/preload.py:174-197] instantiates a **`WeightCacheDaemon`** per GPU.
2. The daemon loads, post-processes, and warms up the model weights locally [docs/features/preload.md:37-41].
3. It exports memory allocations via a sharing backend (`torch_ipc` or `vmm_ipc`) over a Unix domain socket [docs/features/preload.md:55-62].
4. Restarting engines configure `--load-format ipc_cache`, connect to the daemon, and map the weight tensors zero-copy [docs/features/preload.md:3-11].

```
![架构图/流程图 2](figures/fig_002.svg)
```

*Sources: `vllm/entrypoints/cli/preload.py`, `vllm/model_executor/model_loader/weight_cache/daemon.py`, `vllm/model_executor/model_loader/weight_cache/ipc_loader.py`, `docs/features/preload.md`*

Sources: `vllm/model_executor/model_loader/weight_cache/daemon.py`, `vllm/model_executor/model_loader/weight_cache/ipc_loader.py`, `vllm/model_executor/model_loader/weight_cache/protocol.py`, `vllm/entrypoints/cli/preload.py`, `docs/features/preload.md`

---

## 4. Inplace and Layerwise Reload (`reload/`)

vLLM supports dynamic parameter updates and layerwise loading to minimize peak memory pressure during reloads or LoRA adapter swaps.

- **Layerwise Reload** (`vllm/model_executor/model_loader/reload/layerwise.py`): Uses `initialize_layerwise_reload` and `finalize_layerwise_reload` to defer processing and parameter allocation until specific checkpoint layers are streamed in [tests/model\_executor/model\_loader/test\_reload.py:60-75].
- **Inplace Reload** (`vllm/model_executor/model_loader/reload/inplace.py`): `reload_weights` replaces tensor data directly within existing module parameters.
- **Meta-Device Utilities** (`vllm/model_executor/model_loader/reload/meta.py`): Manages allocation flags and tensor materialization from the PyTorch meta device (`capture_layer_to_meta`, `materialize_layer`) [tests/model\_executor/model\_loader/test\_reload.py:39-46].

Sources: `vllm/model_executor/model_loader/reload/layerwise.py`, `vllm/model_executor/model_loader/reload/inplace.py`, `vllm/model_executor/model_loader/reload/meta.py`, `tests/model_executor/model_loader/test_reload.py`

---

## 5. Weight Tying (`weight_tying.py`)

Word embedding weight tying (`vllm/model_executor/model_loader/weight_tying.py`) ensures that input token embeddings and output language model head weights (`lm_head`) share the same underlying storage parameter when specified by the model configuration (`tie_word_embeddings = True`). `maybe_retie_word_embeddings` checks and re-establishes parameter sharing after weight loading and post-processing [vllm/model\_executor/model\_loader/utils.py:165].

Sources: `vllm/model_executor/model_loader/weight_tying.py`, `vllm/model_executor/model_loader/utils.py`
