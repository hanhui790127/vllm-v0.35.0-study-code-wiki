# Test Suite Organization

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/11.3-test-suite-organization
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Test Suite Organization

Relevant source files

- [requirements/common.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/common.txt)
- [requirements/rocm.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/rocm.txt)
- [requirements/test/cpu.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/cpu.txt)
- [requirements/test/cuda.in](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/cuda.in)
- [requirements/test/cuda.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/cuda.txt)
- [requirements/test/kv\_connectors\_cuda.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/kv_connectors_cuda.txt)
- [requirements/test/nightly-torch.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/nightly-torch.txt)
- [requirements/test/rocm.in](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/rocm.in)
- [requirements/test/rocm.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/rocm.txt)
- [requirements/test/xpu.in](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/xpu.in)
- [requirements/test/xpu.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/xpu.txt)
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

## Purpose and Scope

This page documents the organization and execution infrastructure of the vLLM test suite under the `tests/` directory. It covers the directory layout, global `conftest` configuration [tests/conftest.py1-219](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/conftest.py#L1-L219) platform-specific test requirements (`cuda.in` [requirements/test/cuda.in1-105](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/cuda.in#L1-L105) `rocm.in` [requirements/test/rocm.in1-114](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/rocm.in#L1-L114) `cpu.txt`), model runners (`hf_runner` and `vllm_runner`), and accuracy evaluation harnesses (such as `lm-eval` integration for GSM8K).

---

## 1. Test Directory Layout (`tests/`)

The vLLM test suite is modularized to mirror the engine's architectural boundaries. Tests are structured by subsystems, ensuring isolation between core engine logic, model implementations, distributed communication, and serving entrypoints.

- **`tests/models/`**: Contains parity and generation tests for individual architectures (e.g., Transformer language models, Mamba/hybrid SSMs [tests/models/language/generation/test\_hybrid.py29-41](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/language/generation/test_hybrid.py#L29-L41) and multimodal encoders).
- **`tests/entrypoints/`**: Validates the REST API server, OpenAI protocol compliance, launcher processes, and shutdown behaviors.
- **`tests/kernels/`**: Micro-benchmarks and correctness checks for custom CUDA, ROCm, XPU, and CPU attention/linear kernels.
- **`tests/distributed/`**: Tests multi-GPU / multi-node tensor, pipeline, and data-parallel communication groups.

---

## 2. Conftest Fixtures and Model Runners

Global pytest configuration and shared fixtures reside in `tests/conftest.py` [tests/conftest.py1-219](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/conftest.py#L1-L219) and `tests/utils.py` [tests/utils.py1-95](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/utils.py#L1-L95)

### Resource Management and Container Quotas

`conftest.py` initializes exception pickling support (`tblib`) for propagating errors from subprocesses [tests/conftest.py7-14](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/conftest.py#L7-L14) and inspects cgroup v2 quotas (`/sys/fs/cgroup/cpu.max`) to dynamically size PyTorch's CPU thread pools in constrained environments without overriding vLLM's internal worker sizing [tests/conftest.py19-44](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/conftest.py#L19-L44)

### Parity Testing with Runners

Model parity tests compare vLLM output against HuggingFace (`hf_runner`) reference implementations. The data flow for these comparative tests is illustrated below:

As demonstrated in tests such as `test_models` [tests/models/language/generation/test\_hybrid.py69-106](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/language/generation/test_hybrid.py#L69-L106) models are instantiated via context managers (`hf_runner` and `vllm_runner`) to verify that logprobs and generated token distributions match within numerical tolerances.

---

## 3. Test Requirements per Platform

vLLM maintains platform-specific test dependencies and hash-locked requirement files to guarantee reproducible CI environments across hardware targets.

| Platform / Target | Requirement Source File | Key Dependencies & Constraints |
| --- | --- | --- |
| **CUDA** | `requirements/test/cuda.in` [requirements/test/cuda.in1-105](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/cuda.in#L1-L105) | `pytest >= 9.2.0`, `lm-eval[api]>=0.4.12`, `torch==2.14.0`, `ray[default]>=2.56.0`, `tensorizer`, `schemathesis` |
| **ROCm** | `requirements/test/rocm.in` [requirements/test/rocm.in1-114](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/rocm.in#L1-L114) | Includes ROCm-specific extras (`rapidfuzz`, `multiprocess`), pinned `torch-abi-audit==0.0.1`, and tilelang integrations |
| **XPU** | `requirements/test/xpu.in` [requirements/test/xpu.in1-89](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/xpu.in#L1-L89) | Pinning for Intel XPU runtime compatibility, `transformers==5.25.1`, LMCache dependencies (`protobuf<7`, `grpcio<=1.78.0`) |
| **CPU** | `requirements/test/cpu.txt` [requirements/test/cpu.txt1-92](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/cpu.txt#L1-L92) | CPU-backend compiled wheel dependencies, skipping hardware-accelerated quantizations |

Sources: `requirements/test/cuda.in:1-106()`, `requirements/test/rocm.in:1-115()`, `requirements/test/xpu.in:1-90()`, `requirements/test/cpu.txt:1-92()`

---

## 4. Evaluations and Benchmarking (GSM8K and lm-eval)

Integration testing includes accuracy benchmarks driven by the `lm-evaluation-harness` (`lm-eval[api]`) [requirements/test/cuda.in41](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/cuda.in#L41-L41) These harnesses execute standard reasoning and math datasets (such as GSM8K) against running vLLM instances or engine pipelines to catch regression in prompt rendering, tool parsing, or sampling strategies.

Sources: `requirements/test/cuda.in:41()`
