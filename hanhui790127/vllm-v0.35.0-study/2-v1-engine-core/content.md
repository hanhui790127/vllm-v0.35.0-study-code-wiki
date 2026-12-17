# V1 Engine Core

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/2-v1-engine-core
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# V1 Engine Core

Relevant source files

- [docs/serving/offline\_inference.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/serving/offline_inference.md?plain=1)
- [docs/training/async\_rl.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/training/async_rl.md?plain=1)
- [rust/src/engine-core-client/src/client.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/engine-core-client/src/client.rs)
- [rust/src/engine-core-client/src/client/health.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/engine-core-client/src/client/health.rs)
- [rust/src/engine-core-client/src/client/imp.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/engine-core-client/src/client/imp.rs)
- [rust/src/engine-core-client/src/client/readiness.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/engine-core-client/src/client/readiness.rs)
- [rust/src/engine-core-client/src/client/state.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/engine-core-client/src/client/state.rs)
- [rust/src/engine-core-client/src/client/stream.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/engine-core-client/src/client/stream.rs)
- [rust/src/engine-core-client/src/lib.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/engine-core-client/src/lib.rs)
- [rust/src/engine-core-client/src/metrics.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/engine-core-client/src/metrics.rs)
- [rust/src/engine-core-client/src/mock\_engine.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/engine-core-client/src/mock_engine.rs)
- [rust/src/engine-core-client/src/protocol/handshake.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/engine-core-client/src/protocol/handshake.rs)
- [rust/src/engine-core-client/src/protocol/output.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/engine-core-client/src/protocol/output.rs)
- [rust/src/engine-core-client/src/protocol/stats.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/engine-core-client/src/protocol/stats.rs)
- [rust/src/engine-core-client/src/protocol/utility.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/engine-core-client/src/protocol/utility.rs)
- [rust/src/engine-core-client/src/tests/client.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/engine-core-client/src/tests/client.rs)
- [rust/src/engine-core-client/src/tests/python\_compat.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/engine-core-client/src/tests/python_compat.py)
- [rust/src/llm/src/admission.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/llm/src/admission.rs)
- [rust/src/llm/src/lib.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/llm/src/lib.rs)
- [rust/src/llm/src/log\_stats.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/llm/src/log_stats.rs)
- [rust/src/llm/src/output.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/llm/src/output.rs)
- [rust/src/llm/src/request\_metrics.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/llm/src/request_metrics.rs)
- [rust/src/llm/tests/generate.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/llm/tests/generate.rs)
- [rust/src/metrics/Cargo.toml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/metrics/Cargo.toml)
- [rust/src/metrics/src/buckets.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/metrics/src/buckets.rs)
- [rust/src/metrics/src/lib.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/metrics/src/lib.rs)
- [rust/src/metrics/src/request.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/metrics/src/request.rs)
- [rust/src/metrics/src/scheduler/kv\_connector/mod.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/metrics/src/scheduler/kv_connector/mod.rs)
- [rust/src/metrics/src/scheduler/kv\_connector/nixl.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/metrics/src/scheduler/kv_connector/nixl.rs)
- [rust/src/metrics/src/scheduler/mod.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/metrics/src/scheduler/mod.rs)
- [rust/src/mock-engine/src/engine.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/mock-engine/src/engine.rs)
- [rust/src/remote-llm/src/lib.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/remote-llm/src/lib.rs)
- [rust/src/server/src/middleware/metrics.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/server/src/middleware/metrics.rs)
- [rust/src/server/src/serve\_tests.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/server/src/serve_tests.rs)
- [tests/entrypoints/llm/test\_collective\_rpc.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/llm/test_collective_rpc.py)
- [tests/entrypoints/rl/state\_transitions/test\_pause\_resume.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/rl/state_transitions/test_pause_resume.py)
- [tests/multimodal/test\_cache.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/multimodal/test_cache.py)
- [tests/renderers/test\_warmup.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/renderers/test_warmup.py)
- [tests/test\_outputs.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/test_outputs.py)
- [tests/v1/engine/test\_async\_llm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/engine/test_async_llm.py)
- [tests/v1/engine/test\_engine\_core.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/engine/test_engine_core.py)
- [tests/v1/engine/test\_engine\_core\_client.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/engine/test_engine_core_client.py)
- [tests/v1/engine/test\_llm\_engine.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/engine/test_llm_engine.py)
- [tests/v1/engine/test\_output\_processor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/engine/test_output_processor.py)
- [tests/v1/kv\_connector/unit/test\_handshake\_pp\_aggregation.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/test_handshake_pp_aggregation.py)
- [tests/v1/shutdown/conftest.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/shutdown/conftest.py)
- [tests/v1/shutdown/test\_forward\_error.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/shutdown/test_forward_error.py)
- [tests/v1/shutdown/test\_startup\_error.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/shutdown/test_startup_error.py)
- [vllm/engine/protocol.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/engine/protocol.py)
- [vllm/entrypoints/llm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/llm.py)
- [vllm/entrypoints/rl/online/api\_router.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/rl/online/api_router.py)
- [vllm/outputs.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/outputs.py)
- [vllm/v1/engine/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/__init__.py)
- [vllm/v1/engine/async\_llm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/async_llm.py)
- [vllm/v1/engine/core.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/core.py)
- [vllm/v1/engine/core\_client.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/core_client.py)
- [vllm/v1/engine/llm\_engine.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/llm_engine.py)
- [vllm/v1/engine/output\_processor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/output_processor.py)
- [vllm/v1/engine/parallel\_sampling.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/parallel_sampling.py)

## Purpose and Scope

This page provides a high-level overview of vLLM's V1 engine architecture. The V1 engine decouples client-facing request ingestion and output processing from the core scheduling and execution loops using an asynchronous, zero-copy ZeroMQ-based messaging architecture (`EngineCoreClient`) [vllm/v1/engine/core\_client.py97-105](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/core_client.py#L97-L105) and background worker processes (`EngineCore`) [vllm/v1/engine/core.py132-133](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/core.py#L132-L133)

For comprehensive deep dives into specific subsystems, refer to the child pages linked below:

- [Engine Clients and Request Lifecycle](/hanhui790127/vllm-v0.35.0-study/2.1-engine-clients-and-request-lifecycle)
- [Scheduler](/hanhui790127/vllm-v0.35.0-study/2.2-scheduler)
- [KV Cache Management and Prefix Caching](/hanhui790127/vllm-v0.35.0-study/2.3-kv-cache-management-and-prefix-caching)
- [Executors and Process Management](/hanhui790127/vllm-v0.35.0-study/2.4-executors-and-process-management)
- [Sampling and Structured Outputs](/hanhui790127/vllm-v0.35.0-study/2.5-sampling-and-structured-outputs)

```
![架构图/流程图 1](figures/fig_001.svg)
```

Sources: [vllm/v1/engine/async\_llm.py104-108](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/async_llm.py#L104-L108) [vllm/v1/engine/core\_client.py97-106](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/core_client.py#L97-L106) [vllm/v1/engine/core.py132-135](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/core.py#L132-L135)

---

## 2.1 Engine Clients and Request Lifecycle

The front-end client layer acts as the user-facing entry point for inference requests. `AsyncLLM` [vllm/v1/engine/async\_llm.py104-105](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/async_llm.py#L104-L105) and `LLMEngine` [vllm/v1/engine/llm\_engine.py54-55](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/llm_engine.py#L54-L55) translate high-level user prompts and `SamplingParams` into serialized `EngineCoreRequest` structures [rust/src/engine-core-client/src/protocol/request.rs26](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/engine-core-client/src/protocol/request.rs#L26-L26) These requests are pushed through `EngineCoreClient` implementations [vllm/v1/engine/core\_client.py97-105](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/core_client.py#L97-L105) (such as `AsyncMPClient` or `InprocClient`) across process boundaries to the background engine core.

Once outputs are generated by the model runners, the `OutputProcessor` converts raw `EngineCoreOutputs` back into standard `RequestOutput` objects for streaming or batch delivery.

For details, see [Engine Clients and Request Lifecycle](/hanhui790127/vllm-v0.35.0-study/2.1-engine-clients-and-request-lifecycle).

Sources: [vllm/v1/engine/async\_llm.py104-108](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/async_llm.py#L104-L108) [vllm/v1/engine/llm\_engine.py54-56](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/llm_engine.py#L54-L56) [vllm/v1/engine/core\_client.py97-106](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/core_client.py#L97-L106)

---

## 2.2 Scheduler

The `Scheduler` is responsible for managing the request queue, deciding which requests to prefill or decode in each iteration, and allocating KV cache blocks. It handles chunked prefill policies, priority/FCFS scheduling, request preemption, and deferred block freeing. The scheduling loop produces a `SchedulerOutput` structure containing the batch composition, block tables, and token counts required for model execution.

For details, see [Scheduler](/hanhui790127/vllm-v0.35.0-study/2.2-scheduler).

Sources: [vllm/v1/core/sched/interface.py77-78](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/sched/interface.py#L77-L78)

---

## 2.3 KV Cache Management and Prefix Caching

KV Cache management in the V1 engine is centered around the `BlockPool` and `KVCacheManager` abstractions. These components coordinate physical block allocation, reference counting, and copy-on-write (CoW) mechanics. Automatic prefix caching hashes prompt tokens to enable fast cache hits across requests, while supporting specialized layouts such as hybrid/Mamba state management and tiered storage (`HiSparse`).

For details, see [KV Cache Management and Prefix Caching](/hanhui790127/vllm-v0.35.0-study/2.3-kv-cache-management-and-prefix-caching).

Sources: [vllm/v1/core/single\_type\_kv\_cache\_manager.py79-82](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/single_type_kv_cache_manager.py#L79-L82)

---

## 2.4 Executors and Process Management

Executors manage the lifecycle of parallel worker processes across tensor parallelism (TP), pipeline parallelism (PP), and data parallelism (DP). The `MultiprocExecutor` launches and coordinates worker processes, manages shared-memory broadcasts, and implements watchdog protocols to handle faults, crashes, and graceful shutdowns.

For details, see [Executors and Process Management](/hanhui790127/vllm-v0.35.0-study/2.4-executors-and-process-management).

Sources: [vllm/v1/executor/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/executor/__init__.py)

---

## 2.5 Sampling and Structured Outputs

The sampling subsystem processes model logits to select output token IDs based on `SamplingParams`. It implements top-k, top-p, minimum-p, repetition/frequency penalties, logit bias, and gumbel sampling. Additionally, structured output backends (such as `xgrammar`, `outlines`, and `guidance`) constrain generation patterns via dynamic mask generation.

For details, see [Sampling and Structured Outputs](/hanhui790127/vllm-v0.35.0-study/2.5-sampling-and-structured-outputs).

Sources: [vllm/v1/structured\_output.py121](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/structured_output.py#L121-L121)

---

```
![架构图/流程图 2](figures/fig_002.svg)
```

Sources: [vllm/v1/engine/async\_llm.py104-105](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/async_llm.py#L104-L105) [vllm/v1/engine/core\_client.py97-100](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/core_client.py#L97-L100) [vllm/v1/engine/core.py132-133](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/core.py#L132-L133) [vllm/v1/core/sched/interface.py77-78](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/sched/interface.py#L77-L78) [vllm/v1/core/single\_type\_kv\_cache\_manager.py79-82](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/single_type_kv_cache_manager.py#L79-L82) [vllm/v1/executor/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/executor/__init__.py)
