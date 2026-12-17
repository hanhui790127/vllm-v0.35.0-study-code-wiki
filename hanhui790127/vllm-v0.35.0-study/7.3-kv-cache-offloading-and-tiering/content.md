# KV Cache Offloading and Tiering

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/7.3-kv-cache-offloading-and-tiering
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# KV Cache Offloading and Tiering

Relevant source files

- [csrc/fs\_io.cpp](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/fs_io.cpp)
- [docs/features/disagg\_encoder.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/disagg_encoder.md?plain=1)
- [docs/features/kv\_offloading\_usage.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/kv_offloading_usage.md?plain=1)
- [docs/serving/parallelism\_scaling.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/serving/parallelism_scaling.md?plain=1)
- [examples/disaggregated/disaggregated\_serving/disagg\_proxy\_pushconnector\_demo.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/disaggregated/disaggregated_serving/disagg_proxy_pushconnector_demo.py)
- [examples/features/kv\_events/kv\_events\_subscriber.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/features/kv_events/kv_events_subscriber.py)
- [examples/rl/rdt\_vllm\_serve.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/rl/rdt_vllm_serve.py)
- [tests/distributed/conftest.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/conftest.py)
- [tests/distributed/test\_events.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_events.py)
- [tests/distributed/test\_kimi\_linear\_context\_parallel.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_kimi_linear_context_parallel.py)
- [tests/distributed/test\_kv\_cache\_events.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_kv_cache_events.py)
- [tests/distributed/test\_ray\_v2\_executor\_e2e.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_ray_v2_executor_e2e.py)
- [tests/v1/core/prefix\_cache/test\_partial\_prefix\_cache\_primitives.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/core/prefix_cache/test_partial_prefix_cache_primitives.py)
- [tests/v1/core/test\_encoder\_cache\_manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/core/test_encoder_cache_manager.py)
- [tests/v1/core/test\_prefix\_replay.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/core/test_prefix_replay.py)
- [tests/v1/kv\_connector/nixl\_integration/toy\_proxy\_server.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/nixl_integration/toy_proxy_server.py)
- [tests/v1/kv\_connector/unit/offloading\_connector/test\_config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/offloading_connector/test_config.py)
- [tests/v1/kv\_connector/unit/offloading\_connector/test\_events.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/offloading_connector/test_events.py)
- [tests/v1/kv\_connector/unit/offloading\_connector/test\_metrics.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/offloading_connector/test_metrics.py)
- [tests/v1/kv\_connector/unit/offloading\_connector/test\_scheduler.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/offloading_connector/test_scheduler.py)
- [tests/v1/kv\_connector/unit/offloading\_connector/test\_worker.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/offloading_connector/test_worker.py)
- [tests/v1/kv\_connector/unit/offloading\_connector/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/offloading_connector/utils.py)
- [tests/v1/kv\_connector/unit/test\_decode\_bench\_connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/test_decode_bench_connector.py)
- [tests/v1/kv\_connector/unit/test\_offloading\_connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/test_offloading_connector.py)
- [tests/v1/kv\_connector/unit/test\_simple\_cpu\_offload\_connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/test_simple_cpu_offload_connector.py)
- [tests/v1/kv\_connector/unit/test\_simple\_cpu\_offload\_metrics.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/test_simple_cpu_offload_metrics.py)
- [tests/v1/kv\_offload/conftest.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_offload/conftest.py)
- [tests/v1/kv\_offload/cpu/policies/test\_factory.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_offload/cpu/policies/test_factory.py)
- [tests/v1/kv\_offload/cpu/policies/test\_lru.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_offload/cpu/policies/test_lru.py)
- [tests/v1/kv\_offload/cpu/test\_gpu\_worker.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_offload/cpu/test_gpu_worker.py)
- [tests/v1/kv\_offload/cpu/test\_manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_offload/cpu/test_manager.py)
- [tests/v1/kv\_offload/cpu/test\_shared\_offload\_region.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_offload/cpu/test_shared_offload_region.py)
- [tests/v1/kv\_offload/test\_factory.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_offload/test_factory.py)
- [tests/v1/kv\_offload/test\_file\_mapper.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_offload/test_file_mapper.py)
- [tests/v1/kv\_offload/tiering/p2p/p2p\_connector\_proxy.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_offload/tiering/p2p/p2p_connector_proxy.py)
- [tests/v1/kv\_offload/tiering/p2p/run\_accuracy\_test.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_offload/tiering/p2p/run_accuracy_test.sh)
- [tests/v1/kv\_offload/tiering/p2p/test\_data\_transport.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_offload/tiering/p2p/test_data_transport.py)
- [tests/v1/kv\_offload/tiering/p2p/test\_manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_offload/tiering/p2p/test_manager.py)
- [tests/v1/kv\_offload/tiering/p2p/test\_sessions.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_offload/tiering/p2p/test_sessions.py)
- [tests/v1/kv\_offload/tiering/test\_fs\_tier.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_offload/tiering/test_fs_tier.py)
- [tests/v1/kv\_offload/tiering/test\_obj\_tier.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_offload/tiering/test_obj_tier.py)
- [tests/v1/kv\_offload/tiering/test\_p2p\_lifecycle\_e2e.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_offload/tiering/test_p2p_lifecycle_e2e.py)
- [tests/v1/kv\_offload/tiering/test\_tiering\_offloading.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_offload/tiering/test_tiering_offloading.py)
- [tests/v1/simple\_kv\_offload/conftest.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/simple_kv_offload/conftest.py)
- [tests/v1/simple\_kv\_offload/test\_hip\_mem\_ops.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/simple_kv_offload/test_hip_mem_ops.py)
- [tests/v1/simple\_kv\_offload/test\_host\_buffer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/simple_kv_offload/test_host_buffer.py)
- [tests/v1/simple\_kv\_offload/test\_integration.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/simple_kv_offload/test_integration.py)
- [tests/v1/simple\_kv\_offload/test\_kv\_events.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/simple_kv_offload/test_kv_events.py)
- [tests/v1/simple\_kv\_offload/test\_scheduler.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/simple_kv_offload/test_scheduler.py)
- [tests/v1/simple\_kv\_offload/test\_worker.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/simple_kv_offload/test_worker.py)
- [tests/v1/worker/test\_worker\_base.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_worker_base.py)
- [vllm/config/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/__init__.py)
- [vllm/config/ec\_events.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/ec_events.py)
- [vllm/config/ec\_manager\_config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/ec_manager_config.py)
- [vllm/config/kv\_events.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/kv_events.py)
- [vllm/distributed/ec\_transfer/ec\_events.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/ec_transfer/ec_events.py)
- [vllm/distributed/kv\_events.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_events.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/decode\_bench\_connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/decode_bench_connector.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/offloading/config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/offloading/config.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/offloading/events.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/offloading/events.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/offloading/metrics.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/offloading/metrics.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/offloading/scheduler.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/offloading/scheduler.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/offloading/worker.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/offloading/worker.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/offloading\_connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/offloading_connector.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/simple\_cpu\_offload\_connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/simple_cpu_offload_connector.py)
- [vllm/utils/host\_memory.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/utils/host_memory.py)
- [vllm/v1/core/encoder\_cache\_manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/encoder_cache_manager.py)
- [vllm/v1/executor/abstract.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/executor/abstract.py)
- [vllm/v1/hisparse/backend.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/hisparse/backend.py)
- [vllm/v1/kv\_offload/base.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/base.py)
- [vllm/v1/kv\_offload/config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/config.py)
- [vllm/v1/kv\_offload/cpu/common.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/cpu/common.py)
- [vllm/v1/kv\_offload/cpu/gpu\_worker.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/cpu/gpu_worker.py)
- [vllm/v1/kv\_offload/cpu/host\_register.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/cpu/host_register.py)
- [vllm/v1/kv\_offload/cpu/manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/cpu/manager.py)
- [vllm/v1/kv\_offload/cpu/policies/arc.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/cpu/policies/arc.py)
- [vllm/v1/kv\_offload/cpu/policies/base.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/cpu/policies/base.py)
- [vllm/v1/kv\_offload/cpu/policies/lru.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/cpu/policies/lru.py)
- [vllm/v1/kv\_offload/cpu/shared\_offload\_region.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/cpu/shared_offload_region.py)
- [vllm/v1/kv\_offload/cpu/spec.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/cpu/spec.py)
- [vllm/v1/kv\_offload/file\_mapper.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/file_mapper.py)
- [vllm/v1/kv\_offload/tiering/base.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/tiering/base.py)
- [vllm/v1/kv\_offload/tiering/example/manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/tiering/example/manager.py)
- [vllm/v1/kv\_offload/tiering/factory.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/tiering/factory.py)
- [vllm/v1/kv\_offload/tiering/fs/io.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/tiering/fs/io.py)
- [vllm/v1/kv\_offload/tiering/fs/manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/tiering/fs/manager.py)
- [vllm/v1/kv\_offload/tiering/fs/thread\_pool.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/tiering/fs/thread_pool.py)
- [vllm/v1/kv\_offload/tiering/manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/tiering/manager.py)
- [vllm/v1/kv\_offload/tiering/obj/manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/tiering/obj/manager.py)
- [vllm/v1/kv\_offload/tiering/p2p/data/base.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/tiering/p2p/data/base.py)
- [vllm/v1/kv\_offload/tiering/p2p/data/nixl.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/tiering/p2p/data/nixl.py)
- [vllm/v1/kv\_offload/tiering/p2p/manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/tiering/p2p/manager.py)
- [vllm/v1/kv\_offload/tiering/p2p/session/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/tiering/p2p/session/__init__.py)
- [vllm/v1/kv\_offload/tiering/p2p/session/client.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/tiering/p2p/session/client.py)
- [vllm/v1/kv\_offload/tiering/p2p/session/protocol.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/tiering/p2p/session/protocol.py)
- [vllm/v1/kv\_offload/tiering/p2p/session/server.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/tiering/p2p/session/server.py)
- [vllm/v1/kv\_offload/tiering/p2p/session/session.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/tiering/p2p/session/session.py)
- [vllm/v1/kv\_offload/tiering/spec.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/tiering/spec.py)
- [vllm/v1/simple\_kv\_offload/copy\_backend.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/simple_kv_offload/copy_backend.py)
- [vllm/v1/simple\_kv\_offload/cuda\_mem\_ops.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/simple_kv_offload/cuda_mem_ops.py)
- [vllm/v1/simple\_kv\_offload/disk\_backend.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/simple_kv_offload/disk_backend.py)
- [vllm/v1/simple\_kv\_offload/host\_buffer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/simple_kv_offload/host_buffer.py)
- [vllm/v1/simple\_kv\_offload/manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/simple_kv_offload/manager.py)
- [vllm/v1/simple\_kv\_offload/metrics.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/simple_kv_offload/metrics.py)
- [vllm/v1/simple\_kv\_offload/worker.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/simple_kv_offload/worker.py)
- [vllm/v1/worker/worker\_base.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/worker_base.py)

## Purpose and Scope

This page details the KV cache offloading and multi-tier storage architecture in vLLM v1 (`OffloadingConnector` and `SimpleCPUOffloadConnector`). KV cache offloading extends the accelerator prefix cache by migrating completed or idle KV blocks from GPU VRAM to host CPU memory (pinned memory via `SharedOffloadRegion`), and optionally across hierarchical secondary tiers including local/network filesystems, object storage, and peer-to-peer (P2P) nodes.

---

## 1. OffloadingConnector Architecture: Scheduler and Worker

The `OffloadingConnector` coordinates asynchronous KV cache transfers between GPU devices and offload tiers. The control plane runs inside `OffloadingConnectorScheduler` ([vllm/distributed/kv\_transfer/kv\_connector/v1/offloading/scheduler.py62-63](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/offloading/scheduler.py#L62-L63)), which tracks request contexts via `_VllmReqContext` ([vllm/distributed/kv\_transfer/kv\_connector/v1/offloading/scheduler.py131-135](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/offloading/scheduler.py#L131-L135)) and manages chunk-level lookup, preparation, and store flows.

```
![架构图/流程图 1](figures/fig_001.svg)
```

*Figure 1: Control and Data Plane for OffloadingConnector.*

**Sources:**

- [vllm/distributed/kv\_transfer/kv\_connector/v1/offloading/scheduler.py62-175](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/offloading/scheduler.py#L62-L175)

---

## 2. CPU Tier and Cache Eviction Policies (LRU and ARC)

The CPU primary tier uses `CPUOffloadingManager` ([vllm/v1/kv\_offload/cpu/manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/cpu/manager.py)) backed by a shared host memory mapping (`SharedOffloadRegion`) ([vllm/v1/kv\_offload/cpu/shared\_offload\_region.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/cpu/shared_offload_region.py)). Eviction policy selection is governed by `CachePolicyFactory` ([vllm/v1/kv\_offload/cpu/policies/factory.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/cpu/policies/factory.py)), supporting built-in Least Recently Used (`LRUCachePolicy`) ([vllm/v1/kv\_offload/cpu/policies/lru.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/cpu/policies/lru.py)) and Adaptive Replacement Cache (`ARCCachePolicy`) ([vllm/v1/kv\_offload/cpu/policies/arc.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/cpu/policies/arc.py)).

```
![架构图/流程图 2](figures/fig_002.svg)
```

*Figure 2: CPU Offloading Manager and Cache Policy Subsystem.*

**Sources:**

- [tests/v1/kv\_offload/cpu/test\_manager.py22-29](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_offload/cpu/test_manager.py#L22-L29)
- [vllm/v1/kv\_offload/cpu/spec.py23-28](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/cpu/spec.py#L23-L28)

---

## 3. Hierarchical Tiering and Secondary Tiers

Multi-tier offloading is orchestrated by `TieringOffloadingManager` ([vllm/v1/kv\_offload/tiering/manager.py3-20](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/tiering/manager.py#L3-L20)) under the `TieringOffloadingSpec` configuration ([vllm/v1/kv\_offload/tiering/spec.py90-100](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/tiering/spec.py#L90-L100)).

Secondary tier managers implement the `SecondaryTierManager` interface ([vllm/v1/kv\_offload/tiering/base.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/tiering/base.py)):

- **Filesystem Tier:** `FileSystemTierManager` ([vllm/v1/kv\_offload/tiering/fs/manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/tiering/fs/manager.py)) stores chunks as hashed files on disk.
- **Object Storage Tier:** `ObjectTierManager` ([vllm/v1/kv\_offload/tiering/obj/manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/tiering/obj/manager.py)) coordinates remote object store interactions.
- **Peer-to-Peer Tier:** `P2PSecondaryTierManager` ([vllm/v1/kv\_offload/tiering/p2p/manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/tiering/p2p/manager.py)) manages direct network transfers using transports like NIXL or ZMQ.

```
![架构图/流程图 3](figures/fig_003.svg)
```

*Figure 3: Tiering Hierarchy with Primary and Secondary Managers.*

When a lookup results in a secondary tier hit, the manager returns `LookupResult.RETRY` or `HIT_PENDING` while initiating a background promotion job into the CPU primary tier.

**Sources:**

- [vllm/v1/kv\_offload/tiering/manager.py3-170](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/tiering/manager.py#L3-L170)
- [vllm/v1/kv\_offload/tiering/spec.py90-104](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/tiering/spec.py#L90-L104)
- [tests/v1/kv\_offload/tiering/test\_tiering\_offloading.py3-11](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_offload/tiering/test_tiering_offloading.py#L3-L11)

---

## 4. Simple CPU Offload (`SimpleCPUOffloadConnector`)

The lightweight `SimpleCPUOffloadConnector` uses `SimpleCPUOffloadScheduler` ([vllm/v1/simple\_kv\_offload/manager.py143-146](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/simple_kv_offload/manager.py#L143-L146)) to manage direct CPU host offloading without complex cascading logic. It tracks block metrics (`SimpleCPUOffloadStats`) ([vllm/v1/simple\_kv\_offload/manager.py52-56](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/simple_kv_offload/manager.py#L52-L56)), handles boundary hand-off states (`BoundaryStoreStats`) ([vllm/v1/simple\_kv\_offload/manager.py120-131](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/simple_kv_offload/manager.py#L120-L131)), and coordinates with `SimpleCPUOffloadWorker` ([vllm/v1/simple\_kv\_offload/worker.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/simple_kv_offload/worker.py)).

**Sources:**

- [vllm/v1/simple\_kv\_offload/manager.py143-195](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/simple_kv_offload/manager.py#L143-L195)

---

## 5. Events, Metrics, and Observability

Offloading metrics and events are tracked via dedicated components:

- **Events Tracker:** `OffloadingEventsTracker` ([vllm/distributed/kv\_transfer/kv\_connector/v1/offloading/events.py21-23](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/offloading/events.py#L21-L23)) monitors state transitions and emits `BlockStored` or `BlockRemoved` lifecycle events ([tests/v1/kv\_connector/unit/offloading\_connector/test\_events.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/offloading_connector/test_events.py)).
- **Connector Stats:** `OffloadingConnectorStats` ([vllm/distributed/kv\_transfer/kv\_connector/v1/offloading/metrics.py25-28](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/offloading/metrics.py#L25-L28)) records allocation failures, hit/miss ratios, lookup latencies, and storage utilization counters (`_ConnectorMetricName` and `_TransferMetricName`).

**Sources:**

- [vllm/distributed/kv\_transfer/kv\_connector/v1/offloading/scheduler.py21-28](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/offloading/scheduler.py#L21-L28)
- [vllm/v1/kv\_offload/cpu/spec.py57-130](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/cpu/spec.py#L57-L130)
