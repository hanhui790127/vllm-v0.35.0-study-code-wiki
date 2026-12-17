# Executors and Process Management

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/2.4-executors-and-process-management
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Executors and Process Management

Relevant source files

- [tests/config/test\_watchdog\_config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/config/test_watchdog_config.py)
- [tests/distributed/test\_file\_store.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_file_store.py)
- [tests/distributed/test\_shm\_broadcast.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_shm_broadcast.py)
- [tests/utils\_/test\_network\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/utils_/test_network_utils.py)
- [tests/utils\_/test\_watch\_dog.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/utils_/test_watch_dog.py)
- [tests/v1/core/test\_prefix\_replay.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/core/test_prefix_replay.py)
- [tests/v1/engine/test\_batch\_queue\_pp\_admission.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/engine/test_batch_queue_pp_admission.py)
- [tests/v1/engine/test\_engine\_core\_shutdown\_signal.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/engine/test_engine_core_shutdown_signal.py)
- [tests/v1/engine/test\_inputs\_during\_step.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/engine/test_inputs_during_step.py)
- [tests/v1/executor/test\_future\_wrapper\_poll.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/executor/test_future_wrapper_poll.py)
- [tests/v1/executor/test\_multiproc\_executor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/executor/test_multiproc_executor.py)
- [tests/v1/executor/test\_multiproc\_executor\_timeout.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/executor/test_multiproc_executor_timeout.py)
- [tests/v1/kv\_connector/unit/test\_decode\_bench\_connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/test_decode_bench_connector.py)
- [tests/v1/kv\_connector/unit/test\_simple\_cpu\_offload\_connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/test_simple_cpu_offload_connector.py)
- [tests/v1/kv\_connector/unit/test\_simple\_cpu\_offload\_metrics.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/test_simple_cpu_offload_metrics.py)
- [tests/v1/simple\_kv\_offload/conftest.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/simple_kv_offload/conftest.py)
- [tests/v1/simple\_kv\_offload/test\_hip\_mem\_ops.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/simple_kv_offload/test_hip_mem_ops.py)
- [tests/v1/simple\_kv\_offload/test\_host\_buffer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/simple_kv_offload/test_host_buffer.py)
- [tests/v1/simple\_kv\_offload/test\_integration.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/simple_kv_offload/test_integration.py)
- [tests/v1/simple\_kv\_offload/test\_kv\_events.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/simple_kv_offload/test_kv_events.py)
- [tests/v1/simple\_kv\_offload/test\_scheduler.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/simple_kv_offload/test_scheduler.py)
- [tests/v1/simple\_kv\_offload/test\_worker.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/simple_kv_offload/test_worker.py)
- [tests/v1/worker/test\_worker\_base.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_worker_base.py)
- [vllm/config/watchdog\_config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/watchdog_config.py)
- [vllm/distributed/device\_communicators/shm\_broadcast.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/shm_broadcast.py)
- [vllm/distributed/device\_communicators/shm\_tensor\_arena.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/shm_tensor_arena.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/decode\_bench\_connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/decode_bench_connector.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/simple\_cpu\_offload\_connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/simple_cpu_offload_connector.py)
- [vllm/utils/host\_memory.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/utils/host_memory.py)
- [vllm/utils/network\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/utils/network_utils.py)
- [vllm/utils/watch\_dog.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/utils/watch_dog.py)
- [vllm/v1/core/sched/pp\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/sched/pp_utils.py)
- [vllm/v1/executor/abstract.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/executor/abstract.py)
- [vllm/v1/executor/multiproc\_executor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/executor/multiproc_executor.py)
- [vllm/v1/executor/uniproc\_executor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/executor/uniproc_executor.py)
- [vllm/v1/hisparse/backend.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/hisparse/backend.py)
- [vllm/v1/simple\_kv\_offload/copy\_backend.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/simple_kv_offload/copy_backend.py)
- [vllm/v1/simple\_kv\_offload/cuda\_mem\_ops.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/simple_kv_offload/cuda_mem_ops.py)
- [vllm/v1/simple\_kv\_offload/disk\_backend.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/simple_kv_offload/disk_backend.py)
- [vllm/v1/simple\_kv\_offload/host\_buffer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/simple_kv_offload/host_buffer.py)
- [vllm/v1/simple\_kv\_offload/manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/simple_kv_offload/manager.py)
- [vllm/v1/simple\_kv\_offload/metrics.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/simple_kv_offload/metrics.py)
- [vllm/v1/simple\_kv\_offload/worker.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/simple_kv_offload/worker.py)
- [vllm/v1/worker/worker\_base.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/worker_base.py)

## Purpose and Scope

This page details the V1 execution layer and process management architecture in vLLM (`vllm/v1/executor/`). It covers the abstract `Executor` interface and its concrete realizations (`MultiprocExecutor` and `UniProcExecutor`), high-performance cross-process coordination via shared-memory message queues and `SpinCondition`, the `WorkerBase` interface [vllm/v1/worker/worker\_base.py51-179](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/worker_base.py#L51-L179) system watchdog monitoring, and robust fault-tolerant shutdown mechanisms.

---

## 1. Executor Hierarchy and Control Flow

The `Executor` base class [vllm/v1/executor/abstract.py56-107](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/executor/abstract.py#L56-L107) acts as the control-plane coordinator between the engine core (`EngineCore`) and model execution workers. Depending on the distributed configuration (`parallel_config.distributed_executor_backend`), `Executor.get_class()` [vllm/v1/executor/abstract.py67-106](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/executor/abstract.py#L67-L106) resolves and instantiates the appropriate backend:

- **`UniProcExecutor`**: Executes models within a single process (useful for single-GPU or debugging modes).
- **`MultiprocExecutor`**: Spawns multiple worker processes across tensor-parallel (TP), pipeline-parallel (PP), and context-parallel (PCP) groups [vllm/v1/executor/multiproc\_executor.py150-184](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/executor/multiproc_executor.py#L150-L184)
- **`RayExecutorV2`**: Distributed orchestration via Ray.

```
![架构图/流程图 1](figures/fig_001.svg)
```

*Sources: `vllm/v1/executor/abstract.py:67-106()`, `vllm/v1/executor/multiproc_executor.py:150-184()`*

`MultiprocExecutor` initializes worker environments, sets up thread limits (such as OpenMP/PyTorch thread counts), establishes inter-process communication channels, and registers a weakref finalizer to guarantee clean termination on exit [vllm/v1/executor/multiproc\_executor.py150-184](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/executor/multiproc_executor.py#L150-L184)

---

## 2. Shared-Memory Broadcast and Inter-Process Communication

To bypass the overhead of standard Python queue serialization during high-frequency engine scheduling and worker updates, vLLM utilizes shared-memory message broadcasting (`vllm/distributed/device_communicators/shm_broadcast.py`).

### `SpinCondition` and `MessageQueue`

The `MessageQueue` uses shared memory segments combined with `SpinCondition` to handle low-latency worker notifications without constant CPU polling overhead. `SpinCondition` alternates between an active spin-loop and an idle state notified via zero-mq sockets or lightweight process-local signals [vllm/distributed/device\_communicators/shm\_broadcast.py123-181](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/shm_broadcast.py#L123-L181)

```
![架构图/流程图 2](figures/fig_002.svg)
```

*Sources: `vllm/distributed/device_communicators/shm_broadcast.py:123-181()`*

---

## 3. Worker Base and Lifecycle (`WorkerBase`)

All hardware-specific worker implementations inherit from `WorkerBase` [vllm/v1/worker/worker\_base.py51-179](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/worker_base.py#L51-L179) The worker base abstracts device initialization, tensor parallelism grouping, model loading, memory profiling, compilation, and KV cache layout configurations.

### Key `WorkerBase` Responsibilities

- **Initialization**: Sets up rank identifiers, local ranks, and device placement [vllm/v1/worker/worker\_base.py51-98](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/worker_base.py#L51-L98)
- **KV Cache Management**: Exposes methods like `get_kv_cache_layer_configs()` and `extend_kv_cache()` to coordinate memory slicing with the engine scheduler [vllm/v1/worker/worker\_base.py110-153](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/worker_base.py#L110-L153)
- **Health and Polling**: Implements lightweight liveness checks (`check_health()`), readiness probes (`probe_forward()`), and asynchronous KV transfer polling (`poll_kv_transfers()`) [vllm/v1/worker/worker\_base.py155-179](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/worker_base.py#L155-L179)

```
![架构图/流程图 3](figures/fig_003.svg)
```

*Sources: `vllm/v1/worker/worker_base.py:51-179()`*

---

## 4. Watchdog, Shutdown, and Fault Tolerance

Process management in distributed LLM serving requires robust fault detection to prevent deadlocks when subprocesses hang during kernel compilation, weight loading, or multi-node collective operations (e.g., NCCL barriers).

### System Watchdog

The watchdog utility (`vllm/utils/watch_dog.py`) runs a background monitor thread that tracks process heartbeats and execution timeouts. If an operation exceeds its designated threshold or a worker process crashes unexpectedly, the watchdog triggers cascading termination signals.

### Shutdown and Cleanup Flow

When an executor encounters an unrecoverable failure or receives a termination signal:

1. **Weakref Finalization**: `MultiprocExecutor` uses `weakref.finalize` to guarantee that `self.shutdown()` is invoked when the executor reference is collected [vllm/v1/executor/multiproc\_executor.py157-160](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/executor/multiproc_executor.py#L157-L160)
2. **Process Termination**: Active worker processes receive SIGTERM (followed by SIGKILL if unresponsive).
3. **Resource Reclamation**: Shared memory blocks, ZMQ sockets, and device communicators (such as NCCL process groups) are explicitly torn down to prevent resource leaks.
4. **Failure Callbacks**: Custom `FailureCallback` hooks can be registered to alert external orchestration layers or orchestrate clean request retries [vllm/v1/executor/multiproc\_executor.py161-163](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/executor/multiproc_executor.py#L161-L163)

```
![架构图/流程图 4](figures/fig_004.svg)
```

*Sources: `vllm/v1/executor/multiproc_executor.py:150-184()`, `vllm/utils/watch_dog.py()`*
