# Model Implementations

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/6-model-implementations
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Model Implementations

Relevant source files

- [.agents/skills/transformers-upgrade/SKILL.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.agents/skills/transformers-upgrade/SKILL.md?plain=1)
- [benchmarks/kernels/benchmark\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/kernels/benchmark_moe.py)
- [benchmarks/kernels/benchmark\_moe\_permute\_unpermute.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/kernels/benchmark_moe_permute_unpermute.py)
- [docs/models/supported\_models.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/models/supported_models.md?plain=1)
- [tests/compile/test\_config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/compile/test_config.py)
- [tests/config/base\_model\_arch\_groundtruth.json](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/config/base_model_arch_groundtruth.json)
- [tests/config/test\_model\_arch\_config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/config/test_model_arch_config.py)
- [tests/distributed/test\_pipeline\_parallel.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_pipeline_parallel.py)
- [tests/engine/test\_arg\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/engine/test_arg_utils.py)
- [tests/entrypoints/launchers/test\_dp\_supervisor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/launchers/test_dp_supervisor.py)
- [tests/kernels/moe/test\_routed\_scale\_shared\_experts.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_routed_scale_shared_experts.py)
- [tests/model\_executor/layers/test\_fused\_shared\_expert.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/layers/test_fused_shared_expert.py)
- [tests/model\_executor/model\_loader/test\_mm\_encoder\_only\_weight\_filter.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/model_loader/test_mm_encoder_only_weight_filter.py)
- [tests/models/multimodal/pooling/test\_embedding\_gemma2.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/pooling/test_embedding_gemma2.py)
- [tests/models/quantization/test\_per\_token\_kv\_cache.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/quantization/test_per_token_kv_cache.py)
- [tests/models/registry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/registry.py)
- [tests/models/test\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/test_utils.py)
- [tests/models/transformers/fusers/test\_linear.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/transformers/fusers/test_linear.py)
- [tests/models/transformers/fusers/test\_mla.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/transformers/fusers/test_mla.py)
- [tests/models/transformers/fusers/test\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/transformers/fusers/test_moe.py)
- [tests/models/transformers/fusers/test\_rms\_norm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/transformers/fusers/test_rms_norm.py)
- [tests/models/transformers/test\_backend.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/transformers/test_backend.py)
- [tests/models/transformers/test\_dynamic\_rope.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/transformers/test_dynamic_rope.py)
- [tests/models/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/utils.py)
- [tests/quantization/test\_config\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/quantization/test_config_utils.py)
- [tests/quantization/test\_online\_shared\_expert\_fusion.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/quantization/test_online_shared_expert_fusion.py)
- [tests/test\_config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/test_config.py)
- [vllm/config/compilation.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/compilation.py)
- [vllm/config/model.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/model.py)
- [vllm/config/speculative.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/speculative.py)
- [vllm/config/vllm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/vllm.py)
- [vllm/engine/arg\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/engine/arg_utils.py)
- [vllm/entrypoints/launchers/dp\_supervisor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/launchers/dp_supervisor.py)
- [vllm/model\_executor/custom\_op.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/custom_op.py)
- [vllm/model\_executor/layers/fused\_moe/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/utils.py)
- [vllm/model\_executor/layers/quantization/utils/config\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/utils/config_utils.py)
- [vllm/model\_executor/models/config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/config.py)
- [vllm/model\_executor/models/phi4siglip.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/phi4siglip.py)
- [vllm/model\_executor/models/registry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/registry.py)
- [vllm/model\_executor/models/transformers/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/transformers/__init__.py)
- [vllm/model\_executor/models/transformers/base.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/transformers/base.py)
- [vllm/model\_executor/models/transformers/causal.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/transformers/causal.py)
- [vllm/model\_executor/models/transformers/fuser.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/transformers/fuser.py)
- [vllm/model\_executor/models/transformers/fusers/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/transformers/fusers/__init__.py)
- [vllm/model\_executor/models/transformers/fusers/attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/transformers/fusers/attention.py)
- [vllm/model\_executor/models/transformers/fusers/base.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/transformers/fusers/base.py)
- [vllm/model\_executor/models/transformers/fusers/glu.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/transformers/fusers/glu.py)
- [vllm/model\_executor/models/transformers/fusers/merged\_column.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/transformers/fusers/merged_column.py)
- [vllm/model\_executor/models/transformers/fusers/mla.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/transformers/fusers/mla.py)
- [vllm/model\_executor/models/transformers/fusers/moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/transformers/fusers/moe.py)
- [vllm/model\_executor/models/transformers/fusers/packed\_qkv.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/transformers/fusers/packed_qkv.py)
- [vllm/model\_executor/models/transformers/fusers/qkv.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/transformers/fusers/qkv.py)
- [vllm/model\_executor/models/transformers/fusers/rms\_norm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/transformers/fusers/rms_norm.py)
- [vllm/model\_executor/models/transformers/fx\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/transformers/fx_utils.py)
- [vllm/model\_executor/models/transformers/moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/transformers/moe.py)
- [vllm/model\_executor/models/transformers/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/transformers/utils.py)
- [vllm/model\_executor/models/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/utils.py)
- [vllm/transformers\_utils/config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/transformers_utils/config.py)
- [vllm/transformers\_utils/configs/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/transformers_utils/configs/__init__.py)
- [vllm/transformers\_utils/model\_arch\_config\_convertor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/transformers_utils/model_arch_config_convertor.py)

## Purpose and Scope

This section provides a high-level overview of the vLLM model zoo and execution infrastructure. vLLM supports a wide array of native text, multimodal, and specialized architectures, alongside a universal Hugging Face Transformers modeling backend that enables zero-modification integration for custom models. Model execution routing is managed via a central architecture registry, config validation hooks, and specialized vendor subtrees.

As a parent page, this document summarizes the core components and links to dedicated child pages for deep technical dives:

- [Model Registry and Transformers Backend](/hanhui790127/vllm-v0.35.0-study/6.1-model-registry-and-transformers-backend)
- [DeepSeek Family (V2/V3.2/V4/V4.1)](/hanhui790127/vllm-v0.35.0-study/6.2-deepseek-family-(v2v3.2v4v4.1))
- [Qwen, Kimi, MiniMax, GLM and Other Vendor Models](/hanhui790127/vllm-v0.35.0-study/6.3-qwen-kimi-minimax-glm-and-other-vendor-models)
- [Multimodal Models and Processing](/hanhui790127/vllm-v0.35.0-study/6.4-multimodal-models-and-processing)
- [LoRA Support](/hanhui790127/vllm-v0.35.0-study/6.5-lora-support)

---

## Architecture Overview: Model Registry and Dispatch

The model execution pipeline starts by mapping a Hugging Face architecture string (from `config.json`) to a concrete Python class or backend. This mapping is coordinated by `vllm/model_executor/models/registry.py` [vllm/model\_executor/models/registry.py75-161](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/registry.py#L75-L161) and validated by configuration hooks defined in `vllm/model_executor/models/config.py` [vllm/model\_executor/models/config.py25-34](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/config.py#L25-L34)

```
![架构图/流程图 1](figures/fig_001.svg)
```

*Diagram: Model resolution and dispatch flow mapping configuration inputs to native or transformers backend implementations.*

Sources: `vllm/model_executor/models/registry.py` [vllm/model\_executor/models/registry.py75-161](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/registry.py#L75-L161) `vllm/model_executor/models/config.py` [vllm/model\_executor/models/config.py25-34](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/config.py#L25-L34)

---

## 6.1 Model Registry and Transformers Backend

The model registry maps incoming Hugging Face model types to vLLM's internal implementations or routes them through the Transformers modeling backend [vllm/model\_executor/models/registry.py75-161](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/registry.py#L75-L161) Before loading weights, `VerifyAndUpdateConfig` subclasses (such as `DeepseekV32ForCausalLM` or `MiniMaxM3SparseConfig`) inspect and sanitize model parameters against hardware and parallelism constraints [vllm/model\_executor/models/config.py107-146](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/config.py#L107-L146) The Transformers backend (`Base` in `vllm/model_executor/models/transformers/base.py`) wraps standard Hugging Face modules with vLLM's high-performance fusers (`AttentionFuser`, `MLAFuser`, `GLUFuser`) and linear layers [vllm/model\_executor/models/transformers/base.py172-198](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/transformers/base.py#L172-L198)

For details, see [Model Registry and Transformers Backend](/hanhui790127/vllm-v0.35.0-study/6.1-model-registry-and-transformers-backend).

Sources: `vllm/model_executor/models/registry.py` [vllm/model\_executor/models/registry.py75-161](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/registry.py#L75-L161) `vllm/model_executor/models/config.py` [vllm/model\_executor/models/config.py107-146](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/config.py#L107-L146) `vllm/model_executor/models/transformers/base.py` [vllm/model\_executor/models/transformers/base.py172-198](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/transformers/base.py#L172-L198)

---

## 6.2 DeepSeek Family (V2/V3.2/V4/V4.1)

vLLM features optimized native implementations for the DeepSeek model series (V2, V3, V3.2, V4, and V4.1). These models introduce advanced architectural features including Multi-head Latent Attention (MLA), sparse routing mixtures-of-experts (MoE), Multi-Token Prediction (MTP), auxiliary encoders (`Engram`), and specialized hardware-specific paths for NVIDIA (DeepGEMM) and AMD accelerators. Architectures like `DeepseekV32ForCausalLM` and `DeepseekV4ForCausalLM` enforce specific quantization and indexer configurations during initialization [vllm/config/vllm.py99-108](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/vllm.py#L99-L108)

For details, see [DeepSeek Family (V2/V3.2/V4/V4.1)](/hanhui790127/vllm-v0.35.0-study/6.2-deepseek-family-(v2v3.2v4v4.1)).

Sources: `vllm/config/vllm.py` [vllm/config/vllm.py99-108](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/vllm.py#L99-L108) `vllm/model_executor/models/registry.py` [vllm/model\_executor/models/registry.py92-99](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/registry.py#L92-L99)

---

## 6.3 Qwen, Kimi, MiniMax, GLM and Other Vendor Models

Modern state-of-the-art vendor architectures are integrated with custom kernel selections and caching strategies. This includes Qwen variants (`Qwen3_5ForCausalLM`, `Qwen4ExpForCausalLM`), Kimi (`KimiK3ForConditionalGeneration`, `KimiLinearForCausalLM`), MiniMax (`MiniMaxM3SparseForCausalLM`), and GLM (`Glm5NextForCausalLM`). These models utilize specialized mechanisms like Qwen Sparse Attention (QSA), Kernel Delta Attention (KDA), hyperconnections, and sparse indexers. Many of these architectures default to breakable CUDA graphs to handle dynamic shapes or custom attention flows [vllm/config/vllm.py134-139](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/vllm.py#L134-L139)

For details, see [Qwen, Kimi, MiniMax, GLM and Other Vendor Models](/hanhui790127/vllm-v0.35.0-study/6.3-qwen-kimi-minimax-glm-and-other-vendor-models).

Sources: `vllm/config/vllm.py` [vllm/config/vllm.py134-139](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/vllm.py#L134-L139) `vllm/model_executor/models/registry.py` [vllm/model\_executor/models/registry.py114-144](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/registry.py#L114-L144)

---

## 6.4 Multimodal Models and Processing

Multimodal architectures (such as vision-language, audio-language, and omni models) combine visual/audio encoders with text decoders. vLLM implements a multimodal registry and preprocessing pipeline that handles media loading, tensor IPC, encoder tensor parallelism budgeting, and embedding caching. Processors manage token replacement and feature extraction before dispatching inputs to the underlying model layers.

For details, see [Multimodal Models and Processing](/hanhui790127/vllm-v0.35.0-study/6.4-multimodal-models-and-processing).

Sources: `docs/models/supported_models.md` [docs/models/supported\_models.md20-25](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/models/supported_models.md?plain=1#L20-L25) `vllm/model_executor/models/registry.py` [vllm/model\_executor/models/registry.py57-58](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/registry.py#L57-L58)

---

## 6.5 LoRA Support

Low-Rank Adaptation (LoRA) is supported across both native and transformers-backed models through dedicated LoRA layers (`MergedQKVParallelLinearWithLoRA`, etc.), the LoRA model manager, and worker-level weight dispatchers. Punica and fused MoE LoRA wrappers allow dynamic, runtime parameter updates without re-allocating base model weights, enabling multi-tenant serving of fine-tuned adapters.

For details, see [LoRA Support](/hanhui790127/vllm-v0.35.0-study/6.5-lora-support).

Sources: `tests/models/transformers/test_backend.py` [tests/models/transformers/test\_backend.py38-39](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/transformers/test_backend.py#L38-L39) `vllm/config/vllm.py` [vllm/config/vllm.py51](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/vllm.py#L51-L51)
