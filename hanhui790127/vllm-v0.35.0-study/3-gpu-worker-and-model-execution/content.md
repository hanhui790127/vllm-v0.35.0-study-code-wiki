# GPU Worker and Model Execution

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/3-gpu-worker-and-model-execution
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# GPU Worker and Model Execution

Relevant source files

- [tests/distributed/test\_pp\_transport.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_pp_transport.py)
- [tests/entrypoints/openai/responses/test\_structured\_output.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/openai/responses/test_structured_output.py)
- [tests/kernels/attention/test\_mixed\_causal\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_mixed_causal_attn.py)
- [tests/models/language/pooling/test\_reward.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/language/pooling/test_reward.py)
- [tests/models/multimodal/generation/test\_memory\_leak.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/generation/test_memory_leak.py)
- [tests/models/test\_deepseek\_v41\_decoder\_replay\_layers.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/test_deepseek_v41_decoder_replay_layers.py)
- [tests/models/test\_deepseek\_v41\_replay\_batch.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/test_deepseek_v41_replay_batch.py)
- [tests/models/test\_qwen3\_5\_mtp\_config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/test_qwen3_5_mtp_config.py)
- [tests/multimodal/test\_registry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/multimodal/test_registry.py)
- [tests/utils\_/test\_mem\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/utils_/test_mem_utils.py)
- [tests/v1/attention/test\_sparse\_mla\_kv\_cache\_layout.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_sparse_mla_kv_cache_layout.py)
- [tests/v1/core/test\_contiguous\_kv\_packing.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/core/test_contiguous_kv_packing.py)
- [tests/v1/core/test\_kv\_cache\_planning.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/core/test_kv_cache_planning.py)
- [tests/v1/cudagraph/test\_breakable\_cudagraph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/cudagraph/test_breakable_cudagraph.py)
- [tests/v1/cudagraph/test\_cudagraph\_dispatch.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/cudagraph/test_cudagraph_dispatch.py)
- [tests/v1/cudagraph/test\_cudagraph\_manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/cudagraph/test_cudagraph_manager.py)
- [tests/v1/cudagraph/test\_cudagraph\_mode.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/cudagraph/test_cudagraph_mode.py)
- [tests/v1/e2e/spec\_decode/mtp/qwen3\_5/test\_mtp.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/e2e/spec_decode/mtp/qwen3_5/test_mtp.py)
- [tests/v1/engine/test\_init\_error\_messaging.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/engine/test_init_error_messaging.py)
- [tests/v1/spec\_decode/test\_dynamic\_sd\_cug.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/spec_decode/test_dynamic_sd_cug.py)
- [tests/v1/worker/test\_dsv4\_packed\_zeroer\_geometry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_dsv4_packed_zeroer_geometry.py)
- [tests/v1/worker/test\_extensible\_kv\_cache.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_extensible_kv_cache.py)
- [tests/v1/worker/test\_gpu\_draft\_lm\_head.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_draft_lm_head.py)
- [tests/v1/worker/test\_gpu\_model\_runner\_v2.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_model_runner_v2.py)
- [tests/v1/worker/test\_gpu\_model\_runner\_v2\_cudagraph\_profiling.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_model_runner_v2_cudagraph_profiling.py)
- [tests/v1/worker/test\_gpu\_target\_dependent\_ar\_speculator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_target_dependent_ar_speculator.py)
- [tests/v1/worker/test\_gpu\_ubatch\_slicing.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_ubatch_slicing.py)
- [tests/v1/worker/test\_gpu\_worker.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_worker.py)
- [tests/v1/worker/test\_gpu\_worker\_weight\_transfer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_worker_weight_transfer.py)
- [vllm/compilation/breakable\_cudagraph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/compilation/breakable_cudagraph.py)
- [vllm/compilation/cuda\_graph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/compilation/cuda_graph.py)
- [vllm/compilation/passes/fx\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/compilation/passes/fx_utils.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/lmcache\_integration/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/lmcache_integration/utils.py)
- [vllm/distributed/pp\_transport/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/pp_transport/__init__.py)
- [vllm/distributed/pp\_transport/copy\_engine.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/pp_transport/copy_engine.py)
- [vllm/distributed/pp\_transport/rocm\_sdma.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/pp_transport/rocm_sdma.py)
- [vllm/models/deepseek\_v41/decoder\_replay\_layers.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/decoder_replay_layers.py)
- [vllm/models/deepseek\_v41/nvidia/decoder\_replay\_cudagraph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/nvidia/decoder_replay_cudagraph.py)
- [vllm/models/deepseek\_v41/nvidia/model\_state.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/nvidia/model_state.py)
- [vllm/models/hy\_v4/common/dfly\_speculator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/hy_v4/common/dfly_speculator.py)
- [vllm/multimodal/registry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/registry.py)
- [vllm/utils/gc\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/utils/gc_utils.py)
- [vllm/utils/hpc.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/utils/hpc.py)
- [vllm/utils/mem\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/utils/mem_utils.py)
- [vllm/v1/core/kv\_cache\_planning.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/kv_cache_planning.py)
- [vllm/v1/hisparse/layout.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/hisparse/layout.py)
- [vllm/v1/worker/extensible\_kv\_cache.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/extensible_kv_cache.py)
- [vllm/v1/worker/gpu/cp\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/cp_utils.py)
- [vllm/v1/worker/gpu/cudagraph\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/cudagraph_utils.py)
- [vllm/v1/worker/gpu/dp\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/dp_utils.py)
- [vllm/v1/worker/gpu/mm/encoder\_cache.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/mm/encoder_cache.py)
- [vllm/v1/worker/gpu/model\_runner.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_runner.py)
- [vllm/v1/worker/gpu/model\_states/mm\_pruning.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_states/mm_pruning.py)
- [vllm/v1/worker/gpu/spec\_decode/autoregressive/cudagraph\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/autoregressive/cudagraph_utils.py)
- [vllm/v1/worker/gpu/spec\_decode/autoregressive/speculator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/autoregressive/speculator.py)
- [vllm/v1/worker/gpu/spec\_decode/dflash/cudagraph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/dflash/cudagraph.py)
- [vllm/v1/worker/gpu/spec\_decode/dflash/speculator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/dflash/speculator.py)
- [vllm/v1/worker/gpu/spec\_decode/extract\_hidden\_states.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/extract_hidden_states.py)
- [vllm/v1/worker/gpu/spec\_decode/multi\_module\_mtp/speculator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/multi_module_mtp/speculator.py)
- [vllm/v1/worker/gpu/spec\_decode/speculator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/speculator.py)
- [vllm/v1/worker/gpu/spec\_decode/standalone\_ar/speculator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/standalone_ar/speculator.py)
- [vllm/v1/worker/gpu/spec\_decode/target\_dependent\_ar/speculator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/target_dependent_ar/speculator.py)
- [vllm/v1/worker/gpu/ubatch\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/ubatch_utils.py)
- [vllm/v1/worker/gpu\_worker.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu_worker.py)
- [vllm/v1/worker/startup\_plan.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/startup_plan.py)

## Purpose and Scope

This page provides a high-level architectural overview of worker-side execution in vLLM's V1 engine. The worker layer manages GPU compute resources, coordinates model forward passes through `GPUModelRunner`, optimizes execution latency via CUDA graphs, allocates and manages KV cache memory, executes speculative decoding algorithms, and handles multi-platform execution paths (CUDA, ROCm, XPU, CPU).

As a parent page, this document outlines the macro architecture and relates the core worker components to one another. For deep technical implementations, optimizations, and configuration parameters, consult the child pages linked below.

---

## Big Picture: Worker Architecture & Code Entities

The worker execution stack bridges high-level scheduler instructions with low-level GPU primitives. The core classes and files involved in worker execution are organized as follows:

```
![架构图/流程图 1](figures/fig_001.svg)
```

*Figure 1: Code entity relationships from scheduler output to GPU model execution.*

Sources: [vllm/v1/worker/gpu/model\_runner.py1-40](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_runner.py#L1-L40) [vllm/v1/worker/gpu\_worker.py1-50](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu_worker.py#L1-L50) [vllm/v1/worker/gpu/cudagraph\_utils.py1-35](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/cudagraph_utils.py#L1-L35) [vllm/v1/worker/extensible\_kv\_cache.py1-30](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/extensible_kv_cache.py#L1-L30)

---

## Worker Execution Pipeline

When the engine core dispatches a batch of requests, the GPU worker receives the `SchedulerOutput` structure, constructs or slices input tensors, invokes the model runner, and feeds the resulting token distributions to the sampler.

```
Model (nn.Module)CudaGraphManagerGPUModelRunner (model_runner.py)Worker (gpu_worker.py)SchedulerModel (nn.Module)CudaGraphManagerGPUModelRunner (model_runner.py)Worker (gpu_worker.py)Scheduleralt[CUDA Graph Enabled][Eager Execution]execute_model(scheduler_output)execute_model(scheduler_output)dispatch_cg_and_sync_dp()Replay Captured GraphForward Pass (Prefill / Decode)Hidden States & LogitsModelRunnerOutputBatch Outputs
```

*Figure 2: Sequence of execution for a single forward iteration on the GPU worker.*

Sources: [vllm/v1/worker/gpu/model\_runner.py45-120](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_runner.py#L45-L120) [vllm/v1/worker/gpu\_worker.py115-146](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu_worker.py#L115-L146) [vllm/v1/worker/gpu/cudagraph\_utils.py145-165](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/cudagraph_utils.py#L145-L165)

---

## Sub-Topics and Child Pages

### 3.1 GPUModelRunner and CUDA Graphs

The `GPUModelRunner` coordinates input batch preparation, forward context setup, tensor dispatch, and sample gathering. To minimize CPU overhead during decoding, `ModelCudaGraphManager` captures execution graphs under different modes (`FULL`, `PIECEWISE`, or `breakable`). This section also covers microbatch slicing (DBO), data-parallel (DP) synchronization, and garbage collection utilities designed to preserve CUDA graph cache pools.

For details, see [GPUModelRunner and CUDA Graphs](/hanhui790127/vllm-v0.35.0-study/3.1-gpumodelrunner-and-cuda-graphs).

Sources: [vllm/v1/worker/gpu/model\_runner.py1-179](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_runner.py#L1-L179) [vllm/v1/worker/gpu/cudagraph\_utils.py1-176](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/cudagraph_utils.py#L1-L176)

### 3.2 GPU Worker, Memory and KV Cache Allocation

Initialized via `gpu_worker.py`, the GPU worker handles model loading, weight transfers, and memory profiling. It interacts with `kv_cache_planning.py` to calculate memory capacities and sets up extensible KV cache structures (`ExtensibleKVCache`) that support dynamic growth, VMM (Virtual Memory Management) mapping, and memory-fit heuristics across varied workloads.

For details, see [GPU Worker, Memory and KV Cache Allocation](/hanhui790127/vllm-v0.35.0-study/3.2-gpu-worker-memory-and-kv-cache-allocation).

Sources: [vllm/v1/worker/gpu\_worker.py1-189](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu_worker.py#L1-L189) [vllm/v1/core/kv\_cache\_planning.py1-50](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/kv_cache_planning.py#L1-L50) [vllm/v1/worker/extensible\_kv\_cache.py1-30](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/extensible_kv_cache.py#L1-L30)

### 3.3 Speculative Decoding

Speculative decoding accelerates inference by using smaller draft models or alternative decoding heads to propose token sequences that are verified in parallel by the target model. This section details the speculator hierarchy (including Autoregressive, MTP, DFlash, DSpark, Eagle, and standalone AR speculators), rejection sampling strategies, adaptive verification, and draft model configuration management.

For details, see [Speculative Decoding](/hanhui790127/vllm-v0.35.0-study/3.3-speculative-decoding).

Sources: [vllm/v1/worker/gpu/spec\_decode/speculator.py1-171](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/speculator.py#L1-L171) [vllm/v1/worker/gpu/spec\_decode/autoregressive/speculator.py1-55](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/autoregressive/speculator.py#L1-L55) [vllm/v1/worker/gpu/spec\_decode/dflash/speculator.py1-55](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/dflash/speculator.py#L1-L55)

### 3.4 Model States and Encoder Runner

Different model architectures require distinct state management strategies during forward execution. The `model_states` interface abstracts default generation, encoder-decoder architectures, encoder-only encoders, and Mamba hybrid states. It also covers multimodal encoder runners and dedicated encoder CUDA graphs.

For details, see [Model States and Encoder Runner](/hanhui790127/vllm-v0.35.0-study/3.4-model-states-and-encoder-runner).

Sources: [vllm/v1/worker/gpu/model\_states/interface.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_states/interface.py) [vllm/v1/worker/gpu/model\_runner.py150-158](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_runner.py#L150-L158)

### 3.5 CPU and XPU Workers

While GPU execution is the primary path, vLLM supports alternative hardware backends. This section explores the CPU worker path, shared memory (SHM) IPC mechanisms, optimized CPU attention kernels, `cpu_extension` CMake integration, and Intel XPU accelerator platform support.

For details, see [CPU and XPU Workers](/hanhui790127/vllm-v0.35.0-study/3.5-cpu-and-xpu-workers).

Sources: [vllm/v1/worker/gpu\_worker.py25-35](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu_worker.py#L25-L35)
