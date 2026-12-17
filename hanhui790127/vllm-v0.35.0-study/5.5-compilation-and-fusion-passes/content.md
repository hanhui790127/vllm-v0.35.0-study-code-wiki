# Compilation and Fusion Passes

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/5.5-compilation-and-fusion-passes
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Compilation and Fusion Passes

Relevant source files

- [benchmarks/kernels/benchmark\_device\_communicators.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/kernels/benchmark_device_communicators.py)
- [benchmarks/kernels/benchmark\_multimem\_reduce\_scatter.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/kernels/benchmark_multimem_reduce_scatter.py)
- [benchmarks/kernels/benchmark\_vit\_aiter\_fp8\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/kernels/benchmark_vit_aiter_fp8_attn.py)
- [csrc/custom\_all\_gather\_reduce\_scatter.cuh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/custom_all_gather_reduce_scatter.cuh)
- [csrc/custom\_all\_reduce.cuh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/custom_all_reduce.cuh)
- [docs/design/fusions.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/fusions.md?plain=1)
- [docs/features/batch\_invariance.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/batch_invariance.md?plain=1)
- [docs/features/quantization/fp8\_vit\_attn.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/quantization/fp8_vit_attn.md?plain=1)
- [tests/compile/passes/distributed/test\_fusion\_all\_reduce.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/compile/passes/distributed/test_fusion_all_reduce.py)
- [tests/compile/passes/test\_fuse\_act\_padding.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/compile/passes/test_fuse_act_padding.py)
- [tests/compile/passes/test\_fuse\_mla\_dual\_rms\_norm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/compile/passes/test_fuse_mla_dual_rms_norm.py)
- [tests/compile/passes/test\_fusion.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/compile/passes/test_fusion.py)
- [tests/compile/passes/test\_mla\_rope\_kvcache\_cat\_fusion.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/compile/passes/test_mla_rope_kvcache_cat_fusion.py)
- [tests/compile/passes/test\_silu\_mul\_quant\_fusion.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/compile/passes/test_silu_mul_quant_fusion.py)
- [tests/device\_allocator/test\_alloc\_conf.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/device_allocator/test_alloc_conf.py)
- [tests/distributed/test\_comm\_ops.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_comm_ops.py)
- [tests/distributed/test\_cpu\_all\_reduce.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_cpu_all_reduce.py)
- [tests/distributed/test\_custom\_all\_gather\_reduce\_scatter.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_custom_all_gather_reduce_scatter.py)
- [tests/distributed/test\_custom\_all\_reduce.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_custom_all_reduce.py)
- [tests/distributed/test\_flashinfer\_all\_reduce.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_flashinfer_all_reduce.py)
- [tests/distributed/test\_nccl\_symm\_mem.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_nccl_symm_mem.py)
- [tests/distributed/test\_nvlink\_fabric.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_nvlink_fabric.py)
- [tests/distributed/test\_rocm\_aiter\_custom\_ar.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_rocm_aiter_custom_ar.py)
- [tests/distributed/test\_symm\_mem\_allreduce.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_symm_mem_allreduce.py)
- [tests/kernels/attention/test\_mha\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_mha_attn.py)
- [tests/kernels/core/test\_minimax\_reduce\_rms.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/core/test_minimax_reduce_rms.py)
- [tests/kernels/core/test\_vit\_fp8\_scaling.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/core/test_vit_fp8_scaling.py)
- [tests/kernels/quantization/test\_fp8\_quant\_group.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/quantization/test_fp8_quant_group.py)
- [tests/kernels/quantization/test\_gptq.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/quantization/test_gptq.py)
- [tests/kernels/quantization/test\_nvfp4\_kernel\_selection.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/quantization/test_nvfp4_kernel_selection.py)
- [tests/v1/attention/test\_vit\_attn\_wrappers.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_vit_attn_wrappers.py)
- [tests/v1/determinism/test\_batch\_invariance.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/determinism/test_batch_invariance.py)
- [tests/v1/determinism/test\_batch\_invariance\_vlm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/determinism/test_batch_invariance_vlm.py)
- [tests/v1/determinism/test\_cutlass\_batch\_invariance.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/determinism/test_cutlass_batch_invariance.py)
- [tests/v1/determinism/test\_fused\_allreduce\_rms\_norm\_batch\_invariant.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/determinism/test_fused_allreduce_rms_norm_batch_invariant.py)
- [tests/v1/determinism/test\_matmul\_batch\_invariant.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/determinism/test_matmul_batch_invariant.py)
- [tests/v1/determinism/test\_nvfp4\_batch\_invariant.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/determinism/test_nvfp4_batch_invariant.py)
- [tests/v1/determinism/test\_online\_batch\_invariance.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/determinism/test_online_batch_invariance.py)
- [tests/v1/determinism/test\_rms\_norm\_batch\_invariant.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/determinism/test_rms_norm_batch_invariant.py)
- [tests/v1/determinism/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/determinism/utils.py)
- [vllm/\_xpu\_ops.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/_xpu_ops.py)
- [vllm/compilation/passes/fusion/act\_quant\_fusion.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/compilation/passes/fusion/act_quant_fusion.py)
- [vllm/compilation/passes/fusion/allreduce\_rms\_fusion.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/compilation/passes/fusion/allreduce_rms_fusion.py)
- [vllm/compilation/passes/fusion/matcher\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/compilation/passes/fusion/matcher_utils.py)
- [vllm/compilation/passes/fusion/rms\_quant\_fusion.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/compilation/passes/fusion/rms_quant_fusion.py)
- [vllm/compilation/passes/fusion/rocm\_aiter\_fusion.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/compilation/passes/fusion/rocm_aiter_fusion.py)
- [vllm/compilation/passes/utility/fix\_functionalization.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/compilation/passes/utility/fix_functionalization.py)
- [vllm/compilation/passes/utility/noop\_elimination.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/compilation/passes/utility/noop_elimination.py)
- [vllm/device\_allocator/alloc\_conf.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/device_allocator/alloc_conf.py)
- [vllm/distributed/device\_communicators/aiter\_custom\_all\_reduce.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/aiter_custom_all_reduce.py)
- [vllm/distributed/device\_communicators/all\_reduce\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/all_reduce_utils.py)
- [vllm/distributed/device\_communicators/cuda\_communicator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/cuda_communicator.py)
- [vllm/distributed/device\_communicators/custom\_all\_reduce.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/custom_all_reduce.py)
- [vllm/distributed/device\_communicators/flashinfer\_all\_reduce.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/flashinfer_all_reduce.py)
- [vllm/distributed/device\_communicators/nvlink\_fabric.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/nvlink_fabric.py)
- [vllm/distributed/device\_communicators/symm\_mem.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/symm_mem.py)
- [vllm/distributed/parallel\_state.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/parallel_state.py)
- [vllm/distributed/stateless\_coordinator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/stateless_coordinator.py)
- [vllm/distributed/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/utils.py)
- [vllm/ir/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/ir/__init__.py)
- [vllm/ir/op.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/ir/op.py)
- [vllm/model\_executor/determinism/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/determinism/__init__.py)
- [vllm/model\_executor/determinism/batch\_invariant.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/determinism/batch_invariant.py)
- [vllm/model\_executor/determinism/batch\_invariant\_configs.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/determinism/batch_invariant_configs.py)
- [vllm/model\_executor/kernels/linear/scaled\_mm/xpu.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/scaled_mm/xpu.py)
- [vllm/model\_executor/layers/attention/mm\_encoder\_attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/attention/mm_encoder_attention.py)
- [vllm/model\_executor/layers/fused\_allreduce\_gemma\_rms\_norm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_allreduce_gemma_rms_norm.py)
- [vllm/model\_executor/layers/layernorm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/layernorm.py)
- [vllm/model\_executor/layers/minimax\_rms\_norm/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/minimax_rms_norm/__init__.py)
- [vllm/model\_executor/layers/minimax\_rms\_norm/lamport\_workspace.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/minimax_rms_norm/lamport_workspace.py)
- [vllm/model\_executor/layers/minimax\_rms\_norm/rms\_norm\_tp.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/minimax_rms_norm/rms_norm_tp.py)
- [vllm/model\_executor/layers/quantization/input\_quant\_fp8.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/input_quant_fp8.py)
- [vllm/v1/attention/ops/vit\_attn\_wrappers.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/ops/vit_attn_wrappers.py)

## 1. Overview and Purpose

The compilation and fusion subsystem in vLLM optimizes model execution by integrating PyTorch's `torch.compile` and Inductor framework with custom hardware kernels. By applying graph-level pattern matching and replacement passes, vLLM fuses adjacent operations—such as normalization, quantization, reductions, and communication—to minimize memory bandwidth overhead and kernel launch latency.

This page covers the architecture of `CompilationConfig`, graph fusion passes (including RMSNorm-Quantization and AllReduce-RMSNorm fusions), utility passes like fix-functionalization, and the batch invariance subsystem designed to guarantee numerical determinism across arbitrary batch configurations.

Sources:

- `vllm/compilation/passes/fusion/rms_quant_fusion.py`
- `vllm/compilation/passes/fusion/allreduce_rms_fusion.py`
- `tests/compile/passes/test_fusion.py`

---

## 2. torch.compile Integration and CompilationConfig

vLLM exposes compilation behavior through `CompilationConfig`, which governs how models are captured, optimized, and lowered using PyTorch Inductor. Unlike standard training loops, inference engines must handle dynamic sequence lengths, batched inputs, and cuda graph capture compatibility.

```
![架构图/流程图 1](figures/fig_001.svg)
```

*Diagram 1: Compilation Configuration and FX Pass Pipeline.*

Sources:

- `tests/compile/passes/test_fusion.py`

---

## 3. Graph Fusion Passes

Graph fusion passes operate on PyTorch `torch.fx` graphs within the Inductor compilation pipeline. They identify specific patterns of intermediate representation (IR) ops and replace them with single optimized custom kernels.

### RMSNorm and Quantization Fusion

The `RMSNormQuantFusionPass` targets sequences where an RMSNorm operation (or fused add-RMSNorm) feeds directly into an FP8 or NVFP4 quantization node (`vllm/compilation/passes/fusion/rms_quant_fusion.py`). By fusing normalization and quantization into a single kernel, intermediate values do not need to be written back to global GPU memory.

### AllReduce and RMSNorm Fusion

In tensor-parallel execution models, the output of a column-parallel or row-parallel linear layer requires an AllReduce collective followed by an RMSNorm. The `AllReduceRmsFusionPass` matches this sequence and routes execution through specialized backend communicators (such as FlashInfer all-reduce fusion or custom CUDA kernels) (`vllm/compilation/passes/fusion/allreduce_rms_fusion.py`).

```
![架构图/流程图 2](figures/fig_002.svg)
```

*Diagram 2: Transformation of Unfused Reduction and Normalization into Fused Kernel Passes.*

Sources:

- `vllm/compilation/passes/fusion/rms_quant_fusion.py`
- `vllm/compilation/passes/fusion/allreduce_rms_fusion.py`

---

## 4. Functionalization and Utility Passes

Because `torch.compile` relies on functional IR forms, side-effects and in-place tensor mutations (such as `.add_()` or index updates) can break graph capture or Inductor lowering.

### FixFunctionalizationPass

The `FixFunctionalizationPass` inspects FX graphs for improperly functionalized operations or higher-order auto-functionalization boundaries (`tests/compile/passes/test_fusion.py`). It inserts necessary view or clone operations and wraps mutations to ensure compatibility with PyTorch's `torch._higher_order_ops.auto_functionalize`.

Sources:

- `vllm/compilation/passes/utility/fix_functionalization.py`
- `tests/compile/passes/test_fusion.py`

---

## 5. Batch Invariance and Determinism

Batch invariance ensures that a model's numerical outputs remain strictly deterministic and independent of batch size or request ordering [docs/features/batch\_invariance.md1-7](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/batch_invariance.md?plain=1#L1-L7) This is crucial for reinforcement learning rollouts, framework debugging, and large-scale inference verification [docs/features/batch\_invariance.md9-16](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/batch_invariance.md?plain=1#L9-L16)

### Enabling Batch Invariance

Batch invariance can be enabled globally by setting the environment variable `VLLM_BATCH_INVARIANT=1` [docs/features/batch\_invariance.md45-51](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/batch_invariance.md?plain=1#L45-L51)

```
![架构图/流程图 3](figures/fig_003.svg)
```

*Diagram 3: Execution Path Modifications Under Batch Invariance.*

### Implementation Mechanisms

When batch invariance is active, vLLM modifies execution pathways as follows:

1. **Communication Orders**: Disables non-deterministic all-reduce implementations (such as FlashInfer and AITER custom algorithms) in favor of fixed-reduction-order communicators [docs/features/batch\_invariance.md150-157](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/batch_invariance.md?plain=1#L150-L157)
2. **Persistent Matmuls**: Replaces dynamic tile configurations with deterministic Triton persistent matrix multiplication kernels [vllm/model\_executor/determinism/batch\_invariant.py47-72](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/determinism/batch_invariant.py#L47-L72)
3. **Graph Constraints**: On CUDA devices, runs without standard `torch.compile` using breakable CUDA graphs to tie tile configurations strictly to runtime batch dimensions unless opted out [docs/features/batch\_invariance.md158-160](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/batch_invariance.md?plain=1#L158-L160)

Sources:

- `docs/features/batch_invariance.md`
- `vllm/model_executor/determinism/batch_invariant.py`
- `tests/v1/determinism/test_batch_invariance.py`
