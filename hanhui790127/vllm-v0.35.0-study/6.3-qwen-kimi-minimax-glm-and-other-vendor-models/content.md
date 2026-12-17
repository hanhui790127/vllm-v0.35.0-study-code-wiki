# Qwen, Kimi, MiniMax, GLM and Other Vendor Models

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/6.3-qwen-kimi-minimax-glm-and-other-vendor-models
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Qwen, Kimi, MiniMax, GLM and Other Vendor Models

Relevant source files

- [benchmarks/kernels/benchmark\_kimi\_k3\_amd\_fp8\_fusions.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/kernels/benchmark_kimi_k3_amd_fp8_fusions.py)
- [benchmarks/kernels/benchmark\_kimi\_k3\_kda\_decode.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/kernels/benchmark_kimi_k3_kda_decode.py)
- [benchmarks/kernels/benchmark\_mxfp8\_tp4.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/kernels/benchmark_mxfp8_tp4.py)
- [benchmarks/kernels/benchmark\_top\_k\_per\_row\_decode.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/kernels/benchmark_top_k_per_row_decode.py)
- [cmake/external\_projects/fmha\_sm100.cmake](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/external_projects/fmha_sm100.cmake)
- [csrc/core/cuda\_compat.h](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/core/cuda_compat.h)
- [csrc/fused\_minimax\_m3\_qknorm\_rope\_kv\_insert\_kernel.cu](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/fused_minimax_m3_qknorm_rope_kv_insert_kernel.cu)
- [csrc/kimi\_k3/fused\_kda\_chunk\_kernel\_rocm.cu](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/kimi_k3/fused_kda_chunk_kernel_rocm.cu)
- [tests/compile/passes/test\_silu\_mul\_quant\_manual\_fusion.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/compile/passes/test_silu_mul_quant_manual_fusion.py)
- [tests/evals/gsm8k/configs/Qwen3.5-35B-A3B-DEP2.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/evals/gsm8k/configs/Qwen3.5-35B-A3B-DEP2.yaml)
- [tests/fusion/test\_quant\_activation\_contract.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/fusion/test_quant_activation_contract.py)
- [tests/kernels/attention/test\_kimi\_k3\_mla\_fused\_epilogue.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_kimi_k3_mla_fused_epilogue.py)
- [tests/kernels/attention/test\_kimi\_k3\_mla\_key\_concat\_kv\_cache.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_kimi_k3_mla_key_concat_kv_cache.py)
- [tests/kernels/attention/test\_minimax\_m3.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_minimax_m3.py)
- [tests/kernels/attention/test\_minimax\_m3\_fp8\_triton\_indexer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_minimax_m3_fp8_triton_indexer.py)
- [tests/kernels/attention/test\_minimax\_m3\_indexer\_cp.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_minimax_m3_indexer_cp.py)
- [tests/kernels/attention/test\_minimax\_m3\_msa\_cutlass\_sparse\_decode.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_minimax_m3_msa_cutlass_sparse_decode.py)
- [tests/kernels/attention/test\_prefix\_prefill.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_prefix_prefill.py)
- [tests/kernels/core/test\_fused\_allreduce\_gemma\_rms\_norm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/core/test_fused_allreduce_gemma_rms_norm.py)
- [tests/kernels/core/test\_fused\_sigmoid\_gate\_mul.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/core/test_fused_sigmoid_gate_mul.py)
- [tests/kernels/mamba/test\_gdn\_output\_projection.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/mamba/test_gdn_output_projection.py)
- [tests/kernels/quantization/test\_flashinfer\_mxfp8\_trtllm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/quantization/test_flashinfer_mxfp8_trtllm.py)
- [tests/kernels/quantization/test\_mxfp8\_kernel\_selection.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/quantization/test_mxfp8_kernel_selection.py)
- [tests/kernels/quantization/test\_rocm\_mxfp8\_linear.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/quantization/test_rocm_mxfp8_linear.py)
- [tests/kernels/test\_fused\_minimax\_m3\_qknorm\_rope\_kv\_insert.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/test_fused_minimax_m3_qknorm_rope_kv_insert.py)
- [tests/kernels/test\_fused\_quant\_activation.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/test_fused_quant_activation.py)
- [tests/kernels/test\_kpool\_decode\_update\_batched.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/test_kpool_decode_update_batched.py)
- [tests/kernels/test\_minimax\_m3\_amd\_ops.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/test_minimax_m3_amd_ops.py)
- [tests/kernels/test\_relu2\_fp8\_quant.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/test_relu2_fp8_quant.py)
- [tests/kernels/test\_top\_k\_per\_row.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/test_top_k_per_row.py)
- [tests/model\_executor/layers/test\_lmhead\_skinny\_gemm\_guard.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/layers/test_lmhead_skinny_gemm_guard.py)
- [tests/model\_executor/model\_loader/test\_reload\_moe\_kernels.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/model_loader/test_reload_moe_kernels.py)
- [tests/model\_executor/model\_loader/test\_reload\_refit.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/model_loader/test_reload_refit.py)
- [tests/model\_executor/test\_nemotron\_h\_quantization.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/test_nemotron_h_quantization.py)
- [tests/models/glm5next/test\_sparse\_indexer\_topk\_dispatch.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/glm5next/test_sparse_indexer_topk_dispatch.py)
- [tests/models/kimi\_k3/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/kimi_k3/__init__.py)
- [tests/models/kimi\_k3/test\_amd\_attn\_res.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/kimi_k3/test_amd_attn_res.py)
- [tests/models/kimi\_k3/test\_amd\_kda\_checkpoint.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/kimi_k3/test_amd_kda_checkpoint.py)
- [tests/models/kimi\_k3/test\_amd\_kda\_chunk.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/kimi_k3/test_amd_kda_chunk.py)
- [tests/models/kimi\_k3/test\_amd\_kda\_decode.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/kimi_k3/test_amd_kda_decode.py)
- [tests/models/kimi\_k3/test\_amd\_latent\_moe\_runner.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/kimi_k3/test_amd_latent_moe_runner.py)
- [tests/models/kimi\_k3/test\_amd\_mla\_direct\_return.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/kimi_k3/test_amd_mla_direct_return.py)
- [tests/models/kimi\_k3/test\_amd\_qb\_uk\_fold.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/kimi_k3/test_amd_qb_uk_fold.py)
- [tests/models/kimi\_k3/test\_aux\_attn\_res\_stream.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/kimi_k3/test_aux_attn_res_stream.py)
- [tests/models/kimi\_k3/test\_eagle3.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/kimi_k3/test_eagle3.py)
- [tests/models/kimi\_k3/test\_mla\_prefill\_context.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/kimi_k3/test_mla_prefill_context.py)
- [tests/models/kimi\_k3/test\_sequence\_parallel.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/kimi_k3/test_sequence_parallel.py)
- [tests/models/multimodal/processing/test\_kimi\_k3.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/processing/test_kimi_k3.py)
- [tests/models/qwen3\_5/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/qwen3_5/__init__.py)
- [tests/models/qwen3\_5/test\_amd\_model.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/qwen3_5/test_amd_model.py)
- [tests/models/qwen3\_5/test\_fused\_allreduce\_norm\_quant.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/qwen3_5/test_fused_allreduce_norm_quant.py)
- [tests/models/qwen3\_5/test\_gemma\_add\_rms\_norm\_quant.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/qwen3_5/test_gemma_add_rms_norm_quant.py)
- [tests/models/qwen3\_5/xpu\_specialized\_decode/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/qwen3_5/xpu_specialized_decode/__init__.py)
- [tests/models/qwen3\_5/xpu\_specialized\_decode/test\_integration.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/qwen3_5/xpu_specialized_decode/test_integration.py)
- [tests/models/qwen4\_exp/test\_qsa\_amd.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/qwen4_exp/test_qsa_amd.py)
- [tests/models/qwen4\_exp/test\_qsa\_prepare.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/qwen4_exp/test_qsa_prepare.py)
- [tests/models/qwen4\_exp/test\_qsa\_prepare\_amd.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/qwen4_exp/test_qsa_prepare_amd.py)
- [tests/models/qwen4\_exp/test\_qsa\_reference.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/qwen4_exp/test_qsa_reference.py)
- [tests/models/test\_qwen3\_5.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/test_qwen3_5.py)
- [tests/renderers/test\_kimi\_k3.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/renderers/test_kimi_k3.py)
- [tests/v1/attention/test\_kpool\_indexer\_block\_sizes.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_kpool_indexer_block_sizes.py)
- [tests/v1/attention/test\_kpool\_tail\_slot\_mapping.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_kpool_tail_slot_mapping.py)
- [tests/v1/attention/test\_mamba\_align\_block\_table.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_mamba_align_block_table.py)
- [tests/v1/attention/test\_sparse\_indexer\_decode\_seq\_lens.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_sparse_indexer_decode_seq_lens.py)
- [tests/v1/worker/test\_gpu\_kpool\_tail\_slot\_mapping.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_kpool_tail_slot_mapping.py)
- [vllm/cute\_utils/mbarrier.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/cute_utils/mbarrier.py)
- [vllm/kernels/triton/fused\_sigmoid\_gate\_mul.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/kernels/triton/fused_sigmoid_gate_mul.py)
- [vllm/model\_executor/kernels/linear/mxfp8/Mxfp8LinearKernel.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/mxfp8/Mxfp8LinearKernel.py)
- [vllm/model\_executor/kernels/linear/mxfp8/aiter.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/mxfp8/aiter.py)
- [vllm/model\_executor/kernels/linear/mxfp8/emulation.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/mxfp8/emulation.py)
- [vllm/model\_executor/kernels/linear/mxfp8/flashinfer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/mxfp8/flashinfer.py)
- [vllm/model\_executor/kernels/linear/mxfp8/marlin.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/mxfp8/marlin.py)
- [vllm/model\_executor/kernels/linear/mxfp8/rocm\_block32\_gemm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/mxfp8/rocm_block32_gemm.py)
- [vllm/model\_executor/kernels/linear/mxfp8/rocm\_native.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/mxfp8/rocm_native.py)
- [vllm/model\_executor/kernels/linear/scaled\_mm/BlockScaledMMLinearKernel.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/scaled_mm/BlockScaledMMLinearKernel.py)
- [vllm/model\_executor/kernels/linear/scaled\_mm/cutlass.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/scaled_mm/cutlass.py)
- [vllm/model\_executor/layers/fused\_moe/experts/mxfp8\_emulation\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/mxfp8_emulation_moe.py)
- [vllm/model\_executor/layers/fused\_moe/experts/mxfp8\_native\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/mxfp8_native_moe.py)
- [vllm/model\_executor/layers/fused\_moe/runner/moe\_runner.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/runner/moe_runner.py)
- [vllm/model\_executor/layers/fused\_moe/runner/shared\_experts.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/runner/shared_experts.py)
- [vllm/model\_executor/layers/fusion/act\_nvfp4\_quant.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fusion/act_nvfp4_quant.py)
- [vllm/model\_executor/layers/fusion/fused\_act\_quant.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fusion/fused_act_quant.py)
- [vllm/model\_executor/layers/fusion/relu2\_fp8\_quant.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fusion/relu2_fp8_quant.py)
- [vllm/model\_executor/layers/indexer\_topk.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/indexer_topk.py)
- [vllm/model\_executor/layers/mamba/gdn/kimi\_gdn\_linear\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/mamba/gdn/kimi_gdn_linear_attn.py)
- [vllm/model\_executor/layers/quantization/utils/mxfp8\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/utils/mxfp8_utils.py)
- [vllm/model\_executor/models/bert.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/bert.py)
- [vllm/model\_executor/models/interns1\_pro.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/interns1_pro.py)
- [vllm/model\_executor/models/interns2\_mobius.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/interns2_mobius.py)
- [vllm/model\_executor/models/nemotron\_h.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/nemotron_h.py)
- [vllm/model\_executor/models/qwen3\_5.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/qwen3_5.py)
- [vllm/model\_executor/models/qwen3\_5\_mtp.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/qwen3_5_mtp.py)
- [vllm/model\_executor/models/qwen3\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/qwen3_moe.py)
- [vllm/model\_executor/models/qwen3\_next.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/qwen3_next.py)
- [vllm/model\_executor/models/qwen3\_next\_mtp.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/qwen3_next_mtp.py)
- [vllm/model\_executor/models/qwen3\_vl\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/qwen3_vl_moe.py)
- [vllm/model\_executor/models/roberta.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/roberta.py)
- [vllm/model\_executor/models/skyworkr1v.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/skyworkr1v.py)
- [vllm/model\_executor/warmup/qwen4\_exp\_qsa\_warmup.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/warmup/qwen4_exp_qsa_warmup.py)
- [vllm/models/glm5next/amd/ops/kpool\_compress.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/glm5next/amd/ops/kpool_compress.py)
- [vllm/models/glm5next/amd/sparse\_indexer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/glm5next/amd/sparse_indexer.py)
- [vllm/models/glm5next/common/attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/glm5next/common/attention.py)
- [vllm/models/glm5next/common/sparse\_indexer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/glm5next/common/sparse_indexer.py)
- [vllm/models/glm5next/nvidia/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/glm5next/nvidia/__init__.py)
- [vllm/models/glm5next/nvidia/ops/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/glm5next/nvidia/ops/__init__.py)
- [vllm/models/glm5next/nvidia/ops/kpool\_compress.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/glm5next/nvidia/ops/kpool_compress.py)
- [vllm/models/glm5next/nvidia/sparse\_indexer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/glm5next/nvidia/sparse_indexer.py)
- [vllm/models/kimi\_k3/amd/encoder\_cudagraph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/amd/encoder_cudagraph.py)
- [vllm/models/kimi\_k3/amd/kda.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/amd/kda.py)
- [vllm/models/kimi\_k3/amd/latent\_moe\_runner.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/amd/latent_moe_runner.py)
- [vllm/models/kimi\_k3/amd/linear.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/amd/linear.py)
- [vllm/models/kimi\_k3/amd/mla.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/amd/mla.py)
- [vllm/models/kimi\_k3/amd/model.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/amd/model.py)
- [vllm/models/kimi\_k3/amd/mtp.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/amd/mtp.py)
- [vllm/models/kimi\_k3/amd/ops/attn\_res.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/amd/ops/attn_res.py)
- [vllm/models/kimi\_k3/amd/ops/kda\_chunk.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/amd/ops/kda_chunk.py)
- [vllm/models/kimi\_k3/amd/ops/kda\_decode.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/amd/ops/kda_decode.py)
- [vllm/models/kimi\_k3/amd/ops/kda\_prefill.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/amd/ops/kda_prefill.py)
- [vllm/models/kimi\_k3/common/mm\_preprocess.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/common/mm_preprocess.py)
- [vllm/models/kimi\_k3/nvidia/mla.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/nvidia/mla.py)
- [vllm/models/kimi\_k3/nvidia/model.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/nvidia/model.py)
- [vllm/models/kimi\_k3/nvidia/ops/fused\_mla\_key\_concat\_kv\_cache.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/nvidia/ops/fused_mla_key_concat_kv_cache.py)
- [vllm/models/minimax\_m3/amd/glue/shared.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/minimax_m3/amd/glue/shared.py)
- [vllm/models/minimax\_m3/amd/model.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/minimax_m3/amd/model.py)
- [vllm/models/minimax\_m3/amd/mono/drafter/runner.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/minimax_m3/amd/mono/drafter/runner.py)
- [vllm/models/minimax\_m3/amd/mono/weights.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/minimax_m3/amd/mono/weights.py)
- [vllm/models/minimax\_m3/amd/ops/index\_topk.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/minimax_m3/amd/ops/index_topk.py)
- [vllm/models/minimax\_m3/amd/ops/sparse\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/minimax_m3/amd/ops/sparse_attn.py)
- [vllm/models/minimax\_m3/amd/ops/sparse\_pa.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/minimax_m3/amd/ops/sparse_pa.py)
- [vllm/models/minimax\_m3/amd/sparse\_attention\_msa.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/minimax_m3/amd/sparse_attention_msa.py)
- [vllm/models/minimax\_m3/amd/sparse\_attention\_nvfp4.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/minimax_m3/amd/sparse_attention_nvfp4.py)
- [vllm/models/minimax\_m3/common/indexer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/minimax_m3/common/indexer.py)
- [vllm/models/minimax\_m3/common/ops/index\_topk.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/minimax_m3/common/ops/index_topk.py)
- [vllm/models/minimax\_m3/common/ops/sparse\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/minimax_m3/common/ops/sparse_attn.py)
- [vllm/models/minimax\_m3/common/sparse\_attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/minimax_m3/common/sparse_attention.py)
- [vllm/models/minimax\_m3/common/varlen\_decode.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/minimax_m3/common/varlen_decode.py)
- [vllm/models/minimax\_m3/nvidia/indexer\_msa.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/minimax_m3/nvidia/indexer_msa.py)
- [vllm/models/minimax\_m3/nvidia/model.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/minimax_m3/nvidia/model.py)
- [vllm/models/minimax\_m3/nvidia/msa\_cutlass\_sparse\_decode.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/minimax_m3/nvidia/msa_cutlass_sparse_decode.py)
- [vllm/models/minimax\_m3/nvidia/sparse\_attention\_msa.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/minimax_m3/nvidia/sparse_attention_msa.py)
- [vllm/models/qwen3\_5/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen3_5/__init__.py)
- [vllm/models/qwen3\_5/amd/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen3_5/amd/__init__.py)
- [vllm/models/qwen3\_5/amd/model.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen3_5/amd/model.py)
- [vllm/models/qwen3\_5/nvidia/model.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen3_5/nvidia/model.py)
- [vllm/models/qwen3\_5/nvidia/mtp.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen3_5/nvidia/mtp.py)
- [vllm/models/qwen3\_5/nvidia/ops/fused\_allreduce\_norm\_quant.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen3_5/nvidia/ops/fused_allreduce_norm_quant.py)
- [vllm/models/qwen3\_5/nvidia/ops/fused\_norm\_quant.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen3_5/nvidia/ops/fused_norm_quant.py)
- [vllm/models/qwen3\_5/xpu/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen3_5/xpu/__init__.py)
- [vllm/models/qwen3\_5/xpu/model.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen3_5/xpu/model.py)
- [vllm/models/qwen4\_exp/amd/ops/qsa.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/amd/ops/qsa.py)
- [vllm/models/qwen4\_exp/amd/ops/qsa\_prepare.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/amd/ops/qsa_prepare.py)
- [vllm/models/qwen4\_exp/amd/qsa.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/amd/qsa.py)
- [vllm/models/qwen4\_exp/amd/qsa\_indexer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/amd/qsa_indexer.py)
- [vllm/models/qwen4\_exp/common/qsa.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/common/qsa.py)
- [vllm/models/qwen4\_exp/common/qsa\_indexer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/common/qsa_indexer.py)
- [vllm/models/qwen4\_exp/nvidia/ops/qsa.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/nvidia/ops/qsa.py)
- [vllm/models/qwen4\_exp/nvidia/ops/qsa\_flashinfer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/nvidia/ops/qsa_flashinfer.py)
- [vllm/models/qwen4\_exp/nvidia/ops/qsa\_fp8.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/nvidia/ops/qsa_fp8.py)
- [vllm/models/qwen4\_exp/nvidia/ops/qsa\_indexer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/nvidia/ops/qsa_indexer.py)
- [vllm/models/qwen4\_exp/nvidia/ops/qsa\_prepare.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/nvidia/ops/qsa_prepare.py)
- [vllm/models/qwen4\_exp/nvidia/qsa.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/nvidia/qsa.py)
- [vllm/models/qwen4\_exp/nvidia/qsa\_indexer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/nvidia/qsa_indexer.py)
- [vllm/transformers\_utils/processors/kimi\_k25\_vision\_fused.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/transformers_utils/processors/kimi_k25_vision_fused.py)
- [vllm/transformers\_utils/processors/kimi\_k3.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/transformers_utils/processors/kimi_k3.py)
- [vllm/v1/attention/ops/chunked\_prefill\_paged\_decode.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/ops/chunked_prefill_paged_decode.py)
- [vllm/v1/attention/ops/prefix\_prefill.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/ops/prefix_prefill.py)

This page documents the integration and model-specific execution implementations for advanced vendor architectures in vLLM v0.35.0, focusing on Qwen3.5/Qwen4-exp, Kimi K3, MiniMax M3, and GLM5Next. These architectures introduce specialized designs such as hybrid recurrent-attention backbones, Mixture-of-Experts (MoE) with shared-expert paths, Multi-head Latent Attention (MLA), Gated Delta Networks (KDA), and hardware-accelerated sparse indexers/attention backends.

---

## 1. Qwen3.5 and Qwen4-exp Architecture

Qwen3.5 and experimental Qwen4-exp models combine linear/recurrent attention layers with full sparse-attention blocks, Multi-Token Prediction (MTP) heads, and hardware-accelerated Qwen Sparse Attention (QSA) and hyperconnection blocks.

### Core Components and Implementations

- **Hybrid Attention Layers**: Combines `QwenGatedDeltaNetAttention` (for linear/recurrent token mixing) and `Qwen3NextAttention` / `Qwen4ExpQSAMetadataBuilder` (for full attention or sparse indexing) [vllm/models/qwen4\_exp/nvidia/qsa.py171-195](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/nvidia/qsa.py#L171-L195)
- **QSA Sparse Indexer (`QSAIndexer`)**: Computes routing indices and manages key-value compression ratios and budgets for sparse attention routing [vllm/models/qwen4\_exp/nvidia/qsa\_indexer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/nvidia/qsa_indexer.py)
- **MoE Routing & Sequence Parallelism**: `Qwen3NextSparseMoeBlock` and `Qwen3_5DecoderLayer` support expert parallel (EP) groups, tensor-parallel shared experts, and sequence-parallel reduction chains [vllm/model\_executor/models/qwen3\_next.py139-194](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/qwen3_next.py#L139-L194) [vllm/model\_executor/models/qwen3\_5.py126-189](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/qwen3_5.py#L126-L189)

---

## 2. Kimi K3 Multimodal and Hybrid Models

Kimi K3 integrates multimodal vision encoders (MoonViT) with text backbones utilizing Multi-Head Latent Attention (`MultiHeadLatentAttention`), Kimi Gated Delta Networks (`KimiK3DeltaAttention`), and Latent MoE routing (`LatentMoERunner`).

### Implementation Highlights

- **Kimi K3 MLA (`MultiHeadLatentAttention`)**: Implements compressed latent projections for keys and values with optional rotary embedding (NoPE/RoPE) and sigmoid output gating [vllm/models/kimi\_k3/nvidia/mla.py131-175](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/nvidia/mla.py#L131-L175)
- **Kimi Delta Attention (`KimiK3DeltaAttention`)**: Manages state shapes, dtype calculations, and fused recurrent KDA kernels (`fused_recurrent_kda`) [vllm/models/kimi\_k3/amd/kda.py73-112](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/amd/kda.py#L73-L112)
- **Latent MoE Runner (`LatentMoERunner`)**: Overlaps MoE router gates and down-projections across separate CUDA streams when token counts are below `_ROUTED_DOWN_PROJ_STREAM_TOKEN_THRESHOLD` [vllm/models/kimi\_k3/nvidia/model.py105-142](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/nvidia/model.py#L105-L142)

---

## 3. MiniMax M3 Sparse Attention Architecture

MiniMax M3 incorporates selective sparse attention layers (`minimax_m3_sparse`) managed via a dedicated indexer (`MiniMaxM3Indexer`) and sparse attention kernels.

### Key Modules and Data Flow

- **Sparse Attention Layer Dispatch**: Decides whether a layer runs standard dense attention or the sparse "index" branch based on `config.layer_types` [vllm/models/minimax\_m3/nvidia/model.py164-186](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/minimax_m3/nvidia/model.py#L164-L186)
- **MSA Indexers & Top-K Kernels**: `MiniMaxM3MSAIndexer` and custom top-k operations (`minimax_m3_index_topk`, `minimax_m3_sparse_attn`) compute routing scores and retrieve sparse KV blocks [tests/kernels/attention/test\_minimax\_m3.py15-28](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_minimax_m3.py#L15-L28) [vllm/models/minimax\_m3/common/sparse\_attention.py124-160](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/minimax_m3/common/sparse_attention.py#L124-L160)
- **Hardware Agnostic Implementations**: Separate NVIDIA (`vllm/models/minimax_m3/nvidia/`) and AMD ROCm (`vllm/models/minimax_m3/amd/`) pipelines provide optimized GEMM and normalization integrations (e.g., FlashInfer/CUTLASS versus native ROCm/AITER).

---

## 4. GLM5Next Sparse Indexer and Model Zoo

GLM5Next extends the vendor model portfolio with high-performance sparse indexers and compression utilities.

### Overview

- **Sparse Indexers**: Located under `vllm/models/glm5next/nvidia/sparse_indexer.py` and `vllm/models/glm5next/amd/sparse_indexer.py`, these components provide fast index computation for sparse attention and memory routing.
- **Compression & KV Pool**: Leverages auxiliary compression primitives such as `kpool_compress` for state and cache management in extended sequence lengths.

---

## Summary Table of Vendor Models

| Vendor Family | Primary Model Classes | Key Architectural Innovations | Execution / Attention Backends |
| --- | --- | --- | --- |
| **Qwen** | `Qwen3_5ForConditionalGeneration`, `Qwen4ExpForConditionalGeneration` | Gated Delta Nets, QSA, MTP heads, Hyperconnections | Triton QSA kernels, FlashInfer, PagedPrefill [vllm/models/qwen4\_exp/nvidia/qsa.py77-84](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/nvidia/qsa.py#L77-L84) |
| **Kimi** | `KimiK3ForConditionalGeneration` | MoonViT, Multi-Head Latent Attention, Latent MoE | DeepGemm MegaMoE, Fused KDA kernels [vllm/models/kimi\_k3/nvidia/model.py26-30](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/nvidia/model.py#L26-L30) [vllm/models/kimi\_k3/nvidia/mla.py84-91](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/nvidia/mla.py#L84-L91) |
| **MiniMax** | `MiniMaxM3ForConditionalGeneration` | Sparse Attention layers (`minimax_m3_sparse`), Indexer top-k | FlashInfer / Aiter PagedAttention sparse impl [tests/kernels/attention/test\_minimax\_m3.py15-28](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_minimax_m3.py#L15-L28) [vllm/models/minimax\_m3/nvidia/model.py123-140](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/minimax_m3/nvidia/model.py#L123-L140) |
| **GLM** | `GLM5NextForConditionalGeneration` | Sparse Indexer, K-pool compression | NVIDIA/AMD optimized sparse indexers [vllm/models/glm5next/nvidia/sparse\_indexer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/glm5next/nvidia/sparse_indexer.py) |

Sources: [vllm/models/qwen4\_exp/nvidia/qsa.py77-84](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/qwen4_exp/nvidia/qsa.py#L77-L84) [vllm/models/kimi\_k3/nvidia/model.py26-30](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/nvidia/model.py#L26-L30) [vllm/models/minimax\_m3/nvidia/model.py123-140](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/minimax_m3/nvidia/model.py#L123-L140) [vllm/models/glm5next/nvidia/sparse\_indexer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/glm5next/nvidia/sparse_indexer.py)
