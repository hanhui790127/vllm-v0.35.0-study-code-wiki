# Build System and Native Kernels

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/10-build-system-and-native-kernels
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Build System and Native Kernels

Relevant source files

- [.buildkite/hardware\_tests/cpu.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/hardware_tests/cpu.yaml)
- [.buildkite/image\_build/image\_build\_zen\_cpu.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/image_build/image_build_zen_cpu.sh)
- [CMakeLists.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/CMakeLists.txt)
- [benchmarks/kernels/benchmark\_rdna\_hybrid\_w4a16\_gemm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/kernels/benchmark_rdna_hybrid_w4a16_gemm.py)
- [cmake/hipify.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/hipify.py)
- [cmake/utils.cmake](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/utils.cmake)
- [csrc/ops.h](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/ops.h)
- [csrc/qwen4\_exp/hc\_down\_silu.cu](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/qwen4_exp/hc_down_silu.cu)
- [csrc/qwen4\_exp/hc\_up\_gate\_mix.cu](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/qwen4_exp/hc_up_gate_mix.cu)
- [csrc/rocm/ops.h](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/rocm/ops.h)
- [csrc/rocm/torch\_bindings.cpp](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/rocm/torch_bindings.cpp)
- [csrc/torch\_bindings.cpp](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/torch_bindings.cpp)
- [setup.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/setup.py)
- [tests/kernels/moe/test\_cpu\_fused\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_cpu_fused_moe.py)
- [tests/kernels/moe/test\_zen\_cpu\_fused\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_zen_cpu_fused_moe.py)
- [tests/kernels/moe/test\_zen\_cpu\_int8\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_zen_cpu_int8_moe.py)
- [tests/kernels/quantization/test\_rdna3\_compile\_guards.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/quantization/test_rdna3_compile_guards.py)
- [tests/kernels/quantization/test\_rdna\_hybrid\_w4a16.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/quantization/test_rdna_hybrid_w4a16.py)
- [tests/kernels/quantization/test\_w4a16\_kernel\_selection.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/quantization/test_w4a16_kernel_selection.py)
- [tests/kernels/quantization/test\_zen\_da8w4.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/quantization/test_zen_da8w4.py)
- [tests/model\_executor/test\_cpu\_unquantized\_gemm\_dispatch.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/test_cpu_unquantized_gemm_dispatch.py)
- [tests/models/qwen4\_exp/test\_hc\_ops.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/qwen4_exp/test_hc_ops.py)
- [tests/models/qwen4\_exp/test\_hc\_ops\_amd.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/qwen4_exp/test_hc_ops_amd.py)
- [tests/test\_cmake\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/test_cmake_utils.py)
- [tests/test\_zentorch\_version\_pin.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/test_zentorch_version_pin.py)
- [tests/tools/test\_kernel\_symbol\_map.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/tools/test_kernel_symbol_map.py)
- [vllm/\_custom\_ops.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/_custom_ops.py)
- [vllm/model\_executor/kernels/linear/mixed\_precision/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/mixed_precision/__init__.py)
- [vllm/model\_executor/kernels/linear/mixed\_precision/rdna\_hybrid\_w4a16.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/mixed_precision/rdna_hybrid_w4a16.py)
- [vllm/model\_executor/kernels/linear/mixed\_precision/zentorch.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/mixed_precision/zentorch.py)
- [vllm/model\_executor/kernels/linear/scaled\_mm/zentorch.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/scaled_mm/zentorch.py)
- [vllm/model\_executor/kernels/linear/zentorch\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/zentorch_utils.py)
- [vllm/model\_executor/layers/fused\_moe/experts/cpu\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/cpu_moe.py)
- [vllm/model\_executor/layers/fused\_moe/experts/zentorch\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/zentorch_moe.py)
- [vllm/model\_executor/layers/fused\_moe/oracle/int8.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/oracle/int8.py)
- [vllm/model\_executor/layers/fused\_moe/oracle/w4a8\_int8.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/oracle/w4a8_int8.py)
- [vllm/model\_executor/layers/fused\_moe/router/cpu\_router.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/router/cpu_router.py)
- [vllm/model\_executor/layers/quantization/compressed\_tensors/compressed\_tensors\_moe/compressed\_tensors\_moe\_w8a8\_int8.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/compressed_tensors/compressed_tensors_moe/compressed_tensors_moe_w8a8_int8.py)
- [vllm/model\_executor/layers/quantization/online/int8.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/online/int8.py)
- [vllm/model\_executor/models/mixtral.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/mixtral.py)
- [vllm/models/qwen4\_exp/amd/hyperconnection.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/amd/hyperconnection.py)
- [vllm/models/qwen4\_exp/amd/ops/hc.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/amd/ops/hc.py)
- [vllm/models/qwen4\_exp/common/ops/ple.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/common/ops/ple.py)
- [vllm/models/qwen4\_exp/nvidia/hyperconnection.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/nvidia/hyperconnection.py)
- [vllm/models/qwen4\_exp/nvidia/ops/cute\_dsl/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/nvidia/ops/cute_dsl/__init__.py)
- [vllm/models/qwen4\_exp/nvidia/ops/cute\_dsl/\_hc\_down\_silu\_fma.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/nvidia/ops/cute_dsl/_hc_down_silu_fma.py)
- [vllm/models/qwen4\_exp/nvidia/ops/cute\_dsl/\_hc\_down\_silu\_mma.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/nvidia/ops/cute_dsl/_hc_down_silu_mma.py)
- [vllm/models/qwen4\_exp/nvidia/ops/cute\_dsl/hc\_down\_silu.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/nvidia/ops/cute_dsl/hc_down_silu.py)
- [vllm/models/qwen4\_exp/nvidia/ops/cute\_dsl/hc\_up\_gate\_mix\_small\_m.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/nvidia/ops/cute_dsl/hc_up_gate_mix_small_m.py)
- [vllm/models/qwen4\_exp/nvidia/ops/hc.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/nvidia/ops/hc.py)

This page provides a high-level overview of vLLM's build machinery, native extension pipeline, and hardware-specific kernel integrations. The build system coordinates `CMakeLists.txt` [CMakeLists.txt1-1975](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/CMakeLists.txt#L1-L1975) and `setup.py` [setup.py1-1770](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/setup.py#L1-L1770) to compile custom C++, CUDA, HIP, and CPU native operators, registering them via PyTorch custom operator bindings (`csrc/torch_bindings.cpp` [csrc/torch\_bindings.cpp1-1308](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/torch_bindings.cpp#L1-L1308) and `vllm/_custom_ops.py` [vllm/\_custom\_ops.py1-3658](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/_custom_ops.py#L1-L3658)).

```
![架构图/流程图 1](figures/fig_001.svg)
```

Sources: [CMakeLists.txt1-1975](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/CMakeLists.txt#L1-L1975) [setup.py1-1770](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/setup.py#L1-L1770) [csrc/torch\_bindings.cpp1-1308](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/torch_bindings.cpp#L1-L1308) [vllm/\_custom\_ops.py1-3658](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/_custom_ops.py#L1-L3658) [vllm/model\_executor/layers/fused\_moe/experts/cpu\_moe.py1-1940](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/cpu_moe.py#L1-L1940)

---

## 10.1 CMake and setup.py Build Pipeline

The build infrastructure relies on `CMakeLists.txt` [CMakeLists.txt1-1975](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/CMakeLists.txt#L1-L1975) to check compiler requirements (requiring GCC >= 11.3 for PyTorch C++20 compatibility) [CMakeLists.txt:24-29], configure target device backends (`cuda`, `rocm`, `cpu`) [CMakeLists.txt:32-38], and define extension targets such as `spinloop` and `fs_io_C` [CMakeLists.txt:147-168]. Concurrently, `setup.py` [setup.py1-1770](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/setup.py#L1-L1770) manages Python setuptools extensions, `cmake_build_ext` packaging [setup.py208](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/setup.py#L208-L208) and optional binaries bundling like `tcmalloc` [setup.py:185-200].

For comprehensive details on cmake files, utility scripts, torch bindings, and wheel packaging, see [CMake and setup.py Build Pipeline](/hanhui790127/vllm-v0.35.0-study/10.1-cmake-and-setup.py-build-pipeline).

Sources: [CMakeLists.txt1-1975](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/CMakeLists.txt#L1-L1975) [setup.py1-1770](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/setup.py#L1-L1770)

---

## 10.2 External Kernel Projects

vLLM integrates external kernel libraries and JIT-compiled modules—such as `vllm_flash_attn`, FlashMLA, DeepGEMM, and FlashKDA—via dedicated CMake integrations and submodule wrappers. These components leverage stable PyTorch ABI registrations (`STABLE_TORCH_LIBRARY_FRAGMENT`) [csrc/torch\_bindings.cpp1-10](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/torch_bindings.cpp#L1-L10) and execution warmups to optimize matrix multiplications and attention passes across advanced device architectures.

For detailed information on external repository integrations, stable ABI checks, and JIT kernel warmup, see [External Kernel Projects](/hanhui790127/vllm-v0.35.0-study/10.2-external-kernel-projects).

Sources: [csrc/torch\_bindings.cpp1-1308](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/torch_bindings.cpp#L1-L1308)

---

## 10.3 Hardware Platforms (CUDA/ROCm/XPU/CPU)

Platform-specific implementations are mediated through the `platforms/` abstraction layer and custom op dispatchers [vllm/\_custom\_ops.py1-19](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/_custom_ops.py#L1-L19) These backends include ROCm AITER integrations, XPU operator wrappers, optimized CPU kernels (such as AMX-accelerated attention and fused MoE experts in `cpu_moe.py` [vllm/model\_executor/layers/fused\_moe/experts/cpu\_moe.py1-1940](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/cpu_moe.py#L1-L1940)), and hardware test pipeline definitions [.buildkite/hardware\_tests/cpu.yaml1-328](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/hardware_tests/cpu.yaml#L1-L328)

For deep dives into device-specific platforms, ROCm AITER/RDNA paths, CPU extensions, and multi-platform docker configurations, see [Hardware Platforms (CUDA/ROCm/XPU/CPU)](/hanhui790127/vllm-v0.35.0-study/10.3-hardware-platforms-(cudarocmxpucpu)).

Sources: [vllm/\_custom\_ops.py1-19](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/_custom_ops.py#L1-L19) [vllm/model\_executor/layers/fused\_moe/experts/cpu\_moe.py1-1940](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/cpu_moe.py#L1-L1940) [.buildkite/hardware\_tests/cpu.yaml1-328](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/hardware_tests/cpu.yaml#L1-L328)
