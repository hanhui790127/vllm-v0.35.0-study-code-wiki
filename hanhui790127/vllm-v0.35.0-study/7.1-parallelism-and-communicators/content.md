# Parallelism and Communicators

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/7.1-parallelism-and-communicators
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Parallelism and Communicators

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
- [tests/distributed/test\_mnnvl\_alltoall.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_mnnvl_alltoall.py)
- [tests/distributed/test\_nccl\_symm\_mem.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_nccl_symm_mem.py)
- [tests/distributed/test\_nvlink\_fabric.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_nvlink_fabric.py)
- [tests/distributed/test\_rocm\_aiter\_custom\_ar.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_rocm_aiter_custom_ar.py)
- [tests/distributed/test\_split\_group.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_split_group.py)
- [tests/distributed/test\_symm\_mem\_allreduce.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_symm_mem_allreduce.py)
- [tests/distributed/test\_torchrun\_example.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_torchrun_example.py)
- [tests/distributed/test\_torchrun\_example\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_torchrun_example_moe.py)
- [tests/kernels/moe/modular\_kernel\_tools/parallel\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/modular_kernel_tools/parallel_utils.py)
- [tests/kernels/moe/parallel\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/parallel_utils.py)
- [tests/kernels/moe/test\_deepep\_deepgemm\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_deepep_deepgemm_moe.py)
- [tests/kernels/moe/test\_deepep\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_deepep_moe.py)
- [tests/kernels/moe/test\_deepep\_v2\_async\_finalize.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_deepep_v2_async_finalize.py)
- [tests/kernels/moe/test\_deepep\_v2\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_deepep_v2_moe.py)
- [tests/kernels/moe/test\_flashinfer\_b12x\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_flashinfer_b12x_moe.py)
- [tests/kernels/moe/test\_moe\_layer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_moe_layer.py)
- [tests/kernels/moe/test\_mxfp8\_dp\_scale\_swizzle.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_mxfp8_dp_scale_swizzle.py)
- [tests/kernels/moe/test\_naive\_dp\_ep\_dbo.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_naive_dp_ep_dbo.py)
- [tests/kernels/moe/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/utils.py)
- [tests/kernels/quantization/test\_fp8\_quant\_group.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/quantization/test_fp8_quant_group.py)
- [tests/v1/determinism/test\_fused\_allreduce\_rms\_norm\_batch\_invariant.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/determinism/test_fused_allreduce_rms_norm_batch_invariant.py)
- [tests/v1/worker/test\_gpu\_model\_runner\_v2\_eplb.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_model_runner_v2_eplb.py)
- [vllm/compilation/passes/fusion/allreduce\_rms\_fusion.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/compilation/passes/fusion/allreduce_rms_fusion.py)
- [vllm/config/parallel.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/parallel.py)
- [vllm/device\_allocator/alloc\_conf.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/device_allocator/alloc_conf.py)
- [vllm/distributed/device\_communicators/aiter\_custom\_all\_reduce.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/aiter_custom_all_reduce.py)
- [vllm/distributed/device\_communicators/all2all.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/all2all.py)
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
- [vllm/model\_executor/layers/fused\_moe/all2all\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/all2all_utils.py)
- [vllm/model\_executor/layers/fused\_moe/experts/flashinfer\_b12x\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/flashinfer_b12x_moe.py)
- [vllm/model\_executor/layers/fused\_moe/prepare\_finalize/deepep\_v2.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/prepare_finalize/deepep_v2.py)
- [vllm/model\_executor/layers/fused\_moe/prepare\_finalize/flashinfer\_nvlink\_one\_sided.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/prepare_finalize/flashinfer_nvlink_one_sided.py)
- [vllm/model\_executor/layers/fused\_moe/prepare\_finalize/flashinfer\_nvlink\_two\_sided.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/prepare_finalize/flashinfer_nvlink_two_sided.py)
- [vllm/model\_executor/layers/fused\_moe/prepare\_finalize/naive\_dp\_ep.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/prepare_finalize/naive_dp_ep.py)
- [vllm/model\_executor/layers/fused\_moe/router/base\_router.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/router/base_router.py)
- [vllm/model\_executor/layers/quantization/input\_quant\_fp8.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/input_quant_fp8.py)
- [vllm/v1/worker/gpu/eplb\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/eplb_utils.py)

## Purpose and Scope

This page details vLLM's distributed execution architecture, communication primitives, and load-balancing systems (TP, PP, DP, EP, and Elastic EP). It covers `ParallelConfig` options [vllm/config/parallel.py1-186](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/parallel.py#L1-L186) process group management via `parallel_state.py` [vllm/distributed/parallel\_state.py1-203](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/parallel_state.py#L1-L203) device-level communicators including NCCL, custom all-reduce, symmetric memory, and FlashInfer [vllm/distributed/device\_communicators/cuda\_communicator.py1-168](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/cuda_communicator.py#L1-L168) all-to-all dispatch/combine mechanisms [vllm/distributed/device\_communicators/all2all.py1-187](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/all2all.py#L1-L187) and Expert Parallel Load Balancing (EPLB) [vllm/distributed/eplb/eplb\_state.py1-192](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/eplb/eplb_state.py#L1-L192)

---

## 1. ParallelConfig and Distributed Group Management

vLLM configures its distributed layout via `ParallelConfig`, which governs tensor parallelism (`tp_size`), pipeline parallelism (`pp_size`), data parallelism (`data_parallel_size`), and expert parallelism (`enable_expert_parallel`). When expert parallelism (EP) is enabled, the expert parallel size is derived from tensor and data dimensions, splitting MoE layers across devices [docs/serving/expert\_parallel\_deployment.md73-77](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/serving/expert_parallel_deployment.md?plain=1#L73-L77)

Process groups are established and managed through `vllm/distributed/parallel_state.py`, taking over distributed orchestration from PyTorch [vllm/distributed/parallel\_state.py8-14](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/parallel_state.py#L8-L14) The core abstraction is `GroupCoordinator`, which wraps PyTorch process groups (`ProcessGroup`) alongside device communicators (`DeviceCommunicatorBase`) [vllm/distributed/parallel\_state.py48-50](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/parallel_state.py#L48-L50) to handle collective operations like `all_reduce` [vllm/distributed/parallel\_state.py199-203](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/parallel_state.py#L199-L203) `all_gatherv`, and `reduce_scatterv`.

```
![架构图/流程图 1](figures/fig_001.svg)
```

*Diagram 1: Mapping of distributed execution groups to vLLM `GroupCoordinator` code entities.*

Sources:

- `vllm/config/parallel.py:1-186`
- `vllm/distributed/parallel_state.py:1-203`
- `docs/serving/expert_parallel_deployment.md:73-77`

---

## 2. Device Communicators and Fast All-Reduce Backends

The `CudaCommunicator` class acts as the primary hardware-accelerated device communicator for CUDA platforms [vllm/distributed/device\_communicators/cuda\_communicator.py35-55](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/cuda_communicator.py#L35-L55) It inspects environment variables and configuration flags to conditionally initialize specialized high-performance backends for tensor parallel all-reduce operations.

Supported backends include:

- **PyNcclCommunicator (`pynccl_comm`)**: Standard PyTorch NCCL wrapper [vllm/distributed/device\_communicators/cuda\_communicator.py106-111](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/cuda_communicator.py#L106-L111)
- **Custom All-reduce (`ca_comm`)**: Optimizes small-batch latency via custom CUDA kernels and IPC buffers [vllm/distributed/device\_communicators/cuda\_communicator.py115-167](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/cuda_communicator.py#L115-L167)
- **PyTorch Symmetric Memory (`symm_mem_comm`)**: Leverages PyTorch symmetric memory primitives for high-speed node-local communication [vllm/distributed/device\_communicators/cuda\_communicator.py128-132](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/cuda_communicator.py#L128-L132)
- **FlashInfer All-Reduce (`fi_ar_comm`, `fi_pcie_ipc_ar_comm`)**: Provides fused all-reduce and normalization workflows (e.g., MNNVL multicast fabric support) [vllm/distributed/device\_communicators/flashinfer\_all\_reduce.py68-182](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/flashinfer_all_reduce.py#L68-L182)

```
![架构图/流程图 2](figures/fig_002.svg)
```

*Diagram 2: Device communicator initialization flow inside `CudaCommunicator`.*

Sources:

- `vllm/distributed/device_communicators/cuda_communicator.py:35-168`
- `vllm/distributed/device_communicators/flashinfer_all_reduce.py:68-182`

---

## 3. All-to-All Communication for Expert Parallelism

Expert Parallelism requires routing tokens between workers depending on router assignments. vLLM abstracts this via `All2AllManagerBase` implementations located in `vllm/distributed/device_communicators/all2all.py` [vllm/distributed/device\_communicators/all2all.py33-60](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/all2all.py#L33-L60) and `vllm/model_executor/layers/fused_moe/all2all_utils.py` [vllm/model\_executor/layers/fused\_moe/all2all\_utils.py144-154](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/all2all_utils.py#L144-L154)

The backend is resolved via `_resolve_all2all_backend` in `ParallelConfig` [vllm/config/parallel.py129-168](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/parallel.py#L129-L168) supporting:

- **`allgather_reducescatter` (`AgRsAll2AllManager`)**: Standard fallback utilizing `all_gatherv` for router dispatch and `reduce_scatterv` for combine operations [vllm/distributed/device\_communicators/all2all.py57-163](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/all2all.py#L57-L163)
- **DeepEP (`deepep_high_throughput`, `deepep_low_latency`)**: Specialized grouped GEMM and continuous/masked layout kernels optimized for multi-node prefill and decode [docs/serving/expert\_parallel\_deployment.md38-41](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/serving/expert_parallel_deployment.md?plain=1#L38-L41)
- **Mooncake EP (`mooncake_ep`)**: Elastic buffer-based dispatch supporting NVLink and RDMA [docs/serving/expert\_parallel\_deployment.md42](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/serving/expert_parallel_deployment.md?plain=1#L42-L42)
- **FlashInfer NVLink (`flashinfer_nvlink_one_sided`, `flashinfer_nvlink_two_sided`)**: One-sided and two-sided A2A strategies over MNNVL / NVSwitch fabrics [docs/serving/expert\_parallel\_deployment.md43-45](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/serving/expert_parallel_deployment.md?plain=1#L43-L45)

Sources:

- `vllm/config/parallel.py:129-168`
- `vllm/distributed/device_communicators/all2all.py:33-163`
- `vllm/model_executor/layers/fused_moe/all2all_utils.py:144-154`
- `docs/serving/expert_parallel_deployment.md:36-47`

---

## 4. Expert Parallel Load Balancing (EPLB) and Elastic EP

To mitigate load imbalance across expert parallel ranks, vLLM implements Expert Parallel Load Balancing (EPLB) and elastic EP scaling [vllm/config/parallel.py172-185](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/parallel.py#L172-L185) [vllm/distributed/eplb/eplb\_state.py3-26](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/eplb/eplb_state.py#L3-L26)

### Key Data Structures and Flow

- **`EplbModelState`**: Tracks expert load sliding windows (`expert_load_window`), physical-to-logical expert mappings (`physical_to_logical_map`), and replica counts (`logical_replica_count`) [vllm/distributed/eplb/eplb\_state.py113-183](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/eplb/eplb_state.py#L113-L183)
- **Load Imbalance Metrics**: `_rank_load_imbalance()` computes per-layer rank load imbalances by dividing the busiest rank's load by the mean rank load across MoE layers [vllm/distributed/eplb/eplb\_state.py77-110](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/eplb/eplb_state.py#L77-L110)
- **Weight Rebalancing**: `rearrange_expert_weights_inplace()` dynamically shifts physical expert weights across ranks according to updated placement matrices without restarting the engine [vllm/distributed/eplb/rebalance\_execute.py59-64](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/eplb/rebalance_execute.py#L59-L64)

Sources:

- `vllm/config/parallel.py:172-185`
- `vllm/distributed/eplb/eplb_state.py:3-192`
- `vllm/distributed/eplb/rebalance_execute.py:59-64`
