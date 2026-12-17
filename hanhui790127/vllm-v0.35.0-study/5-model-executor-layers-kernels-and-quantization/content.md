# Model Executor: Layers, Kernels and Quantization

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/5-model-executor:-layers-kernels-and-quantization
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Model Executor: Layers, Kernels and Quantization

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

The `model_executor` subsystem serves as the core bridging layer between vLLM's scheduling/worker execution loop and underlying hardware acceleration backends. It houses neural network primitives, custom layer implementations (such as linear layers, embeddings, and Mixture-of-Experts), quantization schemes, weight loading utilities, and hardware-specific kernel selections.

This is a parent page providing a high-level architectural overview of the model execution stack. For comprehensive technical details, implementation mechanics, and tuning strategies, refer to the child pages linked below.

```
![架构图/流程图 1](figures/fig_001.svg)
```

Sources: [vllm/model\_executor/layers/linear.py1-75](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/linear.py#L1-L75) [vllm/config/kernel.py1-45](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/kernel.py#L1-L45) [vllm/model\_executor/kernels/linear/\_\_init\_\_.py1-25](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/__init__.py#L1-L25)

---

## 5.1 Linear Layers and Kernel Backend Selection

Linear projections and vocabulary embeddings are foundational building blocks for transformer models. The framework implements pluggable linear methods via `LinearMethodBase` and `UnquantizedLinearMethod` inside [vllm/model\_executor/layers/linear.py127-180](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/linear.py#L127-L180) handling tensor parallelism slicing, bias handling, and weight parameter initialization. Vocabulary embeddings are managed through `VocabParallelEmbedding` and unquantized embedding methods [vllm/model\_executor/layers/vocab\_parallel\_embedding.py43-70](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/vocab_parallel_embedding.py#L43-L70)

Kernel selection is governed by configuration options in `KernelConfig` [vllm/config/kernel.py20-70](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/kernel.py#L20-L70) and dispatched through a centralized registry [vllm/model\_executor/kernels/linear/\_\_init\_\_.py4-25](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/__init__.py#L4-L25) Depending on the hardware platform and active quantization flags, backends like AITER, FlashInfer, CUTLASS, or Triton are resolved at runtime [vllm/\_aiter\_ops.py118-130](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/_aiter_ops.py#L118-L130) accompanied by targeted JIT warming and autotuning passes [vllm/model\_executor/warmup/kernel\_warmup.py93-125](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/warmup/kernel_warmup.py#L93-L125)

For details, see [Linear Layers and Kernel Backend Selection](/hanhui790127/vllm-v0.35.0-study/5.1-linear-layers-and-kernel-backend-selection).
Sources: [vllm/model\_executor/layers/linear.py127-180](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/linear.py#L127-L180) [vllm/config/kernel.py20-70](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/kernel.py#L20-L70) [vllm/model\_executor/kernels/linear/\_\_init\_\_.py4-25](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/__init__.py#L4-L25) [vllm/\_aiter\_ops.py118-130](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/_aiter_ops.py#L118-L130)

---

## 5.2 Mixture-of-Experts

Mixture-of-Experts (MoE) layers execute sparse token routing across multiple expert networks. vLLM implements fused MoE layers with modular routing mechanisms, supporting specialized backend architectures such as Triton, CUTLASS, TensorRT-LLM, AITER, and CPU execution paths [vllm/config/kernel.py128-157](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/kernel.py#L128-L157)

MoE dispatch relies on expert selection oracles and custom communication primitives, including all-to-all token exchanges and specialized megakernel execution paths (such as DeepGEMM and FlashInfer MoE-EP adapters) to minimize kernel launch overhead and inter-GPU communication bottlenecks.

For details, see [Mixture-of-Experts](/hanhui790127/vllm-v0.35.0-study/5.2-mixture-of-experts).
Sources: [vllm/config/kernel.py128-157](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/kernel.py#L128-L157) [vllm/model\_executor/warmup/kernel\_warmup.py147-170](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/warmup/kernel_warmup.py#L147-L170)

---

## 5.3 Quantization

The quantization subsystem enables lower-precision weight and activation serving to maximize compute throughput and reduce memory footprint. It supports a wide array of quantization formats and schemes, including FP8 (e4m3/e5m2), NVFP4, MXFP4, MXFP6, MXFP8, compressed-tensors, GPTQ, AWQ, weight-only 16-bit (wNa16), and NVIDIA ModelOpt integration.

Quantization configs define calibration parameters, group sizes, and scaling factor layouts. Custom linear methods and GEMM wrappers handle online quantization, dequantization, and mixed-precision dot products across target hardware backends.

For details, see [Quantization](/hanhui790127/vllm-v0.35.0-study/5.3-quantization).
Sources: [vllm/model\_executor/layers/linear.py53-74](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/linear.py#L53-L74) [vllm/model\_executor/kernels/linear/\_\_init\_\_.py72-190](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/__init__.py#L72-L190)

---

## 5.4 Weight Management and Model Loading

Model loading infrastructure coordinates the instantiation of model weights across distributed ranks. Loaders include default, dummy, tensorizer, and model-express pipelines that interface with weight utilities and caching daemons.

To optimize startup times and memory efficiency, the engine supports IPC-based weight preloading, layerwise/inplace weight reloading, and weight tying configurations for shared embedding and language model head parameters.

For details, see [Model Loading and Weight Management](/hanhui790127/vllm-v0.35.0-study/5.4-model-loading-and-weight-management).
Sources: [vllm/model\_executor/layers/vocab\_parallel\_embedding.py95-100](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/vocab_parallel_embedding.py#L95-L100)

---

## 5.5 Compilation and Fusion Passes

vLLM integrates deeply with PyTorch's compilation stack through `torch.compile` and `CompilationConfig`. It applies custom graph transformations, operator fusion passes (such as fused RMSNorm, activation, all-reduce, and RoPE-KV cache operations), and fix-functionalization passes to optimize execution graphs.

These passes maintain batch invariance and determinism guarantees under dynamic batching environments, ensuring reliable output behavior across compiled execution steps.

For details, see [Compilation and Fusion Passes](/hanhui790127/vllm-v0.35.0-study/5.5-compilation-and-fusion-passes).
Sources: [vllm/config/kernel.py20-70](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/kernel.py#L20-L70) [vllm/model\_executor/layers/vocab\_parallel\_embedding.py183-195](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/vocab_parallel_embedding.py#L183-L195)

---

```
![架构图/流程图 2](figures/fig_002.svg)
```

Sources: [vllm/model\_executor/layers/linear.py170-180](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/linear.py#L170-L180) [vllm/model\_executor/kernels/linear/\_\_init\_\_.py4-25](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/__init__.py#L4-L25)
