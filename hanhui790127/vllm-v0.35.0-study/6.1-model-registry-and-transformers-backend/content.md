# Model Registry and Transformers Backend

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/6.1-model-registry-and-transformers-backend
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Model Registry and Transformers Backend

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
- [tests/model\_executor/model\_loader/test\_weight\_tying.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/model_loader/test_weight_tying.py)
- [tests/models/language/generation/test\_granite.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/language/generation/test_granite.py)
- [tests/models/multimodal/pooling/test\_embedding\_gemma2.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/pooling/test_embedding_gemma2.py)
- [tests/models/multimodal/processing/test\_common.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/processing/test_common.py)
- [tests/models/multimodal/processing/test\_tensor\_schema.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/processing/test_tensor_schema.py)
- [tests/models/multimodal/processing/test\_transformers\_audio.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/processing/test_transformers_audio.py)
- [tests/models/multimodal/processing/test\_transformers\_image.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/processing/test_transformers_image.py)
- [tests/models/quantization/test\_per\_token\_kv\_cache.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/quantization/test_per_token_kv_cache.py)
- [tests/models/registry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/registry.py)
- [tests/models/test\_initialization.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/test_initialization.py)
- [tests/models/test\_registry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/test_registry.py)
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
- [tests/tokenizers\_/test\_basic.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/tokenizers_/test_basic.py)
- [tests/tokenizers\_/test\_registry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/tokenizers_/test_registry.py)
- [tests/transformers\_utils/test\_repo\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/transformers_utils/test_repo_utils.py)
- [tests/v1/e2e/spec\_decode/mtp/\_correctness.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/e2e/spec_decode/mtp/_correctness.py)
- [vllm/config/compilation.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/compilation.py)
- [vllm/config/model.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/model.py)
- [vllm/config/speculative.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/speculative.py)
- [vllm/config/vllm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/vllm.py)
- [vllm/engine/arg\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/engine/arg_utils.py)
- [vllm/entrypoints/launchers/dp\_supervisor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/launchers/dp_supervisor.py)
- [vllm/model\_executor/custom\_op.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/custom_op.py)
- [vllm/model\_executor/layers/fused\_moe/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/utils.py)
- [vllm/model\_executor/layers/quantization/utils/config\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/utils/config_utils.py)
- [vllm/model\_executor/model\_loader/weight\_tying.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/model_loader/weight_tying.py)
- [vllm/model\_executor/models/config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/config.py)
- [vllm/model\_executor/models/jina\_vl.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/jina_vl.py)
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
- [vllm/model\_executor/models/transformers/multimodal.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/transformers/multimodal.py)
- [vllm/model\_executor/models/transformers/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/transformers/utils.py)
- [vllm/model\_executor/models/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/utils.py)
- [vllm/renderers/registry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/renderers/registry.py)
- [vllm/tokenizers/registry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/tokenizers/registry.py)
- [vllm/transformers\_utils/config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/transformers_utils/config.py)
- [vllm/transformers\_utils/configs/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/transformers_utils/configs/__init__.py)
- [vllm/transformers\_utils/model\_arch\_config\_convertor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/transformers_utils/model_arch_config_convertor.py)
- [vllm/transformers\_utils/repo\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/transformers_utils/repo_utils.py)

## Purpose and Scope

This section documents the model registration architecture, configuration verification hooks, the Hugging Face Transformers modeling fallback backend, and model protocols in vLLM.

vLLM supports both natively optimized model implementations (located in vendor-specific trees under `vllm/model_executor/models/`) and a generic Transformers modeling backend that dynamically wraps arbitrary HuggingFace models. The system relies on `registry.py` for mapping model architecture strings to concrete implementation classes, `VerifyAndUpdateConfig` hooks for post-parsing validation, and `interfaces.py` for defining capabilities such as Tensor Parallelism (TP), Pipeline Parallelism (PP), LoRA, and quantization.

Sources: `vllm/model_executor/models/registry.py:1-75`(), `vllm/model_executor/models/config.py:1-35`(), `vllm/model_executor/models/transformers/base.py:1-50`()

---

## 1. Model Registry Architecture (`registry.py`)

The model registry (`vllm/model_executor/models/registry.py`) maintains global dictionaries that map HuggingFace `architectures` strings (defined in a model's `config.json`) to their corresponding vLLM module paths and implementation classes.

### Architecture Mapping and Lookup

Text generation models are registered in `_TEXT_GENERATION_MODELS`, which binds architecture identifiers to tuple pairs containing the module import path and the class name [vllm/model\_executor/models/registry.py75-161](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/registry.py#L75-L161) For example:

- `"DeepseekV2ForCausalLM"` maps to `("deepseek_v2", "DeepseekV2ForCausalLM")` [vllm/model\_executor/models/registry.py93](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/registry.py#L93-L93)
- `"Llama4ForCausalLM"` maps to `("llama4", "Llama4ForCausalLM")` [vllm/model\_executor/models/registry.py149](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/registry.py#L149-L149)
- Custom or dynamic architectures are resolved via HuggingFace's dynamic module loading (`try_get_class_from_dynamic_module`) when `trust_remote_code=True`.

```
![架构图/流程图 1](figures/fig_001.svg)
```

*Sources: `vllm/model_executor/models/registry.py:75-161`(), `vllm/transformers_utils/dynamic_module:35-35`()*

Sources: `vllm/model_executor/models/registry.py:1-165`()

---

## 2. Configuration Verification and Hooks (`VerifyAndUpdateConfig`)

Before workers instantiate models, vLLM validates and updates configuration settings via validation hooks. The base class `VerifyAndUpdateConfig` in `vllm/model_executor/models/config.py` defines stub methods [vllm/model\_executor/models/config.py25-34](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/config.py#L25-L34) that vendor-specific subclasses override:

- `verify_and_update_model_config(model_config)`: Inspects or mutates `ModelConfig` based on HuggingFace config parameters.
- `verify_and_update_config(vllm_config)`: Inspects global engine configurations (`VllmConfig`), enforcing hardware or parallelism constraints.

### Examples of Vendor Validation Rules

1. **`AliceAIForCausalLMConfig`**: Enforces that `kda_allow_negative_eigenvalues` is false, `router_score_function` is `'sigmoid'`, and pipeline parallel size is restricted to 1 [vllm/model\_executor/models/config.py35-62](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/config.py#L35-L62)
2. **`DeepseekV32ForCausalLM`**: Validates version compatibility, forces bfloat16 KV-cache fallback when appropriate, and initializes indexer logits data types via `_set_deepseek_indexer_logits_dtype` [vllm/model\_executor/models/config.py107-123](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/config.py#L107-L123)
3. **`MistralLarge4ForCausalLM`**: Forces sparse MQA paths (`sparse_mla_force_mqa = True`) and configures direct all-to-all communication backends [vllm/model\_executor/models/config.py148-166](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/config.py#L148-L166)

Sources: `vllm/model_executor/models/config.py:25-166`()

---

## 3. Transformers Modeling Backend and Fusers

When a model lacks a dedicated native vLLM implementation or when `model_impl="transformers"` is specified, vLLM utilizes the generic Transformers modeling backend defined in `vllm/model_executor/models/transformers/base.py` [docs/models/supported\_models.md16-46](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/models/supported_models.md?plain=1#L16-L46)

### Backend Execution Flow and Fusers

The `Base` class inherits from `nn.Module` and vLLM model protocols [vllm/model\_executor/models/transformers/base.py172-181](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/transformers/base.py#L172-L181) It wraps standard HuggingFace `PreTrainedModel` instances and intercepts layers to insert vLLM acceleration primitives:

- **Attention Fuser (`AttentionFuser` / `MLAFuser`)**: Replaces standard multi-head or multi-latent attention blocks with vLLM's optimized `Attention` or `MLAAttention` layers [vllm/model\_executor/models/transformers/base.py79-84](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/transformers/base.py#L79-L84) [vllm/model\_executor/models/transformers/fusers/attention.py1-50](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/transformers/fusers/attention.py#L1-L50)
- **Linear Fuser**: Combines separate Q, K, V projections into `QKVParallelLinear` and gate/up projections into `MergedColumnParallelLinear` [vllm/model\_executor/models/transformers/base.py60-66](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/transformers/base.py#L60-L66)
- **MoE Fuser**: Replaces naive `nn.ModuleList` expert implementations with vLLM's `FusedMoE` layer [vllm/model\_executor/models/transformers/base.py59](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/transformers/base.py#L59-L59)

```
![架构图/流程图 2](figures/fig_002.svg)
```

*Sources: `vllm/model_executor/models/transformers/base.py:79-100`(), `vllm/model_executor/models/transformers/fusers/attention.py:1-30`()*

Sources: `vllm/model_executor/models/transformers/base.py:1-198`(), `docs/models/supported_models.md:16-46`()

---

## 4. Model Protocols and Interfaces (`interfaces.py`)

Feature support across different architectures is governed by capability protocols and mixins defined in `vllm/model_executor/models/interfaces.py` and `interfaces_base.py`. These allow the engine and workers to query model capabilities dynamically:

| Protocol / Mixin Function | Description |
| --- | --- |
| `supports_lora` | Indicates compatibility with Low-Rank Adaptation (LoRA) weight injection [vllm/model\_executor/models/registry.py56](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/registry.py#L56-L56) |
| `supports_pp` | Indicates whether the architecture supports Pipeline Parallelism stage-splitting [vllm/model\_executor/models/registry.py60](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/registry.py#L60-L60) |
| `is_hybrid` | Identifies models combining attention with state space models (SSMs) like Mamba [vllm/model\_executor/models/registry.py52](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/registry.py#L52-L52) |
| `is_attention_free` | Flags pure RNN or SSM architectures that omit KV caches [vllm/model\_executor/models/registry.py51](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/registry.py#L51-L51) |
| `supports_multimodal` | Marks vision-language, audio-language, or multimodal omni architectures [vllm/model\_executor/models/registry.py57](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/registry.py#L57-L57) |

Sources: `vllm/model_executor/models/registry.py:48-71`(), `vllm/model_executor/models/transformers/base.py:70-78`()
