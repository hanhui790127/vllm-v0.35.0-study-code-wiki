# Getting Started and Installation

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/1.1-getting-started-and-installation
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Getting Started and Installation

Relevant source files

- [.buildkite/ci\_config\_intel.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/ci_config_intel.yaml)
- [.buildkite/ci\_config\_rocm.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/ci_config_rocm.yaml)
- [.buildkite/hardware\_tests/amd.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/hardware_tests/amd.yaml)
- [.buildkite/image\_build/image\_build.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/image_build/image_build.sh)
- [.buildkite/image\_build/image\_build.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/image_build/image_build.yaml)
- [.buildkite/image\_build/image\_build\_arm64.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/image_build/image_build_arm64.sh)
- [.buildkite/image\_build/image\_build\_cpu.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/image_build/image_build_cpu.sh)
- [.buildkite/image\_build/image\_build\_hpu.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/image_build/image_build_hpu.sh)
- [.buildkite/image\_build/image\_build\_torch\_nightly.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/image_build/image_build_torch_nightly.sh)
- [.buildkite/image\_build/image\_build\_xpu.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/image_build/image_build_xpu.sh)
- [.buildkite/image\_build/zstd.hcl](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/image_build/zstd.hcl)
- [.buildkite/release-pipeline.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/release-pipeline.yaml)
- [.buildkite/scripts/annotate-image-build.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/annotate-image-build.sh)
- [.buildkite/scripts/ci-clean-log.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/ci-clean-log.sh)
- [.buildkite/scripts/ci-fetch-log.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/ci-fetch-log.sh)
- [.buildkite/scripts/cleanup-nightly-builds.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/cleanup-nightly-builds.sh)
- [.buildkite/scripts/docker-build-metadata-args.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/docker-build-metadata-args.sh)
- [.buildkite/scripts/generate-and-upload-nightly-index.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/generate-and-upload-nightly-index.sh)
- [.buildkite/scripts/generate-nightly-index.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/generate-nightly-index.py)
- [.buildkite/scripts/hardware\_ci/run-amd-test.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/hardware_ci/run-amd-test.sh)
- [.buildkite/scripts/hardware\_ci/run-intel-test.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/hardware_ci/run-intel-test.sh)
- [.buildkite/scripts/publish-release-images.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/publish-release-images.sh)
- [.buildkite/scripts/publish-zstd-image.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/publish-zstd-image.sh)
- [.buildkite/scripts/push-nightly-builds-cpu.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/push-nightly-builds-cpu.sh)
- [.buildkite/scripts/push-nightly-builds.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/push-nightly-builds.sh)
- [.buildkite/scripts/rocm/publish.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/rocm/publish.sh)
- [.buildkite/scripts/run-multi-node-test.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/run-multi-node-test.sh)
- [.buildkite/scripts/tool\_call/run-bfcl-eval.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/tool_call/run-bfcl-eval.sh)
- [.buildkite/scripts/upload-rocm-wheels.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/upload-rocm-wheels.sh)
- [.buildkite/scripts/xpu/create-xpu-ecr-manifest.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/xpu/create-xpu-ecr-manifest.sh)
- [.buildkite/scripts/xpu/publish-triton-shim.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/xpu/publish-triton-shim.sh)
- [.buildkite/scripts/xpu/push-nightly-builds-xpu.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/xpu/push-nightly-builds-xpu.sh)
- [.github/workflows/matchers/shellcheck.json](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/matchers/shellcheck.json)
- [README.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/README.md?plain=1)
- [docker/Dockerfile](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/Dockerfile)
- [docker/Dockerfile.cpu](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/Dockerfile.cpu)
- [docker/Dockerfile.rocm](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/Dockerfile.rocm)
- [docker/Dockerfile.rocm\_gfx1250](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/Dockerfile.rocm_gfx1250)
- [docker/Dockerfile.s390x](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/Dockerfile.s390x)
- [docker/Dockerfile.xpu](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/Dockerfile.xpu)
- [docker/docker-bake-rocm.hcl](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/docker-bake-rocm.hcl)
- [docker/docker-bake-xpu.hcl](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/docker-bake-xpu.hcl)
- [docker/entrypoints/test\_vllm\_nonroot\_entrypoint.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/entrypoints/test_vllm_nonroot_entrypoint.sh)
- [docker/entrypoints/vllm-nonroot-entrypoint.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/entrypoints/vllm-nonroot-entrypoint.sh)
- [docker/versions.json](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/versions.json)
- [docs/README.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/README.md?plain=1)
- [docs/assets/contributing/dockerfile-stages-dependency.png](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/assets/contributing/dockerfile-stages-dependency.png)
- [docs/benchmarking/README.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/benchmarking/README.md?plain=1)
- [docs/configuration/serve\_args.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/configuration/serve_args.md?plain=1)
- [docs/contributing/ci/failures.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/contributing/ci/failures.md?plain=1)
- [docs/contributing/ci/nightly\_builds.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/contributing/ci/nightly_builds.md?plain=1)
- [docs/contributing/dockerfile/dockerfile.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/contributing/dockerfile/dockerfile.md?plain=1)
- [docs/deployment/docker.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/deployment/docker.md?plain=1)
- [docs/getting\_started/installation/cpu.s390x.inc.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/getting_started/installation/cpu.s390x.inc.md?plain=1)
- [docs/getting\_started/installation/gpu.cuda.inc.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/getting_started/installation/gpu.cuda.inc.md?plain=1)
- [docs/getting\_started/installation/gpu.rocm.inc.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/getting_started/installation/gpu.rocm.inc.md?plain=1)
- [docs/getting\_started/installation/gpu.xpu.inc.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/getting_started/installation/gpu.xpu.inc.md?plain=1)
- [docs/getting\_started/quickstart.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/getting_started/quickstart.md?plain=1)
- [requirements/build/cpu.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/build/cpu.txt)
- [requirements/build/cuda.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/build/cuda.txt)
- [requirements/common.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/common.txt)
- [requirements/cpu.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/cpu.txt)
- [requirements/cuda.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/cuda.txt)
- [requirements/rocm.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/rocm.txt)
- [requirements/rubin-prerelease.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/rubin-prerelease.txt)
- [requirements/test/cpu.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/cpu.txt)
- [requirements/test/cuda.in](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/cuda.in)
- [requirements/test/cuda.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/cuda.txt)
- [requirements/test/kv\_connectors\_cuda.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/kv_connectors_cuda.txt)
- [requirements/test/kv\_connectors\_xpu.in](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/kv_connectors_xpu.in)
- [requirements/test/kv\_connectors\_xpu.overrides](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/kv_connectors_xpu.overrides)
- [requirements/test/kv\_connectors\_xpu.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/kv_connectors_xpu.txt)
- [requirements/test/nightly-torch.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/nightly-torch.txt)
- [requirements/test/rocm.in](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/rocm.in)
- [requirements/test/rocm.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/rocm.txt)
- [requirements/test/xpu.in](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/xpu.in)
- [requirements/test/xpu.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/xpu.txt)
- [requirements/xpu.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/xpu.txt)
- [tests/standalone\_tests/python\_only\_compile.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/standalone_tests/python_only_compile.sh)
- [tests/tools/test\_docker\_build\_metadata\_args.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/tools/test_docker_build_metadata_args.py)
- [tools/ci/kernel\_symbol\_map.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tools/ci/kernel_symbol_map.py)
- [tools/install\_torchcodec\_rocm.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tools/install_torchcodec_rocm.sh)
- [tools/vllm-rocm/therock\_wheels.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tools/vllm-rocm/therock_wheels.py)
- [vllm/model\_executor/layers/fused\_moe/experts/xpu\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/xpu_moe.py)
- [vllm/utils/numa\_wrapper.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/utils/numa_wrapper.sh)

## Purpose and Scope

This document covers the technical installation, build pipelines, hardware-specific environment prerequisites, and dependency layout for vLLM (`v0.35.0` study fork). It details how vLLM manages cross-platform builds (CUDA, ROCm, XPU, CPU, s390x), parses requirement topologies, and structures container images for both developer setups and production serving deployments.

---

## 1. Requirements Files Layout and Dependency Topology

vLLM utilizes a modular dependency hierarchy managed through `uv` and standard pip requirements files. Core cross-platform dependencies reside in `requirements/common.txt`, while hardware-specific extensions and testing harnesses override or extend these via targeted configuration files.

```
+-------------------------------------------------------------+
|               requirements/common.txt                       |
| (Core: transformers, fastapi, pydantic, orjson, xgrammar)   |
+------------------------------+------------------------------+
                               |
            +------------------+------------------+
            |                                     |
            v                                     v
+-----------------------+             +-----------------------+
| requirements/cuda.txt |             | docker/Dockerfile.cpu |
| (NVIDIA: flashinfer,  |             | (CPU: gcc-15, tcmalloc|
|  cutlass-dsl, numba)  |             |  binutils, openmp)    |
+-----------+-----------+             +-----------------------+
            |
            v
+-----------------------+
| requirements/test/    |
|       cuda.in         |
| (Pytest, tensorizer,  |
|  lm-eval, grpcio)     |
+-----------------------+
```

*Diagram 1: Dependency resolution topology mapping natural language installation specs to requirements files and source definitions (`requirements/common.txt`, `requirements/cuda.txt`, `requirements/test/cuda.in`).*

Sources: `[requirements/common.txt:1-62]`, `[requirements/cuda.txt:1-34]`, `[requirements/test/cuda.in:1-106]`

### Core Dependencies (`requirements/common.txt`)

`requirements/common.txt` establishes the baseline Python environment required across all host architectures. It pins critical runtime frameworks:

- **LLM & Tokenization:** `transformers >= 5.16.1, < 5.26.0`, `tokenizers >= 0.23.3`, `safetensors >= 0.6.2` [requirements/common.txt11-14](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/common.txt#L11-L14)
- **Serving & API:** `fastapi[standard] >= 0.133.0, < 0.137.0`, `starlette >= 1.0.1`, `openai >= 2.25.0` [requirements/common.txt17-21](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/common.txt#L17-L21)
- **Structured Output Backends:** `xgrammar == 0.2.9`, `outlines_core == 0.2.14`, `llguidance >= 1.7.0, < 1.8.0` [requirements/common.txt28-31](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/common.txt#L28-L31)
- **Telemetry & Infrastructure:** `opentelemetry-sdk >= 1.45.1`, `prometheus_client >= 0.18.0`, `psutil` [requirements/common.txt2-3](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/common.txt#L2-L3) [requirements/common.txt24](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/common.txt#L24-L24) [requirements/common.txt58](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/common.txt#L58-L58)

### Hardware-Specific Dependencies

- **CUDA (`requirements/cuda.txt`):** Adds NVIDIA-specific acceleration packages including `flashinfer-python==0.7.6.post1`, `nvidia-cudnn-frontend>=1.33.0`, `nvidia-cutlass-dsl[cu13]==4.8.0`, and `quack-kernels==0.6.5` [requirements/cuda.txt13](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/cuda.txt#L13-L13) [requirements/cuda.txt18](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/cuda.txt#L18-L18) [requirements/cuda.txt26-27](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/cuda.txt#L26-L27)
- **Testing Suites (`requirements/test/cuda.in`, `requirements/test/rocm.in`):** Enforce strict test-runner dependencies such as `pytest >= 9.2.0`, `tensorizer==2.12.1`, `lm-eval[api]>=0.4.12`, and platform-specific ABI auditing tools [requirements/test/cuda.in4-5](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/cuda.in#L4-L5) [requirements/test/cuda.in41](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/cuda.in#L41-L41) [requirements/test/cuda.in47](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/cuda.in#L47-L47)

Sources: `[requirements/common.txt:1-62]`, `[requirements/cuda.txt:1-34]`, `[requirements/test/cuda.in:1-106]`, `[requirements/test/rocm.in:1-115]`

---

## 2. Hardware-Specific Requirements & Platform Matrix

vLLM supports multiple hardware targets through isolated platform runtimes and compilation targets.

| Platform | Target Architecture | Key System Packages / Toolchain | Primary Dockerfile / Build File |
| --- | --- | --- | --- |
| **CUDA** | `linux/amd64`, `linux/arm64` | CUDA 13.2+, NCCL 2.31.2, `gcc`, `sccache` | `docker/Dockerfile`, `requirements/cuda.txt` |
| **ROCm** | `linux/amd64` (AMD MI GPUs) | ROCm stack, UCX, NIXL, `ccache`, `mold` | `docker/Dockerfile.rocm`, `docker/docker-bake-rocm.hcl` |
| **CPU** | `linux/amd64`, `linux/arm64` | `gcc-15`, `g++-15`, Binutils 2.47 (AMX-FP8), `libtcmalloc-minimal4` | `docker/Dockerfile.cpu` |
| **XPU** | Intel XPU devices | Intel oneAPI toolkits, custom Triton shims | `docker/Dockerfile.xpu`, `requirements/test/xpu.txt` |
| **s390x** | IBM System Z | Protobuf 7.36.1 overrides, system-specific wheel constraints | `docker/Dockerfile.s390x`, `requirements/common.txt` |

Sources: `[docker/Dockerfile:25-48]`, `[docker/Dockerfile.cpu:1-85]`, `[docker/Dockerfile.rocm:1-35]`, `[requirements/common.txt:15-16]`

---

## 3. Installation Workflows

```
+-----------------------------------------------------------------------+
|                      Container Build Request                          |
|         (docker buildx / bake / docker/Dockerfile)                    |
+-----------------------------------+-----------------------------------+
                                    |
            +-----------------------+-----------------------+
            |                                               |
            v                                               v
+-------------------------------+               +-------------------------------+
|       BUILD_BASE_IMAGE        |               |      FINAL_BASE_IMAGE         |
| (pytorch/manylinux2_28-       |               | (nvidia/cuda:${CUDA_VERSION}- |
|  builder:cuda13.2, dnf,       |               |  base-ubuntu${UBUNTU_VERSION} |
|  sccache, uv environment)     |               |  minimal JIT/runtime layout)  |
+-------------------------------+               +-------------------------------+
            |                                               |
            +-----------------------+-----------------------+
                                    |
                                    v
+-----------------------------------------------------------------------+
|                   Wheel Packaging & Compilation Stage                 |
|         (.buildkite/release-pipeline.yaml / setup.py / CMake)         |
+-----------------------------------------------------------------------+
```

*Diagram 2: Docker build orchestration showing multi-stage dependency staging from `BUILD_BASE_IMAGE` to `FINAL_BASE_IMAGE` via `.buildkite/release-pipeline.yaml` and `docker/Dockerfile`.*

Sources: `[docker/Dockerfile:45-49]`, `[.buildkite/release-pipeline.yaml:21-51]`

### Docker-Based Installation

Docker images are structured using multi-stage builds (`base`, `build`, `dev`) that optimize caching via `sccache` and `uv`.

1. **CUDA Production Build:**

   ```
   ```
   docker build --build-arg CUDA_VERSION=13.2.1 \



   --build-arg USE_SCCACHE=1 \



   --tag vllm-openai:latest \



   -f docker/Dockerfile .
   ```
   ```

   *Reference:* `docker/Dockerfile` stages build targets against `pytorch/manylinux2_28-builder` [docker/Dockerfile46](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/Dockerfile#L46-L46)
2. **CPU Build (x86\_64 / arm64):**

   ```
   ```
   docker buildx build --platform=linux/amd64 \



   --build-arg PYTHON_VERSION=3.14 \



   -f docker/Dockerfile.cpu \



   --target vllm-openai .
   ```
   ```

   *Reference:* `docker/Dockerfile.cpu` compiles GNU binutils 2.47 for AMX-FP8 instructions and configures `gcc-15`/`g++-15` alternatives [docker/Dockerfile.cpu57-78](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/Dockerfile.cpu#L57-L78) [docker/Dockerfile.cpu102-116](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/Dockerfile.cpu#L102-L116)

### Source Installation with `uv`

For bare-metal or developer environments, vLLM recommends using `uv` for deterministic dependency resolution:

```
```
# Clone the study repository



git clone https://github.com/hanhui790127/vllm-v0.35.0-study.git



cd vllm-v0.35.0-study



# Create virtual environment and install dependencies



uv venv --python 3.14 /opt/venv



source /opt/venv/bin/activate



uv pip install -r requirements/cuda.txt



python setup.py develop
```
```

Sources: `[docker/Dockerfile:112-127]`, `[requirements/cuda.txt:1-34]`

---

## 4. Quickstart and Verification

Once installed, verify the vLLM engine core and launch the OpenAI-compatible serving entrypoint.

### Quickstart CLI Server

```
```
from vllm import LLM, SamplingParams



# Initialize engine with default sampling parameters



prompts = ["Hello, my name is", "The future of AI is"]



sampling_params = SamplingParams(temperature=0.7, top_p=0.9)



llm = LLM(model="facebook/opt-125m")



outputs = llm.generate(prompts, sampling_params)



for output in outputs:



prompt = output.prompt



generated_text = output.outputs[0].text



print(f"Prompt: {prompt!r}, Generated text: {generated_text!r}")
```
```

### Launching the HTTP Server

To run the OpenAI-compatible API server via CLI:

```
```
python -m vllm.entrypoints.openai.api_server \



--model facebook/opt-125m \



--port 8000
```
```

Sources: `[docker/Dockerfile:1-3]`, `[requirements/common.txt:17-21]`
