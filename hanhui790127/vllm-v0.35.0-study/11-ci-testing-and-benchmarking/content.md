# CI, Testing and Benchmarking

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/11-ci-testing-and-benchmarking
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# CI, Testing and Benchmarking

Relevant source files

- [.buildkite/test-amd.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test-amd.yaml)
- [.buildkite/test\_areas/attention.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/attention.yaml)
- [.buildkite/test\_areas/basic\_correctness.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/basic_correctness.yaml)
- [.buildkite/test\_areas/benchmarks.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/benchmarks.yaml)
- [.buildkite/test\_areas/disaggregated.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/disaggregated.yaml)
- [.buildkite/test\_areas/distributed.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/distributed.yaml)
- [.buildkite/test\_areas/engine.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/engine.yaml)
- [.buildkite/test\_areas/entrypoints.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/entrypoints.yaml)
- [.buildkite/test\_areas/expert\_parallelism.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/expert_parallelism.yaml)
- [.buildkite/test\_areas/fault\_tolerance.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/fault_tolerance.yaml)
- [.buildkite/test\_areas/kernels.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/kernels.yaml)
- [.buildkite/test\_areas/lm\_eval.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/lm_eval.yaml)
- [.buildkite/test\_areas/lora.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/lora.yaml)
- [.buildkite/test\_areas/misc.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/misc.yaml)
- [.buildkite/test\_areas/models\_basic.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/models_basic.yaml)
- [.buildkite/test\_areas/models\_distributed.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/models_distributed.yaml)
- [.buildkite/test\_areas/models\_language.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/models_language.yaml)
- [.buildkite/test\_areas/models\_multimodal.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/models_multimodal.yaml)
- [.buildkite/test\_areas/pytorch.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/pytorch.yaml)
- [.buildkite/test\_areas/quantization.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/quantization.yaml)
- [.buildkite/test\_areas/rust\_frontend.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/rust_frontend.yaml)
- [.buildkite/test\_areas/spec\_decode.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/spec_decode.yaml)
- [.buildkite/test\_areas/torch\_abi.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/torch_abi.yaml)
- [tests/conftest.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/conftest.py)
- [tests/entrypoints/launchers/test\_shutdown.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/launchers/test_shutdown.py)
- [tests/entrypoints/unit\_tests/test\_remote\_vllm\_server.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/unit_tests/test_remote_vllm_server.py)
- [tests/models/language/generation/test\_hybrid.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/language/generation/test_hybrid.py)
- [tests/models/language/pooling/conftest.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/language/pooling/conftest.py)
- [tests/models/language/pooling/test\_colbert.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/language/pooling/test_colbert.py)
- [tests/models/language/pooling/test\_nomic\_max\_model\_len.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/language/pooling/test_nomic_max_model_len.py)
- [tests/models/language/pooling\_mteb\_test/conftest.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/language/pooling_mteb_test/conftest.py)
- [tests/models/multimodal/pooling/conftest.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/pooling/conftest.py)
- [tests/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/utils.py)
- [vllm/model\_executor/layers/rotary\_embedding/dynamic\_ntk\_scaling\_rope.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/rotary_embedding/dynamic_ntk_scaling_rope.py)
- [vllm/model\_executor/models/zaya.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/zaya.py)

This page provides an overview of the continuous integration (CI) pipelines, test suite organization, automated workflows, and benchmarking tools used across the vLLM codebase. The infrastructure ensures regression testing, cross-hardware compatibility (NVIDIA, AMD, CPU), and performance tracking [.buildkite/test-amd.yaml33-43](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test-amd.yaml#L33-L43) [.buildkite/test\_areas/kernels.yaml1-4](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/kernels.yaml#L1-L4)

This is a PARENT page. For detailed explorations of individual sub-topics, follow the child links below:

- [Buildkite CI Pipelines](/hanhui790127/vllm-v0.35.0-study/11.1-buildkite-ci-pipelines) — test\_areas yaml structure, AMD/Intel mirrors, source\_file\_dependencies, sharding, lm-eval harness, hardware CI scripts, release pipeline.
- [GitHub Workflows and Contribution Process](/hanhui790127/vllm-v0.35.0-study/11.2-github-workflows-and-contribution-process) — mergify rules, issue autolabel, pre-commit workflow, CODEOWNERS, governance docs, agent skills.
- [Test Suite Organization](/hanhui790127/vllm-v0.35.0-study/11.3-test-suite-organization) — tests/ layout, conftest fixtures and model runners, test requirements per platform, plugin tests, evals (gsm8k).
- [Benchmarking and Profiling](/hanhui790127/vllm-v0.35.0-study/11.4-benchmarking-and-profiling) — vllm bench CLI, datasets, serve benchmarks, kernel microbenchmarks, attention benchmarks, profiler tools, recipes sweeps.

```
![架构图/流程图 1](figures/fig_001.svg)
```

Sources: [.buildkite/test-amd.yaml1-30](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test-amd.yaml#L1-L30) [.buildkite/test\_areas/kernels.yaml1-15](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/kernels.yaml#L1-L15)

---

## 11.1 Buildkite CI Pipelines

vLLM utilizes Buildkite to manage extensive multi-node and multi-GPU testing workflows. Pipeline configurations are modularized inside the `.buildkite/test_areas/` directory (e.g., `kernels.yaml`, `models_basic.yaml`, `misc.yaml`), defining granular jobs with specific device requirements, timeouts, and hardware mirrors for AMD and NVIDIA platforms [.buildkite/test\_areas/kernels.yaml1-34](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/kernels.yaml#L1-L34) [.buildkite/test\_areas/misc.yaml1-15](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/misc.yaml#L1-L15)

Jobs leverage `source_file_dependencies` to optimize CI throughput, conditionally executing tests only when relevant code paths change [.buildkite/test-amd.yaml20-25](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test-amd.yaml#L20-L25) Sharding (`automatic_shard: true`) and parallel execution parameters split large test suites, such as model evaluations and kernel correctness checks [.buildkite/test\_areas/kernels.yaml5-10](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/kernels.yaml#L5-L10)

For details, see [Buildkite CI Pipelines](/hanhui790127/vllm-v0.35.0-study/11.1-buildkite-ci-pipelines).

Sources: [.buildkite/test-amd.yaml1-25](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test-amd.yaml#L1-L25) [.buildkite/test\_areas/kernels.yaml1-35](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/kernels.yaml#L1-L35)

---

## 11.2 GitHub Workflows and Contribution Process

Repository governance, pull request automation, and quality enforcement are managed through GitHub Actions, pre-commit configuration hooks, and Mergify rules. Code ownership is defined via `CODEOWNERS` files to route reviews to appropriate subsystem maintainers. Automated routines handle issue labeling, stale issue pruning, and formatting checks prior to code merging.

For details, see [GitHub Workflows and Contribution Process](/hanhui790127/vllm-v0.35.0-study/11.2-github-workflows-and-contribution-process).

Sources: [.buildkite/test-amd.yaml33-43](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test-amd.yaml#L33-L43)

---

## 11.3 Test Suite Organization

The `tests/` directory houses a structured collection of unit, integration, and end-to-end correctness tests. Pytest serves as the test runner, configured globally via `tests/conftest.py`, which provides fixtures for schemas, prompts, and distributed environment initialization [tests/conftest.py117-135](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/conftest.py#L117-L135)

Test suites are broken down into logical domains:

- **Core Engine & V1 Execution**: Verifies request lifecycle, scheduling loops, and output correctness [.buildkite/test\_areas/misc.yaml5-30](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/misc.yaml#L5-L30)
- **Model Tests**: Subdivided into language, multimodal, and hybrid categories [.buildkite/test\_areas/models\_basic.yaml1-10](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/models_basic.yaml#L1-L10) [.buildkite/test\_areas/models\_multimodal.yaml1-15](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/models_multimodal.yaml#L1-L15)
- **Kernels & Attention**: Validates custom CUDA/ROCm operations and attention backends [.buildkite/test\_areas/kernels.yaml35-48](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/kernels.yaml#L35-L48)
- **Evaluations**: Measures task accuracy using benchmarks like GSM8K [.buildkite/test\_areas/lm\_eval.yaml5-16](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/lm_eval.yaml#L5-L16)

```
![架构图/流程图 2](figures/fig_002.svg)
```

Sources: [tests/conftest.py117-135](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/conftest.py#L117-L135) [.buildkite/test\_areas/misc.yaml5-31](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/misc.yaml#L5-L31)

For details, see [Test Suite Organization](/hanhui790127/vllm-v0.35.0-study/11.3-test-suite-organization).

Sources: [tests/conftest.py117-135](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/conftest.py#L117-L135) [.buildkite/test\_areas/misc.yaml1-35](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/misc.yaml#L1-L35)

---

## 11.4 Benchmarking and Profiling

Performance evaluation and regression tracking are supported via command-line benchmarking utilities, server-throughput benchmarks, and kernel microbenchmarks. Profiling workflows integrate with PyTorch profiler tools and customized sweep recipes to analyze latency, memory consumption, and token generation throughput across configurations.

For details, see [Benchmarking and Profiling](/hanhui790127/vllm-v0.35.0-study/11.4-benchmarking-and-profiling).

Sources: [.buildkite/test\_areas/lm\_eval.yaml104-116](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/lm_eval.yaml#L104-L116)
