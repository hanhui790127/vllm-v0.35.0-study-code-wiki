# Weight Transfer and RL Integration

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/7.4-weight-transfer-and-rl-integration
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Weight Transfer and RL Integration

Relevant source files

- [docs/training/README.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/training/README.md?plain=1)
- [docs/training/rollout\_artifacts/README.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/training/rollout_artifacts/README.md?plain=1)
- [docs/training/rollout\_artifacts/prompt\_token\_id\_logprobs.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/training/rollout_artifacts/prompt_token_id_logprobs.md?plain=1)
- [docs/training/rollout\_artifacts/routed\_experts.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/training/rollout_artifacts/routed_experts.md?plain=1)
- [docs/training/rollout\_artifacts/sampling\_mask.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/training/rollout_artifacts/sampling_mask.md?plain=1)
- [docs/training/weight\_updates/README.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/training/weight_updates/README.md?plain=1)
- [docs/training/weight\_updates/engines/connex.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/training/weight_updates/engines/connex.md?plain=1)
- [docs/training/weight\_updates/engines/ipc.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/training/weight_updates/engines/ipc.md?plain=1)
- [docs/training/weight\_updates/engines/m2n.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/training/weight_updates/engines/m2n.md?plain=1)
- [docs/training/weight\_updates/engines/nccl.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/training/weight_updates/engines/nccl.md?plain=1)
- [docs/training/weight\_updates/engines/sharded\_rdt.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/training/weight_updates/engines/sharded_rdt.md?plain=1)
- [docs/training/weight\_updates/engines/sparse\_disk.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/training/weight_updates/engines/sparse_disk.md?plain=1)
- [examples/rl/rlhf\_async\_new\_apis.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/rl/rlhf_async_new_apis.py)
- [examples/rl/rlhf\_http\_ipc.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/rl/rlhf_http_ipc.py)
- [examples/rl/rlhf\_http\_ipc\_no\_vllm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/rl/rlhf_http_ipc_no_vllm.py)
- [examples/rl/rlhf\_http\_nccl\_no\_vllm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/rl/rlhf_http_nccl_no_vllm.py)
- [examples/rl/rlhf\_ipc\_fsdp\_ep.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/rl/rlhf_ipc_fsdp_ep.py)
- [examples/rl/rlhf\_nccl\_fsdp\_ep.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/rl/rlhf_nccl_fsdp_ep.py)
- [examples/rl/rlhf\_sharded\_rdt\_small\_ep.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/rl/rlhf_sharded_rdt_small_ep.py)
- [examples/rl/rlhf\_sparse\_nccl.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/rl/rlhf_sparse_nccl.py)
- [tests/distributed/test\_packed\_tensor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_packed_tensor.py)
- [tests/distributed/test\_sharded\_rdt\_plan.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_sharded_rdt_plan.py)
- [tests/distributed/test\_sharded\_rdt\_producer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_sharded_rdt_producer.py)
- [tests/distributed/test\_sharded\_rdt\_trainer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_sharded_rdt_trainer.py)
- [tests/distributed/test\_weight\_transfer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_weight_transfer.py)
- [tests/model\_executor/model\_loader/test\_gpt\_oss\_weight\_loading.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/model_loader/test_gpt_oss_weight_loading.py)
- [tests/model\_executor/model\_loader/test\_reload.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/model_loader/test_reload.py)
- [vllm/config/weight\_transfer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/weight_transfer.py)
- [vllm/distributed/weight\_transfer/base.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/base.py)
- [vllm/distributed/weight\_transfer/connex\_engine.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/connex_engine.py)
- [vllm/distributed/weight\_transfer/factory.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/factory.py)
- [vllm/distributed/weight\_transfer/ipc\_engine.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/ipc_engine.py)
- [vllm/distributed/weight\_transfer/nccl\_common.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/nccl_common.py)
- [vllm/distributed/weight\_transfer/nccl\_engine.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/nccl_engine.py)
- [vllm/distributed/weight\_transfer/packed\_tensor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/packed_tensor.py)
- [vllm/distributed/weight\_transfer/sharded\_rdt\_common.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/sharded_rdt_common.py)
- [vllm/distributed/weight\_transfer/sharded\_rdt\_engine.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/sharded_rdt_engine.py)
- [vllm/distributed/weight\_transfer/sharded\_rdt\_trainer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/sharded_rdt_trainer.py)
- [vllm/distributed/weight\_transfer/sparse\_disk\_engine.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/sparse_disk_engine.py)
- [vllm/distributed/weight\_transfer/sparse\_nccl\_engine.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/sparse_nccl_engine.py)
- [vllm/model\_executor/model\_loader/reload/inplace.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/reload/inplace.py)
- [vllm/model\_executor/model\_loader/reload/layerwise.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/reload/layerwise.py)
- [vllm/model\_executor/model\_loader/reload/meta.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/reload/meta.py)
- [vllm/model\_executor/model\_loader/reload/types.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/reload/types.py)
- [vllm/model\_executor/model\_loader/reload/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/reload/utils.py)
- [vllm/model\_executor/models/gpt\_oss.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/gpt_oss.py)

## Purpose and Scope

This document details the weight transfer subsystem and Reinforcement Learning from Human Feedback (RLHF) integration within vLLM. The weight transfer engine architecture enables high-throughput, low-latency synchronization of model weights from external training loops (such as PyTorch FSDP, Megatron-LM, or JAX trainers) directly into vLLM inference worker processes. This facilitates asynchronous Reinforcement Learning (RL) pipelines where policy weights updated during training are pushed or pulled into the serving engine without requiring a full process restart or model re-initialization.

---

## 1. Weight Transfer Engine Architecture and Factories

The weight transfer subsystem uses a decoupled factory pattern separating inference-side worker engines from trainer-side sender engines [vllm/distributed/weight\_transfer/factory.py102-187](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/factory.py#L102-L187)

The core abstractions are defined in `vllm/distributed/weight_transfer/base.py` [tests/distributed/test\_weight\_transfer.py48-53](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_weight_transfer.py#L48-L53):

- `WeightTransferEngine`: The base class running on inference workers, managing initialization, weight update lifecycles (`start_weight_update`, `receive_weights`, `finish_weight_update`), and teardown.
- `TrainerWeightTransferEngine`: The base class running on training processes, driving rendezvous and transmitting parameter updates.
- `WeightTransferEngineFactory`: A registry-backed lazy loader that instantiates concrete worker engines based on configuration (`WeightTransferConfig`) [vllm/distributed/weight\_transfer/factory.py102-139](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/factory.py#L102-L139)
- `WeightTransferTrainerFactory`: A corresponding registry for trainer-side engines based on `TrainerInitInfo` [vllm/distributed/weight\_transfer/factory.py141-187](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/factory.py#L141-L187)

```
![架构图/流程图 1](figures/fig_001.svg)
```

\*Sources: [vllm/distributed/weight\_transfer/factory.py102-187](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/factory.py#L102-L187) [tests/distributed/test\_weight\_transfer.py35-47](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_weight_transfer.py#L35-L47) \*

---

## 2. Communication Backends

vLLM supports multiple transport engines tailored to different hardware topologies and training setups:

### NCCL Dense Engine (`nccl`)

The dense NCCL backend (`NCCLWeightTransferEngine`) broadcasts full parameter tensors from rank 0 (trainer or trainer-proxy) to all inference workers over a dedicated NCCL process group [vllm/distributed/weight\_transfer/nccl\_engine.py166-171](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/nccl_engine.py#L166-L171) It supports packed buffer optimization and optional `load_plan` compilation for direct tensor placement [vllm/distributed/weight\_transfer/nccl\_engine.py86-98](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/nccl_engine.py#L86-L98) Process group rendezvous is handled via TCPStore or pre-shared base64-encoded `ncclUniqueId` bytes (`NCCLWeightTransferInitInfo`) [vllm/distributed/weight\_transfer/nccl\_common.py77-117](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/nccl_common.py#L77-L117)

### Sparse NCCL Engine (`sparse_nccl`)

The sparse NCCL backend (`SparseNCCLWeightTransferEngine`) transmits only modified parameter slices (`SparseWeightPatch`) rather than full tensors [vllm/distributed/weight\_transfer/sparse\_nccl\_engine.py58-66](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/sparse_nccl_engine.py#L58-L66) Patches include checkpoint names, flat indices, and values [vllm/distributed/weight\_transfer/sparse\_nccl\_engine.py5-8](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/sparse_nccl_engine.py#L5-L8) These patches are batched dynamically according to `wire_batch_bytes` and applied directly in-place to initialized model weights without triggering layerwise reload lifecycles [vllm/distributed/weight\_transfer/sparse\_nccl\_engine.py84-136](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/sparse_nccl_engine.py#L84-L136)

### IPC Engine (`ipc`)

The CUDA IPC backend (`IPCWeightTransferEngine`) leverages CUDA Inter-Process Communication handles to share GPU memory directly between training processes and inference workers residing on the same node [vllm/distributed/weight\_transfer/ipc\_engine.py113-121](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/ipc_engine.py#L113-L121) It avoids network or host staging overhead by rebuilding CUDA tensors from exported IPC handle dictionaries (`rebuild_cuda_tensor`) [vllm/distributed/weight\_transfer/ipc\_engine.py53-70](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/ipc_engine.py#L53-L70)

### Sharded-RDT Engine (`sharded_rdt`)

The sharded Remote Direct Transfer (`ShardedRDTWeightTransferEngine`) engine coordinates tensor transfers across distributed data-parallel (DP) and expert-parallel (EP) segments, optimizing weight synchronization for large-scale clustered RLHF topologies.

```
![架构图/流程图 2](figures/fig_002.svg)
```

\*Sources: [vllm/distributed/weight\_transfer/nccl\_engine.py166-171](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/nccl_engine.py#L166-L171) [vllm/distributed/weight\_transfer/sparse\_nccl\_engine.py58-146](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/sparse_nccl_engine.py#L58-L146) [vllm/distributed/weight\_transfer/ipc\_engine.py113-121](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/ipc_engine.py#L113-L121) \*

---

## 3. Packed Tensors and Stream Optimization

To eliminate launch latency and maximize bandwidth utilization when transferring numerous small or irregularly shaped weight tensors, vLLM implements packed tensor buffering in `vllm/distributed/weight_transfer/packed_tensor.py` [vllm/distributed/weight\_transfer/packed\_tensor.py1-3](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/packed_tensor.py#L1-L3)

### Key Mechanisms

- **Chunking (`chunks`)**: Lazily slices an ordered sequence of tensor specifications `(shape, dtype)` into fixed-size buffer chunks (`DEFAULT_PACKED_BUFFER_SIZE_BYTES`, default 1GB) aligned to `ALIGN = 16` bytes [vllm/distributed/weight\_transfer/packed\_tensor.py18-46](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/packed_tensor.py#L18-L46) Tensors spanning chunk boundaries are automatically split into multiple `Piece` tuples [vllm/distributed/weight\_transfer/packed\_tensor.py49-57](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/packed_tensor.py#L49-L57)
- **Stream Caching (`_get_streams`)**: Caches CUDA streams per device and buffer index to prevent memory stranding in the caching allocator [vllm/distributed/weight\_transfer/packed\_tensor.py25-30](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/packed_tensor.py#L25-L30)
- **Buffer Growth (`grow_buffer`)**: Dynamically scales staging buffers geometrically up to capacity using `torch.empty` and `_foreach_copy_` primitives [vllm/distributed/weight\_transfer/packed\_tensor.py82-105](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/packed_tensor.py#L82-L105)

```
![架构图/流程图 3](figures/fig_003.svg)
```

\*Sources: [vllm/distributed/weight\_transfer/packed\_tensor.py33-164](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/packed_tensor.py#L33-L164) \*

---

## 4. Inplace and Layerwise Model Reloading

When dense full-resync weight updates arrive, vLLM handles model parameter updates via two primary pathways: layerwise reloading and inplace updating [tests/model\_executor/model\_loader/test\_reload.py33-46](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/model_loader/test_reload.py#L33-L46)

### Layerwise Reloading (`layerwise.py`)

- **Metadata Capture (`record_metadata_for_reloading`)**: Captures parameter and buffer structures as meta tensors before model execution [vllm/model\_executor/model\_loader/reload/layerwise.py74-84](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/reload/layerwise.py#L74-L84)
- **Initialization (`initialize_layerwise_reload`)**: Moves the layer parameters to the `meta` device and wraps individual parameter weight loaders with `online_process_loader` [vllm/model\_executor/model\_loader/reload/layerwise.py97-153](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/reload/layerwise.py#L97-L153)
- **Deferred Processing**: As weights stream in, loaders accumulate them until all weights for a layer are received [vllm/model\_executor/model\_loader/reload/layerwise.py106-113](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/reload/layerwise.py#L106-L113) The layer is then materialized on the target device [vllm/model\_executor/model\_loader/reload/layerwise.py150-161](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/reload/layerwise.py#L150-L161) online quantization/scaling is applied, and weights are copied into production tensor storage [vllm/model\_executor/model\_loader/reload/layerwise.py107-112](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/reload/layerwise.py#L107-L112)

### Inplace Reloading (`inplace.py`)

Updates existing parameter storage directly without staging through meta-device allocation, utilized when weight shapes remain strictly invariant and zero allocation overhead is required.

```
![架构图/流程图 4](figures/fig_004.svg)
```

\*Sources: [vllm/model\_executor/model\_loader/reload/layerwise.py74-138](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/reload/layerwise.py#L74-L138) [vllm/model\_executor/model\_loader/reload/meta.py123-161](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/reload/meta.py#L123-L161) \*

---

## 5. RLHF Integration and Async Weight Updates

vLLM provides end-to-end example scripts demonstrating integration with RL training frameworks under `examples/rl/` [examples/rl/rlhf\_async\_new\_apis.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/rl/rlhf_async_new_apis.py)

### Available RLHF Integrations

- **Async APIs (`rlhf_async_new_apis.py`)**: Asynchronous policy rollouts paired with concurrent training updates [examples/rl/rlhf\_async\_new\_apis.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/rl/rlhf_async_new_apis.py)
- **Sparse NCCL RLHF (`examples/rl/rlhf_sparse_nccl.py`)**: Efficient gradient/weight patch updates over NCCL for sparse parameter modifications [examples/rl/rlhf\_sparse\_nccl.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/rl/rlhf_sparse_nccl.py)
- **HTTP & IPC FSDP/EP (`examples/rl/rlhf_http_ipc.py`, `examples/rl/rlhf_ipc_fsdp_ep.py`)**: Zero-copy IPC weight synchronization combined with PyTorch Fully Sharded Data Parallel (FSDP) and Expert Parallel (EP) training setups [examples/rl/rlhf\_ipc\_fsdp\_ep.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/rl/rlhf_ipc_fsdp_ep.py)

### Typical RL Training Loop Data Flow

1. **Rollout Generation**: The vLLM serving engine processes prompt batches and generates trajectories / rollout tokens.
2. **Reward Computation**: External scoring functions evaluate rollouts.
3. **Trainer Optimization**: The RL trainer (e.g., PPO/GRPO) computes policy gradients and updates weights.
4. **Weight Push/Pull**: The trainer invokes `TrainerWeightTransferEngine.send_weights()` or exposes an HTTP/NCCL endpoint [vllm/distributed/weight\_transfer/factory.py155-187](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/factory.py#L155-L187) to push updated weights.
5. **Worker Sync**: vLLM inference workers receive the update via NCCL, IPC, or Sharded-RDT, apply layerwise or inplace reloads, and immediately serve requests using the newly updated policy.

```
![架构图/流程图 5](figures/fig_005.svg)
```

\*Sources: [examples/rl/rlhf\_async\_new\_apis.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/rl/rlhf_async_new_apis.py) [examples/rl/rlhf\_sparse\_nccl.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/rl/rlhf_sparse_nccl.py) [vllm/distributed/weight\_transfer/factory.py155-187](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/weight_transfer/factory.py#L155-L187) \*
