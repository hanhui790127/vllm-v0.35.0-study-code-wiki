# Linear Layers and Kernel Backend Selection

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/5.1-linear-layers-and-kernel-backend-selection
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Linear Layers and Kernel Backend Selection

Relevant source files

- [csrc/rocm/quickreduce/custom\_quickreduce.cu](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/rocm/quickreduce/custom_quickreduce.cu)
- [csrc/rocm/skinny\_gemms.cuh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/rocm/skinny_gemms.cuh)
- [csrc/rocm/skinny\_gemms\_llmm1.cu](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/rocm/skinny_gemms_llmm1.cu)
- [csrc/rocm/skinny\_gemms\_swmmac.cu](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/rocm/skinny_gemms_swmmac.cu)
- [csrc/rocm/skinny\_gemms\_wvsplitk.cu](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/rocm/skinny_gemms_wvsplitk.cu)
- [csrc/rocm/skinny\_gemms\_wvsplitkq.cu](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/rocm/skinny_gemms_wvsplitkq.cu)
- [csrc/rocm/skinny\_gemms\_wvsplitkrc.cu](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/rocm/skinny_gemms_wvsplitkrc.cu)
- [docker/Dockerfile.rocm\_base](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/Dockerfile.rocm_base)
- [docker/Dockerfile.rocm\_base\_gfx1250](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/Dockerfile.rocm_base_gfx1250)
- [tests/kernels/moe/test\_moe\_kernel\_oracle.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_moe_kernel_oracle.py)
- [tests/kernels/quantization/test\_mxfp4\_kernel\_selection.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/quantization/test_mxfp4_kernel_selection.py)
- [tests/kernels/quantization/test\_rocm\_aiter\_triton\_per\_tensor\_fp8.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/quantization/test_rocm_aiter_triton_per_tensor_fp8.py)
- [tests/kernels/quantization/test\_rocm\_mxfp4.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/quantization/test_rocm_mxfp4.py)
- [tests/kernels/quantization/test\_rocm\_skinny\_gemms.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/quantization/test_rocm_skinny_gemms.py)
- [tests/model\_executor/layers/test\_rocm\_unquantized\_gemm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/layers/test_rocm_unquantized_gemm.py)
- [tests/model\_executor/model\_loader/test\_stacked\_shard\_tracking.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/model_loader/test_stacked_shard_tracking.py)
- [tests/model\_executor/test\_flashinfer\_autotune\_warmup.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/test_flashinfer_autotune_warmup.py)
- [tests/models/kimi\_k3/test\_amd\_kda\_loading.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/kimi_k3/test_amd_kda_loading.py)
- [tests/models/minimax\_m3/amd\_specialized\_decode/\_reference.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/minimax_m3/amd_specialized_decode/_reference.py)
- [tests/models/minimax\_m3/amd\_specialized\_decode/test\_model.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/minimax_m3/amd_specialized_decode/test_model.py)
- [tests/models/minimax\_m3/amd\_specialized\_decode/test\_ops.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/minimax_m3/amd_specialized_decode/test_ops.py)
- [tests/v1/determinism/test\_mx\_linear\_batch\_invariant.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/determinism/test_mx_linear_batch_invariant.py)
- [vllm/\_aiter\_ops.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/_aiter_ops.py)
- [vllm/config/kernel.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/kernel.py)
- [vllm/model\_executor/kernels/linear/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/__init__.py)
- [vllm/model\_executor/kernels/linear/mxfp4/aiter.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/mxfp4/aiter.py)
- [vllm/model\_executor/kernels/linear/scaled\_mm/aiter.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/scaled_mm/aiter.py)
- [vllm/model\_executor/kernels/linear/scaled\_mm/pytorch.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/scaled_mm/pytorch.py)
- [vllm/model\_executor/kernels/linear/scaled\_mm/rocm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/scaled_mm/rocm.py)
- [vllm/model\_executor/layers/fused\_moe/oracle/base.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/oracle/base.py)
- [vllm/model\_executor/layers/linear.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/linear.py)
- [vllm/model\_executor/layers/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/utils.py)
- [vllm/model\_executor/layers/vocab\_parallel\_embedding.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/vocab_parallel_embedding.py)
- [vllm/model\_executor/warmup/flashinfer\_autotune\_cache.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/warmup/flashinfer_autotune_cache.py)
- [vllm/model\_executor/warmup/kernel\_warmup.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/warmup/kernel_warmup.py)
- [vllm/models/minimax\_m3/amd/specialized\_decode/runtime/spec.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/minimax_m3/amd/specialized_decode/runtime/spec.py)
- [vllm/utils/flashinfer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/utils/flashinfer.py)

## Purpose and Scope

This page documents the implementation of linear layers, vocabulary parallel embedding modules, the centralized kernel registry, and hardware-specific backend dispatch mechanisms (AITER and FlashInfer) within vLLM v0.35.0. It covers how `linear.py` structures weight creation and GEMM dispatch, how vocab embeddings handle sharding and padding, how `KernelConfig` and `IrOpPriorityConfig` steer dispatch decisions, and how warmup and autotuning prevent runtime JIT latency spikes.

---

## 1. Linear Layers and Quantization Method Abstraction

Linear layers in vLLM decouple weight representation and compute execution through the `LinearMethodBase` and `QuantizeMethodBase` protocols [vllm/model\_executor/layers/linear.py127](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/linear.py#L127-L127)

The unquantized path is implemented by `UnquantizedLinearMethod`, which inspects the active `VllmConfig` to determine the preferred `linear_backend` and dispatches to the corresponding GEMM implementation [vllm/model\_executor/layers/linear.py169-180](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/linear.py#L169-L180) Weight parameters are allocated using `ModelWeightParameter` or specialized packed parameter types to support weight loader v2 pipelines [vllm/model\_executor/layers/linear.py53-67](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/linear.py#L53-L67)

```
![架构图/流程图 1](figures/fig_001.svg)
```

*Figure 1: Linear Layer Dispatch and Weight Initialization Flow.*

Sources: `vllm/model_executor/layers/linear.py` [vllm/model\_executor/layers/linear.py53-180](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/linear.py#L53-L180)

---

## 2. Vocabulary Parallel Embedding and Sharding

Embedding layers and parallel language model heads (`ParallelLMHead`) use `UnquantizedEmbeddingMethod` to partition the vocabulary across tensor parallel ranks [vllm/model\_executor/layers/vocab\_parallel\_embedding.py43-75](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/vocab_parallel_embedding.py#L43-L75)

Padding is managed via `VocabParallelEmbeddingShardIndices`, which tracks original versus padded index boundaries for standard and added vocabulary segments [vllm/model\_executor/layers/vocab\_parallel\_embedding.py124-182](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/vocab_parallel_embedding.py#L124-L182) Post-loading hooks prepare GEMM configurations on CPU or enable skinny GEMM optimizations on CUDA devices [vllm/model\_executor/layers/vocab\_parallel\_embedding.py71-76](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/vocab_parallel_embedding.py#L71-L76)

Sources: `vllm/model_executor/layers/vocab_parallel_embedding.py` [vllm/model\_executor/layers/vocab\_parallel\_embedding.py43-182](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/vocab_parallel_embedding.py#L43-L182)

---

## 3. Kernel Registry and Backend Configuration

vLLM centralizes linear and quantization kernel implementations in a stable export module [vllm/model\_executor/kernels/linear/\_\_init\_\_.py1-13](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/__init__.py#L1-L13) This registry re-exports kernels categorized by precision and provider (e.g., AITER, Cutlass, FlashInfer, Marlin, Triton) to isolate internal structural reorganizations from model definitions [vllm/model\_executor/kernels/linear/\_\_init\_\_.py4-13](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/__init__.py#L4-L13)

Global execution preferences are governed by `KernelConfig` and `IrOpPriorityConfig` [vllm/config/kernel.py21-70](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/kernel.py#L21-L70) `IrOpPriorityConfig` manages compilation hashes and priority lists for lowered IR operators such as `rms_norm`, `fused_add_rms_norm`, and `rotary_embedding` [vllm/config/kernel.py21-45](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/kernel.py#L21-L45)

```
![架构图/流程图 2](figures/fig_002.svg)
```

*Figure 2: Kernel Configuration and IR Operator Priority Resolution.*

Sources: `vllm/model_executor/kernels/linear/__init__.py` [vllm/model\_executor/kernels/linear/\_\_init\_\_.py1-40](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/__init__.py#L1-L40) `vllm/config/kernel.py` [vllm/config/kernel.py20-70](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/kernel.py#L20-L70)

---

## 4. Hardware Backend Dispatch: AITER and FlashInfer

Platform-specific acceleration paths are selected dynamically based on hardware capabilities and runtime environment flags.

### ROCm AITER Dispatch

On AMD ROCm architectures, `vllm/_aiter_ops.py` initializes custom device communicators for fused operations like QuickReduce + RMSNorm [vllm/\_aiter\_ops.py54-106](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/_aiter_ops.py#L54-L106) It promotes PyTorch's HIP runtime symbols to process-global scope (`RTLD_GLOBAL`) to satisfy AITER JIT extension requirements [vllm/\_aiter\_ops.py165-198](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/_aiter_ops.py#L165-L198) Native MXFP4 and FP8 linear kernels utilize Aiter wrappers (`AiterMxfp4LinearKernel`) which toggle between ASM-optimized pre-shuffled layouts and Triton GEMM fallbacks [vllm/model\_executor/kernels/linear/mxfp4/aiter.py35-125](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/mxfp4/aiter.py#L35-L125)

### CUDA FlashInfer Dispatch

On NVIDIA CUDA platforms, `vllm/utils/flashinfer.py` and `vllm/model_executor/layers/utils.py` verify FlashInfer package availability, cubin repositories, and JIT compiler prerequisites (`nvcc`, `ninja`) [vllm/utils/flashinfer.py84-114](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/utils/flashinfer.py#L84-L114) Dense BF16 GEMMs are dispatched to specialized backends like `flashinfer_cutedsl` (for low-M Hopper/Blackwell shapes) or `flashinfer_cudnn` depending on tensor dimensions and compute capability constraints [vllm/model\_executor/layers/utils.py150-202](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/utils.py#L150-L202)

Sources: `vllm/_aiter_ops.py` [vllm/\_aiter\_ops.py36-198](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/_aiter_ops.py#L36-L198) `vllm/utils/flashinfer.py` [vllm/utils/flashinfer.py84-114](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/utils/flashinfer.py#L84-L114) `vllm/model_executor/layers/utils.py` [vllm/model\_executor/layers/utils.py150-202](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/utils.py#L150-L202) `vllm/model_executor/kernels/linear/mxfp4/aiter.py` [vllm/model\_executor/kernels/linear/mxfp4/aiter.py35-125](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/mxfp4/aiter.py#L35-L125)

---

## 5. Kernel Warmup and Autotune Infrastructure

To eliminate runtime JIT compilation stalls and select optimal kernel block configurations, vLLM executes warmup and autotuning passes during worker initialization [vllm/model\_executor/warmup/kernel\_warmup.py3-6](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/warmup/kernel_warmup.py#L3-L6)

The `kernel_warmup` module coordinates mixed-batch attention warmup, router GEMM tuning for MoE gates (`_warmup_ll_bf16_router_gemm`), and FlashInfer autotune caching [vllm/model\_executor/warmup/kernel\_warmup.py93-169](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/warmup/kernel_warmup.py#L93-L169) Transient peak memory allocations incurred during exhaustive candidate profiling are isolated using `_outside_kv_cache_transient_window`, ensuring allocator headrooms remain accurate for runtime serving [vllm/model\_executor/warmup/kernel\_warmup.py70-91](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/warmup/kernel_warmup.py#L70-L91)

Sources: `vllm/model_executor/warmup/kernel_warmup.py` [vllm/model\_executor/warmup/kernel\_warmup.py1-170](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/warmup/kernel_warmup.py#L1-L170)
