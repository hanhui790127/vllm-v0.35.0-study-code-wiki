# Glossary

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/12-glossary
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Glossary

Relevant source files

- [benchmarks/kernels/benchmark\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/kernels/benchmark_moe.py)
- [benchmarks/kernels/benchmark\_moe\_permute\_unpermute.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/kernels/benchmark_moe_permute_unpermute.py)
- [csrc/fs\_io.cpp](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/fs_io.cpp)
- [docs/features/automatic\_prefix\_caching.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/automatic_prefix_caching.md?plain=1)
- [docs/mkdocs/gen\_files/generate\_metrics.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/mkdocs/gen_files/generate_metrics.py)
- [docs/models/supported\_models.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/models/supported_models.md?plain=1)
- [docs/usage/metrics.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/usage/metrics.md?plain=1)
- [tests/compile/test\_config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/compile/test_config.py)
- [tests/config/base\_model\_arch\_groundtruth.json](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/config/base_model_arch_groundtruth.json)
- [tests/config/test\_model\_arch\_config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/config/test_model_arch_config.py)
- [tests/distributed/test\_pipeline\_parallel.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_pipeline_parallel.py)
- [tests/engine/test\_arg\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/engine/test_arg_utils.py)
- [tests/entrypoints/launchers/test\_dp\_supervisor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/launchers/test_dp_supervisor.py)
- [tests/kernels/attention/test\_flashinfer\_mla\_decode.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_flashinfer_mla_decode.py)
- [tests/kernels/attention/test\_mixed\_causal\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_mixed_causal_attn.py)
- [tests/kernels/conftest.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/conftest.py)
- [tests/kernels/test\_flex\_attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/test_flex_attention.py)
- [tests/kernels/test\_fused\_deepseek\_v32\_norm\_rope.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/test_fused_deepseek_v32_norm_rope.py)
- [tests/model\_executor/layers/test\_mla\_short\_prefill\_indexer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/layers/test_mla_short_prefill_indexer.py)
- [tests/models/hy\_v4/test\_shardq\_sinks.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/hy_v4/test_shardq_sinks.py)
- [tests/models/multimodal/pooling/test\_embedding\_gemma2.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/pooling/test_embedding_gemma2.py)
- [tests/models/registry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/registry.py)
- [tests/models/test\_deepseek\_v41\_decoder\_replay\_layers.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/test_deepseek_v41_decoder_replay_layers.py)
- [tests/models/test\_deepseek\_v41\_replay\_batch.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/test_deepseek_v41_replay_batch.py)
- [tests/models/test\_qwen3\_5\_mtp\_config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/test_qwen3_5_mtp_config.py)
- [tests/multimodal/test\_registry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/multimodal/test_registry.py)
- [tests/test\_config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/test_config.py)
- [tests/v1/attention/test\_flashinfer\_mla\_dcp.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_flashinfer_mla_dcp.py)
- [tests/v1/attention/test\_flashmla\_nope\_sm90\_backend\_selection.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_flashmla_nope_sm90_backend_selection.py)
- [tests/v1/attention/test\_indexer\_dcp\_localize.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_indexer_dcp_localize.py)
- [tests/v1/attention/test\_indexer\_deepseek\_v4\_slot\_mapping.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_indexer_deepseek_v4_slot_mapping.py)
- [tests/v1/attention/test\_mla\_backends.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_mla_backends.py)
- [tests/v1/attention/test\_shardq.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_shardq.py)
- [tests/v1/attention/test\_sparse\_mla\_backends.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_sparse_mla_backends.py)
- [tests/v1/core/prefix\_cache/test\_partial\_prefix\_cache\_hits.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/core/prefix_cache/test_partial_prefix_cache_hits.py)
- [tests/v1/core/test\_kv\_cache\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/core/test_kv_cache_utils.py)
- [tests/v1/core/test\_mamba\_align\_chunk\_split.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/core/test_mamba_align_chunk_split.py)
- [tests/v1/core/test\_prefix\_caching.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/core/test_prefix_caching.py)
- [tests/v1/core/test\_single\_type\_kv\_cache\_manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/core/test_single_type_kv_cache_manager.py)
- [tests/v1/cudagraph/test\_breakable\_cudagraph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/cudagraph/test_breakable_cudagraph.py)
- [tests/v1/cudagraph/test\_cudagraph\_dispatch.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/cudagraph/test_cudagraph_dispatch.py)
- [tests/v1/cudagraph/test\_cudagraph\_manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/cudagraph/test_cudagraph_manager.py)
- [tests/v1/cudagraph/test\_cudagraph\_mode.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/cudagraph/test_cudagraph_mode.py)
- [tests/v1/e2e/spec\_decode/mtp/qwen3\_5/test\_mtp.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/e2e/spec_decode/mtp/qwen3_5/test_mtp.py)
- [tests/v1/kv\_connector/unit/offloading\_connector/test\_scheduler.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/offloading_connector/test_scheduler.py)
- [tests/v1/kv\_connector/unit/offloading\_connector/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/offloading_connector/utils.py)
- [tests/v1/kv\_connector/unit/test\_hisparse\_stats.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_connector/unit/test_hisparse_stats.py)
- [tests/v1/kv\_offload/cpu/policies/test\_factory.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_offload/cpu/policies/test_factory.py)
- [tests/v1/kv\_offload/cpu/policies/test\_lru.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_offload/cpu/policies/test_lru.py)
- [tests/v1/kv\_offload/cpu/test\_manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_offload/cpu/test_manager.py)
- [tests/v1/kv\_offload/tiering/test\_fs\_tier.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_offload/tiering/test_fs_tier.py)
- [tests/v1/kv\_offload/tiering/test\_obj\_tier.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_offload/tiering/test_obj_tier.py)
- [tests/v1/kv\_offload/tiering/test\_tiering\_offloading.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/kv_offload/tiering/test_tiering_offloading.py)
- [tests/v1/spec\_decode/test\_dynamic\_sd\_cug.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/spec_decode/test_dynamic_sd_cug.py)
- [tests/v1/worker/test\_gpu\_model\_runner\_v2.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_model_runner_v2.py)
- [tests/v1/worker/test\_gpu\_model\_runner\_v2\_cudagraph\_profiling.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_model_runner_v2_cudagraph_profiling.py)
- [tests/v1/worker/test\_gpu\_target\_dependent\_ar\_speculator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_target_dependent_ar_speculator.py)
- [tests/v1/worker/test\_gpu\_ubatch\_slicing.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_ubatch_slicing.py)
- [vllm/compilation/breakable\_cudagraph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/compilation/breakable_cudagraph.py)
- [vllm/compilation/cuda\_graph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/compilation/cuda_graph.py)
- [vllm/config/attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/attention.py)
- [vllm/config/compilation.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/compilation.py)
- [vllm/config/model.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/model.py)
- [vllm/config/speculative.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/speculative.py)
- [vllm/config/vllm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/vllm.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/hisparse/connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/hisparse/connector.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/hisparse/stats.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/hisparse/stats.py)
- [vllm/distributed/kv\_transfer/kv\_connector/v1/offloading/scheduler.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/offloading/scheduler.py)
- [vllm/engine/arg\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/engine/arg_utils.py)
- [vllm/entrypoints/launchers/dp\_supervisor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/launchers/dp_supervisor.py)
- [vllm/model\_executor/custom\_op.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/custom_op.py)
- [vllm/model\_executor/kernels/attention/dsa/dcp\_indexer\_cutedsl.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/attention/dsa/dcp_indexer_cutedsl.py)
- [vllm/model\_executor/layers/attention/mla\_attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/attention/mla_attention.py)
- [vllm/model\_executor/layers/attention/sparse\_mla\_attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/attention/sparse_mla_attention.py)
- [vllm/model\_executor/layers/sparse\_attn\_indexer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/sparse_attn_indexer.py)
- [vllm/model\_executor/models/config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/config.py)
- [vllm/model\_executor/models/registry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/registry.py)
- [vllm/models/deepseek\_v32/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v32/__init__.py)
- [vllm/models/deepseek\_v32/amd/rocm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v32/amd/rocm.py)
- [vllm/models/deepseek\_v32/attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v32/attention.py)
- [vllm/models/deepseek\_v32/common/kernels.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v32/common/kernels.py)
- [vllm/models/deepseek\_v41/decoder\_replay\_layers.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/decoder_replay_layers.py)
- [vllm/models/deepseek\_v41/nvidia/decoder\_replay\_cudagraph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/nvidia/decoder_replay_cudagraph.py)
- [vllm/models/deepseek\_v41/nvidia/model\_state.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/nvidia/model_state.py)
- [vllm/models/hy\_v4/common/dfly\_speculator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/hy_v4/common/dfly_speculator.py)
- [vllm/models/hy\_v4/nvidia/flashmla\_sparse.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/hy_v4/nvidia/flashmla_sparse.py)
- [vllm/multimodal/registry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/registry.py)
- [vllm/transformers\_utils/config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/transformers_utils/config.py)
- [vllm/transformers\_utils/configs/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/transformers_utils/configs/__init__.py)
- [vllm/transformers\_utils/model\_arch\_config\_convertor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/transformers_utils/model_arch_config_convertor.py)
- [vllm/utils/gc\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/utils/gc_utils.py)
- [vllm/v1/attention/backends/flex\_attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/flex_attention.py)
- [vllm/v1/attention/backends/mla/compressor\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/compressor_utils.py)
- [vllm/v1/attention/backends/mla/cutlass\_mla.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/cutlass_mla.py)
- [vllm/v1/attention/backends/mla/flashattn\_mla.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/flashattn_mla.py)
- [vllm/v1/attention/backends/mla/flashattn\_mla\_sparse.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/flashattn_mla_sparse.py)
- [vllm/v1/attention/backends/mla/flashinfer\_mla.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/flashinfer_mla.py)
- [vllm/v1/attention/backends/mla/flashinfer\_mla\_sparse.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/flashinfer_mla_sparse.py)
- [vllm/v1/attention/backends/mla/flashmla.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/flashmla.py)
- [vllm/v1/attention/backends/mla/flashmla\_sparse.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/flashmla_sparse.py)
- [vllm/v1/attention/backends/mla/indexer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/indexer.py)
- [vllm/v1/attention/backends/mla/sparse\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/sparse_utils.py)
- [vllm/v1/attention/backends/mla/tokenspeed\_mla.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/tokenspeed_mla.py)
- [vllm/v1/attention/ops/metadata.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/ops/metadata.py)
- [vllm/v1/attention/ops/shardq.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/ops/shardq.py)
- [vllm/v1/attention/selector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/selector.py)
- [vllm/v1/core/block\_pool.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/block_pool.py)
- [vllm/v1/core/kv\_cache\_coordinator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/kv_cache_coordinator.py)
- [vllm/v1/core/kv\_cache\_manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/kv_cache_manager.py)
- [vllm/v1/core/kv\_cache\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/kv_cache_utils.py)
- [vllm/v1/core/single\_type\_kv\_cache\_manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/single_type_kv_cache_manager.py)
- [vllm/v1/hisparse/coordinator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/hisparse/coordinator.py)
- [vllm/v1/hisparse/types.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/hisparse/types.py)
- [vllm/v1/kv\_cache\_interface.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_cache_interface.py)
- [vllm/v1/kv\_offload/base.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/base.py)
- [vllm/v1/kv\_offload/cpu/common.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/cpu/common.py)
- [vllm/v1/kv\_offload/cpu/manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/cpu/manager.py)
- [vllm/v1/kv\_offload/cpu/policies/arc.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/cpu/policies/arc.py)
- [vllm/v1/kv\_offload/cpu/policies/base.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/cpu/policies/base.py)
- [vllm/v1/kv\_offload/cpu/policies/lru.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/cpu/policies/lru.py)
- [vllm/v1/kv\_offload/tiering/base.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/tiering/base.py)
- [vllm/v1/kv\_offload/tiering/example/manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/tiering/example/manager.py)
- [vllm/v1/kv\_offload/tiering/fs/io.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/tiering/fs/io.py)
- [vllm/v1/kv\_offload/tiering/fs/manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/tiering/fs/manager.py)
- [vllm/v1/kv\_offload/tiering/manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/tiering/manager.py)
- [vllm/v1/kv\_offload/tiering/obj/manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/tiering/obj/manager.py)
- [vllm/v1/worker/gpu/cp\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/cp_utils.py)
- [vllm/v1/worker/gpu/cudagraph\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/cudagraph_utils.py)
- [vllm/v1/worker/gpu/dp\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/dp_utils.py)
- [vllm/v1/worker/gpu/model\_runner.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_runner.py)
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

## Purpose and Scope

This page provides comprehensive definitions of key vLLM-specific terms, architectural abstractions, configuration classes, and abbreviations used throughout the vLLM codebase (focusing on the v0.35.0 study fork). Each entry includes architectural context, implementation details, and code pointers to facilitate navigation across the repository.

---

## 1. Configuration and Engine Core

### `VllmConfig`

The root aggregate configuration container in vLLM that bundles all subsystem configurations (model, cache, parallel, compilation, kernel, and offloading) into a unified object passed down to engine cores and workers [vllm/config/vllm.py43-72](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/vllm.py#L43-L72)

### `EngineArgs`

The command-line argument parser and initialization utility that maps CLI flags and environment variables into constituent config objects, ultimately producing the root `VllmConfig` [vllm/engine/arg\_utils.py40-74](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/engine/arg_utils.py#L40-L74)

### V1 Engine (`v1/`)

The redesigned, high-performance asynchronous execution engine architecture. It decouples the engine core scheduling loop from worker execution via robust message passing, supporting chunked prefill, advanced prefix caching, and pipeline parallelism natively.

### `OptimizationLevel`

An enumeration (`O0`, `O1`, `O2`, `O3`) controlling compilation aggressiveness, Dynamo/Inductor integration, and CUDA graph capture modes [vllm/config/vllm.py180-193](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/vllm.py#L180-L193)

- `O0`: Eager execution with no optimizations.
- `O1`: Quick optimizations (Dynamo + Inductor compilation and piecewise CUDA graphs).
- `O2`: Full optimization combining piecewise and full CUDA graphs.

### `KernelConfig`

Configuration class managing backend kernel selections, heuristic preferences, and operation priority overrides (such as dispatching between FlashInfer, Triton, or CUTLASS backends) [vllm/config/kernel.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/kernel.py)

### `recipes`

YAML-based preset configuration files defining validated multi-node, parallelism, and quantization parameters for complex architectures (e.g., DeepSeek, Qwen) stored under `recipes/`.

```
![架构图/流程图 1](figures/fig_001.svg)
```

*Diagram 1: Natural Language Space to Code Entity Space mapping configuration entrypoints to `VllmConfig` dataclasses.*

> Sources: [vllm/config/vllm.py43-72](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/vllm.py#L43-L72) [vllm/engine/arg\_utils.py40-74](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/engine/arg_utils.py#L40-L74) [vllm/config/compilation.py36-39](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/compilation.py#L36-L39)

---

## 2. KV Cache, Memory, and Prefix Caching

### APC (Automatic Prefix Caching)

A hash-based prefix matching mechanism that reuses previously computed KV cache blocks for prompt sequences sharing common prefixes, managed by single-type cache managers [vllm/v1/core/single\_type\_kv\_cache\_manager.py84-88](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/single_type_kv_cache_manager.py#L84-L88)

### `BlockPool`

The central pool responsible for allocating, recycling, and tracking physical KV cache blocks across active request sequences [vllm/v1/core/block\_pool.py1-50](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/block_pool.py#L1-L50)

### `KVCacheBlock`

The fundamental unit of physical KV cache allocation in vLLM v1, tracking token contents, reference counts, and block hashes [vllm/v1/core/kv\_cache\_utils.py20-25](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/kv_cache_utils.py#L20-L25)

### CoW (Copy-on-Write)

A memory optimization mechanism where shared prefix blocks are duplicated only when a sequence diverges during generation, coordinated by `KVCacheManager` [vllm/v1/core/kv\_cache\_manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/kv_cache_manager.py)

### `OffloadKey`

A unique hash-based key identifier used to index offloaded KV cache blocks when migrating state between GPU memory and secondary storage tiers [vllm/v1/kv\_offload/base.py55](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/base.py#L55-L55)

### Offloading Tier / Cascade / Promotion

The multi-tier KV offloading architecture. It coordinates storage across CPU RAM, filesystems, and object stores (`OffloadingConnectorScheduler`), utilizing LRU/ARC eviction policies and promotion cascades to bring blocks back to GPU memory [vllm/distributed/kv\_transfer/kv\_connector/v1/offloading/scheduler.py79-121](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/offloading/scheduler.py#L79-L121)

```
![架构图/流程图 2](figures/fig_002.svg)
```

*Diagram 2: KV Cache Management, Block Allocation, and Offloading Architecture.*

> Sources: [vllm/v1/core/single\_type\_kv\_cache\_manager.py84-88](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/single_type_kv_cache_manager.py#L84-L88) [vllm/v1/core/block\_pool.py1-50](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/block_pool.py#L1-L50) [vllm/v1/kv\_offload/base.py55](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/kv_offload/base.py#L55-L55) [vllm/distributed/kv\_transfer/kv\_connector/v1/offloading/scheduler.py79-121](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/offloading/scheduler.py#L79-L121)

---

## 3. Execution, Parallelism, and Compilation

### `CUDAGraphMode`

An enumeration defining how CUDA graphs are captured and executed (`FULL`, `PIECEWISE`, or `breakable`), optimizing kernel launch overhead [vllm/config/compilation.py36-39](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/compilation.py#L36-L39)

### DBO (Dynamic Batch Optimization) / U-Batch Slicing

Input micro-batching and slicing strategies utilized by `GPUModelRunner` to break down large batched inputs into memory-efficient execution units [vllm/v1/worker/gpu/model\_runner.py120-143](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_runner.py#L120-L143)

### Parallelism Strategies (`DP`/`TP`/`PP`/`EP`/`EPLB`)

- **DP (Data Parallelism):** Replicates model weights across instances to process distinct requests.
- **TP (Tensor Parallelism):** Splits individual layers across multiple devices (Megatron-LM style).
- **PP (Pipeline Parallelism):** Divides model sequential layers across device stages.
- **EP (Expert Parallelism):** Distributes Mixture-of-Experts (MoE) FFN experts across ranks.
- **EPLB (Elastic Expert Load Balancing):** Dynamically rebalances expert assignments to prevent hot-spotting [vllm/config/parallel.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/parallel.py)

### `DCP` / `PCP`

- **DCP (Decode Context Parallelism):** Shards KV cache token positions across decode workers during generation [vllm/v1/worker/gpu/model\_runner.py100-104](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_runner.py#L100-L104)
- **PCP (Piecewise Context Parallelism):** Splits context processing workloads across parallel workers during prefill.

> Sources: [vllm/config/compilation.py36-39](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/compilation.py#L36-L39) [vllm/v1/worker/gpu/model\_runner.py100-143](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_runner.py#L100-L143) [vllm/config/parallel.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/parallel.py)

---

## 4. Attention Subsystems and MLA

### Chunked Prefill

An attention scheduling technique that splits long prompt prefill phases into manageable chunks, interleaving them with decode steps to bound peak memory usage and reduce time-to-first-token (TTFT) latency [vllm/model\_executor/layers/attention/mla\_attention.py120-132](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/attention/mla_attention.py#L120-L132)

### MLA (Multi-head Latent Attention)

An attention variant (pioneered by DeepSeek) that compresses key-value states into low-rank latent vectors (`kv_c`) to drastically reduce KV cache memory footprints during decode, supporting both compute-friendly MHA and data-movement-friendly MQA execution paths [vllm/model\_executor/layers/attention/mla\_attention.py25-50](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/attention/mla_attention.py#L25-L50)

### DSA (Sparse Attention Indexer)

An indexing module that computes sparse attention masks and routing indices for models utilizing sparse or hierarchical attention patterns [vllm/model\_executor/layers/sparse\_attn\_indexer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/sparse_attn_indexer.py)

### `NoPE` / `RoPE`

- **NoPE (Non-Positional Embeddings):** Uncompressed latent projections that bypass rotary position embeddings.
- **RoPE (Rotary Position Embeddings):** Applied to decoupled query/key components to encode token positions [vllm/model\_executor/layers/attention/mla\_attention.py39-41](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/attention/mla_attention.py#L39-L41)

### `ShardQ`

Sharded Query tensor layouts designed for efficient distribution across attention backends and context parallel groups [vllm/v1/attention/backends/mla/indexer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/indexer.py)

### `HiSparse`

Hierarchical sparse attention configuration class managing multi-resolution sparse memory blocks and indexing thresholds [vllm/config/attention.py29](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/attention.py#L29-L29)

> Sources: [vllm/model\_executor/layers/attention/mla\_attention.py25-132](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/attention/mla_attention.py#L25-L132) [vllm/model\_executor/layers/sparse\_attn\_indexer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/sparse_attn_indexer.py) [vllm/v1/attention/backends/mla/indexer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/indexer.py) [vllm/config/attention.py29](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/attention.py#L29-L29)

---

## 5. Speculative Decoding and Speculators

### MTP (Multi-Token Prediction)

A speculative decoding methodology where the model predicts multiple future tokens simultaneously via dedicated prediction heads [vllm/v1/worker/gpu/spec\_decode/mtp/config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/mtp/config.py)

### `DFlash`

A speculative decoding backend leveraging distilled fast draft models or single-step acceleration techniques [vllm/v1/worker/gpu/spec\_decode/dflash/config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/dflash/config.py)

### `DSpark`

A specialized draft model configuration and verification harness for spark-based joint target-draft architectures [vllm/v1/worker/gpu/spec\_decode/dspark/config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/dspark/config.py)

### `Eagle`

A tree-based speculative execution framework that generates multi-candidate verification trees using auxiliary draft networks [vllm/v1/worker/gpu/spec\_decode/eagle/config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/eagle/config.py)

### `speculator`

The base abstraction and manager implementations responsible for generating draft token sequences, computing acceptance probabilities, and executing speculative verification loops [vllm/v1/worker/gpu/spec\_decode/speculator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/speculator.py)

> Sources: [vllm/v1/worker/gpu/spec\_decode/mtp/config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/mtp/config.py) [vllm/v1/worker/gpu/spec\_decode/dflash/config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/dflash/config.py) [vllm/v1/worker/gpu/spec\_decode/dspark/config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/dspark/config.py) [vllm/v1/worker/gpu/spec\_decode/eagle/config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/eagle/config.py) [vllm/v1/worker/gpu/spec\_decode/speculator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/speculator.py)

---

## 6. Kernels, Quantization, and MoE

### `AITER`

The AMD ROCm integration layer providing optimized tensor operations and attention primitives for AMD hardware platforms.

### `FlashInfer`

A high-throughput attention backend providing optimized CUDA kernels for batch decoding, prefix caching, and sparse attention operations [vllm/v1/attention/backends/registry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/registry.py)

### `DeepGEMM`

Optimized low-precision GEMM kernel configurations and dispatch logic tailored for DeepSeek quantization schemes [vllm/config/kernel.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/kernel.py)

### MoE Oracle

The routing selection and dispatch oracle that assigns input tokens to routed experts in Mixture-of-Experts layers.

### Modular Kernel

A fused and swappable kernel architecture allowing dynamic dispatch between Triton, CUTLASS, and vendor-specific implementations for operations like FusedMoE.

> Sources: [vllm/v1/attention/backends/registry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/registry.py) [vllm/config/kernel.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/kernel.py)

---

## 7. Distributed KV Transfer and Disaggregated Serving

### `NIXL`

A high-performance RDMA/IPC transport protocol connector used for cross-node KV cache transfer in disaggregated serving architectures.

### `MoRIIO`

A memory-optimized routing and transfer mechanism for moving KV states between prefill and decode server pools.

### `Mooncake`

An advanced distributed KV cache transfer store and connector framework designed for large-scale disaggregated LLM serving clusters [vllm/distributed/kv\_transfer/].

> Sources: [vllm/distributed/kv\_transfer/](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/) [vllm/distributed/kv\_transfer/kv\_connector/v1/offloading/scheduler.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/kv_transfer/kv_connector/v1/offloading/scheduler.py)

---

## 8. Serving, Frontend, and Parsing

### Renderer / Derenderer

Components responsible for formatting raw prompts, applying HuggingFace chat templates, and converting chat messages into tokenized inputs (renderer) or decoding model output tensors back into text streams (derenderer) [vllm/model\_config...].

### Parser Engine

The execution engine responsible for interpreting structured model outputs, tool-calling arguments, and chain-of-thought reasoning tokens [vllm/entrypoints/].

### Structural Tag

Markup or grammar token markers utilized by structured output parsers (e.g., Outlines, XGrammar) to enforce JSON schemas or regular expression constraints during sampling [vllm/entrypoints/].

> Sources: [vllm/model\_config...](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_config...) [vllm/entrypoints/](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/)
