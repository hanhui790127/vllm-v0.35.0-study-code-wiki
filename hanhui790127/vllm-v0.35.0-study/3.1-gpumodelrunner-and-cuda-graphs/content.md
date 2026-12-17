# GPUModelRunner and CUDA Graphs

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/3.1-gpumodelrunner-and-cuda-graphs
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# GPUModelRunner and CUDA Graphs

Relevant source files

- [tests/kernels/attention/test\_mixed\_causal\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_mixed_causal_attn.py)
- [tests/models/test\_deepseek\_v41\_decoder\_replay\_layers.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/test_deepseek_v41_decoder_replay_layers.py)
- [tests/models/test\_deepseek\_v41\_replay\_batch.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/test_deepseek_v41_replay_batch.py)
- [tests/models/test\_qwen3\_5\_mtp\_config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/test_qwen3_5_mtp_config.py)
- [tests/multimodal/test\_registry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/multimodal/test_registry.py)
- [tests/v1/cudagraph/test\_breakable\_cudagraph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/cudagraph/test_breakable_cudagraph.py)
- [tests/v1/cudagraph/test\_cudagraph\_dispatch.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/cudagraph/test_cudagraph_dispatch.py)
- [tests/v1/cudagraph/test\_cudagraph\_manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/cudagraph/test_cudagraph_manager.py)
- [tests/v1/cudagraph/test\_cudagraph\_mode.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/cudagraph/test_cudagraph_mode.py)
- [tests/v1/e2e/spec\_decode/draft\_model/test\_structured\_output\_pp.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/e2e/spec_decode/draft_model/test_structured_output_pp.py)
- [tests/v1/e2e/spec\_decode/mtp/qwen3\_5/test\_mtp.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/e2e/spec_decode/mtp/qwen3_5/test_mtp.py)
- [tests/v1/spec\_decode/test\_adaptive\_verification.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/spec_decode/test_adaptive_verification.py)
- [tests/v1/spec\_decode/test\_dynamic\_sd\_cug.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/spec_decode/test_dynamic_sd_cug.py)
- [tests/v1/test\_outputs.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/test_outputs.py)
- [tests/v1/worker/test\_async\_output\_fault\_flag.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_async_output_fault_flag.py)
- [tests/v1/worker/test\_conf\_compute\_streams.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_conf_compute_streams.py)
- [tests/v1/worker/test\_draft\_tokens\_handler.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_draft_tokens_handler.py)
- [tests/v1/worker/test\_gpu\_model\_runner\_v2.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_model_runner_v2.py)
- [tests/v1/worker/test\_gpu\_model\_runner\_v2\_cudagraph\_profiling.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_model_runner_v2_cudagraph_profiling.py)
- [tests/v1/worker/test\_gpu\_target\_dependent\_ar\_speculator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_target_dependent_ar_speculator.py)
- [tests/v1/worker/test\_gpu\_ubatch\_slicing.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_ubatch_slicing.py)
- [tests/v1/worker/test\_gpu\_warmup\_blocks.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_warmup_blocks.py)
- [tests/v1/worker/test\_mixed\_warmup\_gate.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_mixed_warmup_gate.py)
- [vllm/compilation/breakable\_cudagraph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/compilation/breakable_cudagraph.py)
- [vllm/compilation/cuda\_graph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/compilation/cuda_graph.py)
- [vllm/distributed/device\_communicators/cuda\_wrapper.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/cuda_wrapper.py)
- [vllm/model\_executor/warmup/flashinfer\_sparse\_mla\_warmup.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/warmup/flashinfer_sparse_mla_warmup.py)
- [vllm/models/deepseek\_v41/decoder\_replay\_layers.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/decoder_replay_layers.py)
- [vllm/models/deepseek\_v41/nvidia/decoder\_replay\_cudagraph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/nvidia/decoder_replay_cudagraph.py)
- [vllm/models/deepseek\_v41/nvidia/model\_state.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/nvidia/model_state.py)
- [vllm/models/hy\_v4/common/dfly\_speculator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/hy_v4/common/dfly_speculator.py)
- [vllm/multimodal/registry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/registry.py)
- [vllm/utils/gc\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/utils/gc_utils.py)
- [vllm/v1/conf\_compute\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/conf_compute_utils.py)
- [vllm/v1/outputs.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/outputs.py)
- [vllm/v1/worker/gpu/async\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/async_utils.py)
- [vllm/v1/worker/gpu/cp\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/cp_utils.py)
- [vllm/v1/worker/gpu/cudagraph\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/cudagraph_utils.py)
- [vllm/v1/worker/gpu/dp\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/dp_utils.py)
- [vllm/v1/worker/gpu/model\_runner.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_runner.py)
- [vllm/v1/worker/gpu/sample/output.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/sample/output.py)
- [vllm/v1/worker/gpu/spec\_decode/adaptive\_verification.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/adaptive_verification.py)
- [vllm/v1/worker/gpu/spec\_decode/autoregressive/cudagraph\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/autoregressive/cudagraph_utils.py)
- [vllm/v1/worker/gpu/spec\_decode/autoregressive/speculator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/autoregressive/speculator.py)
- [vllm/v1/worker/gpu/spec\_decode/dflash/cudagraph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/dflash/cudagraph.py)
- [vllm/v1/worker/gpu/spec\_decode/dflash/speculator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/dflash/speculator.py)
- [vllm/v1/worker/gpu/spec\_decode/extract\_hidden\_states.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/extract_hidden_states.py)
- [vllm/v1/worker/gpu/spec\_decode/multi\_module\_mtp/speculator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/multi_module_mtp/speculator.py)
- [vllm/v1/worker/gpu/spec\_decode/speculator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/speculator.py)
- [vllm/v1/worker/gpu/spec\_decode/standalone\_ar/speculator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/standalone_ar/speculator.py)
- [vllm/v1/worker/gpu/spec\_decode/target\_dependent\_ar/speculator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/target_dependent_ar/speculator.py)
- [vllm/v1/worker/gpu/spec\_decode/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/utils.py)
- [vllm/v1/worker/gpu/ubatch\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/ubatch_utils.py)
- [vllm/v1/worker/gpu/warmup.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/warmup.py)

## Purpose and Scope

This section covers the vLLM v1 GPU model execution layer centered around `GPUModelRunner` [vllm/v1/worker/gpu/model\_runner.py33-179](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_runner.py#L33-L179) and `CudaGraphManager` [vllm/v1/worker/gpu/cudagraph\_utils.py145-176](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/cudagraph_utils.py#L145-L176) It details the request execution flow, CUDA graph capture and dispatch modes (`FULL`, `PIECEWISE`, and breakable graphs), microbatch slicing (DBO), Data Parallel (DP) synchronization, and garbage collection utilities used during graph capture.

---

## 1. Model Runner Architecture and Execution Flow

`GPUModelRunner` [vllm/v1/worker/gpu/model\_runner.py33-179](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_runner.py#L33-L179) serves as the unified execution harness for both text and multimodal models, generative and embedding workloads. It is structured to remain stable and minimal, delegating model-specific logic to specialized model files [vllm/v1/worker/gpu/model\_runner.py3-7](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_runner.py#L3-L7)

During an inference step, `GPUModelRunner.execute_model` receives a `SchedulerOutput` [vllm/v1/core/sched/output.py86](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/sched/output.py#L86-L86) gathers batch request state, builds attention metadata, invokes data parallel synchronization and CUDA graph dispatch, and processes sampler outputs.

```
![架构图/流程图 1](figures/fig_001.svg)
```

*Figure 1: GPUModelRunner execution pipeline mapping to code entities [vllm/v1/worker/gpu/model\_runner.py33-179](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_runner.py#L33-L179)*

Sources: [vllm/v1/worker/gpu/model\_runner.py3-179](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_runner.py#L3-L179) [vllm/v1/core/sched/output.py86](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/sched/output.py#L86-L86)

---

## 2. CudaGraphManager Modes (FULL, PIECEWISE, Breakable)

CUDA graph capture and replay are managed by `CudaGraphManager` [vllm/v1/worker/gpu/cudagraph\_utils.py145-176](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/cudagraph_utils.py#L145-L176) It categorizes execution requests using `BatchExecutionDescriptor` [vllm/v1/worker/gpu/cudagraph\_utils.py75-90](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/cudagraph_utils.py#L75-L90) tracking shape parameters such as `cg_mode`, `num_tokens`, `num_reqs`, `uniform_token_count`, `max_query_len`, and `num_ubatches` [vllm/v1/worker/gpu/cudagraph\_utils.py75-90](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/cudagraph_utils.py#L75-L90)

The engine supports multiple CUDA graph execution modes:

- **`FULL`**: Captures the entire forward pass and attention operations under fixed shapes and token counts, providing maximum performance for uniform decode batches [vllm/v1/worker/gpu/cudagraph\_utils.py145-176](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/cudagraph_utils.py#L145-L176)
- **`PIECEWISE`**: Captures subgraphs or allows dynamic request counts (`num_reqs = None`), accommodating variable request padding and mixed prefill-decode workloads [vllm/v1/worker/gpu/cudagraph\_utils.py75-90](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/cudagraph_utils.py#L75-L90)
- **Breakable Graphs**: Integrated via `BreakableCUDAGraphWrapper` [vllm/compilation/breakable\_cudagraph.py34-36](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/compilation/breakable_cudagraph.py#L34-L36) enabling safe execution when encountering graph breaks or dynamic control flow by wrapping subgraphs with `TorchCompileWithNoGuardsWrapper` [vllm/v1/worker/gpu/cudagraph\_utils.py136-142](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/cudagraph_utils.py#L136-L142)

```
![架构图/流程图 2](figures/fig_002.svg)
```

*Figure 2: CUDA graph mode dispatch flow within `CudaGraphManager` [vllm/v1/worker/gpu/cudagraph\_utils.py75-176](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/cudagraph_utils.py#L75-L176)*

Sources: [vllm/v1/worker/gpu/cudagraph\_utils.py75-176](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/cudagraph_utils.py#L75-L176) [vllm/compilation/breakable\_cudagraph.py34-36](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/compilation/breakable_cudagraph.py#L34-L36)

---

## 3. Microbatch Slicing (DBO) and DP Synchronization

To prevent GPU memory spikes and balance workloads across data parallel ranks, `GPUModelRunner` incorporates microbatch slicing (DBO) and DP synchronization helpers [vllm/v1/worker/gpu/model\_runner.py130](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_runner.py#L130-L130)

- **Microbatch Slicing (DBO)**: Batches can be partitioned into `num_ubatches` microbatches as defined in `BatchExecutionDescriptor` [vllm/v1/worker/gpu/cudagraph\_utils.py88-89](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/cudagraph_utils.py#L88-L89) This allows large prompts or dense batches to be split and executed sequentially while preserving memory footprints.
- **DP Synchronization (`dispatch_cg_and_sync_dp`)**: Located in [vllm/v1/worker/gpu/dp\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/dp_utils.py) this function synchronizes sequence lengths, token counts, and execution modes across data-parallel ranks before graph selection or forward execution. If an idle DP rank participates, it schedules a dummy batch padded to match peer token counts [tests/v1/worker/test\_gpu\_model\_runner\_v2.py95-102](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_model_runner_v2.py#L95-L102)

Sources: [vllm/v1/worker/gpu/model\_runner.py130](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_runner.py#L130-L130) [vllm/v1/worker/gpu/cudagraph\_utils.py88-89](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/cudagraph_utils.py#L88-L89) [tests/v1/worker/test\_gpu\_model\_runner\_v2.py95-102](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_model_runner_v2.py#L95-L102)

---

## 4. Garbage Collection Utilities and Warmup

Capturing CUDA graphs requires stable memory allocations and avoidance of asynchronous Python garbage collection pauses.

- **GC Freezing**: `freeze_gc_for_cudagraph_capture` [vllm/utils/gc\_utils.py81](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/utils/gc_utils.py#L81-L81) disables automatic garbage collection during graph capture phases to prevent memory fragmentation and ensure deterministic allocations.
- **Kernel Warmup**: Prior to serving and graph capture, warmup routines such as `run_mixed_prefill_decode_warmup` and `warmup_kernels` in `vllm/v1/worker/gpu/warmup.py` execute synthetic scheduler outputs [vllm/v1/worker/gpu/warmup.py165-178](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/warmup.py#L165-L178) to reserve KV blocks [tests/v1/worker/test\_gpu\_warmup\_blocks.py3-9](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_warmup_blocks.py#L3-L9) allocate lookahead token slots, and initialize JIT/Triton kernels [vllm/model\_executor/warmup/jit\_warmup.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/warmup/jit_warmup.py)

Sources: [vllm/utils/gc\_utils.py81](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/utils/gc_utils.py#L81-L81) [vllm/v1/worker/gpu/warmup.py165-178](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/warmup.py#L165-L178) [tests/v1/worker/test\_gpu\_warmup\_blocks.py3-9](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_warmup_blocks.py#L3-L9)
