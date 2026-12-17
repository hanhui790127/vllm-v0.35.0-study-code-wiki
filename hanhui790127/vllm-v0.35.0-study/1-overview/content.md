# Overview

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/1-overview
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Overview

Relevant source files

- [.buildkite/scripts/hardware\_ci/run-intel-test.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/hardware_ci/run-intel-test.sh)
- [README.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/README.md?plain=1)
- [benchmarks/kernels/benchmark\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/kernels/benchmark_moe.py)
- [benchmarks/kernels/benchmark\_moe\_permute\_unpermute.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/kernels/benchmark_moe_permute_unpermute.py)
- [docker/Dockerfile.s390x](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/Dockerfile.s390x)
- [docker/Dockerfile.xpu](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/Dockerfile.xpu)
- [docs/README.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/README.md?plain=1)
- [docs/getting\_started/installation/cpu.s390x.inc.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/getting_started/installation/cpu.s390x.inc.md?plain=1)
- [docs/getting\_started/installation/gpu.xpu.inc.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/getting_started/installation/gpu.xpu.inc.md?plain=1)
- [docs/getting\_started/quickstart.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/getting_started/quickstart.md?plain=1)
- [docs/models/supported\_models.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/models/supported_models.md?plain=1)
- [docs/serving/offline\_inference.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/serving/offline_inference.md?plain=1)
- [docs/training/async\_rl.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/training/async_rl.md?plain=1)
- [requirements/build/cpu.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/build/cpu.txt)
- [requirements/build/cuda.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/build/cuda.txt)
- [requirements/cpu.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/cpu.txt)
- [requirements/xpu.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/xpu.txt)
- [tests/compile/test\_config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/compile/test_config.py)
- [tests/config/base\_model\_arch\_groundtruth.json](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/config/base_model_arch_groundtruth.json)
- [tests/config/test\_model\_arch\_config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/config/test_model_arch_config.py)
- [tests/distributed/test\_pipeline\_parallel.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_pipeline_parallel.py)
- [tests/engine/test\_arg\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/engine/test_arg_utils.py)
- [tests/entrypoints/launchers/test\_dp\_supervisor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/launchers/test_dp_supervisor.py)
- [tests/entrypoints/llm/test\_collective\_rpc.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/llm/test_collective_rpc.py)
- [tests/entrypoints/rl/state\_transitions/test\_pause\_resume.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/rl/state_transitions/test_pause_resume.py)
- [tests/models/multimodal/pooling/test\_embedding\_gemma2.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/pooling/test_embedding_gemma2.py)
- [tests/models/registry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/registry.py)
- [tests/multimodal/test\_cache.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/multimodal/test_cache.py)
- [tests/renderers/test\_warmup.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/renderers/test_warmup.py)
- [tests/test\_config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/test_config.py)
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
- [vllm/config/compilation.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/compilation.py)
- [vllm/config/model.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/model.py)
- [vllm/config/speculative.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/speculative.py)
- [vllm/config/vllm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/vllm.py)
- [vllm/engine/arg\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/engine/arg_utils.py)
- [vllm/engine/protocol.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/engine/protocol.py)
- [vllm/entrypoints/launchers/dp\_supervisor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/launchers/dp_supervisor.py)
- [vllm/entrypoints/llm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/llm.py)
- [vllm/entrypoints/rl/online/api\_router.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/rl/online/api_router.py)
- [vllm/model\_executor/custom\_op.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/custom_op.py)
- [vllm/model\_executor/layers/fused\_moe/experts/xpu\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/xpu_moe.py)
- [vllm/model\_executor/models/config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/config.py)
- [vllm/model\_executor/models/registry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/registry.py)
- [vllm/outputs.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/outputs.py)
- [vllm/transformers\_utils/config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/transformers_utils/config.py)
- [vllm/transformers\_utils/configs/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/transformers_utils/configs/__init__.py)
- [vllm/transformers\_utils/model\_arch\_config\_convertor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/transformers_utils/model_arch_config_convertor.py)
- [vllm/v1/engine/async\_llm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/async_llm.py)
- [vllm/v1/engine/core\_client.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/core_client.py)
- [vllm/v1/engine/llm\_engine.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/llm_engine.py)
- [vllm/v1/engine/output\_processor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/output_processor.py)
- [vllm/v1/engine/parallel\_sampling.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/parallel_sampling.py)

This repository is a technical study fork of **vLLM v0.35.0**, an optimized serving engine for Large Language Models (LLMs). vLLM achieves high serving throughput and low latency through techniques such as PagedAttention, continuous batching, chunked prefill, and automated prefix caching. This document outlines the high-level architecture of the vLLM engine core, scheduler, worker execution, attention subsystem, model zoo, and Rust frontend.

As a parent page, this section introduces the core architectural pillars and links to detailed child pages for deeper exploration.

```
![架构图/流程图 1](figures/fig_001.svg)
```

Sources: `vllm/v1/engine/async_llm.py:104-108`, `vllm/config/vllm.py:1-72`, `vllm/model_executor/models/registry.py:75-161`.

---

## 1.1. Getting Started and Installation

The getting started guide covers installation procedures across multiple hardware backends (CUDA, ROCm, XPU, CPU, s390x) either from source or via pre-built Docker containers. It outlines the structure of requirements files and provides a quickstart reference for launching inference servers.

For comprehensive installation steps, hardware-specific driver dependencies, and quickstart commands, see [Getting Started and Installation](/hanhui790127/vllm-v0.35.0-study/1.1-getting-started-and-installation).

Sources: `docs/getting_started/quickstart.md:1-1`, `docker/Dockerfile.xpu:1-1`, `requirements/cpu.txt:1-1`.

---

## 1.2. Configuration System

vLLM centralizes runtime options into the `VllmConfig` aggregate class [vllm/config/vllm.py1-72](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/vllm.py#L1-L72) This configuration structure is composed of specialized sub-configs, including `ModelConfig` [vllm/config/model.py162-164](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/model.py#L162-L164) `CacheConfig`, `SchedulerConfig`, `CompilationConfig` [vllm/config/compilation.py127-174](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/compilation.py#L127-L174) and `KernelConfig`. Command-line arguments are parsed and mapped into these configurations via `EngineArgs` in `vllm/engine/arg_utils.py` [vllm/engine/arg\_utils.py36-74](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/engine/arg_utils.py#L36-L74)

```
![架构图/流程图 2](figures/fig_002.svg)
```

Sources: `vllm/config/vllm.py:1-72`, `vllm/engine/arg_utils.py:36-74`, `vllm/config/model.py:162-164`, `vllm/config/compilation.py:127-174`.

For details on configuration overrides, environment variables in `vllm/envs.py`, and model recipe definitions, see [Configuration System](/hanhui790127/vllm-v0.35.0-study/1.2-configuration-system).

---

## 1.3. Repository Layout and Developer Tooling

The codebase is structured into modular Python packages under `vllm/`, native C++ and CUDA extensions under `csrc/`, a high-performance Rust frontend under `rust/`, test suites under `tests/`, and developer tools under `tools/` and `.agents/`.

For a complete walkthrough of top-level directories, pre-commit configurations, and contribution guidelines, see [Repository Layout and Developer Tooling](/hanhui790127/vllm-v0.35.0-study/1.3-repository-layout-and-developer-tooling).

Sources: `README.md:1-1`.
