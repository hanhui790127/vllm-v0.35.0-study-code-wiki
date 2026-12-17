# LoRA Support

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/6.5-lora-support
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# LoRA Support

Relevant source files

- [docs/features/lora.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/lora.md?plain=1)
- [examples/features/tensorize\_vllm\_model.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/features/tensorize_vllm_model.py)
- [rust/proto/control.proto](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/proto/control.proto)
- [rust/proto/inference.proto](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/proto/inference.proto)
- [rust/src/engine-core-client/src/protocol/lora.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/engine-core-client/src/protocol/lora.rs)
- [rust/src/server/src/grpc/control.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/server/src/grpc/control.rs)
- [rust/src/server/src/grpc/convert.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/server/src/grpc/convert.rs)
- [rust/src/server/src/grpc/inference.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/server/src/grpc/inference.rs)
- [rust/src/server/src/grpc/tests.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/server/src/grpc/tests.rs)
- [rust/src/server/src/lora.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/server/src/lora.rs)
- [rust/src/server/src/routes/lora.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/server/src/routes/lora.rs)
- [tests/config/test\_config\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/config/test_config_utils.py)
- [tests/lora/test\_llama\_tp.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/lora/test_llama_tp.py)
- [tests/lora/test\_lora\_checkpoints.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/lora/test_lora_checkpoints.py)
- [tests/lora/test\_lora\_functions.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/lora/test_lora_functions.py)
- [tests/lora/test\_lora\_manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/lora/test_lora_manager.py)
- [tests/lora/test\_moe\_lora\_ep\_load.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/lora/test_moe_lora_ep_load.py)
- [tests/lora/test\_qwen35\_densemodel\_lora.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/lora/test_qwen35_densemodel_lora.py)
- [tests/lora/test\_qwen3\_with\_multi\_loras.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/lora/test_qwen3_with_multi_loras.py)
- [tests/lora/test\_sequence\_classification.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/lora/test_sequence_classification.py)
- [tests/lora/test\_whisper.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/lora/test_whisper.py)
- [tests/model\_executor/model\_loader/tensorizer\_loader/test\_tensorizer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/model_loader/tensorizer_loader/test_tensorizer.py)
- [tests/v1/sample/test\_masked\_token\_ids.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/sample/test_masked_token_ids.py)
- [tests/v1/worker/test\_gpu\_input\_batch\_v2.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_input_batch_v2.py)
- [tests/v1/worker/test\_mrv2\_lmhead\_lora.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_mrv2_lmhead_lora.py)
- [vllm/config/cache.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/cache.py)
- [vllm/config/lora.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/lora.py)
- [vllm/lora/layers/classifier.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/lora/layers/classifier.py)
- [vllm/lora/layers/fused\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/lora/layers/fused_moe.py)
- [vllm/lora/lora\_model.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/lora/lora_model.py)
- [vllm/lora/model\_manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/lora/model_manager.py)
- [vllm/lora/request.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/lora/request.py)
- [vllm/lora/worker\_manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/lora/worker_manager.py)
- [vllm/model\_executor/model\_loader/tensorizer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/tensorizer.py)
- [vllm/v1/worker/cpu/ec\_connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/cpu/ec_connector.py)
- [vllm/v1/worker/cpu/standalone\_model\_runner.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/cpu/standalone_model_runner.py)
- [vllm/v1/worker/gpu/lora\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/lora_utils.py)
- [vllm/v1/worker/lora\_model\_runner\_mixin.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/lora_model_runner_mixin.py)

## Purpose and Scope

This section details the Low-Rank Adaptation (LoRA) subsystem within vLLM v0.35.0, covering the runtime control plane, adapter weight management, multi-adapter worker orchestration, specialized neural network layers (including Fused MoE LoRA variants), Punica GPU aggregation kernels, and dynamic update protocols across both the Python engine core and the Rust front-end serving stack.

---

## 1. LoRA Control Plane and Adapter Lifecycle

Dynamic loading and unloading of LoRA adapters are mediated by the Rust front-end control layer [rust/src/server/src/lora.rs146-157](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/server/src/lora.rs#L146-L157) and executed via gRPC control services [rust/src/server/src/grpc/control.rs25-38](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/server/src/grpc/control.rs#L25-L38) The `LoraManager` structure tracks loaded adapters in an index map, allocating monotonic integer IDs (`lora_int_id`) for each adapter [rust/src/server/src/lora.rs146-152](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/server/src/lora.rs#L146-L152)

When a generation request arrives with a target `lora_name`, the `InferenceServiceImpl` resolves the model and retrieves a `LoraRequest` object [rust/src/server/src/grpc/inference.rs143-153](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/server/src/grpc/inference.rs#L143-L153) which is subsequently passed down to the engine core.

```
![架构图/流程图 1](figures/fig_001.svg)
```

*Diagram 1: Control plane request routing from gRPC client to the engine core.*

Sources: [rust/src/server/src/grpc/control.rs25-38](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/server/src/grpc/control.rs#L25-L38) [rust/src/server/src/grpc/inference.rs143-153](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/server/src/grpc/inference.rs#L143-L153) [rust/src/server/src/lora.rs146-157](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/server/src/lora.rs#L146-L157)

---

## 2. LoRA Model Manager and Worker Manager

In the Python worker execution space, `LoRAModelManager` coordinates adapter weights across model layers [vllm/lora/model\_manager.py76-88](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/lora/model_manager.py#L76-L88) It maintains two cache tiers implemented via `AdapterLRUCache`: `_registered_adapters` (storing weights loaded into host or device memory up to `max_cpu_loras`) and `_active_adapters` (tracking adapters currently active within the execution slot allocation `lora_slots`) [vllm/lora/model\_manager.py114-119](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/lora/model_manager.py#L114-L119)

```
![架构图/流程图 2](figures/fig_002.svg)
```

*Diagram 2: Worker-side model manager adapter tracking and invocation flow.*

`WorkerLoRAManager` wraps worker processes to apply batch-level adapter mappings before kernel execution [vllm/lora/worker\_manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/lora/worker_manager.py) It manages memory transfers between CPU storage and GPU execution slots.

Sources: [vllm/lora/model\_manager.py65-120](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/lora/model_manager.py#L65-L120) [vllm/lora/worker\_manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/lora/worker_manager.py)

---

## 3. LoRA Layers and Punica Wrappers

Base layers that support adaptation inherit from `BaseLayerWithLoRA` [vllm/lora/layers/base.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/lora/layers/base.py) During a forward pass, linear layers delegate batched low-rank updates to `PunicaWrapperBase` implementations [vllm/lora/punica\_wrapper.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/lora/punica_wrapper.py)

The Punica wrapper optimizes multi-adapter execution by batching GEMM operations across different rank matrices ($A$ and $B$) corresponding to distinct sequences in the same batch, avoiding sequential kernel launches per adapter.

Sources: [vllm/lora/layers/base.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/lora/layers/base.py) [vllm/lora/punica\_wrapper.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/lora/punica_wrapper.py)

---

## 4. Fused Mixture-of-Experts (MoE) LoRA Integration

For Mixture-of-Experts models, `FusedMoEWithLoRA` replaces standard MoE execution runners to support expert-level or shared-outer LoRA weights [vllm/lora/layers/fused\_moe.py32-45](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/lora/layers/fused_moe.py#L32-L45)

```
```
class FusedMoEWithLoRA(BaseLayerWithLoRA):



def __init__(self, base_layer: MoERunner) -> None:



super().__init__()



self.base_layer = base_layer



self.moe_config = base_layer.moe_config



...
```
```

*Code reference for FusedMoEWithLoRA initialization.* [vllm/lora/layers/fused\_moe.py32-38](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/lora/layers/fused_moe.py#L32-L38)

Key architectural features include:

- **2D and 3D MoE Formats**: Controlled via `enable_mixed_moe_lora_format` and `enable_moe_shared_loras` flags in `LoRAConfig` [vllm/config/lora.py91-103](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/lora.py#L91-L103)
- **Dual Stream Execution**: Overlaps base expert GEMMs with LoRA computations via auxiliary CUDA streams when `VLLM_LORA_ENABLE_DUAL_STREAM` is active [vllm/lora/layers/fused\_moe.py54-56](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/lora/layers/fused_moe.py#L54-L56)
- **Expert Parallelism (EP) Integration**: Shards adapter weights across expert parallel ranks while maintaining correct slice indexing [vllm/lora/layers/fused\_moe.py46-51](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/lora/layers/fused_moe.py#L46-L51)

Sources: [vllm/config/lora.py91-103](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/lora.py#L91-L103) [vllm/lora/layers/fused\_moe.py32-90](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/lora/layers/fused_moe.py#L32-L90) [vllm/lora/layers/fused\_moe.py127-160](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/lora/layers/fused_moe.py#L127-L160)
