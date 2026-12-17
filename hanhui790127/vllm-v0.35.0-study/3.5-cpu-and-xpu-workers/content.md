# CPU and XPU Workers

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/3.5-cpu-and-xpu-workers
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# CPU and XPU Workers

Relevant source files

- [benchmarks/kernels/cpu/benchmark\_cpu\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/kernels/cpu/benchmark_cpu_attn.py)
- [benchmarks/kernels/cpu/benchmark\_cpu\_gdn\_spec.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/kernels/cpu/benchmark_cpu_gdn_spec.py)
- [cmake/cpu\_extension.cmake](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/cpu_extension.cmake)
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
- [csrc/cpu/sgl-kernels/conv.cpp](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/sgl-kernels/conv.cpp)
- [csrc/cpu/sgl-kernels/conv\_arm.h](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/sgl-kernels/conv_arm.h)
- [csrc/cpu/sgl-kernels/fla.cpp](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/sgl-kernels/fla.cpp)
- [csrc/cpu/torch\_bindings.cpp](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/torch_bindings.cpp)
- [docs/design/fusions.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/fusions.md?plain=1)
- [docs/design/plugin\_system.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/plugin_system.md?plain=1)
- [tests/compile/passes/test\_fuse\_act\_padding.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/compile/passes/test_fuse_act_padding.py)
- [tests/compile/passes/test\_fuse\_mla\_dual\_rms\_norm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/compile/passes/test_fuse_mla_dual_rms_norm.py)
- [tests/compile/passes/test\_fusion.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/compile/passes/test_fusion.py)
- [tests/cuda/test\_cuda\_context.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/cuda/test_cuda_context.py)
- [tests/kernels/attention/test\_cpu\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_cpu_attn.py)
- [tests/kernels/core/test\_minimax\_reduce\_rms.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/core/test_minimax_reduce_rms.py)
- [tests/kernels/mamba/cpu/test\_cpu\_gdn\_ops.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/mamba/cpu/test_cpu_gdn_ops.py)
- [tests/lora/test\_gemma4\_tp.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/lora/test_gemma4_tp.py)
- [tests/model\_executor/test\_routed\_experts\_capture.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/test_routed_experts_capture.py)
- [tests/platforms/test\_cpu.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/platforms/test_cpu.py)
- [tests/v1/attention/test\_group\_head\_counts.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_group_head_counts.py)
- [tests/v1/worker/test\_gpu\_model\_runner.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_model_runner.py)
- [tests/v1/worker/test\_mm\_lora.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_mm_lora.py)
- [vllm/\_xpu\_ops.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/_xpu_ops.py)
- [vllm/compilation/passes/fusion/act\_quant\_fusion.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/compilation/passes/fusion/act_quant_fusion.py)
- [vllm/compilation/passes/fusion/matcher\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/compilation/passes/fusion/matcher_utils.py)
- [vllm/compilation/passes/fusion/rms\_quant\_fusion.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/compilation/passes/fusion/rms_quant_fusion.py)
- [vllm/compilation/passes/fusion/rocm\_aiter\_fusion.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/compilation/passes/fusion/rocm_aiter_fusion.py)
- [vllm/compilation/passes/utility/fix\_functionalization.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/compilation/passes/utility/fix_functionalization.py)
- [vllm/compilation/passes/utility/noop\_elimination.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/compilation/passes/utility/noop_elimination.py)
- [vllm/ir/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/ir/__init__.py)
- [vllm/ir/op.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/ir/op.py)
- [vllm/model\_executor/kernels/linear/scaled\_mm/xpu.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/scaled_mm/xpu.py)
- [vllm/model\_executor/layers/fused\_moe/routed\_experts\_capturer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/routed_experts_capturer.py)
- [vllm/model\_executor/layers/layernorm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/layernorm.py)
- [vllm/model\_executor/layers/mamba/ops/cpu/gdn\_attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/mamba/ops/cpu/gdn_attention.py)
- [vllm/model\_executor/layers/minimax\_rms\_norm/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/minimax_rms_norm/__init__.py)
- [vllm/model\_executor/layers/minimax\_rms\_norm/lamport\_workspace.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/minimax_rms_norm/lamport_workspace.py)
- [vllm/model\_executor/layers/minimax\_rms\_norm/rms\_norm\_tp.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/minimax_rms_norm/rms_norm_tp.py)
- [vllm/platforms/cpu.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/platforms/cpu.py)
- [vllm/platforms/cuda.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/platforms/cuda.py)
- [vllm/platforms/interface.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/platforms/interface.py)
- [vllm/platforms/rocm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/platforms/rocm.py)
- [vllm/platforms/xpu.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/platforms/xpu.py)
- [vllm/v1/attention/backends/cpu\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/cpu_attn.py)
- [vllm/v1/worker/gpu/mm/lora.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/mm/lora.py)

## Purpose and Scope

This page details the implementation of CPU and Intel XPU workers in vLLM v0.35.0. It covers the CPU worker execution path, multi-process shared memory (SHM) communication primitives, ISA-dispatched CPU attention kernels, the `cpu_extension.cmake` build pipeline, and Intel XPU hardware platform support alongside its custom operator bindings.

---

## 1. CPU Worker Infrastructure and Shared Memory (SHM)

When running distributed inference on CPU hardware (e.g., Tensor Parallelism across sockets or NUMA nodes), standard inter-process communication libraries like NCCL are unavailable. Instead, vLLM relies on a custom shared-memory (SHM) manager integrated via PyTorch custom C++ bindings [csrc/cpu/torch\_bindings.cpp40-59](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/torch_bindings.cpp#L40-L59)

The CPU platform configuration defines `gloo` as its default distributed backend for PyTorch-level coordination, while local tensor exchanges and reductions use the custom SHM ring buffer implemented in native code [vllm/platforms/cpu.py129](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/platforms/cpu.py#L129-L129)

```
![架构图/流程图 1](figures/fig_001.svg)
```

*Figure 1: CPU platform initialization and native binding linkage.*

### Key SHM Functions

- `init_shm_manager(...)`: Allocates and initializes shared memory segments for a given process group name, rank, and thread count [csrc/cpu/torch\_bindings.cpp40-41](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/torch_bindings.cpp#L40-L41)
- `shm_allreduce(...)`: Performs an in-place all-reduce operation across rank processes using shared memory barriers [csrc/cpu/torch\_bindings.cpp45](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/torch_bindings.cpp#L45-L45)
- `shm_gather(...)` / `shm_all_gather(...)`: Gathers tensors across ranks into shared buffers without serializing through host TCP loops [csrc/cpu/torch\_bindings.cpp47-52](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/torch_bindings.cpp#L47-L52)

**Sources:**

- `vllm/platforms/cpu.py` [vllm/platforms/cpu.py124-131](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/platforms/cpu.py#L124-L131)
- `csrc/cpu/torch_bindings.cpp` [csrc/cpu/torch\_bindings.cpp40-59](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/torch_bindings.cpp#L40-L59)

---

## 2. CPU Attention Subsystem and ISA Kernels

The CPU attention subsystem is orchestrated by `CPUAttentionBackend` [vllm/v1/attention/backends/cpu\_attn.py48](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/cpu_attn.py#L48-L48) which determines the optimal instruction set architecture (ISA) based on available host capabilities (e.g., AVX-512, AMX, ARM NEON, or RISC-V Vector extensions).

### ISA Selection and Metadata Building

`CPUAttentionMetadataBuilder` inspects model layers, quantizations, and block sizes to assign the appropriate ISA kernel implementation [vllm/v1/attention/backends/cpu\_attn.py139-175](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/cpu_attn.py#L139-L175) Supported KV cache layouts for CPU attention are restricted to head-major formats such as `LBHNC` [vllm/v1/attention/backends/cpu\_attn.py81-83](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/cpu_attn.py#L81-L83)

```
![架构图/流程图 2](figures/fig_002.svg)
```

*Figure 2: CPU attention pipeline from metadata builder to ISA-dispatched C++ routines.*

### Native Attention Kernels

The underlying C++ implementation (`csrc/cpu/cpu_attn_impl.hpp`) defines an `ISA` enumeration supporting AMX, VEC, VEC16, NEON, VXE, RVV, VSX, and AMX\_FP8 [csrc/cpu/cpu\_attn\_impl.hpp16-23](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/cpu_attn_impl.hpp#L16-L23):

- `decode_attention_cpu(...)`: Handles token generation decoding steps across cached KV blocks using AMX tile primitives or vector loops [csrc/cpu/torch\_bindings.cpp110-120](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/torch_bindings.cpp#L110-L120)
- `extend_attention_cpu(...)`: Computes prefill/extension attention over ragged sequence lengths [csrc/cpu/torch\_bindings.cpp122-132](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/torch_bindings.cpp#L122-L132)
- `concat_and_cache_mla_cpu(...)`: Performs cache writes for Multi-head Latent Attention (MLA) single-latent-buffer KV layouts on CPU [csrc/cpu/torch\_bindings.cpp136-140](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/torch_bindings.cpp#L136-L140)

**Sources:**

- `vllm/v1/attention/backends/cpu_attn.py` [vllm/v1/attention/backends/cpu\_attn.py48-175](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/cpu_attn.py#L48-L175)
- `csrc/cpu/cpu_attn_impl.hpp` [csrc/cpu/cpu\_attn\_impl.hpp16-23](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/cpu_attn_impl.hpp#L16-L23)
- `csrc/cpu/torch_bindings.cpp` [csrc/cpu/torch\_bindings.cpp110-140](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/torch_bindings.cpp#L110-L140)

---

## 3. Native Build Pipeline: `cpu_extension.cmake`

Compilation of the CPU extension (`_C`) is driven by `cmake/cpu_extension.cmake`, which configures target architectures, OpenMP linkage, and target ISA feature flags [cmake/cpu\_extension.cmake1-179](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/cpu_extension.cmake#L1-L179)

### Build Configuration and Environment Variables

- **Compiler Requirements**: Enforces C++20 standard (`CMAKE_CXX_STANDARD 20`) and requires GCC/G++ >= 12.3 for x86 targets [cmake/cpu\_extension.cmake5-136](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/cpu_extension.cmake#L5-L136)
- **Environment Flags**:
  - `VLLM_CPU_X86`: Forces X86 ISA extensions [cmake/cpu\_extension.cmake17](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/cpu_extension.cmake#L17-L17)
  - `VLLM_CPU_ARM_BF16` / `VLLM_CPU_ARM_I8MM`: Enables ARM-specific BF16 and I8MM optimizations [cmake/cpu\_extension.cmake18-19](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/cpu_extension.cmake#L18-L19)
  - `VLLM_CPU_RVV_BF16`: Overrides RISC-V vector BF16 feature detection [cmake/cpu\_extension.cmake20](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/cpu_extension.cmake#L20-L20)
- **OpenMP Integration**: Locates PyTorch's vendored `libgomp` shim (`vllm_prepare_torch_gomp_shim`) or falls back to system OpenMP libraries to guarantee thread runtime compatibility [cmake/cpu\_extension.cmake40-58](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/cpu_extension.cmake#L40-L58)

**Sources:**

- `cmake/cpu_extension.cmake` [cmake/cpu\_extension.cmake1-179](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/cpu_extension.cmake#L1-L179)

---

## 4. XPU Platform Support and Custom Operators

Intel XPU support is implemented via `XPUPlatform` [vllm/platforms/xpu.py125](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/platforms/xpu.py#L125-L125) and integrates with SYCL-based runtime libraries and custom kernel packages (`vllm_xpu_kernels`) [vllm/platforms/xpu.py12-14](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/platforms/xpu.py#L12-L14)

### Platform Specifications

- **Device Control**: Uses `ZE_AFFINITY_MASK` for device binding and `xccl` as the distributed communication backend [vllm/platforms/xpu.py133-134](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/platforms/xpu.py#L133-L134)
- **Memory Query Wrapper**: `get_mem_info_wrapper` interacts with `torch.ops._C_cache_ops.getMemoryInfo` to report free and total memory on target XPU devices [vllm/platforms/xpu.py53-122](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/platforms/xpu.py#L53-L122)
- **Quantization Support**: Declares support for a broad suite of quantization schemes including `awq`, `gptq`, `fp8`, `mxfp4`, and `mxfp8` [vllm/platforms/xpu.py135-154](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/platforms/xpu.py#L135-L154)

### Custom Operators and Fake Tensors (`_xpu_ops.py`)

To support `torch.compile` graph captures and customized operations under PyTorch's dispatch mechanism, `vllm/_xpu_ops.py` registers fake tensor implementations for quantized GEMMs and normalization routines [vllm/\_xpu\_ops.py1-212](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/_xpu_ops.py#L1-L212):

- `_fp8_gemm_fake` and `_fp4_gemm_fake`: Register abstract evaluation rules for FP8 and FP4 GEMM kernels [vllm/\_xpu\_ops.py31-75](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/_xpu_ops.py#L31-L75)
- `_gdn_attention_core_xpu_impl`: Wraps the SYCL Gated Delta Network (GDN) attention kernel for recurrent model execution [vllm/\_xpu\_ops.py180-212](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/_xpu_ops.py#L180-L212)

**Sources:**

- `vllm/platforms/xpu.py` [vllm/platforms/xpu.py12-154](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/platforms/xpu.py#L12-L154)
- `vllm/_xpu_ops.py` [vllm/\_xpu\_ops.py1-212](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/_xpu_ops.py#L1-L212)
