# Hardware Platforms (CUDA/ROCm/XPU/CPU)

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/10.3-hardware-platforms-(cudarocmxpucpu)
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Hardware Platforms (CUDA/ROCm/XPU/CPU)

Relevant source files

- [.buildkite/ci\_config\_rocm.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/ci_config_rocm.yaml)
- [.buildkite/hardware\_tests/amd.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/hardware_tests/amd.yaml)
- [.buildkite/scripts/ci-clean-log.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/ci-clean-log.sh)
- [.buildkite/scripts/ci-fetch-log.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/ci-fetch-log.sh)
- [.buildkite/scripts/hardware\_ci/run-amd-test.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/hardware_ci/run-amd-test.sh)
- [.buildkite/scripts/hardware\_ci/run-intel-test.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/hardware_ci/run-intel-test.sh)
- [.buildkite/scripts/run-multi-node-test.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/run-multi-node-test.sh)
- [.buildkite/scripts/tool\_call/run-bfcl-eval.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/tool_call/run-bfcl-eval.sh)
- [.buildkite/scripts/xpu/create-xpu-ecr-manifest.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/xpu/create-xpu-ecr-manifest.sh)
- [.github/workflows/matchers/shellcheck.json](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/matchers/shellcheck.json)
- [README.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/README.md?plain=1)
- [benchmarks/kernels/cpu/benchmark\_cpu\_gdn\_spec.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/kernels/cpu/benchmark_cpu_gdn_spec.py)
- [csrc/cpu/sgl-kernels/conv.cpp](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/sgl-kernels/conv.cpp)
- [csrc/cpu/sgl-kernels/conv\_arm.h](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/sgl-kernels/conv_arm.h)
- [csrc/cpu/sgl-kernels/fla.cpp](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/sgl-kernels/fla.cpp)
- [docker/Dockerfile.rocm](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/Dockerfile.rocm)
- [docker/Dockerfile.rocm\_base](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/Dockerfile.rocm_base)
- [docker/Dockerfile.rocm\_base\_gfx1250](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/Dockerfile.rocm_base_gfx1250)
- [docker/Dockerfile.rocm\_gfx1250](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/Dockerfile.rocm_gfx1250)
- [docker/Dockerfile.s390x](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/Dockerfile.s390x)
- [docker/Dockerfile.xpu](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/Dockerfile.xpu)
- [docker/docker-bake-rocm.hcl](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/docker-bake-rocm.hcl)
- [docs/README.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/README.md?plain=1)
- [docs/contributing/ci/failures.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/contributing/ci/failures.md?plain=1)
- [docs/design/plugin\_system.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/plugin_system.md?plain=1)
- [docs/getting\_started/installation/cpu.s390x.inc.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/getting_started/installation/cpu.s390x.inc.md?plain=1)
- [docs/getting\_started/installation/gpu.rocm.inc.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/getting_started/installation/gpu.rocm.inc.md?plain=1)
- [docs/getting\_started/installation/gpu.xpu.inc.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/getting_started/installation/gpu.xpu.inc.md?plain=1)
- [docs/getting\_started/quickstart.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/getting_started/quickstart.md?plain=1)
- [requirements/build/cpu.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/build/cpu.txt)
- [requirements/build/cuda.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/build/cuda.txt)
- [requirements/cpu.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/cpu.txt)
- [requirements/xpu.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/xpu.txt)
- [tests/cuda/test\_cuda\_context.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/cuda/test_cuda_context.py)
- [tests/kernels/mamba/cpu/test\_cpu\_gdn\_ops.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/mamba/cpu/test_cpu_gdn_ops.py)
- [tests/kernels/moe/test\_moe\_kernel\_oracle.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_moe_kernel_oracle.py)
- [tests/kernels/quantization/test\_mxfp4\_kernel\_selection.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/quantization/test_mxfp4_kernel_selection.py)
- [tests/kernels/quantization/test\_rocm\_aiter\_triton\_per\_tensor\_fp8.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/quantization/test_rocm_aiter_triton_per_tensor_fp8.py)
- [tests/kernels/quantization/test\_rocm\_mxfp4.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/quantization/test_rocm_mxfp4.py)
- [tests/lora/test\_gemma4\_tp.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/lora/test_gemma4_tp.py)
- [tests/model\_executor/test\_flashinfer\_autotune\_warmup.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/test_flashinfer_autotune_warmup.py)
- [tests/model\_executor/test\_routed\_experts\_capture.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/test_routed_experts_capture.py)
- [tests/models/minimax\_m3/amd\_specialized\_decode/\_reference.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/minimax_m3/amd_specialized_decode/_reference.py)
- [tests/models/minimax\_m3/amd\_specialized\_decode/test\_model.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/minimax_m3/amd_specialized_decode/test_model.py)
- [tests/models/minimax\_m3/amd\_specialized\_decode/test\_ops.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/minimax_m3/amd_specialized_decode/test_ops.py)
- [tests/platforms/test\_cpu.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/platforms/test_cpu.py)
- [tests/standalone\_tests/python\_only\_compile.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/standalone_tests/python_only_compile.sh)
- [tests/v1/determinism/test\_mx\_linear\_batch\_invariant.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/determinism/test_mx_linear_batch_invariant.py)
- [tests/v1/worker/test\_gpu\_model\_runner.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_model_runner.py)
- [tests/v1/worker/test\_mm\_lora.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_mm_lora.py)
- [tools/install\_torchcodec\_rocm.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tools/install_torchcodec_rocm.sh)
- [tools/vllm-rocm/therock\_wheels.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tools/vllm-rocm/therock_wheels.py)
- [vllm/\_aiter\_ops.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/_aiter_ops.py)
- [vllm/config/kernel.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/kernel.py)
- [vllm/model\_executor/kernels/linear/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/__init__.py)
- [vllm/model\_executor/kernels/linear/mxfp4/aiter.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/mxfp4/aiter.py)
- [vllm/model\_executor/kernels/linear/scaled\_mm/aiter.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/scaled_mm/aiter.py)
- [vllm/model\_executor/layers/fused\_moe/experts/xpu\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/xpu_moe.py)
- [vllm/model\_executor/layers/fused\_moe/oracle/base.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/oracle/base.py)
- [vllm/model\_executor/layers/fused\_moe/routed\_experts\_capturer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/routed_experts_capturer.py)
- [vllm/model\_executor/layers/mamba/ops/cpu/gdn\_attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/mamba/ops/cpu/gdn_attention.py)
- [vllm/model\_executor/warmup/flashinfer\_autotune\_cache.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/warmup/flashinfer_autotune_cache.py)
- [vllm/model\_executor/warmup/kernel\_warmup.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/warmup/kernel_warmup.py)
- [vllm/models/minimax\_m3/amd/specialized\_decode/runtime/spec.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/minimax_m3/amd/specialized_decode/runtime/spec.py)
- [vllm/platforms/cpu.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/platforms/cpu.py)
- [vllm/platforms/cuda.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/platforms/cuda.py)
- [vllm/platforms/interface.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/platforms/interface.py)
- [vllm/platforms/rocm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/platforms/rocm.py)
- [vllm/platforms/xpu.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/platforms/xpu.py)
- [vllm/utils/flashinfer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/utils/flashinfer.py)
- [vllm/utils/numa\_wrapper.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/utils/numa_wrapper.sh)
- [vllm/v1/worker/gpu/mm/lora.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/mm/lora.py)

The hardware platforms subsystem provides an abstraction layer over heterogeneous hardware accelerators. It handles device capability detection, memory querying, custom kernel registration, platform-specific attention backend resolution, and distributed communication setups. vLLM supports NVIDIA CUDA, AMD ROCm, Intel XPU, and general CPU execution (including ARM, x86, PowerPC, and s390x).

---

## 1. The `Platform` Interface and Registry

The core abstraction for hardware platforms is defined by the `Platform` base class and `PlatformEnum` enumeration in `vllm/platforms/interface.py`. Each concrete platform implementation subclasses `Platform` and registers itself to manage device properties, environment variables, and kernel discovery.

```
![架构图/流程图 1](figures/fig_001.svg)
```

*Diagram 1: Mapping high-level hardware targets to `Platform` subclasses in code.*

Sources: `vllm/platforms/interface.py:73-193`

The `Platform` interface specifies attributes and methods that every target must implement:

- `device_name`: String identifier such as `"cuda"`, `"rocm"`, `"xpu"`, or `"cpu"`.
- `dispatch_key`: The PyTorch dispatcher key (e.g., `"CUDA"`, `"XPU"`, `"CPU"`).
- `dist_backend`: The default distributed communication backend (e.g., `"nccl"`, `"xccl"`, `"gloo"`).
- `device_control_env_var`: The environment variable used to control visible devices (e.g., `CUDA_VISIBLE_DEVICES`, `HIP_VISIBLE_DEVICES`, `ZE_AFFINITY_MASK`).

Sources: `vllm/platforms/interface.py:139-193`, `vllm/platforms/xpu.py:125-154`, `vllm/platforms/cpu.py:124-131`

---

## 2. ROCm Platform and AITER Integration

The ROCm platform implementation (`vllm/platforms/rocm.py`) manages AMD Instinct accelerators (such as MI300X, MI325X, and MI350 series) using the `amdsmi` library rather than NVML to avoid initializing CUDA contexts [vllm/platforms/rocm.py:115-128].

### AITER Integration and HIP Runtime Promotion

vLLM integrates AMD's `aiter` library for optimized GEMM and fused operators. Because PyTorch loads native extensions with `RTLD_LOCAL`, AITER JIT-compiled extensions may fail to resolve process-global HIP symbols unless the runtime is explicitly promoted [vllm/\_aiter\_ops.py:165-173].

```
![架构图/流程图 2](figures/fig_002.svg)
```

*Diagram 2: ROCm AITER runtime promotion and quick-reduce communicator setup.*

Sources: `vllm/_aiter_ops.py:54-107`, `vllm/_aiter_ops.py:143-198`

Key functions in `vllm/_aiter_ops.py`:

- `_promote_torch_hip_runtime()`: Locates PyTorch's loaded `libamdhip64.so` via `dladdr` and reopens it with `ctypes.RTLD_GLOBAL` so that lazily loaded AITER JIT extensions can resolve HIP symbols [vllm/\_aiter\_ops.py:143-198].
- `_get_or_create_aiter_qr_rmsnorm_comm()`: Lazily initializes an AITER `DeviceComms` instance for fused quick-reduce and RMSNorm operations across tensor-parallel ranks [vllm/\_aiter\_ops.py:54-107].

Sources: `vllm/_aiter_ops.py:54-198`

---

## 3. Intel XPU Platform

The Intel XPU platform (`vllm/platforms/xpu.py`) registers custom operators from `vllm_xpu_kernels` (`vllm_xpu_kernels._C`, `_moe_C`, and `_xpu_C`) [vllm/platforms/xpu.py:11-14].

### Memory Management and Heuristics

- `get_mem_info_wrapper()`: Wraps memory queries for XPU devices by invoking `torch.ops._C_cache_ops.getMemoryInfo(device)`, satisfying PyTorch's `torch.accelerator.get_memory_info` interface [vllm/platforms/xpu.py:53-122].
- `_TRITON_XPU_KERNEL_HEURISTICS`: Configures tile sizes and warp counts for Triton-XPU kernels, such as adjusting `BLOCK_SIZE` in `topk_topp_triton` to prevent precision loss during single-pass pivot approximations [vllm/platforms/xpu.py:42-50].

Sources: `vllm/platforms/xpu.py:11-123`, `requirements/xpu.txt:1-25`

---

## 4. CPU Platform and CPU Kernels

The CPU platform (`vllm/platforms/cpu.py`) supports execution across x86, ARM, PowerPC, RISC-V, and s390x architectures [vllm/platforms/cpu.py:124-154].

### Key Capabilities and Heuristics

- **Architecture Detection**: Determines CPU feature sets such as AMX tile support (`torch.cpu._is_amx_tile_supported()`) to select high-performance backends like `AMX_MLA` [vllm/platforms/cpu.py:179-192].
- **Mamba State Backend Resolution**: `_cpu_mamba_backend()` inspects model configurations to determine whether linear attention or state-space models require Gated Delta Net (`gdn`) or fallback CPU state implementations [vllm/platforms/cpu.py:60-113].
- **Triton-CPU Heuristics**: `_TRITON_CPU_KERNEL_HEURISTICS` optimizes block sizes (e.g., reducing block sizes to `1024` or `256`) to avoid quadratic compile-time explosion in Triton-CPU's bitmask unpack passes [vllm/platforms/cpu.py:43-57].

Sources: `vllm/platforms/cpu.py:43-192`

---

## 5. Platform-Specific Docker Images

vLLM maintains multi-stage Docker builds tailored to each hardware target under the `docker/` directory:

- **CUDA**: Built on top of official NVIDIA CUDA developer images with custom PyTorch and FlashAttention compilation scripts.
- **ROCm**: Defined in `docker/Dockerfile.rocm` and `docker/Dockerfile.rocm_base`, utilizing TheRock SDK packaging, pre-compiled PyTorch device extensions (`PYTORCH_ROCM_ARCH`), NIXL/UCX RDMA communication layers, and pinned LMCache integrations [docker/Dockerfile.rocm:1-138, docker/Dockerfile.rocm\_base:1-149].
- **XPU**: Uses Intel-specific base images with `vllm_xpu_kernels` and oneAPI toolkits.
- **CPU / s390x**: Optimized for general host compilation, leveraging `cpu_extension` CMake targets and OpenMP runtimes [docker/Dockerfile.s390x:1-1].

Sources: `docker/Dockerfile.rocm:1-138`, `docker/Dockerfile.rocm_base:1-149`, `docker/Dockerfile.s390x:1-1`
