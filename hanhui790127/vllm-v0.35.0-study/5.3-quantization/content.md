# Quantization

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/5.3-quantization
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Quantization

Relevant source files

- [cmake/external\_projects/triton\_kernels.cmake](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/external_projects/triton_kernels.cmake)
- [docs/features/quantization/llm\_compressor/README.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/quantization/llm_compressor/README.md?plain=1)
- [docs/features/quantization/modelopt.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/quantization/modelopt.md?plain=1)
- [docs/features/quantization/online.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/quantization/online.md?plain=1)
- [tests/distributed/test\_eplb\_quant\_scale\_consistency.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_eplb_quant_scale_consistency.py)
- [tests/distributed/test\_localization.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_localization.py)
- [tests/evals/gsm8k/configs/humming/Qwen3-4B-mixed-quant-RTN-humming.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/evals/gsm8k/configs/humming/Qwen3-4B-mixed-quant-RTN-humming.yaml)
- [tests/evals/gsm8k/configs/humming/Qwen3-4B-mixed-quant-RTN-no-w4a4-humming.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/evals/gsm8k/configs/humming/Qwen3-4B-mixed-quant-RTN-no-w4a4-humming.yaml)
- [tests/evals/gsm8k/configs/humming/config-act-int8.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/evals/gsm8k/configs/humming/config-act-int8.txt)
- [tests/kernels/moe/test\_flashinfer\_cutedsl\_nvfp4\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_flashinfer_cutedsl_nvfp4_moe.py)
- [tests/kernels/moe/test\_gpt\_oss\_triton\_kernels.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_gpt_oss_triton_kernels.py)
- [tests/kernels/moe/test\_modular\_oai\_triton\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_modular_oai_triton_moe.py)
- [tests/kernels/moe/test\_mori\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_mori_moe.py)
- [tests/kernels/moe/test\_mori\_prepare\_finalize.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_mori_prepare_finalize.py)
- [tests/kernels/moe/test\_rocm\_aiter\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_rocm_aiter_moe.py)
- [tests/kernels/quantization/test\_mxfp4\_triton\_ep.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/quantization/test_mxfp4_triton_ep.py)
- [tests/models/kimi\_k3/test\_gfx942\_int4.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/kimi_k3/test_gfx942_int4.py)
- [tests/models/quantization/test\_gptq\_marlin.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/quantization/test_gptq_marlin.py)
- [tests/quantization/test\_auto\_gptq.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/quantization/test_auto_gptq.py)
- [tests/quantization/test\_compressed\_tensors.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/quantization/test_compressed_tensors.py)
- [tests/quantization/test\_gptq\_dynamic.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/quantization/test_gptq_dynamic.py)
- [tests/quantization/test\_lm\_head.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/quantization/test_lm_head.py)
- [tests/quantization/test\_modelopt.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/quantization/test_modelopt.py)
- [tests/quantization/test\_modelopt\_nvfp4\_embedding.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/quantization/test_modelopt_nvfp4_embedding.py)
- [tests/quantization/test\_moe\_wna16.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/quantization/test_moe_wna16.py)
- [tests/quantization/test\_online.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/quantization/test_online.py)
- [tests/quantization/test\_quantization\_config\_args.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/quantization/test_quantization_config_args.py)
- [tests/quantization/test\_trtllm\_nvfp4\_hidden\_dim\_padding.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/quantization/test_trtllm_nvfp4_hidden_dim_padding.py)
- [tests/transformers\_utils/test\_config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/transformers_utils/test_config.py)
- [tests/v1/metrics/test\_perf\_metrics.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/metrics/test_perf_metrics.py)
- [vllm/config/quantization.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/quantization.py)
- [vllm/distributed/localization.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/localization.py)
- [vllm/model\_executor/kernels/linear/scaled\_mm/marlin.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/kernels/linear/scaled_mm/marlin.py)
- [vllm/model\_executor/layers/fused\_moe/experts/flashinfer\_cutedsl\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/flashinfer_cutedsl_moe.py)
- [vllm/model\_executor/layers/fused\_moe/experts/gpt\_oss\_triton\_kernels\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/gpt_oss_triton_kernels_moe.py)
- [vllm/model\_executor/layers/fused\_moe/experts/rocm\_aiter\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/experts/rocm_aiter_moe.py)
- [vllm/model\_executor/layers/fused\_moe/oracle/fp8.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/oracle/fp8.py)
- [vllm/model\_executor/layers/fused\_moe/oracle/int\_wna16.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/oracle/int_wna16.py)
- [vllm/model\_executor/layers/fused\_moe/oracle/mxfp4.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/oracle/mxfp4.py)
- [vllm/model\_executor/layers/fused\_moe/oracle/nvfp4.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/oracle/nvfp4.py)
- [vllm/model\_executor/layers/fused\_moe/prepare\_finalize/mori.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/prepare_finalize/mori.py)
- [vllm/model\_executor/layers/quantization/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/__init__.py)
- [vllm/model\_executor/layers/quantization/auto\_awq.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/auto_awq.py)
- [vllm/model\_executor/layers/quantization/auto\_gptq.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/auto_gptq.py)
- [vllm/model\_executor/layers/quantization/base\_config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/base_config.py)
- [vllm/model\_executor/layers/quantization/compressed\_tensors/compressed\_tensors.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/compressed_tensors/compressed_tensors.py)
- [vllm/model\_executor/layers/quantization/compressed\_tensors/compressed\_tensors\_moe/compressed\_tensors\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/compressed_tensors/compressed_tensors_moe/compressed_tensors_moe.py)
- [vllm/model\_executor/layers/quantization/compressed\_tensors/compressed\_tensors\_moe/compressed\_tensors\_moe\_w4a4\_nvfp4.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/compressed_tensors/compressed_tensors_moe/compressed_tensors_moe_w4a4_nvfp4.py)
- [vllm/model\_executor/layers/quantization/compressed\_tensors/compressed\_tensors\_moe/compressed\_tensors\_moe\_w4a8\_mxfp4.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/compressed_tensors/compressed_tensors_moe/compressed_tensors_moe_w4a8_mxfp4.py)
- [vllm/model\_executor/layers/quantization/compressed\_tensors/compressed\_tensors\_moe/compressed\_tensors\_moe\_w8a8\_fp8.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/compressed_tensors/compressed_tensors_moe/compressed_tensors_moe_w8a8_fp8.py)
- [vllm/model\_executor/layers/quantization/compressed\_tensors/compressed\_tensors\_moe/compressed\_tensors\_moe\_w8a8\_mxfp8.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/compressed_tensors/compressed_tensors_moe/compressed_tensors_moe_w8a8_mxfp8.py)
- [vllm/model\_executor/layers/quantization/compressed\_tensors/compressed\_tensors\_moe/compressed\_tensors\_moe\_wna16.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/compressed_tensors/compressed_tensors_moe/compressed_tensors_moe_wna16.py)
- [vllm/model\_executor/layers/quantization/compressed\_tensors/schemes/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/compressed_tensors/schemes/__init__.py)
- [vllm/model\_executor/layers/quantization/compressed\_tensors/schemes/compressed\_tensors\_w4a4\_nvfp4.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/compressed_tensors/schemes/compressed_tensors_w4a4_nvfp4.py)
- [vllm/model\_executor/layers/quantization/compressed\_tensors/schemes/compressed\_tensors\_w4a8\_fp8.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/compressed_tensors/schemes/compressed_tensors_w4a8_fp8.py)
- [vllm/model\_executor/layers/quantization/compressed\_tensors/schemes/compressed\_tensors\_w4a8\_int.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/compressed_tensors/schemes/compressed_tensors_w4a8_int.py)
- [vllm/model\_executor/layers/quantization/compressed\_tensors/schemes/compressed\_tensors\_w6a8\_mxfp6.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/compressed_tensors/schemes/compressed_tensors_w6a8_mxfp6.py)
- [vllm/model\_executor/layers/quantization/compressed\_tensors/schemes/compressed\_tensors\_w8a16\_fp8.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/compressed_tensors/schemes/compressed_tensors_w8a16_fp8.py)
- [vllm/model\_executor/layers/quantization/compressed\_tensors/schemes/compressed\_tensors\_w8a8\_fp8.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/compressed_tensors/schemes/compressed_tensors_w8a8_fp8.py)
- [vllm/model\_executor/layers/quantization/compressed\_tensors/schemes/compressed\_tensors\_wNa16.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/compressed_tensors/schemes/compressed_tensors_wNa16.py)
- [vllm/model\_executor/layers/quantization/compressed\_tensors/schemes/compressed\_tensors\_wNa4.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/compressed_tensors/schemes/compressed_tensors_wNa4.py)
- [vllm/model\_executor/layers/quantization/compressed\_tensors/schemes/compressed\_tensors\_wNa8.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/compressed_tensors/schemes/compressed_tensors_wNa8.py)
- [vllm/model\_executor/layers/quantization/compressed\_tensors/schemes/compressed\_tensors\_wNa8o8.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/compressed_tensors/schemes/compressed_tensors_wNa8o8.py)
- [vllm/model\_executor/layers/quantization/fp8.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/fp8.py)
- [vllm/model\_executor/layers/quantization/inc/schemes/inc\_mxfp8\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/inc/schemes/inc_mxfp8_moe.py)
- [vllm/model\_executor/layers/quantization/modelopt.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/modelopt.py)
- [vllm/model\_executor/layers/quantization/moe\_wna16.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/moe_wna16.py)
- [vllm/model\_executor/layers/quantization/mxfp4.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/mxfp4.py)
- [vllm/model\_executor/layers/quantization/online/base.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/online/base.py)
- [vllm/model\_executor/layers/quantization/online/fp8.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/online/fp8.py)
- [vllm/model\_executor/layers/quantization/online/int4.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/online/int4.py)
- [vllm/model\_executor/layers/quantization/online/moe\_base.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/online/moe_base.py)
- [vllm/model\_executor/layers/quantization/online/mxfp4.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/online/mxfp4.py)
- [vllm/model\_executor/layers/quantization/online/mxfp8.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/online/mxfp8.py)
- [vllm/model\_executor/layers/quantization/online/nvfp4.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/online/nvfp4.py)
- [vllm/model\_executor/layers/quantization/online/requantization.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/online/requantization.py)
- [vllm/model\_executor/layers/quantization/quark/quark\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/quark/quark_moe.py)
- [vllm/model\_executor/layers/quantization/utils/flashinfer\_fp4\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/utils/flashinfer_fp4_moe.py)
- [vllm/model\_executor/layers/quantization/utils/gptq\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/utils/gptq_utils.py)
- [vllm/model\_executor/layers/quantization/utils/mxfp4\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/utils/mxfp4_utils.py)
- [vllm/scalar\_type.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/scalar_type.py)
- [vllm/v1/metrics/perf.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/metrics/perf.py)
- [vllm/v1/spec\_decode/metrics.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/spec_decode/metrics.py)

## Purpose and Scope

This page documents the quantization architecture and schemes implemented in vLLM (v0.35.0 study fork), located primarily under `vllm/model_executor/layers/quantization/`. It covers static and serialized weight quantization, mixed-precision formats (FP8, NVFP4, MXFP4, MXFP8), compressed-tensors integration, weight-only integer quantization (GPTQ, AWQ, `wNa16`), NVIDIA ModelOpt, and online runtime quantization paths.

---

## 1. Quantization Configuration System and Base Infrastructure

vLLM abstracts quantization schemes behind the `QuantizationConfig` base class [vllm/model\_executor/layers/quantization/base\_config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/base_config.py) Configurations are parsed from model checkpoint files (e.g., `config.json` via `from_config`) or injected via CLI arguments.

- **`QuantizationConfig`**: Defines methods to retrieve quantization methods per layer (`get_quant_method`), supported activation dtypes, and minimum hardware compute capabilities.
- **`QuantizationMethods` registry**: Maps string identifiers (e.g., `"fp8"`, `"compressed-tensors"`, `"modelopt"`, `"mxfp4"`, `"quark"`) to their respective configuration classes via `register_quantization_config` [tests/quantization/test\_online.py80-84](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/quantization/test_online.py#L80-L84)

```
![架构图/流程图 1](figures/fig_001.svg)
```

Sources: `vllm/model_executor/layers/quantization/base_config.py`, `vllm/model_executor/layers/quantization/fp8.py`, `vllm/model_executor/layers/quantization/modelopt.py`

---

## 2. FP8 Quantization and W8A8 Schemes

FP8 quantization is governed by `Fp8Config` [vllm/model\_executor/layers/quantization/fp8.py92-186](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/fp8.py#L92-L186) It supports checkpoint-serialized FP8 weights and dynamic/static activation quantization schemes (`activation_scheme = "dynamic"` or `"static"`).

- **Linear Layers**: Utilizes scaled matrix multiplication kernels (`scaled_mm`) such as `CutlassFP8ScaledMMLinearKernel` [vllm/model\_executor/layers/quantization/modelopt.py27-28](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/modelopt.py#L27-L28) and `MarlinFP8ScaledMMLinearKernel` [vllm/model\_executor/layers/quantization/fp8.py16-18](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/fp8.py#L16-L18)
- **MoE Layers**: Fused MoE FP8 operations are managed via `Fp8MoEMethod` [vllm/model\_executor/layers/quantization/fp8.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/fp8.py) and dispatched through `select_fp8_moe_backend` [vllm/model\_executor/layers/fused\_moe/oracle/fp8.py44-84](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/oracle/fp8.py#L44-L84)

```
![架构图/流程图 2](figures/fig_002.svg)
```

Sources: `vllm/model_executor/layers/quantization/fp8.py`, `vllm/model_executor/layers/fused_moe/oracle/fp8.py`

---

## 3. NVIDIA ModelOpt Integration

NVIDIA ModelOpt support is implemented in `modelopt.py` [vllm/model\_executor/layers/quantization/modelopt.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/modelopt.py) It provides a unified dispatch table `LINEAR_ALGOS` mapping quantization algorithms to their mixed-precision sub-configs and weight parameters.

- **Supported Formats**:
  - `FP8`: Per-tensor or per-channel weight with dynamic/static activation scales.
  - `NVFP4` & `W4A16_NVFP4`: 4-bit float weights and activations or 4-bit float weights with 16-bit activations [vllm/model\_executor/layers/quantization/modelopt.py174-190](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/modelopt.py#L174-L190)
  - `MXFP8`: `e4m3` weights with per-32-block `e8m0` scales [vllm/model\_executor/layers/quantization/modelopt.py185-186](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/modelopt.py#L185-L186)
  - `INT8_PB_WO`: Int8 weights with block-wise group scales [vllm/model\_executor/layers/quantization/modelopt.py187-190](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/modelopt.py#L187-L190)

Sources: `vllm/model_executor/layers/quantization/modelopt.py`, `tests/quantization/test_modelopt.py`

---

## 4. Compressed-Tensors and wNa16 Schemes

The `compressed-tensors` integration supports sparse and quantized checkpoints defined by Neural Magic's library (`compressed_tensors`).

- **`CompressedTensorsConfig`**: Parses compression formats, sparsity configs, and quantization args [vllm/model\_executor/layers/quantization/compressed\_tensors/compressed\_tensors.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/compressed_tensors/compressed_tensors.py)
- **Schemes**: Implements sub-schemes for W8A8, W4A8, W4A4, MXFP4, MXFP8, and weight-only integer formats (`CompressedTensorsWNA16`, `CompressedTensorsWNA8Int`) [vllm/model\_executor/layers/quantization/compressed\_tensors/compressed\_tensors.py41-57](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/compressed_tensors/compressed_tensors.py#L41-L57)
- **MoE Integration**: `CompressedTensorsMoEMethod` routes expert layer weights to specialized quantized kernels.

Sources: `vllm/model_executor/layers/quantization/compressed_tensors/compressed_tensors.py`, `vllm/model_executor/layers/quantization/compressed_tensors/schemes/__init__.py`

---

## 5. Microscaling Formats (MXFP4, MXFP8, NVFP4)

Microscaling formats (OCP MX specifications) offer block-scaled numerical representations for low-bit weights and activations.

- **MXFP4 (`Mxfp4Config`)**: Manages 4-bit microscaling formats with backend dispatch logic in `Mxfp4MoeBackend` [vllm/model\_executor/layers/fused\_moe/oracle/mxfp4.py144-180](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/oracle/mxfp4.py#L144-L180) Supports Triton, DeepGEMM, CUTLASS, and AITER backend execution paths.
- **Quark Integration**: `QuarkConfig` and `QuarkMoEMethod` handle vendor-specific OCP MX and NVFP4 schemes (`QuarkNvfp4MoEMethod`, `QuarkW8A8Mxfp8MoEMethod`) [vllm/model\_executor/layers/quantization/quark/quark\_moe.py141-148](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/quark/quark_moe.py#L141-L148)

Sources: `vllm/model_executor/layers/quantization/mxfp4.py`, `vllm/model_executor/layers/fused_moe/oracle/mxfp4.py`, `vllm/model_executor/layers/quantization/quark/quark_moe.py`

---

## 6. Online Quantization Engine

Online quantization enables on-the-fly quantization of unquantized or partially quantized model weights during model initialization.

- **`OnlineQuantizationConfig`**: Base class for runtime quantizers [vllm/model\_executor/layers/quantization/online/base.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/online/base.py)
- **Modules**: Includes online converters for FP8 (`Fp8PerTensorOnlineLinearMethod`), NVFP4 (`Nvfp4WeightOnlyOnlineLinearMethod`), MXFP4 (`Mxfp4OnlineLinearMethod`), and INT4/INT8 MoE variants [tests/quantization/test\_online.py108-141](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/quantization/test_online.py#L108-L141)
- **Memory Management**: Minimizes peak memory overhead during weight transformation stages using specialized staging and scaling utilities.

Sources: `tests/quantization/test_online.py`, `vllm/model_executor/layers/quantization/online/base.py`, `vllm/model_executor/layers/quantization/online/fp8.py`
