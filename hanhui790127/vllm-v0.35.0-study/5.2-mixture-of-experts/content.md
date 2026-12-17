# Mixture-of-Experts

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/5.2-mixture-of-experts
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Mixture-of-Experts

Relevant source files

- [csrc/moe/moe\_permute\_unpermute\_op.cu](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/moe/moe_permute_unpermute_op.cu)
- [csrc/moe/permute\_unpermute\_kernels/moe\_permute\_unpermute\_kernel.cu](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/moe/permute_unpermute_kernels/moe_permute_unpermute_kernel.cu)
- [docs/design/moe\_kernel\_features.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/moe_kernel_features.md?plain=1)
- [tests/distributed/test\_mnnvl\_alltoall.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_mnnvl_alltoall.py)
- [tests/distributed/test\_split\_group.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_split_group.py)
- [tests/distributed/test\_torchrun\_example.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_torchrun_example.py)
- [tests/distributed/test\_torchrun\_example\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_torchrun_example_moe.py)
- [tests/evals/gsm8k/configs/Qwen3-30B-A3B-MXFP4-AITER-TP2-online.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/evals/gsm8k/configs/Qwen3-30B-A3B-MXFP4-AITER-TP2-online.yaml)
- [tests/evals/gsm8k/configs/Qwen3-30B-A3B-MXFP4-AITER-TP2.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/evals/gsm8k/configs/Qwen3-30B-A3B-MXFP4-AITER-TP2.yaml)
- [tests/evals/gsm8k/configs/Qwen3.5-35B-A3B-MXFP4-AITER-TP2.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/evals/gsm8k/configs/Qwen3.5-35B-A3B-MXFP4-AITER-TP2.yaml)
- [tests/evals/gsm8k/configs/Qwen3.5-35B-A3B-MXFP4-EMU-TP2.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/evals/gsm8k/configs/Qwen3.5-35B-A3B-MXFP4-EMU-TP2.yaml)
- [tests/kernels/core/test\_activation.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/core/test_activation.py)
- [tests/kernels/moe/modular\_kernel\_tools/parallel\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/modular_kernel_tools/parallel_utils.py)
- [tests/kernels/moe/parallel\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/parallel_utils.py)
- [tests/kernels/moe/test\_batched\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_batched_moe.py)
- [tests/kernels/moe/test\_block\_fp8.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_block_fp8.py)
- [tests/kernels/moe/test\_cutlass\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_cutlass_moe.py)
- [tests/kernels/moe/test\_deepep\_deepgemm\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_deepep_deepgemm_moe.py)
- [tests/kernels/moe/test\_deepep\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_deepep_moe.py)
- [tests/kernels/moe/test\_deepep\_v2\_async\_finalize.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_deepep_v2_async_finalize.py)
- [tests/kernels/moe/test\_deepep\_v2\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_deepep_v2_moe.py)
- [tests/kernels/moe/test\_flashinfer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_flashinfer.py)
- [tests/kernels/moe/test\_flashinfer\_b12x\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_flashinfer_b12x_moe.py)
- [tests/kernels/moe/test\_flashinfer\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_flashinfer_moe.py)
- [tests/kernels/moe/test\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_moe.py)
- [tests/kernels/moe/test\_moe\_fused\_mul\_sum.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_moe_fused_mul_sum.py)
- [tests/kernels/moe/test\_moe\_layer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_moe_layer.py)
- [tests/kernels/moe/test\_moe\_permute\_unpermute.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_moe_permute_unpermute.py)
- [tests/kernels/moe/test\_moe\_weight\_loading\_padded.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_moe_weight_loading_padded.py)
- [tests/kernels/moe/test\_mxfp8\_dp\_scale\_swizzle.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_mxfp8_dp_scale_swizzle.py)
- [tests/kernels/moe/test\_naive\_dp\_ep\_dbo.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_naive_dp_ep_dbo.py)
- [tests/kernels/moe/test\_ocp\_mx\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_ocp_mx_moe.py)
- [tests/kernels/moe/test\_routed\_experts\_capture\_monolithic.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_routed_experts_capture_monolithic.py)
- [tests/kernels/moe/test\_situ\_mul\_fp8\_quant.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_situ_mul_fp8_quant.py)
- [tests/kernels/moe/test\_trtllm\_bf16\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_trtllm_bf16_moe.py)
- [tests/kernels/moe/test\_unquantized\_backend\_selection.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_unquantized_backend_selection.py)
- [tests/kernels/moe/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/utils.py)
- [tests/models/quantization/test\_gpt\_oss.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/quantization/test_gpt_oss.py)
- [tests/models/quantization/test\_mimo\_v2\_w4a16\_routing.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/quantization/test_mimo_v2_w4a16_routing.py)
- [tests/quantization/test\_gfx950\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/quantization/test_gfx950_moe.py)
- [tests/rocm/test\_moe\_padding.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/rocm/test_moe_padding.py)
- [vllm/distributed/device\_communicators/all2all.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/all2all.py)
- [vllm/model\_executor/layers/activation.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/activation.py)
- [vllm/model\_executor/layers/fused\_moe/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/__init__.py)
- [vllm/model\_executor/layers/fused\_moe/activation.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/activation.py)
- [vllm/model\_executor/layers/fused\_moe/all2all\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/all2all_utils.py)
- [vllm/model\_executor/layers/fused\_moe/config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/config.py)
- [vllm/model\_executor/layers/fused\_moe/configs/E=256,N=256,device\_name=NVIDIA\_H200,dtype=fp8\_w8a8,block\_shape=[128,128]\_down.json](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/configs/E=256,N=256,device_name=NVIDIA_H200,dtype=fp8_w8a8,block_shape=%5B128,128%5D_down.json)
- [vllm/model\_executor/layers/fused\_moe/configs/E=256,N=512,device\_name=NVIDIA\_H200,dtype=fp8\_w8a8,block\_shape=[128,128]\_down.json](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/configs/E=256,N=512,device_name=NVIDIA_H200,dtype=fp8_w8a8,block_shape=%5B128,128%5D_down.json)
- [vllm/model\_executor/layers/fused\_moe/experts/aiter\_mxfp4\_w4a16\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/aiter_mxfp4_w4a16_moe.py)
- [vllm/model\_executor/layers/fused\_moe/experts/aiter\_mxfp4\_w4a8\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/aiter_mxfp4_w4a8_moe.py)
- [vllm/model\_executor/layers/fused\_moe/experts/cutlass\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/cutlass_moe.py)
- [vllm/model\_executor/layers/fused\_moe/experts/flashinfer\_b12x\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/flashinfer_b12x_moe.py)
- [vllm/model\_executor/layers/fused\_moe/experts/flashinfer\_cutlass\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/flashinfer_cutlass_moe.py)
- [vllm/model\_executor/layers/fused\_moe/experts/fused\_batched\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/fused_batched_moe.py)
- [vllm/model\_executor/layers/fused\_moe/experts/fused\_humming\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/fused_humming_moe.py)
- [vllm/model\_executor/layers/fused\_moe/experts/marlin\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/marlin_moe.py)
- [vllm/model\_executor/layers/fused\_moe/experts/ocp\_mx\_emulation\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/ocp_mx_emulation_moe.py)
- [vllm/model\_executor/layers/fused\_moe/experts/ocp\_mx\_routed\_dequant.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/ocp_mx_routed_dequant.py)
- [vllm/model\_executor/layers/fused\_moe/experts/triton\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/triton_moe.py)
- [vllm/model\_executor/layers/fused\_moe/experts/trtllm\_bf16\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/trtllm_bf16_moe.py)
- [vllm/model\_executor/layers/fused\_moe/experts/trtllm\_fp8\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/trtllm_fp8_moe.py)
- [vllm/model\_executor/layers/fused\_moe/experts/trtllm\_lora\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/trtllm_lora_moe.py)
- [vllm/model\_executor/layers/fused\_moe/experts/trtllm\_mxfp4\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/trtllm_mxfp4_moe.py)
- [vllm/model\_executor/layers/fused\_moe/experts/trtllm\_mxint4\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/trtllm_mxint4_moe.py)
- [vllm/model\_executor/layers/fused\_moe/experts/trtllm\_nvfp4\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/trtllm_nvfp4_moe.py)
- [vllm/model\_executor/layers/fused\_moe/fused\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/fused_moe.py)
- [vllm/model\_executor/layers/fused\_moe/fused\_moe\_method\_base.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/fused_moe_method_base.py)
- [vllm/model\_executor/layers/fused\_moe/layer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/layer.py)
- [vllm/model\_executor/layers/fused\_moe/modular\_kernel.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/modular_kernel.py)
- [vllm/model\_executor/layers/fused\_moe/moe\_fused\_mul\_sum.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/moe_fused_mul_sum.py)
- [vllm/model\_executor/layers/fused\_moe/moe\_output.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/moe_output.py)
- [vllm/model\_executor/layers/fused\_moe/moe\_permute\_unpermute.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/moe_permute_unpermute.py)
- [vllm/model\_executor/layers/fused\_moe/oracle/unquantized.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/oracle/unquantized.py)
- [vllm/model\_executor/layers/fused\_moe/oracle/w4a8.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/oracle/w4a8.py)
- [vllm/model\_executor/layers/fused\_moe/prepare\_finalize/deepep\_v2.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/prepare_finalize/deepep_v2.py)
- [vllm/model\_executor/layers/fused\_moe/prepare\_finalize/flashinfer\_nvlink\_one\_sided.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/prepare_finalize/flashinfer_nvlink_one_sided.py)
- [vllm/model\_executor/layers/fused\_moe/prepare\_finalize/flashinfer\_nvlink\_two\_sided.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/prepare_finalize/flashinfer_nvlink_two_sided.py)
- [vllm/model\_executor/layers/fused\_moe/prepare\_finalize/naive\_dp\_ep.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/prepare_finalize/naive_dp_ep.py)
- [vllm/model\_executor/layers/fused\_moe/prepare\_finalize/no\_dp\_ep.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/prepare_finalize/no_dp_ep.py)
- [vllm/model\_executor/layers/fused\_moe/routed\_experts.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/routed_experts.py)
- [vllm/model\_executor/layers/fused\_moe/unquantized\_fused\_moe\_method.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/unquantized_fused_moe_method.py)
- [vllm/model\_executor/layers/quantization/compressed\_tensors/compressed\_tensors\_moe/compressed\_tensors\_moe\_w4a4\_mxfp4.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/compressed_tensors/compressed_tensors_moe/compressed_tensors_moe_w4a4_mxfp4.py)
- [vllm/model\_executor/layers/quantization/compressed\_tensors/compressed\_tensors\_moe/compressed\_tensors\_moe\_w4a8\_fp8.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/compressed_tensors/compressed_tensors_moe/compressed_tensors_moe_w4a8_fp8.py)
- [vllm/model\_executor/layers/quantization/inc/schemes/inc\_mxfp4\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/inc/schemes/inc_mxfp4_moe.py)
- [vllm/model\_executor/layers/quantization/utils/flashinfer\_mxint4\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/utils/flashinfer_mxint4_moe.py)
- [vllm/model\_executor/layers/quantization/utils/flashinfer\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/utils/flashinfer_utils.py)
- [vllm/models/minimax\_m3/amd/mono/drafter/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/minimax_m3/amd/mono/drafter/__init__.py)
- [vllm/models/minimax\_m3/amd/mono/drafter/attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/minimax_m3/amd/mono/drafter/attention.py)
- [vllm/models/minimax\_m3/amd/mono/drafter/device.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/minimax_m3/amd/mono/drafter/device.py)
- [vllm/models/minimax\_m3/amd/mono/drafter/layer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/minimax_m3/amd/mono/drafter/layer.py)
- [vllm/models/minimax\_m3/amd/mono/drafter/layout.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/minimax_m3/amd/mono/drafter/layout.py)

## Purpose and Scope

This page documents the Mixture-of-Experts (MoE) execution subsystem in vLLM v0.35.0. The MoE subsystem provides high-throughput, memory-efficient sparse model execution across diverse hardware backends (CUDA, ROCm, XPU, CPU) and quantization schemes. Key topics covered include the `RoutedExperts` weight container, the modular kernel architecture (`FusedMoEExpertsModular` and `FusedMoEPrepareAndFinalizeModular`), expert implementations across backends (Triton, CUTLASS, TRT-LLM, AITER), MoE hardware oracles, and distributed `all2all` communication managers (`AgRsAll2AllManager`, DeepEP).

---

## 1. FusedMoE Layer and Weight Management

The FusedMoE layer manages routed expert weights, shared experts, and routing logic. At the center of weight parameterization is the `RoutedExperts` class, defined in [vllm/model\_executor/layers/fused\_moe/routed\_experts.py80-88](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/routed_experts.py#L80-L88), which owns the expert weight parameters (`w13_weight`, `w2_weight`, scales) and handles checkpoint loading and quantization method binding.

The factory function `FusedMoEFactory` in [vllm/model\_executor/layers/fused\_moe/layer.py95-160](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/layer.py#L95-L160) constructs the complete MoE execution pipeline, assembling the router, `RoutedExperts`, and the `MoERunner` backend.

```
![架构图/流程图 1](figures/fig_001.svg)
```

Sources: [vllm/model\_executor/layers/fused\_moe/routed\_experts.py80-178](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/routed_experts.py#L80-L178), [vllm/model\_executor/layers/fused\_moe/layer.py95-160](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/layer.py#L95-L160)

---

## 2. Modular Kernel Architecture

To prevent combinatorial explosion when pairing communication strategies (e.g., Data Parallel + Expert Parallel) with multiple MoE expert kernels, vLLM v0.35.0 introduces a modular kernel design defined in `[vllm/model_executor/layers/fused_moe/modular_kernel.py:56-91]`.

The pipeline breaks down into four decoupled phases:
$$\text{[Router]} \rightarrow \text{[Quantize-Dispatch]} \rightarrow \text{[Permute-Experts-Unpermute]} \rightarrow \text{[Combine]}$$

Key abstract base classes include:

- `FusedMoEPrepareAndFinalizeModular`: Handles input preparation, quantization, collective dispatch (`all2all`), and final output reduction.
- `FusedMoEExpertsModular`: Handles the core expert matmul, activation, and second gemm.
- `FusedMoEActivationFormat`: Governs activation tensor layouts (`Standard`, `BatchedExperts`, `PaddedStandard`) as defined in [vllm/model\_executor/layers/fused\_moe/modular\_kernel.py94-145](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/modular_kernel.py#L94-L145).

```
![架构图/流程图 2](figures/fig_002.svg)
```

Sources: [vllm/model\_executor/layers/fused\_moe/modular\_kernel.py56-145](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/modular_kernel.py#L56-L145)

---

## 3. Expert Implementations and Backend Ecosystem

The subsystem supports several optimized expert implementations depending on the hardware platform and quantization scheme:

- **Triton Experts (`TritonExperts`)**: Implemented in [vllm/model\_executor/layers/fused\_moe/experts/triton\_moe.py107-108](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/triton_moe.py#L107-L108), providing flexible fused SiLU/GeGLU and quantization kernels for CUDA and XPU.
- **TRT-LLM / FlashInfer Kernels (`TrtLlmFp8ExpertsBase`)**: High-performance compiled FP8/MXFP4/MXFP8 kernels via FlashInfer/TRT-LLM bindings, defined in [vllm/model\_executor/layers/fused\_moe/experts/trtllm\_fp8\_moe.py69-72](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/trtllm_fp8_moe.py#L69-L72).
- **CUTLASS Experts**: High-throughput block-scaled and unquantized CUTLASS MoE kernels.
- **ROCm AITER Experts (`AiterUnquantizedExperts`)**: AMD ROCm optimized kernels leveraging `aiter` operator primitives for MI2xx/MI3xx accelerators ([vllm/model\_executor/layers/fused\_moe/oracle/unquantized.py148-154](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/oracle/unquantized.py#L148-L154)).
- **CPU & XPU Experts**: Fallback implementations supporting batch-invariant execution and device-specific constraints.

Sources: [vllm/model\_executor/layers/fused\_moe/experts/triton\_moe.py107-144](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/triton_moe.py#L107-L144), [vllm/model\_executor/layers/fused\_moe/experts/trtllm\_fp8\_moe.py69-97](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/trtllm_fp8_moe.py#L69-L97), [vllm/model\_executor/layers/fused\_moe/oracle/unquantized.py123-181](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/oracle/unquantized.py#L123-L181)

---

## 4. MoE Oracles and Quantization Routing

MoE oracles inspect the runtime configuration, device capability, and quantization scheme to automatically select the optimal backend kernel. Unquantized backend selection is orchestrated by `_get_priority_backends` in [vllm/model\_executor/layers/fused\_moe/oracle/unquantized.py54-120](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/oracle/unquantized.py#L54-L120).

```
![架构图/流程图 3](figures/fig_003.svg)
```

Sources: [vllm/model\_executor/layers/fused\_moe/oracle/unquantized.py38-120](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/oracle/unquantized.py#L38-L120)

---

## 5. All2All Dispatch and Parallelism

When running with Expert Parallelism (EP) or Data Parallel + Expert Parallel (DP+EP), tokens must be dispatched to the ranks hosting their assigned experts. This communication is managed by all2all managers:

- `AgRsAll2AllManager`: Implements all2all communication using All-Gather (dispatch) and Reduce-Scatter (combine), defined in [vllm/distributed/device\_communicators/all2all.py57-60](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/all2all.py#L57-L60).
- `PassThroughAll2AllManager`: Used when the MoE backend handles its own dispatch and combine internally (e.g., DeepEP v2 or custom NVLink token routing) ([vllm/distributed/device\_communicators/all2all.py43-48](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/all2all.py#L43-L48)).

Sources: [vllm/distributed/device\_communicators/all2all.py43-182](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/all2all.py#L43-L182)
