# Configuration System

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/1.2-configuration-system
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Configuration System

Relevant source files

- [benchmarks/kernels/benchmark\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/kernels/benchmark_moe.py)
- [benchmarks/kernels/benchmark\_moe\_permute\_unpermute.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/kernels/benchmark_moe_permute_unpermute.py)
- [docs/features/lora.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/lora.md?plain=1)
- [docs/models/supported\_models.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/models/supported_models.md?plain=1)
- [examples/features/tensorize\_vllm\_model.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/features/tensorize_vllm_model.py)
- [recipes/models/MiniMaxAI/MiniMax-M3.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/recipes/models/MiniMaxAI/MiniMax-M3.yaml)
- [recipes/models/Qwen/Qwen3.8-2.4T-A95B.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/recipes/models/Qwen/Qwen3.8-2.4T-A95B.yaml)
- [recipes/models/Qwen/Qwen3.8-Flash-Next.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/recipes/models/Qwen/Qwen3.8-Flash-Next.yaml)
- [recipes/models/RecursiveSI/flint.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/recipes/models/RecursiveSI/flint.yaml)
- [recipes/models/deepseek-ai/DeepSeek-V4.1-Flash.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/recipes/models/deepseek-ai/DeepSeek-V4.1-Flash.yaml)
- [recipes/models/inclusionAI/Ling-3.0-flash-VL.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/recipes/models/inclusionAI/Ling-3.0-flash-VL.yaml)
- [recipes/models/inclusionAI/Ling-3.1-flash.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/recipes/models/inclusionAI/Ling-3.1-flash.yaml)
- [recipes/models/inclusionAI/Ming-3.0-asr-tiny.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/recipes/models/inclusionAI/Ming-3.0-asr-tiny.yaml)
- [recipes/models/moonshotai/Kimi-K3.1-Pro.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/recipes/models/moonshotai/Kimi-K3.1-Pro.yaml)
- [recipes/models/moonshotai/Kimi-K3.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/recipes/models/moonshotai/Kimi-K3.yaml)
- [recipes/models/thinkingmachines/Inkling-Small.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/recipes/models/thinkingmachines/Inkling-Small.yaml)
- [recipes/models/thinkingmachines/Inkling.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/recipes/models/thinkingmachines/Inkling.yaml)
- [tests/compile/test\_config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/compile/test_config.py)
- [tests/config/base\_model\_arch\_groundtruth.json](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/config/base_model_arch_groundtruth.json)
- [tests/config/test\_config\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/config/test_config_utils.py)
- [tests/config/test\_model\_arch\_config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/config/test_model_arch_config.py)
- [tests/distributed/test\_pipeline\_parallel.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_pipeline_parallel.py)
- [tests/engine/test\_arg\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/engine/test_arg_utils.py)
- [tests/entrypoints/launchers/test\_dp\_supervisor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/launchers/test_dp_supervisor.py)
- [tests/entrypoints/serve/utils/test\_api\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/serve/utils/test_api_utils.py)
- [tests/entrypoints/serve/utils/test\_sse\_keep\_alive.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/serve/utils/test_sse_keep_alive.py)
- [tests/lora/test\_llama\_tp.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/lora/test_llama_tp.py)
- [tests/lora/test\_lora\_checkpoints.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/lora/test_lora_checkpoints.py)
- [tests/lora/test\_lora\_functions.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/lora/test_lora_functions.py)
- [tests/lora/test\_lora\_manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/lora/test_lora_manager.py)
- [tests/lora/test\_moe\_lora\_ep\_load.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/lora/test_moe_lora_ep_load.py)
- [tests/lora/test\_qwen35\_densemodel\_lora.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/lora/test_qwen35_densemodel_lora.py)
- [tests/lora/test\_qwen3\_with\_multi\_loras.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/lora/test_qwen3_with_multi_loras.py)
- [tests/lora/test\_sequence\_classification.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/lora/test_sequence_classification.py)
- [tests/lora/test\_whisper.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/lora/test_whisper.py)
- [tests/model\_executor/model\_loader/tensorizer\_loader/test\_tensorizer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/model_loader/tensorizer_loader/test_tensorizer.py)
- [tests/models/multimodal/pooling/test\_embedding\_gemma2.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/pooling/test_embedding_gemma2.py)
- [tests/models/registry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/registry.py)
- [tests/test\_config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/test_config.py)
- [tests/test\_envs.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/test_envs.py)
- [tests/v1/sample/test\_masked\_token\_ids.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/sample/test_masked_token_ids.py)
- [tests/v1/worker/test\_gpu\_input\_batch\_v2.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_input_batch_v2.py)
- [tests/v1/worker/test\_mrv2\_lmhead\_lora.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_mrv2_lmhead_lora.py)
- [vllm/config/cache.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/cache.py)
- [vllm/config/compilation.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/compilation.py)
- [vllm/config/lora.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/lora.py)
- [vllm/config/model.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/model.py)
- [vllm/config/speculative.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/speculative.py)
- [vllm/config/vllm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/vllm.py)
- [vllm/engine/arg\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/engine/arg_utils.py)
- [vllm/entrypoints/launchers/dp\_supervisor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/launchers/dp_supervisor.py)
- [vllm/entrypoints/openai/chat\_completion/api\_router.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/openai/chat_completion/api_router.py)
- [vllm/entrypoints/openai/completion/api\_router.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/openai/completion/api_router.py)
- [vllm/entrypoints/serve/utils/api\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/serve/utils/api_utils.py)
- [vllm/entrypoints/serve/utils/sse\_keep\_alive.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/serve/utils/sse_keep_alive.py)
- [vllm/envs.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/envs.py)
- [vllm/lora/layers/classifier.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/lora/layers/classifier.py)
- [vllm/lora/layers/fused\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/lora/layers/fused_moe.py)
- [vllm/lora/lora\_model.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/lora/lora_model.py)
- [vllm/lora/model\_manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/lora/model_manager.py)
- [vllm/lora/request.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/lora/request.py)
- [vllm/lora/worker\_manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/lora/worker_manager.py)
- [vllm/model\_executor/custom\_op.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/custom_op.py)
- [vllm/model\_executor/model\_loader/tensorizer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/tensorizer.py)
- [vllm/model\_executor/models/config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/config.py)
- [vllm/model\_executor/models/registry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/registry.py)
- [vllm/transformers\_utils/config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/transformers_utils/config.py)
- [vllm/transformers\_utils/configs/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/transformers_utils/configs/__init__.py)
- [vllm/transformers\_utils/model\_arch\_config\_convertor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/transformers_utils/model_arch_config_convertor.py)
- [vllm/v1/worker/cpu/ec\_connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/cpu/ec_connector.py)
- [vllm/v1/worker/cpu/standalone\_model\_runner.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/cpu/standalone_model_runner.py)
- [vllm/v1/worker/gpu/lora\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/lora_utils.py)
- [vllm/v1/worker/lora\_model\_runner\_mixin.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/lora_model_runner_mixin.py)

## Purpose and Scope

The configuration system in vLLM manages engine initialization parameters by aggregating distinct domain-specific configurations into a centralized `VllmConfig` container ([vllm/config/vllm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/vllm.py)). It handles command-line argument parsing through `EngineArgs` ([vllm/engine/arg\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/engine/arg_utils.py)), environment variable integration ([vllm/envs.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/envs.py)), and declarative model recipes (`recipes/*.yaml`) to configure memory pools, scheduling policies, kernel dispatches, and compiler optimizations.

---

## 1. The `VllmConfig` Aggregate Container

`VllmConfig` serves as the root container passed to all engine components, workers, and model runners. It unifies modular configuration sub-classes, ensuring cross-cutting validation (e.g., checking that quantization settings match attention and KV cache configurations).

```
![架构图/流程图 1](figures/fig_001.svg)
```

\*Sources: [vllm/config/vllm.py29-71](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/vllm.py#L29-L71) [vllm/config/model.py163-167](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/model.py#L163-L167) [vllm/config/compilation.py127-130](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/compilation.py#L127-L130) \*

During initialization, `VllmConfig` invokes model-specific verification hooks via `VerifyAndUpdateConfig` ([vllm/model\_executor/models/config.py25-34](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/config.py#L25-L34)), inspecting architecture types (such as `DeepseekV32ForCausalLM` or `MistralLarge4ForCausalLM`) to dynamically adjust cache precision, sparse attention flags, or tensor parallelism parameters.

Sources: [vllm/config/vllm.py1-197](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/vllm.py#L1-L197) [vllm/model\_executor/models/config.py25-166](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/config.py#L25-L166)

---

## 2. Core Configuration Sub-Systems

The configuration architecture decouples parameters into specialized domains:

- **`ModelConfig`**: Manages model path, `runner` type ([vllm/config/model.py174-176](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/model.py#L174-L176)), `tokenizer`, quantization schemes, data types (`ModelDType`), and Hugging Face configuration overrides (`HfOverrides`).
- **`CacheConfig`**: Controls KV cache quantization (`cache_dtype`), block sizes, GPU memory utilization fraction (`gpu_memory_utilization`), and prefix caching enablement.
- **`SchedulerConfig`**: Defines `max_num_batched_tokens`, `max_num_seqs`, chunked prefill constraints, and the scheduling policy (`SchedulerPolicy`).
- **`CompilationConfig`**: Houses `CompilationMode` (e.g., `VLLM_COMPILE`, `STOCK_TORCH_COMPILE`, `NONE`) (`[vllm/config/compilation.py:36-50]`), CUDA graph capture defaults (`CUDAGraphCaptureDefaults`), and execution grids (`[vllm/config/compilation.py:87-125]`).
- **`KernelConfig`**: Selects backend kernels for linear layers, MoE operations, and custom attention or indexer logits dtype.

```
![架构图/流程图 2](figures/fig_002.svg)
```

\*Sources: [vllm/config/compilation.py36-50](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/compilation.py#L36-L50) [vllm/config/compilation.py87-97](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/compilation.py#L87-L97) [vllm/config/compilation.py163-174](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/compilation.py#L163-L174) \*

Sources: [vllm/config/model.py163-187](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/model.py#L163-L187) [vllm/config/compilation.py36-174](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/compilation.py#L36-L174)

---

## 3. CLI Parsing via `EngineArgs`

Command-line execution paths map user-facing arguments to structured configuration dataclasses using `EngineArgs` ([vllm/engine/arg\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/engine/arg_utils.py)).

`EngineArgs` exposes arguments corresponding to fields in `ModelConfig`, `CacheConfig`, `ParallelConfig`, and others, translating raw CLI strings into typed Python objects and enums (e.g., parsing `OptimizationLevel` or `TokenizerMode`).

Sources: [vllm/engine/arg\_utils.py36-120](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/engine/arg_utils.py#L36-L120)

---

## 4. Environment Variables in `vllm/envs.py`

Global behaviors, debugging flags, feature toggles, and backend selection overrides are driven by environment variables defined and parsed in [vllm/envs.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/envs.py).

Key configuration categories include:

- **Path & Cache Roots**: `VLLM_CACHE_ROOT`, `VLLM_CONFIG_ROOT` ([vllm/envs.py34-35](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/envs.py#L34-L35)).
- **Logging & Tracing**: `VLLM_LOGGING_LEVEL`, `VLLM_TRACE_FUNCTION` ([vllm/envs.py41-49](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/envs.py#L41-L49)).
- **Hardware / Platform Control**: `VLLM_TARGET_DEVICE`, `VLLM_WORKER_MULTIPROC_METHOD` ([vllm/envs.py68-92](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/envs.py#L68-L92)).
- **Backend & Kernel Overrides**: `VLLM_USE_FLASHINFER_SAMPLER`, `VLLM_ROCM_USE_AITER` ([vllm/envs.py50-145](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/envs.py#L50-L145)).

Sources: [vllm/envs.py1-156](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/envs.py#L1-L156)

---

## 5. Model Recipes (`recipes/*.yaml`)

Declarative YAML files under `recipes/*.yaml` (e.g., for models like `Kimi-K3.1-Pro.yaml`, `DeepSeek-V4.1-Flash.yaml`, and `MiniMax-M3.yaml`) encode pre-validated hyperparameter combinations, specialized kernel parameters, compiler optimization flags, and default environment bindings for complex or frontier model architectures. These recipes are loaded during engine setup to bypass manual CLI flag tuning.

Sources: [recipes/models/moonshotai/Kimi-K3.1-Pro.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/recipes/models/moonshotai/Kimi-K3.1-Pro.yaml) [recipes/models/deepseek-ai/DeepSeek-V4.1-Flash.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/recipes/models/deepseek-ai/DeepSeek-V4.1-Flash.yaml) [recipes/models/MiniMaxAI/MiniMax-M3.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/recipes/models/MiniMaxAI/MiniMax-M3.yaml)
