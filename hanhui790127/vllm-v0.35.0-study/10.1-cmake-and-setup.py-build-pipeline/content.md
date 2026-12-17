# CMake and setup.py Build Pipeline

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/10.1-cmake-and-setup.py-build-pipeline
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# CMake and setup.py Build Pipeline

Relevant source files

- [.buildkite/hardware\_tests/cpu.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/hardware_tests/cpu.yaml)
- [.buildkite/image\_build/image\_build\_zen\_cpu.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/image_build/image_build_zen_cpu.sh)
- [CMakeLists.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/CMakeLists.txt)
- [benchmarks/kernels/benchmark\_rdna\_hybrid\_w4a16\_gemm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/kernels/benchmark_rdna_hybrid_w4a16_gemm.py)
- [benchmarks/kernels/cpu/benchmark\_cpu\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/kernels/cpu/benchmark_cpu_attn.py)
- [cmake/cpu\_extension.cmake](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/cpu_extension.cmake)
- [cmake/hipify.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/hipify.py)
- [cmake/utils.cmake](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/utils.cmake)
- [csrc/cpu/cpu\_arch\_macros.h](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/cpu_arch_macros.h)
- [csrc/cpu/cpu\_attn.cpp](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/cpu_attn.cpp)
- [csrc/cpu/cpu\_attn\_amx\_fp8.hpp](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/cpu_attn_amx_fp8.hpp)
- [csrc/cpu/cpu\_attn\_impl.hpp](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/cpu_attn_impl.hpp)
- [csrc/cpu/cpu\_attn\_neon.hpp](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/cpu_attn_neon.hpp)
- [csrc/cpu/cpu\_attn\_neon\_bfmmla.hpp](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/cpu_attn_neon_bfmmla.hpp)
- [csrc/cpu/cpu\_attn\_rvv.hpp](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/cpu_attn_rvv.hpp)
- [csrc/cpu/cpu\_fused\_moe\_int8.cpp](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/cpu_fused_moe_int8.cpp)
- [csrc/cpu/cpu\_types\_riscv\_defs.hpp](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/cpu_types_riscv_defs.hpp)
- [csrc/cpu/cpu\_types\_riscv\_impl.hpp](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/cpu_types_riscv_impl.hpp)
- [csrc/cpu/cpu\_types\_vsx.hpp](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/cpu_types_vsx.hpp)
- [csrc/cpu/cpu\_types\_vxe.hpp](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/cpu_types_vxe.hpp)
- [csrc/cpu/float\_convert.hpp](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/float_convert.hpp)
- [csrc/cpu/generate\_cpu\_attn\_dispatch.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/generate_cpu_attn_dispatch.py)
- [csrc/cpu/micro\_gemm/cpu\_micro\_gemm\_int8\_vsx.hpp](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/micro_gemm/cpu_micro_gemm_int8_vsx.hpp)
- [csrc/cpu/torch\_bindings.cpp](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/torch_bindings.cpp)
- [csrc/ops.h](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/ops.h)
- [csrc/qwen4\_exp/hc\_down\_silu.cu](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/qwen4_exp/hc_down_silu.cu)
- [csrc/qwen4\_exp/hc\_up\_gate\_mix.cu](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/qwen4_exp/hc_up_gate_mix.cu)
- [csrc/rocm/ops.h](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/rocm/ops.h)
- [csrc/rocm/torch\_bindings.cpp](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/rocm/torch_bindings.cpp)
- [csrc/torch\_bindings.cpp](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/torch_bindings.cpp)
- [setup.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/setup.py)
- [tests/kernels/attention/test\_cpu\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_cpu_attn.py)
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
- [tests/v1/attention/test\_group\_head\_counts.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_group_head_counts.py)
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
- [vllm/v1/attention/backends/cpu\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/cpu_attn.py)

## Purpose and Scope

The vLLM build pipeline bridges Python setuptools packaging with native C++, CUDA, ROCm, and CPU extension compilation. It uses a custom `setuptools` build extension (`cmake_build_ext`) [setup.py208](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/setup.py#L208-L208) that invokes CMake (`CMakeLists.txt`) [CMakeLists.txt1-14](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/CMakeLists.txt#L1-L14) to compile shared library extensions (such as `_C`, `_rocm_C`, `spinloop`, and `fs_io_C`), integrates Rust frontend components via `setuptools-rust`, and binds native tensor operations to PyTorch using the PyTorch C++ extension API and Stable ABI infrastructure.

---

## 1. `setup.py` Extension Building and Packaging Pipeline

The root `setup.py` file orchestrates the entire build process, performing environment inspection, device auto-detection, rust extension discovery, and native build dispatch.

### Key Classes and Functions in `setup.py`:

- `CMakeExtension`: Inherits from `setuptools.Extension` [setup.py:202-207] to configure out-of-tree CMake projects, disabling the limited API when free-threaded Python (`Py_GIL_DISABLED`) is active [setup.py204](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/setup.py#L204-L204)
- `cmake_build_ext`: Inherits from `setuptools.command.build_ext.build_ext` [setup.py208](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/setup.py#L208-L208) to intercept the build lifecycle, configure CMake parameters (such as `VLLM_TARGET_DEVICE`, Python executable paths, and build types), and invoke Ninja or Make build generators.
- `bundle_tcmalloc`: Locates and bundles `libtcmalloc` or `libtcmalloc_minimal` shared libraries into the wheel under `vllm/libs/` when building for CPU targets on Linux [setup.py142-200](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/setup.py#L142-L200)

```
![架构图/流程图 1](figures/fig_001.svg)
```

Sources: [setup.py1-208](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/setup.py#L1-L208)

---

## 2. `CMakeLists.txt` and Target Device Orchestration

The top-level `CMakeLists.txt` establishes global compiler standards (C++20, CUDA 20, HIP 20) [CMakeLists.txt:16-21] and enforces compiler version checks (e.g., requiring GCC >= 11.3 for PyTorch C++20 header compatibility) [CMakeLists.txt:23-29].

### Target Device Dispatch

CMake reads the `VLLM_TARGET_DEVICE` variable (defaulting to `cuda`) [CMakeLists.txt:33-33] and imports PyTorch's CMake configuration via `find_package(Torch REQUIRED)` [CMakeLists.txt:115-115]. Depending on the target device:

1. **CUDA / ROCm**: Compiles device-specific kernel extensions, setting architecture flags (`CUDA_SUPPORTED_ARCHS` [CMakeLists.txt:123-134], `HIP_SUPPORTED_ARCHS` [CMakeLists.txt:55-55]).
2. **CPU**: Bypasses GPU architectures and includes `cmake/cpu_extension.cmake` [CMakeLists.txt:174-175].
3. **Universal Extensions**: Pure C++ extensions like `spinloop` (using `csrc/spinloop.cpp`) and `fs_io_C` (using `csrc/fs_io.cpp`) are compiled unconditionally for all target devices before device-specific branches [CMakeLists.txt138-168](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/CMakeLists.txt#L138-L168)

```
![架构图/流程图 2](figures/fig_002.svg)
```

Sources: [CMakeLists.txt1-178](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/CMakeLists.txt#L1-L178)

---

## 3. CPU Extensions and ISA Detection (`cmake/cpu_extension.cmake`)

When `VLLM_TARGET_DEVICE` is set to `cpu`, `cmake/cpu_extension.cmake` takes over to configure host-specific vectorization and parallelism.

### Key Mechanisms:

- **ISA Feature Inspection**: Inspects `/proc/cpuinfo` (on Linux) or `sysctl` (on macOS) [cmake/cpu\_extension.cmake61-101](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/cpu_extension.cmake#L61-L101) to detect instruction set architectures: AVX-512, AVX2, AMX (Tile, BF16, FP8) [cmake/cpu\_extension.cmake132-175](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/cpu_extension.cmake#L132-L175) ARM NEON/BF16/I8MM [cmake/cpu\_extension.cmake:106-108], and RISC-V Vector extensions (RVV FP16/BF16) [cmake/cpu\_extension.cmake:110-111].
- **OpenMP Shim Integration**: Locates PyTorch's vendored `libgomp` via `vllm_prepare_torch_gomp_shim` to ensure binary compatibility with PyTorch's runtime OpenMP environment [cmake/cpu\_extension.cmake40-59](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/cpu_extension.cmake#L40-L59)
- **Compiler Workarounds**: Applies GCC optimizer workarounds (such as `-fno-tree-pre` for GCC 15 to prevent oneDNN optimizer crashes) [cmake/cpu\_extension.cmake138-143](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/cpu_extension.cmake#L138-L143)

```
![架构图/流程图 3](figures/fig_003.svg)
```

Sources: [cmake/cpu\_extension.cmake1-179](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/cpu_extension.cmake#L1-L179)

---

## 4. PyTorch Bindings and Custom Operator Registration

Native C++ and CUDA/ROCm kernels expose their functionality to Python through PyTorch extension bindings.

### Registration Architecture:

- **Stable ABI Support**: Files like `csrc/torch_bindings.cpp` use `STABLE_TORCH_LIBRARY_FRAGMENT(_C, ops)` to register custom operators under the `_C` namespace using PyTorch's stable library headers [csrc/torch\_bindings.cpp7-10](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/torch_bindings.cpp#L7-L10)
- **CPU Bindings**: `csrc/cpu/torch_bindings.cpp` registers CPU-specific operations (such as oneDNN scaled matmuls, MLA decode kernels, and CPU fused MoE) into the same `_C` namespace [csrc/cpu/torch\_bindings.cpp7-10](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/torch_bindings.cpp#L7-L10)
- **Python Invocation**: The Python layer accesses these compiled operators through `vllm/_custom_ops.py`, which invokes `torch.ops._C.*` functions and registers PyTorch dispatcher fake implementations [vllm/\_custom\_ops.py18-97](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/_custom_ops.py#L18-L97)

```
![架构图/流程图 4](figures/fig_004.svg)
```

Sources: [csrc/torch\_bindings.cpp1-10](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/torch_bindings.cpp#L1-L10) [csrc/cpu/torch\_bindings.cpp1-10](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/torch_bindings.cpp#L1-L10) [vllm/\_custom\_ops.py1-30](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/_custom_ops.py#L1-L30)
