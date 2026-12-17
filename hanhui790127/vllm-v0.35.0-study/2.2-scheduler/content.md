# Scheduler

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/2.2-scheduler
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Scheduler

Relevant source files

- [tests/v1/core/test\_async\_scheduler.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/core/test_async_scheduler.py)
- [tests/v1/core/test\_deferred\_block\_free.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/core/test_deferred_block_free.py)
- [tests/v1/core/test\_output.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/core/test_output.py)
- [tests/v1/core/test\_scheduler.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/core/test_scheduler.py)
- [tests/v1/core/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/core/utils.py)
- [tests/v1/e2e/general/test\_async\_scheduling.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/e2e/general/test_async_scheduling.py)
- [tests/v1/e2e/general/test\_pooling\_chunked\_prefill.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/e2e/general/test_pooling_chunked_prefill.py)
- [tests/v1/e2e/general/test\_streaming\_input.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/e2e/general/test_streaming_input.py)
- [tests/v1/streaming\_input/test\_async\_llm\_streaming.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/streaming_input/test_async_llm_streaming.py)
- [tests/v1/streaming\_input/test\_gpu\_model\_runner\_v2\_streaming.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/streaming_input/test_gpu_model_runner_v2_streaming.py)
- [tests/v1/streaming\_input/test\_scheduler\_streaming.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/streaming_input/test_scheduler_streaming.py)
- [vllm/config/scheduler.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/scheduler.py)
- [vllm/multimodal/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/utils.py)
- [vllm/v1/core/sched/async\_scheduler.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/sched/async_scheduler.py)
- [vllm/v1/core/sched/output.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/sched/output.py)
- [vllm/v1/core/sched/scheduler.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/sched/scheduler.py)
- [vllm/v1/request.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/request.py)

## Purpose and Scope

This page details the implementation of the V1 engine scheduler within vLLM, comprising `Scheduler`, `AsyncScheduler`, data transfer structures (`SchedulerOutput`, `NewRequestData`, `CachedRequestData`), priority/FCFS scheduling policies, chunked prefill mechanics, preemption strategies, streaming input handlers, and deferred KV block freeing.

Sources: `vllm/v1/core/sched/scheduler.py:103-165` [vllm/v1/core/sched/scheduler.py103-165](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/sched/scheduler.py#L103-L165) `vllm/v1/core/sched/async_scheduler.py:10-63` [vllm/v1/core/sched/async\_scheduler.py10-62](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/sched/async_scheduler.py#L10-L62) `vllm/v1/core/sched/output.py:42-169` [vllm/v1/core/sched/output.py42-169](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/sched/output.py#L42-L169)

---

## 1. Core Architecture: `Scheduler` and `AsyncScheduler`

The `Scheduler` class [vllm/v1/core/sched/scheduler.py103-165](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/sched/scheduler.py#L103-L165) acts as the core controller for the request lifecycle inside `EngineCore`. It manages waiting queues, running sequences, token budgeting, and KV cache block allocations via `KVCacheManager` [vllm/v1/core/sched/scheduler.py47](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/sched/scheduler.py#L47-L47)

`AsyncScheduler` [vllm/v1/core/sched/async\_scheduler.py10-62](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/sched/async_scheduler.py#L10-L62) inherits from `Scheduler` and introduces support for asynchronous scheduling, pipeline-parallel (PP) decode microbatching (`decode_stagger`) [vllm/v1/core/sched/async\_scheduler.py14-16](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/sched/async_scheduler.py#L14-L16) and speculative decoding placeholder updates [vllm/v1/core/sched/async\_scheduler.py20-52](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/sched/async_scheduler.py#L20-L52)

```
![架构图/流程图 1](figures/fig_001.svg)
```

*Figure 1: Scheduler execution flow bridging runtime operations to code symbols.*

Sources: `vllm/v1/core/sched/scheduler.py:103-165` [vllm/v1/core/sched/scheduler.py103-165](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/sched/scheduler.py#L103-L165) `vllm/v1/core/sched/async_scheduler.py:10-63` [vllm/v1/core/sched/async\_scheduler.py10-62](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/sched/async_scheduler.py#L10-L62)

---

## 2. Data Structures: `SchedulerOutput`, `NewRequestData`, and `CachedRequestData`

To communicate instructions from the scheduler to workers and model runners, the scheduler builds a batch descriptor known as `SchedulerOutput`. This object encapsulates:

- `NewRequestData`: Contains prompt token IDs, multi-modal features (`mm_features`), block IDs, and sampling parameters for newly admitted or resumed requests [vllm/v1/core/sched/output.py42-84](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/sched/output.py#L42-L84)
- `CachedRequestData`: Manages requests already running in the decode phase, tracking `new_token_ids`, `new_block_ids`, and computed token counts [vllm/v1/core/sched/output.py141-169](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/sched/output.py#L141-L169)

```
![架构图/流程图 2](figures/fig_002.svg)
```

*Data Flow: Scheduler output generation and worker consumption.*

Sources: `vllm/v1/core/sched/output.py:42-169` [vllm/v1/core/sched/output.py42-169](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/sched/output.py#L42-L169) `vllm/v1/core/sched/scheduler.py:103-165` [vllm/v1/core/sched/output.py42-169](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/sched/output.py#L42-L169)

---

## 3. Scheduling Policies: FCFS and Priority Queues

Requests waiting for admission are organized inside a `RequestQueue` implementation governed by `SchedulerPolicy` (`"fcfs"` or `"priority"`) [vllm/config/scheduler.py20](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/scheduler.py#L20-L20)

- **FCFS (First-Come, First-Served)**: Orders requests strictly by their `arrival_time`.
- **Priority**: Orders requests by an explicit integer priority field (`priority` attribute on `Request`) [vllm/v1/request.py77-90](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/request.py#L77-L90) followed by arrival time for tie-breaking.

Sources: `vllm/v1/core/sched/request_queue.py` [vllm/v1/core/sched/request\_queue.py1](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/sched/request_queue.py#L1-L1) `vllm/config/scheduler.py:20-20` [vllm/config/scheduler.py20](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/scheduler.py#L20-L20)

---

## 4. Chunked Prefill and Prefill Caching

To prevent long prompts from starving decode requests, the scheduler supports **chunked prefill**. The configuration parameters `long_prefill_token_threshold` and `long_prefill_token_threshold_adaptive` control whether prompts are split across multiple iterations [vllm/config/scheduler.py104-117](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/scheduler.py#L104-L117):

- When a prompt exceeds the token limit, only a chunk is scheduled per iteration.
- **Automatic Prefix Caching (APC)** works alongside chunked prefill by computing block hashes and matching cached KV blocks via `KVCacheManager`, reducing redundant prefill computation.

Sources: `vllm/config/scheduler.py:104-117` [vllm/config/scheduler.py104-117](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/scheduler.py#L104-L117) `vllm/v1/core/sched/scheduler.py:103-165` [vllm/v1/core/sched/scheduler.py103-165](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/sched/scheduler.py#L103-L165)

---

## 5. Preemption Management

When the system runs out of physical KV cache blocks and cannot admit new requests or advance running ones, the scheduler triggers **preemption**.

- Requests are preempted based on policy rules (e.g., lowest priority or most recently started).
- Preempted requests have their status updated to `RequestStatus.PREEMPTED` [tests/v1/core/test\_scheduler.py171](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/core/test_scheduler.py#L171-L171) and their allocated KV blocks are freed back to the pool, allowing higher-priority requests to proceed.

Sources: `tests/v1/core/test_scheduler.py:170-176` [tests/v1/core/test\_scheduler.py170-176](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/core/test_scheduler.py#L170-L176) `vllm/v1/core/sched/scheduler.py:103-165` [vllm/v1/core/sched/scheduler.py103-165](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/sched/scheduler.py#L103-L165)

---

## 6. Streaming Input and Session Continuation

vLLM V1 supports streaming inputs where chat sessions or long-running requests can append prompt tokens dynamically via `StreamingUpdate` [vllm/v1/request.py36-61](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/request.py#L36-L61)

- When a request finishes a generation chunk or waits for further inputs, its state transitions to `RequestStatus.WAITING_FOR_STREAMING_REQ` [tests/v1/streaming\_input/test\_scheduler\_streaming.py143](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/streaming_input/test_scheduler_streaming.py#L143-L143)
- Once continuation data arrives via `add_request()`, the scheduler re-associates the session and resumes processing without losing historical KV cache context.

Sources: `vllm/v1/request.py:36-61` [vllm/v1/request.py36-61](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/request.py#L36-L61) `tests/v1/streaming_input/test_scheduler_streaming.py:108-163` [tests/v1/streaming\_input/test\_scheduler\_streaming.py108-163](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/streaming_input/test_scheduler_streaming.py#L108-L163)

---

## 7. Deferred Block Free and Resource Recycling

To prevent race conditions where KV cache blocks are released while still referenced by in-flight execution steps or CUDA graphs, the scheduler employs **deferred block freeing**.

- Freed blocks from finished or preempted requests are placed into a pending deletion queue.
- Blocks are recycled only after the execution engine confirms completion of the step referencing them.

Sources: `tests/v1/core/test_deferred_block_free.py` [tests/v1/core/test\_deferred\_block\_free.py1](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/core/test_deferred_block_free.py#L1-L1) `vllm/v1/core/sched/scheduler.py:103-165` [vllm/v1/core/sched/scheduler.py103-165](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/sched/scheduler.py#L103-L165)
