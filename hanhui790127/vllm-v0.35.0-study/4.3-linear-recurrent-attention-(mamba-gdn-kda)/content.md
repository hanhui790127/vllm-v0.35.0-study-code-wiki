# Linear / Recurrent Attention (Mamba, GDN, KDA)

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/4.3-linear-recurrent-attention-(mamba-gdn-kda)
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Linear / Recurrent Attention (Mamba, GDN, KDA)

Relevant source files

- [benchmarks/kernels/benchmark\_gdn\_chunk.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/kernels/benchmark_gdn_chunk.py)
- [csrc/gdn/fused\_gdn\_decode.h](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/gdn/fused_gdn_decode.h)
- [csrc/gdn/fused\_gdn\_decode\_16bit\_kernel.cu](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/gdn/fused_gdn_decode_16bit_kernel.cu)
- [csrc/gdn/fused\_gdn\_decode\_kernel.cu](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/gdn/fused_gdn_decode_kernel.cu)
- [csrc/mamba/gdn\_prefill\_conv.cu](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/mamba/gdn_prefill_conv.cu)
- [csrc/rocm/rdna35\_gdn\_chunked.cu](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/rocm/rdna35_gdn_chunked.cu)
- [tests/entrypoints/tool\_parsers/test\_granite4\_tool\_parser.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/tool_parsers/test_granite4_tool_parser.py)
- [tests/kernels/attention/test\_minimax\_m3\_varlen\_cudagraph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_minimax_m3_varlen_cudagraph.py)
- [tests/kernels/attention/test\_pack\_unpack\_triton.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_pack_unpack_triton.py)
- [tests/kernels/core/test\_fused\_embed\_norm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/core/test_fused_embed_norm.py)
- [tests/kernels/core/test\_vit\_bilinear\_pos\_embed.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/core/test_vit_bilinear_pos_embed.py)
- [tests/kernels/fla/test\_chunk\_int64\_offsets.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/fla/test_chunk_int64_offsets.py)
- [tests/kernels/fla/test\_fla\_layernorm\_guard.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/fla/test_fla_layernorm_guard.py)
- [tests/kernels/fla/test\_fused\_gdn\_post\_conv.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/fla/test_fused_gdn_post_conv.py)
- [tests/kernels/fla/test\_fused\_sigmoid\_gating\_delta\_rule.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/fla/test_fused_sigmoid_gating_delta_rule.py)
- [tests/kernels/mamba/test\_checkpoint\_exporter.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/mamba/test_checkpoint_exporter.py)
- [tests/kernels/mamba/test\_gdn\_chunked\_rocm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/mamba/test_gdn_chunked_rocm.py)
- [tests/kernels/mamba/test\_gdn\_forward\_core\_split.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/mamba/test_gdn_forward_core_split.py)
- [tests/kernels/mamba/test\_gdn\_fused\_mtp.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/mamba/test_gdn_fused_mtp.py)
- [tests/kernels/mamba/test\_gdn\_prefill\_flashinfer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/mamba/test_gdn_prefill_flashinfer.py)
- [tests/kernels/mamba/test\_gdn\_rocm\_layout\_dispatch.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/mamba/test_gdn_rocm_layout_dispatch.py)
- [tests/kernels/mamba/test\_mamba2\_checkpoint\_state.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/mamba/test_mamba2_checkpoint_state.py)
- [tests/kernels/mamba/test\_memcpy\_u64\_tiled.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/mamba/test_memcpy_u64_tiled.py)
- [tests/kernels/mamba/test\_precopy\_mamba\_align.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/mamba/test_precopy_mamba_align.py)
- [tests/kernels/mamba/test\_ssu\_dispatch.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/mamba/test_ssu_dispatch.py)
- [tests/kernels/test\_fused\_qk\_norm\_rope\_gate.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/test_fused_qk_norm_rope_gate.py)
- [tests/model\_executor/test\_replayssm\_warmup.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/test_replayssm_warmup.py)
- [tests/models/glm5next/test\_kda\_conv\_weight\_refit.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/glm5next/test_kda_conv_weight_refit.py)
- [tests/models/glm5next/test\_kda\_flashinfer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/glm5next/test_kda_flashinfer.py)
- [tests/models/glm5next/test\_kda\_recurrent.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/glm5next/test_kda_recurrent.py)
- [tests/models/inkling/test\_sconv\_metadata.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/inkling/test_sconv_metadata.py)
- [tests/models/kimi\_k3/nvidia/specialized\_decode/test\_recoverssm\_state.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/kimi_k3/nvidia/specialized_decode/test_recoverssm_state.py)
- [tests/models/kimi\_k3/test\_kda.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/kimi_k3/test_kda.py)
- [tests/models/kimi\_k3/test\_kda\_metadata.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/kimi_k3/test_kda_metadata.py)
- [tests/models/kimi\_k3/test\_recoverssm\_kernels.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/kimi_k3/test_recoverssm_kernels.py)
- [tests/v1/attention/test\_gdn\_aiter\_flydsl.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_gdn_aiter_flydsl.py)
- [tests/v1/attention/test\_gdn\_metadata\_builder.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_gdn_metadata_builder.py)
- [tests/v1/attention/test\_mamba2\_prefill\_checkpoints.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_mamba2_prefill_checkpoints.py)
- [tests/v1/attention/test\_replayssm\_metadata\_builder.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_replayssm_metadata_builder.py)
- [tests/v1/attention/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/utils.py)
- [tests/v1/e2e/general/test\_mamba\_prefix\_cache.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/e2e/general/test_mamba_prefix_cache.py)
- [tests/v1/e2e/test\_replayssm\_decode.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/e2e/test_replayssm_decode.py)
- [tests/v1/worker/test\_mamba\_hybrid\_model\_state.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_mamba_hybrid_model_state.py)
- [tests/v1/worker/test\_mamba\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_mamba_utils.py)
- [vllm/model\_executor/layers/fused\_embed\_norm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_embed_norm.py)
- [vllm/model\_executor/layers/fused\_qk\_norm\_rope.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_qk_norm_rope.py)
- [vllm/model\_executor/layers/mamba/checkpoint.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/mamba/checkpoint.py)
- [vllm/model\_executor/layers/mamba/gdn/qwen\_gdn\_linear\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/mamba/gdn/qwen_gdn_linear_attn.py)
- [vllm/model\_executor/layers/mamba/kda\_checkpoint.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/mamba/kda_checkpoint.py)
- [vllm/model\_executor/layers/mamba/mamba\_mixer2.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/mamba/mamba_mixer2.py)
- [vllm/model\_executor/layers/mamba/mamba\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/mamba/mamba_utils.py)
- [vllm/model\_executor/layers/mamba/ops/gdn\_prefill\_conv.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/mamba/ops/gdn_prefill_conv.py)
- [vllm/model\_executor/layers/mamba/ops/ssu\_dispatch.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/mamba/ops/ssu_dispatch.py)
- [vllm/model\_executor/layers/mamba/short\_conv.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/mamba/short_conv.py)
- [vllm/model\_executor/warmup/qwen\_triton\_warmup.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/warmup/qwen_triton_warmup.py)
- [vllm/model\_executor/warmup/replayssm\_warmup.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/warmup/replayssm_warmup.py)
- [vllm/models/glm5next/common/kda.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/glm5next/common/kda.py)
- [vllm/models/kimi\_k3/nvidia/kda.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/nvidia/kda.py)
- [vllm/models/kimi\_k3/nvidia/kda\_metadata.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/nvidia/kda_metadata.py)
- [vllm/models/kimi\_k3/nvidia/ops/recoverssm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/nvidia/ops/recoverssm.py)
- [vllm/models/kimi\_k3/nvidia/recoverssm/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/nvidia/recoverssm/__init__.py)
- [vllm/models/kimi\_k3/nvidia/recoverssm/cutedsl/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/nvidia/recoverssm/cutedsl/__init__.py)
- [vllm/models/kimi\_k3/nvidia/specialized\_decode/recoverssm/state.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/nvidia/specialized_decode/recoverssm/state.py)
- [vllm/third\_party/flash\_linear\_attention/ops/fused\_gdn\_prefill\_post\_conv.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/third_party/flash_linear_attention/ops/fused_gdn_prefill_post_conv.py)
- [vllm/third\_party/flash\_linear\_attention/ops/fused\_sigmoid\_gating.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/third_party/flash_linear_attention/ops/fused_sigmoid_gating.py)
- [vllm/third\_party/flash\_linear\_attention/ops/layernorm\_guard.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/third_party/flash_linear_attention/ops/layernorm_guard.py)
- [vllm/v1/attention/backends/gdn\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/gdn_attn.py)
- [vllm/v1/attention/backends/mamba2\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mamba2_attn.py)
- [vllm/v1/attention/backends/mamba\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mamba_attn.py)
- [vllm/v1/worker/gpu/model\_states/mamba\_hybrid.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_states/mamba_hybrid.py)
- [vllm/v1/worker/gpu/model\_states/recoverssm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_states/recoverssm.py)
- [vllm/v1/worker/mamba\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/mamba_utils.py)

## Purpose and Scope

This page covers vLLM's support for state space models (SSMs) and linear/recurrent attention mechanisms, including Mamba-2 mixers, Gated Delta Net (GDN) attention, Kimi Delta Attention (KDA), causal and short convolutions, state checkpointing, and prefix caching optimizations for hybrid recurrent models.

---

## 1. Mamba Mixers & State Space Models Architecture

Mamba and Mamba-2 recurrent mixers process sequence token data via selective state updates and chunk scans. In vLLM, Mamba layers are integrated as custom operations and fused modules under `vllm/model_executor/layers/mamba/`.

Key components include:

- **`Mixer2RMSNormGated`**: Implemented in [vllm/model\_executor/layers/mamba/mamba\_mixer2.py96-98](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/mamba/mamba_mixer2.py#L96-L98) this layer combines RMS normalization with a gating mechanism, supporting tensor-parallel group reductions, all-reduces, or redundant all-gathers depending on the group size configuration [vllm/model\_executor/layers/mamba/mamba\_mixer2.py128-176](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/mamba/mamba_mixer2.py#L128-L176)
- **Chunk Scans and SSD Kernels**: Selective State Space (SSD) combined varlen scans [vllm/model\_executor/layers/mamba/mamba\_mixer2.py47-49](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/mamba/mamba_mixer2.py#L47-L49) and FlashInfer-backed SSD operations [vllm/model\_executor/layers/mamba/mamba\_mixer2.py50-54](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/mamba/mamba_mixer2.py#L50-L54) handle recurrent scan computations across chunk boundaries.

```
![架构图/流程图 1](figures/fig_001.svg)
```

**Sources:**

- `vllm/model_executor/layers/mamba/mamba_mixer2.py` [vllm/model\_executor/layers/mamba/mamba\_mixer2.py1-176](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/mamba/mamba_mixer2.py#L1-L176)

---

## 2. Gated Delta Net (GDN) & Qwen-Next Integration

Gated Delta Net (GDN) provides linear attention capabilities for models such as Qwen3-Next/Qwen3.5 [vllm/model\_executor/layers/mamba/gdn/qwen\_gdn\_linear\_attn.py3](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/mamba/gdn/qwen_gdn_linear_attn.py#L3-L3)

### Backend and Metadata Planning

- **`GDNAttentionBackend`**: Defined in [vllm/v1/attention/backends/gdn\_attn.py131-147](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/gdn_attn.py#L131-L147) this backend flags itself as an SSM (`is_ssm() -> True`) and supports device-CPU query length mismatches.
- **Checkpoint Planning**: FlashInfer's GDN prefill emits internal states at regular intervals. `plan_flashinfer_checkpoints` [vllm/v1/attention/backends/gdn\_attn.py48-92](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/gdn_attn.py#L48-L92) computes checkpoint offsets, cumulative counts, and slot mappings to manage state persistence without violating cache alignment constraints [vllm/v1/attention/backends/gdn\_attn.py43-46](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/gdn_attn.py#L43-L46)
- **`GDNAttentionMetadata`**: Captures prefill/decode token counts, checkpoint specs, and ReplaySSM ring cursors [vllm/v1/attention/backends/gdn\_attn.py150-185](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/gdn_attn.py#L150-L185)

```
![架构图/流程图 2](figures/fig_002.svg)
```

**Sources:**

- `vllm/v1/attention/backends/gdn_attn.py` [vllm/v1/attention/backends/gdn\_attn.py1-185](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/gdn_attn.py#L1-L185)
- `vllm/model_executor/layers/mamba/gdn/qwen_gdn_linear_attn.py` [vllm/model\_executor/layers/mamba/gdn/qwen\_gdn\_linear\_attn.py1-176](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/mamba/gdn/qwen_gdn_linear_attn.py#L1-L176)

---

## 3. KDA (Kimi Delta Attention) & GLM-5Next Integrations

Kimi Delta Attention (KDA) powers models like Kimi-K3 [vllm/models/kimi\_k3/nvidia/kda.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/nvidia/kda.py) and GLM-5Next [vllm/models/glm5next/common/kda.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/glm5next/common/kda.py)

### Specialized Linear Layers & Sharding

- **`_KimiGDNMergedColumnParallelLinear`**: Inherits from `MergedColumnParallelLinear` [vllm/models/kimi\_k3/nvidia/kda.py117-131](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/nvidia/kda.py#L117-L131) multiplying specific replicated output shards by `tp_size` and overriding `tp_rank` to `0` during weight loading.
- **`_Glm5NextMergedColumnParallelLinear`**: Extends K3's parallel sharding design to handle multiple replicated shards (e.g., `f_a`, `g_a`) [vllm/models/glm5next/common/kda.py87-110](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/glm5next/common/kda.py#L87-L110)
- **Prefill Backend Resolution**: `_resolve_kda_prefill_backend` selects between FlashKDA, Triton `chunk_kda_with_fused_gate`, and FlashInfer CuTe DSL kernels based on hardware capability and configuration [vllm/models/glm5next/common/kda.py160-183](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/glm5next/common/kda.py#L160-L183)

```
![架构图/流程图 3](figures/fig_003.svg)
```

**Sources:**

- `vllm/models/kimi_k3/nvidia/kda.py` [vllm/models/kimi\_k3/nvidia/kda.py1-193](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/nvidia/kda.py#L1-L193)
- `vllm/models/glm5next/common/kda.py` [vllm/models/glm5next/common/kda.py1-183](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/glm5next/common/kda.py#L1-L183)

---

## 4. Short Convolutions & Causal Conv1D Operations

Recurrent and linear attention layers frequently rely on local short convolutions to mix temporal token features prior to recurrent state scanning.

- Causal convolution operations (`causal_conv1d_fn`, `causal_conv1d_update`) are implemented in `vllm/model_executor/layers/mamba/ops/causal_conv1d.py` and utilized across Mamba, GDN, and KDA models.
- Planar short convolution metadata builders [vllm/v1/attention/backends/short\_conv\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/short_conv_attn.py) support localized sequence dependencies and integration with hybrid model execution contexts.

**Sources:**

- `vllm/model_executor/layers/mamba/gdn/qwen_gdn_linear_attn.py` [vllm/model\_executor/layers/mamba/gdn/qwen\_gdn\_linear\_attn.py53-56](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/mamba/gdn/qwen_gdn_linear_attn.py#L53-L56)
- `vllm/v1/worker/gpu/model_states/mamba_hybrid.py` [vllm/v1/worker/gpu/model\_states/mamba\_hybrid.py20-23](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_states/mamba_hybrid.py#L20-L23)

---

## 5. State Checkpointing, Prefix Caching, and Recurrent Model States

Managing recurrent hidden states alongside vLLM's KV cache requires specialized stateful model runner states and block mapping structures.

### `MambaHybridModelState`

Defined in [vllm/v1/worker/gpu/model\_states/mamba\_hybrid.py77-87](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_states/mamba_hybrid.py#L77-L87) `MambaHybridModelState` manages model states for hybrid attention and linear-attention architectures:

- **Prefix Caching Integration**: When `enable_prefix_caching` is active [vllm/v1/worker/gpu/model\_states/mamba\_hybrid.py97](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_states/mamba_hybrid.py#L97-L97) state block boundaries are tracked via GPU-resident state index tensors (`_mamba_state_idx_gpu`) and source columns (`_mamba_src_col_gpu`) [vllm/v1/worker/gpu/model\_states/mamba\_hybrid.py115-123](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_states/mamba_hybrid.py#L115-L123)
- **Request Addition**: `add_request()` resets speculative acceptance tracking and seeds the running state block index from precomputed/resumed positions (`num_computed_tokens`) [vllm/v1/worker/gpu/model\_states/mamba\_hybrid.py125-139](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_states/mamba_hybrid.py#L125-L139)

```
![架构图/流程图 4](figures/fig_004.svg)
```

**Sources:**

- `vllm/v1/worker/gpu/model_states/mamba_hybrid.py` [vllm/v1/worker/gpu/model\_states/mamba\_hybrid.py1-156](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_states/mamba_hybrid.py#L1-L156)
- `tests/v1/e2e/general/test_mamba_prefix_cache.py` [tests/v1/e2e/general/test\_mamba\_prefix\_cache.py1-159](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/e2e/general/test_mamba_prefix_cache.py#L1-L159)
