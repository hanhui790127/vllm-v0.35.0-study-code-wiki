# Engine Clients and Request Lifecycle

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/2.1-engine-clients-and-request-lifecycle
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Engine Clients and Request Lifecycle

Relevant source files

- [docs/serving/data\_parallel\_deployment.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/serving/data_parallel_deployment.md?plain=1)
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
- [tests/entrypoints/common/test\_stale\_rust\_frontend.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/common/test_stale_rust_frontend.py)
- [tests/entrypoints/launchers/api\_server/test\_api\_server\_process\_manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/launchers/api_server/test_api_server_process_manager.py)
- [tests/entrypoints/llm/test\_collective\_rpc.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/llm/test_collective_rpc.py)
- [tests/entrypoints/rl/state\_transitions/test\_pause\_resume.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/rl/state_transitions/test_pause_resume.py)
- [tests/multimodal/test\_cache.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/multimodal/test_cache.py)
- [tests/renderers/test\_warmup.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/renderers/test_warmup.py)
- [tests/test\_outputs.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/test_outputs.py)
- [tests/v1/distributed/test\_async\_llm\_dp.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/distributed/test_async_llm_dp.py)
- [tests/v1/engine/test\_async\_llm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/engine/test_async_llm.py)
- [tests/v1/engine/test\_core\_engine\_actor\_manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/engine/test_core_engine_actor_manager.py)
- [tests/v1/engine/test\_dp\_world\_group\_port.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/engine/test_dp_world_group_port.py)
- [tests/v1/engine/test\_engine\_core.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/engine/test_engine_core.py)
- [tests/v1/engine/test\_engine\_core\_client.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/engine/test_engine_core_client.py)
- [tests/v1/engine/test\_llm\_engine.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/engine/test_llm_engine.py)
- [tests/v1/engine/test\_output\_processor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/engine/test_output_processor.py)
- [tests/v1/engine/test\_startup\_watch\_processes.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/engine/test_startup_watch_processes.py)
- [tests/v1/kv\_connector/unit/test\_handshake\_pp\_aggregation.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/test_handshake_pp_aggregation.py)
- [tests/v1/shutdown/conftest.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/shutdown/conftest.py)
- [tests/v1/shutdown/test\_forward\_error.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/shutdown/test_forward_error.py)
- [tests/v1/shutdown/test\_startup\_error.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/shutdown/test_startup_error.py)
- [vllm/engine/protocol.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/engine/protocol.py)
- [vllm/entrypoints/cli/serve.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/cli/serve.py)
- [vllm/entrypoints/common/stale\_rust\_frontend.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/common/stale_rust_frontend.py)
- [vllm/entrypoints/llm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/llm.py)
- [vllm/entrypoints/rl/online/api\_router.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/rl/online/api_router.py)
- [vllm/outputs.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/outputs.py)
- [vllm/v1/core/sched/interface.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/sched/interface.py)
- [vllm/v1/engine/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/__init__.py)
- [vllm/v1/engine/async\_llm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/async_llm.py)
- [vllm/v1/engine/coordinator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/coordinator.py)
- [vllm/v1/engine/core.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/core.py)
- [vllm/v1/engine/core\_client.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/core_client.py)
- [vllm/v1/engine/llm\_engine.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/llm_engine.py)
- [vllm/v1/engine/output\_processor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/output_processor.py)
- [vllm/v1/engine/parallel\_sampling.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/parallel_sampling.py)
- [vllm/v1/engine/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/utils.py)
- [vllm/v1/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/utils.py)

## Purpose and Scope

This page documents the engine client layer, request execution lifecycle, and multiprocess startup/coordination architecture in vLLM V1. It covers the roles of `AsyncLLM`, `LLMEngine`, `EngineCoreClient`, output processors, and ZeroMQ-based inter-process communication between frontend servers and worker engine processes.

Sources: [vllm/v1/engine/async\_llm.py104-122](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/async_llm.py#L104-L122), [vllm/v1/engine/core\_client.py97-106](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/core_client.py#L97-L106)

---

## 1. Engine Client Architecture (`AsyncLLM` & `LLMEngine`)

vLLM V1 abstracts the core execution engine behind high-level client interfaces that decouple API entrypoints (like HTTP servers or offline scripts) from backend model executors.

- `AsyncLLM`: An asynchronous engine client ([vllm/v1/engine/async\_llm.py104-105](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/async_llm.py#L104-L105)) built on top of `asyncio` and `uvloop` ([vllm/entrypoints/cli/serve.py8](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/cli/serve.py#L8-L8)). It manages concurrent generation streams, request admission, tokenization/detokenization, and background metric loggers ([vllm/v1/engine/async\_llm.py166-172](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/async_llm.py#L166-L172)).
- `LLMEngine`: A synchronous counterpart used for offline batch inference and scripting ([vllm/entrypoints/llm.py54](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/llm.py#L54-L54)).
- Both classes instantiate and delegate request submission and output polling to an underlying `EngineCoreClient` implementation ([vllm/v1/engine/core\_client.py97-150](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/core_client.py#L97-L150)).

### Summary of Engine Client Responsibilities

| Class / Component | Primary Module | Execution Mode | Role |
| --- | --- | --- | --- |
| `AsyncLLM` | `vllm/v1/engine/async_llm.py` | Asynchronous (`asyncio`) | Serving backend for API servers, supports streaming generators and concurrent aborts. |
| `LLMEngine` | `vllm/v1/engine/llm_engine.py` | Synchronous | Offline batch generation interface used by the `LLM` class. |
| `EngineCoreClient` | `vllm/v1/engine/core_client.py` | Abstract Interface | Transport abstraction (`Inproc`, `SyncMP`, `AsyncMP`) for communicating with `EngineCore`. |

Sources: `[vllm/v1/engine/async_llm.py:104-122]`, `[vllm/v1/engine/core_client.py:97-150]`, [vllm/entrypoints/llm.py54](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/llm.py#L54-L54)

---

## 2. `EngineCoreClient` and Transport Subsystems

The `EngineCoreClient` base class ([vllm/v1/engine/core\_client.py97-105](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/core_client.py#L97-L105)) selects the concrete transport and process topology based on configuration:

1. `InprocClient`: Runs `EngineCore` ([vllm/v1/engine/core.py132](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/core.py#L132-L132)) directly in the same Python process ([vllm/v1/engine/core\_client.py150](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/core_client.py#L150-L150)), primarily used for testing or V0 compatibility modes.
2. `SyncMPClient`: Connects a synchronous frontend to background `EngineCoreProc` workers via ZeroMQ IPC/TCP sockets ([vllm/v1/engine/core\_client.py143-148](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/core_client.py#L143-L148)).
3. `AsyncMPClient` / `DPAsyncMPClient` / `DPLBAsyncMPClient`: Asynchronous ZeroMQ clients using `zmq.asyncio` ([vllm/v1/engine/core\_client.py23](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/core_client.py#L23-L23)) to multiplex requests across single or data-parallel (DP) engine ranks ([vllm/v1/engine/core\_client.py135-187](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/core_client.py#L135-L187)).

Requests are serialized using `msgspec` ([vllm/v1/engine/core\_client.py19-20](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/core_client.py#L19-L20)) into `EngineCoreRequest` structures ([rust/src/engine-core-client/src/tests/python\_compat.py81-110](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/engine-core-client/src/tests/python_compat.py#L81-L110)). Large prompt token arrays can be passed out-of-band as raw shared memory buffers or byte-backed NumPy arrays ([vllm/v1/engine/core\_client.py87-95](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/core_client.py#L87-L95)).

Sources: `[vllm/v1/engine/core_client.py:97-187]`, `[vllm/v1/engine/core.py:132]`, [rust/src/engine-core-client/src/tests/python\_compat.py81-110](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/engine-core-client/src/tests/python_compat.py#L81-L110)

---

## 3. Request Lifecycle and Data Flow

The lifecycle of an inference request spans prompt preprocessing, queuing, core scheduling, model execution, and output collection.

### Diagram: Request Lifecycle & Data Flow

```
![架构图/流程图 1](figures/fig_001.svg)
```

Sources: `[vllm/v1/engine/async_llm.py:71-76]`, `[vllm/v1/engine/core.py:132]`, `[vllm/v1/engine/core_client.py:97]`, [rust/src/engine-core-client/src/tests/python\_compat.py81-110](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/engine-core-client/src/tests/python_compat.py#L81-L110)

1. **Ingestion & Preprocessing**: The user prompt is ingested by `AsyncLLM` or `LLMEngine` and passed to `InputProcessor` ([vllm/v1/engine/async\_llm.py71](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/async_llm.py#L71-L71)) where tokenization, multi-modal feature extraction, and prompt validation take place.
2. **Request Construction**: An `EngineCoreRequest` dataclass/struct is formulated ([rust/src/engine-core-client/src/tests/python\_compat.py81-110](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/engine-core-client/src/tests/python_compat.py#L81-L110)), containing sampling parameters, token IDs, KV hints, and priority metadata.
3. **Dispatch**: `EngineCoreClient` transmits the request across ZeroMQ sockets ([vllm/v1/engine/core\_client.py97](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/core_client.py#L97-L97)).
4. **Scheduling & Execution**: `EngineCore` (`[vllm/v1/engine/core.py:132]`) receives the request, queues it in the scheduler ([vllm/v1/core/sched/interface.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/sched/interface.py)), allocates KV cache blocks, and invokes the `Executor` model runners.
5. **Output Processing**: Generated token IDs and logprobs are packaged into `EngineCoreOutputs` ([rust/src/engine-core-client/src/tests/python\_compat.py152-166](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/engine-core-client/src/tests/python_compat.py#L152-L166)), received by the frontend's `OutputProcessor` ([vllm/v1/engine/async\_llm.py72-76](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/async_llm.py#L72-L76)), and translated into async streams of `RequestOutput` ([vllm/v1/engine/async\_llm.py44](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/async_llm.py#L44-L44)).

Sources: `[vllm/v1/engine/async_llm.py:44-76]`, `[vllm/v1/engine/core.py:132]`, `[vllm/v1/engine/core_client.py:97]`, [rust/src/engine-core-client/src/tests/python\_compat.py81-166](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/engine-core-client/src/tests/python_compat.py#L81-L166)

---

## 4. Multiprocess Startup, Handshake, and Coordination

When running in multiprocess mode (the default for multi-GPU or distributed deployments), vLLM spawns separate engine core worker processes managed via process managers and coordinated through ZeroMQ endpoints.

### Diagram: Multiprocess Engine Startup & Handshake

```
![架构图/流程图 2](figures/fig_002.svg)
```

Sources: `[vllm/entrypoints/cli/serve.py:55]`, `[vllm/v1/utils.py:168]`, `[vllm/v1/engine/utils.py:67-148]`, [rust/src/engine-core-client/src/protocol/handshake.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/engine-core-client/src/protocol/handshake.rs)

### Key Coordination Utilities

- `APIServerProcessManager`: Manages API server worker processes and monitors health status ([vllm/v1/utils.py168-174](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/utils.py#L168-L174)).
- `launch_core_engines`: Spawns background worker processes responsible for initializing the `Executor` and `EngineCore` instances ([vllm/v1/engine/utils.py67](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/utils.py#L67-L67)).
- `EngineZmqAddresses` / `EngineZmqListeners`: Encapsulates frontend ZeroMQ input/output socket bindings ([vllm/v1/engine/utils.py93-137](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/utils.py#L93-L137)).
- `EngineHandshakeMetadata`: Carries socket connection addresses and `ParallelConfig` parameters during the startup handshake ([vllm/v1/engine/utils.py140-148](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/utils.py#L140-L148)).
- `DPCoordinator`: Coordinates data-parallel ranks when using external or internal load balancers ([vllm/v1/engine/coordinator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/coordinator.py)).

Sources: `[vllm/v1/utils.py:168-204]`, `[vllm/v1/engine/utils.py:67-148]`, [vllm/v1/engine/coordinator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/coordinator.py)
