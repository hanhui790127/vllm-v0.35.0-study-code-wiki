# Distributed Execution and KV Transfer

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/7-distributed-execution-and-kv-transfer
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Distributed Execution and KV Transfer

Relevant source files

- [benchmarks/kernels/benchmark\_device\_communicators.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/kernels/benchmark_device_communicators.py)
- [docs/serving/expert\_parallel\_deployment.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/serving/expert_parallel_deployment.md?plain=1)
- [tests/compile/passes/distributed/test\_fusion\_all\_reduce.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/compile/passes/distributed/test_fusion_all_reduce.py)
- [tests/compile/passes/test\_mla\_rope\_kvcache\_cat\_fusion.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/compile/passes/test_mla_rope_kvcache_cat_fusion.py)
- [tests/compile/passes/test\_silu\_mul\_quant\_fusion.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/compile/passes/test_silu_mul_quant_fusion.py)
- [tests/device\_allocator/test\_alloc\_conf.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/device_allocator/test_alloc_conf.py)
- [tests/distributed/test\_comm\_ops.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_comm_ops.py)
- [tests/distributed/test\_cpu\_all\_reduce.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_cpu_all_reduce.py)
- [tests/distributed/test\_elastic\_ep.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_elastic_ep.py)
- [tests/distributed/test\_eplb\_algo.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_eplb_algo.py)
- [tests/distributed/test\_eplb\_execute.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_eplb_execute.py)
- [tests/distributed/test\_eplb\_extension\_hooks.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_eplb_extension_hooks.py)
- [tests/distributed/test\_eplb\_fused\_moe\_layer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_eplb_fused_moe_layer.py)
- [tests/distributed/test\_eplb\_fused\_moe\_layer\_dep\_nvfp4.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_eplb_fused_moe_layer_dep_nvfp4.py)
- [tests/distributed/test\_eplb\_migration\_scheduler.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_eplb_migration_scheduler.py)
- [tests/distributed/test\_eplb\_spec\_decode.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_eplb_spec_decode.py)
- [tests/distributed/test\_eplb\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_eplb_utils.py)
- [tests/distributed/test\_flashinfer\_all\_reduce.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_flashinfer_all_reduce.py)
- [tests/distributed/test\_nccl\_symm\_mem.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_nccl_symm_mem.py)
- [tests/distributed/test\_nvlink\_fabric.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_nvlink_fabric.py)
- [tests/distributed/test\_rocm\_aiter\_custom\_ar.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_rocm_aiter_custom_ar.py)
- [tests/distributed/test\_symm\_mem\_allreduce.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_symm_mem_allreduce.py)
- [tests/kernels/quantization/test\_fp8\_quant\_group.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/quantization/test_fp8_quant_group.py)
- [tests/v1/determinism/test\_fused\_allreduce\_rms\_norm\_batch\_invariant.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/determinism/test_fused_allreduce_rms_norm_batch_invariant.py)
- [tests/v1/worker/test\_gpu\_model\_runner\_v2\_eplb.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_model_runner_v2_eplb.py)
- [vllm/compilation/passes/fusion/allreduce\_rms\_fusion.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/compilation/passes/fusion/allreduce_rms_fusion.py)
- [vllm/config/parallel.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/parallel.py)
- [vllm/device\_allocator/alloc\_conf.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/device_allocator/alloc_conf.py)
- [vllm/distributed/device\_communicators/aiter\_custom\_all\_reduce.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/aiter_custom_all_reduce.py)
- [vllm/distributed/device\_communicators/all\_reduce\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/all_reduce_utils.py)
- [vllm/distributed/device\_communicators/cuda\_communicator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/cuda_communicator.py)
- [vllm/distributed/device\_communicators/flashinfer\_all\_reduce.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/flashinfer_all_reduce.py)
- [vllm/distributed/device\_communicators/nvlink\_fabric.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/nvlink_fabric.py)
- [vllm/distributed/device\_communicators/symm\_mem.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/symm_mem.py)
- [vllm/distributed/elastic\_ep/elastic\_execute.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/elastic_ep/elastic_execute.py)
- [vllm/distributed/eplb/async\_worker.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/eplb/async_worker.py)
- [vllm/distributed/eplb/eplb\_communicator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/eplb/eplb_communicator.py)
- [vllm/distributed/eplb/eplb\_state.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/eplb/eplb_state.py)
- [vllm/distributed/eplb/eplb\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/eplb/eplb_utils.py)
- [vllm/distributed/eplb/rebalance\_execute.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/eplb/rebalance_execute.py)
- [vllm/distributed/parallel\_state.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/parallel_state.py)
- [vllm/distributed/stateless\_coordinator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/stateless_coordinator.py)
- [vllm/distributed/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/utils.py)
- [vllm/model\_executor/layers/fused\_allreduce\_gemma\_rms\_norm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_allreduce_gemma_rms_norm.py)
- [vllm/model\_executor/layers/fused\_moe/router/base\_router.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/router/base_router.py)
- [vllm/model\_executor/layers/quantization/input\_quant\_fp8.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/input_quant_fp8.py)
- [vllm/v1/worker/gpu/eplb\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/eplb_utils.py)

## Purpose and Scope

This section covers the distributed execution infrastructure, multi-node parallelism topologies, device-level communication backends, disaggregated KV serving connectors, KV cache offloading hierarchies, and weight transfer mechanisms in vLLM v0.35.0.

vLLM provides a robust set of primitives to scale model inference across Tensor Parallelism (TP), Pipeline Parallelism (PP), Data Parallelism (DP), and Expert Parallelism (EP) with dynamic load balancing (EPLB) and elastic scaling. Additionally, it supports disaggregated serving architectures where prefill and decode instances communicate via specialized KV connectors, tiered CPU/SSD offloading, and fast weight transfer engines for reinforcement learning (RL) integration.

As a parent page, this document provides a high-level overview. For detailed technical specifications, see the child pages linked below:

- [Parallelism and Communicators](/hanhui790127/vllm-v0.35.0-study/7.1-parallelism-and-communicators)
- [KV Connectors for Disaggregated Serving](/hanhui790127/vllm-v0.35.0-study/7.2-kv-connectors-for-disaggregated-serving)
- [KV Cache Offloading and Tiering](/hanhui790127/vllm-v0.35.0-study/7.3-kv-cache-offloading-and-tiering)
- [Weight Transfer and RL Integration](/hanhui790127/vllm-v0.35.0-study/7.4-weight-transfer-and-rl-integration)

```
![架构图/流程图 1](figures/fig_001.svg)
```

*Diagram 1: Core distributed execution configuration and state management classes.*

Sources: `vllm/config/parallel.py:171-186`, `vllm/distributed/parallel_state.py:1-24`, `vllm/distributed/device_communicators/cuda_communicator.py:35-55`, `vllm/distributed/eplb/eplb_state.py:113-131`, `vllm/distributed/elastic_ep/elastic_execute.py:153-176`

---

## 7.1 Parallelism and Communicators

vLLM organizes execution units through process groups managed by `parallel_state.py` and configured via `ParallelConfig` [vllm/config/parallel.py171-186](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/parallel.py#L171-L186) Communication primitives are accelerated by device-specific communicators (`CudaCommunicator`) that abstract underlying hardware operations such as NCCL, PyNccl, symmetric memory (`symm_mem`), and FlashInfer all-reduce kernels [vllm/distributed/device\_communicators/cuda\_communicator.py35-120](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/cuda_communicator.py#L35-L120)

For Mixture-of-Experts (MoE) workloads, Expert Parallelism (EP) can be paired with Data Parallelism (DP). Expert Parallel Load Balancing (EPLB) dynamically rebalances physical expert replicas across ranks using sliding window load statistics (`EplbModelState`) [vllm/distributed/eplb/eplb\_state.py113-185](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/eplb/eplb_state.py#L113-L185) while `ElasticEPScalingExecutor` coordinates runtime rank expansion and contraction [vllm/distributed/elastic\_ep/elastic\_execute.py153-176](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/elastic_ep/elastic_execute.py#L153-L176)

For details, see [Parallelism and Communicators](/hanhui790127/vllm-v0.35.0-study/7.1-parallelism-and-communicators).

Sources: `vllm/config/parallel.py:171-186`, `vllm/distributed/parallel_state.py:1-24`, `vllm/distributed/device_communicators/cuda_communicator.py:35-120`, `vllm/distributed/eplb/eplb_state.py:113-185`, `vllm/distributed/elastic_ep/elastic_execute.py:153-176`

---

## 7.2 KV Connectors for Disaggregated Serving

To decouple compute-heavy prefill phases from memory-bound decode phases, vLLM implements a disaggregated serving protocol (`KVConnectorBase_V1`). Prefill instances push or pull KV cache tensors to/from decode instances across nodes using high-throughput transport layers.

Supported backend connectors include NIXL (pull/push mechanisms), MoRIIO, and Mooncake (comprising the `MooncakeConnector` and `MooncakeStore`). A `MultiConnector` multiplexes requests across factories and configurations to route KV data efficiently over RDMA or NVLink fabrics.

For details, see [KV Connectors for Disaggregated Serving](/hanhui790127/vllm-v0.35.0-study/7.2-kv-connectors-for-disaggregated-serving).

Sources: `docs/serving/expert_parallel_deployment.md:32-47`, `vllm/config/parallel.py:50-72`

---

## 7.3 KV Cache Offloading and Tiering

When active KV cache demands exceed GPU memory capacity, vLLM supports hierarchical offloading and tiering through the `OffloadingConnector` scheduler and worker components.

The primary offload tier resides in host CPU memory, managed via LRU or ARC eviction policies. Secondary tiers extend memory capacity further using fast local filesystems, object stores, or peer-to-peer (P2P) node networks, tracking state transitions via telemetry events and performance metrics.

For details, see [KV Cache Offloading and Tiering](/hanhui790127/vllm-v0.35.0-study/7.3-kv-cache-offloading-and-tiering).

Sources: `vllm/config/parallel.py:171-186`

---

## 7.4 Weight Transfer and RL Integration

Reinforcement Learning from Human Feedback (RLHF) and asynchronous policy updates require rapid weight synchronization between training actors and inference workers.

vLLM provides specialized weight transfer engines utilizing NCCL, Inter-Process Communication (IPC), and sharded RDT paths. Weights are packed into contiguous tensor buffers to maximize bandwidth utilization during asynchronous updates.

For details, see [Weight Transfer and RL Integration](/hanhui790127/vllm-v0.35.0-study/7.4-weight-transfer-and-rl-integration).

Sources: `vllm/distributed/elastic_ep/elastic_execute.py:80-123`
