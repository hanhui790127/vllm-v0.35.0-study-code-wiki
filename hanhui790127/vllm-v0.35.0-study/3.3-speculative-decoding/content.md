# Speculative Decoding

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/3.3-speculative-decoding
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Speculative Decoding

Relevant source files

- [benchmarks/kernels/benchmark\_thinking\_budget.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/kernels/benchmark_thinking_budget.py)
- [docs/features/speculative\_decoding/eagle.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/speculative_decoding/eagle.md?plain=1)
- [examples/generate/multimodal/granite\_docling\_density\_router\_online.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/generate/multimodal/granite_docling_density_router_online.py)
- [tests/config/test\_speculative\_draft\_hf\_overrides.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/config/test_speculative_draft_hf_overrides.py)
- [tests/kernels/attention/test\_mixed\_causal\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_mixed_causal_attn.py)
- [tests/kernels/quantization/test\_nvfp4\_emulation.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/quantization/test_nvfp4_emulation.py)
- [tests/models/deepseek\_v41/nvidia/test\_fused\_markov.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/deepseek_v41/nvidia/test_fused_markov.py)
- [tests/models/test\_deepseek\_v41\_decoder\_replay\_layers.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/test_deepseek_v41_decoder_replay_layers.py)
- [tests/models/test\_deepseek\_v41\_replay\_batch.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/test_deepseek_v41_replay_batch.py)
- [tests/models/test\_muse\_spark\_rocm\_draft\_fp8.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/test_muse_spark_rocm_draft_fp8.py)
- [tests/models/test\_qwen3\_5\_mtp\_config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/test_qwen3_5_mtp_config.py)
- [tests/multimodal/test\_registry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/multimodal/test_registry.py)
- [tests/v1/cudagraph/test\_breakable\_cudagraph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/cudagraph/test_breakable_cudagraph.py)
- [tests/v1/cudagraph/test\_cudagraph\_dispatch.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/cudagraph/test_cudagraph_dispatch.py)
- [tests/v1/cudagraph/test\_cudagraph\_manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/cudagraph/test_cudagraph_manager.py)
- [tests/v1/cudagraph/test\_cudagraph\_mode.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/cudagraph/test_cudagraph_mode.py)
- [tests/v1/e2e/spec\_decode/acceptance\_rates/dflash/test\_dflash.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/e2e/spec_decode/acceptance_rates/dflash/test_dflash.py)
- [tests/v1/e2e/spec\_decode/mtp/qwen3\_5/test\_mtp.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/e2e/spec_decode/mtp/qwen3_5/test_mtp.py)
- [tests/v1/spec\_decode/test\_dflash2.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/spec_decode/test_dflash2.py)
- [tests/v1/spec\_decode/test\_draft\_attention\_backend\_override.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/spec_decode/test_draft_attention_backend_override.py)
- [tests/v1/spec\_decode/test\_draft\_moe\_backend\_override.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/spec_decode/test_draft_moe_backend_override.py)
- [tests/v1/spec\_decode/test\_dspark\_topk.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/spec_decode/test_dspark_topk.py)
- [tests/v1/spec\_decode/test\_dynamic\_sd\_cug.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/spec_decode/test_dynamic_sd_cug.py)
- [tests/v1/spec\_decode/test\_lilicorr.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/spec_decode/test_lilicorr.py)
- [tests/v1/spec\_decode/test\_rejection\_sampler\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/spec_decode/test_rejection_sampler_utils.py)
- [tests/v1/worker/test\_dspark\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_dspark_utils.py)
- [tests/v1/worker/test\_gpu\_batch\_shard.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_batch_shard.py)
- [tests/v1/worker/test\_gpu\_gumbel\_sample.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_gumbel_sample.py)
- [tests/v1/worker/test\_gpu\_logits\_processors.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_logits_processors.py)
- [tests/v1/worker/test\_gpu\_model\_runner\_v2.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_model_runner_v2.py)
- [tests/v1/worker/test\_gpu\_model\_runner\_v2\_cudagraph\_profiling.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_model_runner_v2_cudagraph_profiling.py)
- [tests/v1/worker/test\_gpu\_rejection\_sampler\_chunking.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_rejection_sampler_chunking.py)
- [tests/v1/worker/test\_gpu\_sampler\_flags.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_sampler_flags.py)
- [tests/v1/worker/test\_gpu\_target\_dependent\_ar\_speculator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_target_dependent_ar_speculator.py)
- [tests/v1/worker/test\_gpu\_thinking\_budget.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_thinking_budget.py)
- [tests/v1/worker/test\_gpu\_ubatch\_slicing.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_ubatch_slicing.py)
- [vllm/compilation/breakable\_cudagraph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/compilation/breakable_cudagraph.py)
- [vllm/compilation/cuda\_graph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/compilation/cuda_graph.py)
- [vllm/config/reasoning.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/reasoning.py)
- [vllm/model\_executor/layers/fused\_moe/experts/nvfp4\_emulation\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/nvfp4_emulation_moe.py)
- [vllm/model\_executor/layers/quantization/online/lm\_head.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/online/lm_head.py)
- [vllm/model\_executor/layers/quantization/utils/nvfp4\_emulation\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/utils/nvfp4_emulation_utils.py)
- [vllm/model\_executor/models/qwen3\_dflash.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/qwen3_dflash.py)
- [vllm/model\_executor/models/qwen3\_dflash2.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/qwen3_dflash2.py)
- [vllm/model\_executor/models/qwen3\_dspark.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/qwen3_dspark.py)
- [vllm/model\_executor/models/qwen3\_dspine.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/qwen3_dspine.py)
- [vllm/model\_executor/models/transformers/mtp.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/transformers/mtp.py)
- [vllm/models/beam/nvidia/dflash2.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/beam/nvidia/dflash2.py)
- [vllm/models/deepseek\_v4/common/eplb\_util.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v4/common/eplb_util.py)
- [vllm/models/deepseek\_v41/decoder\_replay\_layers.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/decoder_replay_layers.py)
- [vllm/models/deepseek\_v41/nvidia/decoder\_replay\_cudagraph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/nvidia/decoder_replay_cudagraph.py)
- [vllm/models/deepseek\_v41/nvidia/model\_state.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/nvidia/model_state.py)
- [vllm/models/deepseek\_v41/nvidia/ops/fused\_markov.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/nvidia/ops/fused_markov.py)
- [vllm/models/hy\_v4/common/dfly\_speculator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/hy_v4/common/dfly_speculator.py)
- [vllm/models/muse\_spark/common/layers.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/muse_spark/common/layers.py)
- [vllm/multimodal/registry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/registry.py)
- [vllm/transformers\_utils/configs/eagle.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/transformers_utils/configs/eagle.py)
- [vllm/transformers\_utils/configs/speculators/algos.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/transformers_utils/configs/speculators/algos.py)
- [vllm/transformers\_utils/configs/speculators/base.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/transformers_utils/configs/speculators/base.py)
- [vllm/transformers\_utils/dynamic\_module.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/transformers_utils/dynamic_module.py)
- [vllm/utils/gc\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/utils/gc_utils.py)
- [vllm/v1/worker/gpu/cp\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/cp_utils.py)
- [vllm/v1/worker/gpu/cudagraph\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/cudagraph_utils.py)
- [vllm/v1/worker/gpu/dp\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/dp_utils.py)
- [vllm/v1/worker/gpu/model\_runner.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_runner.py)
- [vllm/v1/worker/gpu/sample/batch\_shard.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/sample/batch_shard.py)
- [vllm/v1/worker/gpu/sample/greedy\_argmax.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/sample/greedy_argmax.py)
- [vllm/v1/worker/gpu/sample/gumbel.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/sample/gumbel.py)
- [vllm/v1/worker/gpu/sample/sampler.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/sample/sampler.py)
- [vllm/v1/worker/gpu/sample/states.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/sample/states.py)
- [vllm/v1/worker/gpu/sample/thinking\_budget.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/sample/thinking_budget.py)
- [vllm/v1/worker/gpu/spec\_decode/autoregressive/cudagraph\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/autoregressive/cudagraph_utils.py)
- [vllm/v1/worker/gpu/spec\_decode/autoregressive/speculator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/autoregressive/speculator.py)
- [vllm/v1/worker/gpu/spec\_decode/dflash/config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/dflash/config.py)
- [vllm/v1/worker/gpu/spec\_decode/dflash/cudagraph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/dflash/cudagraph.py)
- [vllm/v1/worker/gpu/spec\_decode/dflash/speculator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/dflash/speculator.py)
- [vllm/v1/worker/gpu/spec\_decode/dflash/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/dflash/utils.py)
- [vllm/v1/worker/gpu/spec\_decode/dflash2/speculator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/dflash2/speculator.py)
- [vllm/v1/worker/gpu/spec\_decode/dspark/config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/dspark/config.py)
- [vllm/v1/worker/gpu/spec\_decode/dspark/speculator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/dspark/speculator.py)
- [vllm/v1/worker/gpu/spec\_decode/dspark/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/dspark/utils.py)
- [vllm/v1/worker/gpu/spec\_decode/dspine/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/dspine/__init__.py)
- [vllm/v1/worker/gpu/spec\_decode/eagle/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/eagle/utils.py)
- [vllm/v1/worker/gpu/spec\_decode/extract\_hidden\_states.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/extract_hidden_states.py)
- [vllm/v1/worker/gpu/spec\_decode/lilicorr/speculator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/lilicorr/speculator.py)
- [vllm/v1/worker/gpu/spec\_decode/mtp/config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/mtp/config.py)
- [vllm/v1/worker/gpu/spec\_decode/multi\_module\_mtp/speculator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/multi_module_mtp/speculator.py)
- [vllm/v1/worker/gpu/spec\_decode/rejection\_sampler.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/rejection_sampler.py)
- [vllm/v1/worker/gpu/spec\_decode/rejection\_sampler\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/rejection_sampler_utils.py)
- [vllm/v1/worker/gpu/spec\_decode/speculator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/speculator.py)
- [vllm/v1/worker/gpu/spec\_decode/speculator\_config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/speculator_config.py)
- [vllm/v1/worker/gpu/spec\_decode/standalone\_ar/speculator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/standalone_ar/speculator.py)
- [vllm/v1/worker/gpu/spec\_decode/target\_dependent\_ar/speculator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/target_dependent_ar/speculator.py)
- [vllm/v1/worker/gpu/ubatch\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/ubatch_utils.py)

## Purpose and Scope

This section details the speculative decoding subsystem in the vLLM V1 engine (`vllm/v1/worker/gpu/spec_decode/`). Speculative decoding accelerates inference by using a fast, lightweight draft model (or alternative speculator architecture) to propose multiple candidate tokens, which are then verified in a single parallel forward pass of the larger target model. This page covers the speculator class hierarchy, GPU-accelerated rejection sampling kernels, adaptive verification loops, and draft model configurations.

---

## 1. Speculator Hierarchy

The vLLM V1 speculative decoding engine implements a unified hierarchy of speculators through an abstract base interface (`BaseSpeculator`) defined in `vllm/v1/worker/gpu/spec_decode/speculator.py`. Speculators are responsible for proposing speculative tokens during decode steps, managing their own KV caches or auxiliary hidden states, and integrating with CUDA graphs.

```
![架构图/流程图 1](figures/fig_001.svg)
```

*Diagram 1: Speculator class hierarchy bridging abstract concepts to codebase entities.*

- **`BaseSpeculator`**: The abstract base class (`vllm/v1/worker/gpu/spec_decode/speculator.py:74-164`) defining methods such as `init_cudagraph_manager`, `capture`, `propose`, and `add_request`.
- **`DraftModelSpeculator`**: Subclass (`vllm/v1/worker/gpu/spec_decode/speculator.py:165-171`) for speculators that execute an explicit draft model, allocating dedicated draft KV cache memory.
- **`AutoRegressiveSpeculator`**: Base class (`vllm/v1/worker/gpu/spec_decode/autoregressive/speculator.py:24-35`) for standard autoregressive draft models that generate tokens sequentially across multiple draft steps.
- **`DFlashSpeculator`**: Subclass (`vllm/v1/worker/gpu/spec_decode/dflash/speculator.py:40-54`) implementing parallel draft generation via context-KV precomputation and query-block forward passes.
- **`DSparkSpeculator`**: Subclass (`vllm/v1/worker/gpu/spec_decode/dspark/speculator.py:54-58`) implementing semi-autoregressive parallel drafting with sequential Markov sampling heads.
- **Standalone AR / MTP / Eagle**: Specialized speculators (e.g., Multi-Token Prediction for DeepSeek models) that consume target model hidden states or residual streams.

Sources: `vllm/v1/worker/gpu/spec_decode/speculator.py:74-171]`, `vllm/v1/worker/gpu/spec_decode/autoregressive/speculator.py:24-35]`, `vllm/v1/worker/gpu/spec_decode/dflash/speculator.py:40-54]`, `vllm/v1/worker/gpu/spec_decode/dspark/speculator.py:54-58]`

---

## 2. Rejection Sampling and Triton Kernels

Once the speculator proposes candidate tokens, the target model evaluates them in a single forward pass. The verification and acceptance phase uses high-performance Triton kernels located in `vllm/v1/worker/gpu/spec_decode/rejection_sampler_utils.py` and managed by `RejectionSampler`.

```
![架构图/流程图 2](figures/fig_002.svg)
```

*Diagram 2: Rejection sampling workflow connecting verification inputs to Triton execution kernels.*

The rejection sampling pipeline supports both greedy verification and probabilistic rejection sampling (with or without speculative watermarking). Key helper routines in `vllm/v1/worker/gpu/spec_decode/rejection_sampler_utils.py` include:

- `_compute_global_logsumexp()`: Computes global log-sum-exp across distributed token blocks (`vllm/v1/worker/gpu/spec_decode/rejection_sampler_utils.py:31-54`).
- `_compute_global_residual_mass()`: Calculates residual probability mass for probabilistic acceptance checks (`vllm/v1/worker/gpu/spec_decode/rejection_sampler_utils.py:58-101`).
- `_compute_global_target_argmax()`: Computes target argmax indices for fallback sampling when tokens are rejected (`vllm/v1/worker/gpu/spec_decode/rejection_sampler_utils.py:104-126`).

Sources: `vllm/v1/worker/gpu/spec_decode/rejection_sampler_utils.py:19-126]`

---

## 3. Adaptive Verification and CUDA Graphs

To maximize GPU utilization, speculative decoding in the V1 engine integrates tightly with CUDA graph capture mechanisms. Speculators manage separate graph managers for prefill and decode stages, accommodating dynamic token counts and variable speculative steps.

- **`SpeculatorCudaGraphManager`**: Captures fixed-shape execution graphs for autoregressive draft steps (`vllm/v1/worker/gpu/spec_decode/autoregressive/cudagraph_utils.py`).
- **`DFlashCudaGraphManager`**: Handles specialized graph captures for non-causal or parallel draft attention backends (`vllm/v1/worker/gpu/spec_decode/dflash/cudagraph.py`).
- **Adaptive Verification**: Dynamically adjusts verification window lengths based on acceptance rate estimators (`OnlineAcceptanceEstimator`) and FLOP entropy calculations (`compute_fly_entropy`).

Sources: `vllm/v1/worker/gpu/spec_decode/autoregressive/speculator.py:36-53]`, `vllm/v1/worker/gpu/spec_decode/dflash/speculator.py:127-155]`, `vllm/v1/worker/gpu/spec_decode/acceptance_estimator.py()`

---

## 4. Draft Model Configs and Initialization

Draft models and speculators are initialized via `init_speculator` during worker startup (`vllm/v1/worker/gpu/spec_decode/__init__.py`).

- **`SpeculativeConfig`**: Aggregate configuration containing draft model parameters, speculator choice (`speculator_class`), number of speculative steps (`num_speculative_tokens`), and hardware overrides (`_DRAFT_VLLM_CONFIG_OVERRIDES`).
- **KV Cache Allocation**: The GPU worker allocates separate KV cache memory pools for the draft model instance, ensuring that target and draft models coexist within the available device memory budget.
- **State Synchronization**: During execution, `InputBatch` and `DPSyncState` coordinate token layouts, position IDs, and sequence lengths across both models during distributed tensor-parallel or pipeline-parallel execution.

Sources: `vllm/v1/worker/gpu/model_runner.py:171-176]`, `vllm/v1/worker/gpu/spec_decode/speculator.py:170-175]`
