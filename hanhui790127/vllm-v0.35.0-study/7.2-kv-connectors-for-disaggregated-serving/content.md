# KV Connectors for Disaggregated Serving

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/7.2-kv-connectors-for-disaggregated-serving
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# KV Connectors for Disaggregated Serving

Relevant source files

- [docs/design/nixl\_kv\_push\_connector.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/nixl_kv_push_connector.md?plain=1)
- [docs/features/mooncake\_connector\_usage.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/mooncake_connector_usage.md?plain=1)
- [docs/features/mooncake\_store\_connector\_usage.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/mooncake_store_connector_usage.md?plain=1)
- [docs/features/moriio\_connector\_usage.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/moriio_connector_usage.md?plain=1)
- [docs/features/nixl\_connector\_compatibility.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/nixl_connector_compatibility.md?plain=1)
- [docs/features/nixl\_connector\_usage.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/nixl_connector_usage.md?plain=1)
- [tests/v1/kv\_connector/mooncake\_integration/test\_accuracy\_rocm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/mooncake_integration/test_accuracy_rocm.py)
- [tests/v1/kv\_connector/moriio\_integration/test\_write\_dummy\_e2e\_rocm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/moriio_integration/test_write_dummy_e2e_rocm.py)
- [tests/v1/kv\_connector/nixl\_integration/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/nixl_integration/__init__.py)
- [tests/v1/kv\_connector/nixl\_integration/test\_accuracy\_rocm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/nixl_integration/test_accuracy_rocm.py)
- [tests/v1/kv\_connector/rocm\_pd\_accuracy\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/rocm_pd_accuracy_utils.py)
- [tests/v1/kv\_connector/unit/moriio/test\_moriio\_connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/moriio/test_moriio_connector.py)
- [tests/v1/kv\_connector/unit/moriio/test\_moriio\_dcp\_write.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/moriio/test_moriio_dcp_write.py)
- [tests/v1/kv\_connector/unit/moriio/test\_moriio\_hetero\_tp\_write.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/moriio/test_moriio_hetero_tp_write.py)
- [tests/v1/kv\_connector/unit/moriio/test\_moriio\_hma\_scheduler.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/moriio/test_moriio_hma_scheduler.py)
- [tests/v1/kv\_connector/unit/moriio/test\_moriio\_kv\_layout.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/moriio/test_moriio_kv_layout.py)
- [tests/v1/kv\_connector/unit/moriio/test\_moriio\_pipeline\_parallel.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/moriio/test_moriio_pipeline_parallel.py)
- [tests/v1/kv\_connector/unit/moriio/test\_moriio\_tp\_ack.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/moriio/test_moriio_tp_ack.py)
- [tests/v1/kv\_connector/unit/moriio/test\_moriio\_tp\_mapping.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/moriio/test_moriio_tp_mapping.py)
- [tests/v1/kv\_connector/unit/moriio/test\_moriio\_write\_done\_routing.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/moriio/test_moriio_write_done_routing.py)
- [tests/v1/kv\_connector/unit/test\_config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/test_config.py)
- [tests/v1/kv\_connector/unit/test\_mooncake\_connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/test_mooncake_connector.py)
- [tests/v1/kv\_connector/unit/test\_mooncake\_connector\_hma.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/test_mooncake_connector_hma.py)
- [tests/v1/kv\_connector/unit/test\_mooncake\_connector\_hybrid\_mamba.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/test_mooncake_connector_hybrid_mamba.py)
- [tests/v1/kv\_connector/unit/test\_mooncake\_stats.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/test_mooncake_stats.py)
- [tests/v1/kv\_connector/unit/test\_mooncake\_store\_connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/test_mooncake_store_connector.py)
- [tests/v1/kv\_connector/unit/test\_mooncake\_store\_coordinator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/test_mooncake_store_coordinator.py)
- [tests/v1/kv\_connector/unit/test\_mooncake\_store\_hma\_e2e.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/test_mooncake_store_hma_e2e.py)
- [tests/v1/kv\_connector/unit/test\_mooncake\_store\_scheduler.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/test_mooncake_store_scheduler.py)
- [tests/v1/kv\_connector/unit/test\_mooncake\_store\_worker.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/test_mooncake_store_worker.py)
- [tests/v1/kv\_connector/unit/test\_mooncake\_transfer\_backend.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/test_mooncake_transfer_backend.py)
- [tests/v1/kv\_connector/unit/test\_multi\_connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/test_multi_connector.py)
- [tests/v1/kv\_connector/unit/test\_nixl\_connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/test_nixl_connector.py)
- [tests/v1/kv\_connector/unit/test\_nixl\_connector\_hma.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/test_nixl_connector_hma.py)
- [tests/v1/kv\_connector/unit/test\_nixl\_desc\_geometry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/test_nixl_desc_geometry.py)
- [tests/v1/kv\_connector/unit/test\_nixl\_push\_connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/test_nixl_push_connector.py)
- [tests/v1/kv\_connector/unit/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/utils.py)
- [vllm/distributed/kv\_transfer/kv\_connector/factory.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/factory.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/base.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/base.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/lmcache\_mp\_connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/lmcache_mp_connector.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/mooncake/mooncake\_connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/mooncake/mooncake_connector.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/mooncake/mooncake\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/mooncake/mooncake_utils.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/mooncake/stats.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/mooncake/stats.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/mooncake/transfer/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/mooncake/transfer/__init__.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/mooncake/transfer/backend.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/mooncake/transfer/backend.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/mooncake/transfer/te.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/mooncake/transfer/te.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/mooncake\_store/connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/mooncake_store/connector.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/mooncake\_store/data.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/mooncake_store/data.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/mooncake\_store/scheduler.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/mooncake_store/scheduler.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/mooncake\_store/store\_service.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/mooncake_store/store_service.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/mooncake\_store/worker.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/mooncake_store/worker.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/moriio/moriio\_common.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/moriio/moriio_common.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/moriio/moriio\_connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/moriio/moriio_connector.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/moriio/moriio\_engine.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/moriio/moriio_engine.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/moriio/moriio\_layout.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/moriio/moriio_layout.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/moriio/moriio\_tp\_mapping.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/moriio/moriio_tp_mapping.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/multi\_connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/multi_connector.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/nixl/base\_scheduler.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/nixl/base_scheduler.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/nixl/base\_worker.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/nixl/base_worker.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/nixl/connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/nixl/connector.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/nixl/metadata.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/nixl/metadata.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/nixl/pull\_scheduler.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/nixl/pull_scheduler.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/nixl/pull\_worker.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/nixl/pull_worker.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/nixl/push\_scheduler.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/nixl/push_scheduler.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/nixl/push\_worker.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/nixl/push_worker.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/offloading/state.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/offloading/state.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/offloading/store\_triggers/base.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/offloading/store_triggers/base.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/offloading/store\_triggers/candidates.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/offloading/store_triggers/candidates.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/offloading/store\_triggers/on\_compute.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/offloading/store_triggers/on_compute.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/offloading/store\_triggers/on\_handoff.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/offloading/store_triggers/on_handoff.py)

## Purpose and Scope

Disaggregated serving separates the prefill (producer) phase from the decode (consumer) phase across different worker groups or nodes. The KV transfer subsystem in vLLM v0.35.0 V1 engine manages this synchronization, KV cache layout translation, memory registration, and remote transport. This wiki page details the architecture and implementation of the V1 KV connectors, focusing on the `KVConnectorBase_V1` protocol, NIXL (pull and push variants), MoRIIO, Mooncake (connector and store), MultiConnector, and the connector factory/configuration system.

Sources:

- `vllm/distributed/kv_transfer/kv_connector/v1/base.py` [vllm/distributed/kv\_transfer/kv\_connector/v1/base.py1-120](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/base.py#L1-L120)
- `vllm/distributed/kv_transfer/kv_connector/factory.py` [vllm/distributed/kv\_transfer/kv\_connector/factory.py1-100](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/factory.py#L1-L100)

---

## 1. Core Protocol: `KVConnectorBase_V1` and Factory

The abstract base class `KVConnectorBase_V1` defines the protocol implemented by all V1 KV transfer connectors. It coordinates between the engine scheduler and worker execution paths.

```
+-------------------------------------------------------------------------+
|                  "KVConnectorBase_V1 Protocol"                          |
+-------------------------------------------------------------------------+
|  - "build_connector_meta()"                                             |
|  - "update_state_after_alloc()"                                         |
|  - "start_load_kv()"                                                    |
|  - "get_finished()"                                                     |
|  - "request_finished()"                                                 |
+-------------------------------------------------------------------------+
       ^                         ^                         ^
       | implements              | implements              | implements
+------+---------------+   +-----+---------------+   +-----+---------------+
| "NixlConnector"      |   | "MooncakeConnector" |   | "MoRIIOConnector"   |
| (vllm/distributed/   |   | (vllm/distributed/   |   | (vllm/distributed/   |
|  kv_transfer/.../    |   |  kv_transfer/.../    |   |  kv_transfer/.../    |
|  connector.py)       |   |  mooncake_connector) |   |  moriio_connector)   |
+----------------------+   +----------------------+   +----------------------+
```

*Diagram 1: Bridging natural language connector concepts to code entities via `KVConnectorBase_V1`.*

Sources:

- `vllm/distributed/kv_transfer/kv_connector/v1/base.py` [vllm/distributed/kv\_transfer/kv\_connector/v1/base.py1-150](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/base.py#L1-L150)
- `vllm/distributed/kv_transfer/kv_connector/factory.py` [vllm/distributed/kv\_transfer/kv\_connector/factory.py1-120](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/factory.py#L1-L120)

---

## 2. NIXL Connector (Pull and Push Modes)

The NIXL connector uses the `NixlWrapper` backend for high-performance RDMA/UCX memory registration and transfer control. It operates in two principal topologies: **Pull (READ)** and **Push (WRITE)**.

### Architecture and Data Flow

```
+--------------------+                       +--------------------+
|  "NixlConnector"   |                       | "NixlPushConnector"|
|  ("Pull Mode")     |                       |  ("Push Mode")     |
+--------------------+                       +--------------------+
| - Scheduler:       |                       | - Scheduler:       |
|   "NixlConnector-  |                       |   "NixlPush-       |
|    Scheduler"      |                       |    Scheduler"      |
| - Worker:          |                       | - Worker:          |
|   "NixlPull-       |                       |   "NixlPush-       |
|    ConnectorWorker"|                       |    ConnectorWorker"|
+--------------------+                       +--------------------+
       |                                              |
       v                                              v
Reads remote KV via RDMA                       Pushes KV via WRITE op
when consumer requests                         upon prefill completion
```

*Diagram 2: NIXL Pull vs Push worker and scheduler entities.*

### Key Classes and Functions

- `NixlBaseConnectorWorker` (`vllm/distributed/kv_transfer/kv_connector/v1/nixl/base_worker.py`): Implements common memory registration, hybrid layout splitting, and handshake validation [vllm/distributed/kv\_transfer/kv\_connector/v1/nixl/base\_worker.py1-180](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/nixl/base_worker.py#L1-L180)
- `NixlPullConnectorWorker` (`vllm/distributed/kv_transfer/kv_connector/v1/nixl/pull_worker.py`): Handles consumer-side `start_load_kv` by posting non-blocking RDMA READ requests [vllm/distributed/kv\_transfer/kv\_connector/v1/nixl/pull\_worker.py36-95](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/nixl/pull_worker.py#L36-L95)
- `NixlPushConnectorWorker` (`vllm/distributed/kv_transfer/kv_connector/v1/nixl/push_worker.py`): Manages a dedicated `nixl-push-writer` thread that matches producer-side finished blocks with consumer-side `PUSH_REG` notifications to issue RDMA WRITE transfers [vllm/distributed/kv\_transfer/kv\_connector/v1/nixl/push\_worker.py1-150](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/nixl/push_worker.py#L1-L150)

Sources:

- `vllm/distributed/kv_transfer/kv_connector/v1/nixl/base_worker.py` [vllm/distributed/kv\_transfer/kv\_connector/v1/nixl/base\_worker.py1-190](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/nixl/base_worker.py#L1-L190)
- `vllm/distributed/kv_transfer/kv_connector/v1/nixl/pull_worker.py` [vllm/distributed/kv\_transfer/kv\_connector/v1/nixl/pull\_worker.py1-152](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/nixl/pull_worker.py#L1-L152)
- `vllm/distributed/kv_transfer/kv_connector/v1/nixl/push_worker.py` [vllm/distributed/kv\_transfer/kv\_connector/v1/nixl/push\_worker.py1-160](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/nixl/push_worker.py#L1-L160)
- `tests/v1/kv_connector/unit/test_nixl_connector.py` [tests/v1/kv\_connector/unit/test\_nixl\_connector.py1-210](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/test_nixl_connector.py#L1-L210)

---

## 3. MoRIIO Connector

The MoRIIO connector (`MoRIIOConnector`) provides an alternative high-performance RDMA transport backend designed around the `mori.io` engine (`MoRIIOWrapper`, `MoRIIOWriter`) [vllm/distributed/kv\_transfer/kv\_connector/v1/moriio/moriio\_connector.py1-175](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/moriio/moriio_connector.py#L1-L175) It supports heterogeneous tensor parallel (TP) mapping, DCP write runs, and Mamba state offset layout transformations [vllm/distributed/kv\_transfer/kv\_connector/v1/moriio/moriio\_layout.py1-100](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/moriio/moriio_layout.py#L1-L100)

Sources:

- `vllm/distributed/kv_transfer/kv_connector/v1/moriio/moriio_connector.py` [vllm/distributed/kv\_transfer/kv\_connector/v1/moriio/moriio\_connector.py1-216](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/moriio/moriio_connector.py#L1-L216)

---

## 4. Mooncake Connector and Mooncake Store

Mooncake provides two integration tiers: `MooncakeConnector` (which interfaces with the external Mooncake `TransferEngine`) and `MooncakeStoreConnector` (which embeds a distributed key-value store using `ChunkedTokenDatabase` and `HeadMajorStoreLayout` / `TokenMajorStoreLayout`).

```
+-----------------------------------------------------------------+
|                  "Mooncake Subsystem Architecture"              |
+-----------------------------------------------------------------+
|  - "MooncakeConnector"                                          |
|    ("vllm/distributed/kv_transfer/kv_connector/v1/mooncake/")   |
|  - "MooncakeStoreConnector" & "ChunkedTokenDatabase"            |
|    ("vllm/distributed/kv_transfer/kv_connector/v1/              |
|      mooncake_store/")                                          |
+-----------------------------------------------------------------+
```

*Diagram 3: Mooncake connector and store code components.*

Sources:

- `vllm/distributed/kv_transfer/kv_connector/v1/mooncake/mooncake_connector.py` [vllm/distributed/kv\_transfer/kv\_connector/v1/mooncake/mooncake\_connector.py1-191](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/mooncake/mooncake_connector.py#L1-L191)
- `vllm/distributed/kv_transfer/kv_connector/v1/mooncake_store/worker.py` [vllm/distributed/kv\_transfer/kv\_connector/v1/mooncake\_store/worker.py1-218](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/mooncake_store/worker.py#L1-L218)

---

## 5. MultiConnector Architecture

When multiple transfer backends or tiering strategies are required simultaneously, `MultiKVConnector` aggregates them. It delegates scheduler metadata building, load initiation, and completion polling across an ordered sequence of underlying connectors, merging `KVConnectorStats` into `MultiKVConnectorStats`.

Sources:

- `vllm/distributed/kv_transfer/kv_connector/v1/multi_connector.py` [vllm/distributed/kv\_transfer/kv\_connector/v1/multi\_connector.py1-150](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/multi_connector.py#L1-L150)
- `tests/v1/kv_connector/unit/test_multi_connector.py` [tests/v1/kv\_connector/unit/test\_multi\_connector.py1-100](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/test_multi_connector.py#L1-L100)
