# Model States and Encoder Runner

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/3.4-model-states-and-encoder-runner
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Model States and Encoder Runner

Relevant source files

- [docs/design/cuda\_graphs\_multimodal.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/cuda_graphs_multimodal.md?plain=1)
- [docs/usage/troubleshooting.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/usage/troubleshooting.md?plain=1)
- [examples/generate/multimodal/vision\_language\_offline.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/generate/multimodal/vision_language_offline.py)
- [tests/distributed/test\_deepseek\_v41\_multimodal\_pcp.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_deepseek_v41_multimodal_pcp.py)
- [tests/kernels/attention/test\_minimax\_m3\_varlen\_cudagraph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_minimax_m3_varlen_cudagraph.py)
- [tests/kernels/attention/test\_pack\_unpack\_triton.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_pack_unpack_triton.py)
- [tests/kernels/core/test\_fused\_embed\_norm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/core/test_fused_embed_norm.py)
- [tests/kernels/core/test\_vit\_bilinear\_pos\_embed.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/core/test_vit_bilinear_pos_embed.py)
- [tests/kernels/mamba/test\_memcpy\_u64\_tiled.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/mamba/test_memcpy_u64_tiled.py)
- [tests/kernels/mamba/test\_precopy\_mamba\_align.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/mamba/test_precopy_mamba_align.py)
- [tests/kernels/mamba/test\_ssu\_dispatch.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/mamba/test_ssu_dispatch.py)
- [tests/model\_executor/test\_replayssm\_warmup.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/test_replayssm_warmup.py)
- [tests/models/inkling/test\_sconv\_metadata.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/inkling/test_sconv_metadata.py)
- [tests/models/kimi\_k3/nvidia/specialized\_decode/test\_recoverssm\_state.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/kimi_k3/nvidia/specialized_decode/test_recoverssm_state.py)
- [tests/models/kimi\_k3/test\_recoverssm\_kernels.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/kimi_k3/test_recoverssm_kernels.py)
- [tests/models/multimodal/generation/test\_gemma\_ragged\_audio.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/generation/test_gemma_ragged_audio.py)
- [tests/models/multimodal/generation/test\_vit\_cudagraph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/generation/test_vit_cudagraph.py)
- [tests/models/multimodal/processing/test\_gemma4.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/processing/test_gemma4.py)
- [tests/models/multimodal/processing/test\_gemma4\_unified.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/processing/test_gemma4_unified.py)
- [tests/models/multimodal/processing/test\_video\_budget.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/processing/test_video_budget.py)
- [tests/v1/attention/test\_replayssm\_metadata\_builder.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_replayssm_metadata_builder.py)
- [tests/v1/attention/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/utils.py)
- [tests/v1/cudagraph/test\_encoder\_cudagraph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/cudagraph/test_encoder_cudagraph.py)
- [tests/v1/cudagraph/test\_encoder\_only\_full\_cudagraph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/cudagraph/test_encoder_only_full_cudagraph.py)
- [tests/v1/e2e/general/test\_mamba\_prefix\_cache.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/e2e/general/test_mamba_prefix_cache.py)
- [tests/v1/e2e/test\_replayssm\_decode.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/e2e/test_replayssm_decode.py)
- [tests/v1/worker/test\_encoder\_runner.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_encoder_runner.py)
- [tests/v1/worker/test\_mamba\_hybrid\_model\_state.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_mamba_hybrid_model_state.py)
- [tests/v1/worker/test\_mamba\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_mamba_utils.py)
- [vllm/model\_executor/layers/fused\_embed\_norm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_embed_norm.py)
- [vllm/model\_executor/layers/mamba/mamba\_mixer2.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/mamba/mamba_mixer2.py)
- [vllm/model\_executor/layers/mamba/mamba\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/mamba/mamba_utils.py)
- [vllm/model\_executor/layers/mamba/ops/ssu\_dispatch.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/mamba/ops/ssu_dispatch.py)
- [vllm/model\_executor/layers/mamba/short\_conv.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/mamba/short_conv.py)
- [vllm/model\_executor/models/diffusion\_gemma.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/diffusion_gemma.py)
- [vllm/model\_executor/models/dots\_ocr.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/dots_ocr.py)
- [vllm/model\_executor/models/embedding\_gemma2.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/embedding_gemma2.py)
- [vllm/model\_executor/models/ernie45\_vl.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/ernie45_vl.py)
- [vllm/model\_executor/models/gemma3\_mm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/gemma3_mm.py)
- [vllm/model\_executor/models/gemma3n\_mm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/gemma3n_mm.py)
- [vllm/model\_executor/models/gemma4\_mm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/gemma4_mm.py)
- [vllm/model\_executor/models/gemma4\_unified.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/gemma4_unified.py)
- [vllm/model\_executor/models/glm4\_1v.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/glm4_1v.py)
- [vllm/model\_executor/models/interfaces.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/interfaces.py)
- [vllm/model\_executor/models/qwen2\_5\_vl.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/qwen2_5_vl.py)
- [vllm/model\_executor/models/qwen2\_vl.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/qwen2_vl.py)
- [vllm/model\_executor/models/qwen3\_vl.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/qwen3_vl.py)
- [vllm/model\_executor/models/step3\_vl.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/step3_vl.py)
- [vllm/model\_executor/warmup/replayssm\_warmup.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/warmup/replayssm_warmup.py)
- [vllm/models/kimi\_k3/nvidia/ops/recoverssm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/nvidia/ops/recoverssm.py)
- [vllm/models/kimi\_k3/nvidia/recoverssm/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/nvidia/recoverssm/__init__.py)
- [vllm/models/kimi\_k3/nvidia/recoverssm/cutedsl/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/nvidia/recoverssm/cutedsl/__init__.py)
- [vllm/models/kimi\_k3/nvidia/specialized\_decode/recoverssm/state.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/kimi_k3/nvidia/specialized_decode/recoverssm/state.py)
- [vllm/v1/attention/backends/mamba2\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mamba2_attn.py)
- [vllm/v1/attention/backends/mamba\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mamba_attn.py)
- [vllm/v1/worker/encoder\_cudagraph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/encoder_cudagraph.py)
- [vllm/v1/worker/encoder\_cudagraph\_defs.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/encoder_cudagraph_defs.py)
- [vllm/v1/worker/gpu/mm/encoder\_runner.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/mm/encoder_runner.py)
- [vllm/v1/worker/gpu/model\_states/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_states/__init__.py)
- [vllm/v1/worker/gpu/model\_states/default.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_states/default.py)
- [vllm/v1/worker/gpu/model\_states/encoder\_decoder.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_states/encoder_decoder.py)
- [vllm/v1/worker/gpu/model\_states/encoder\_only.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_states/encoder_only.py)
- [vllm/v1/worker/gpu/model\_states/interface.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_states/interface.py)
- [vllm/v1/worker/gpu/model\_states/mamba\_hybrid.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_states/mamba_hybrid.py)
- [vllm/v1/worker/gpu/model\_states/recoverssm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_states/recoverssm.py)
- [vllm/v1/worker/mamba\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/mamba_utils.py)

This page documents the architecture of model states (`model_states`) and the multimodal encoder execution subsystem (`EncoderRunner` and `EncoderCudaGraphManager`) in vLLM's V1 engine. These subsystems manage request lifecycles, coordinate transformer and stateful recurrence (e.g., Mamba/hybrid models), handle multimodal token embedding extraction, and execute vision/audio encoders using budget-based CUDA graphs.

---

## 1. Model States Architecture (`model_states`)

The `ModelState` interface abstracts execution state management across different model families (causal language models, encoder-decoder models, encoder-only embedding models, and hybrid Mamba/linear attention models). It handles token positioning, M-RoPE calculation, multimodal feature pruning, and recurrent state transitions.

The base interface is defined in `vllm/v1/worker/gpu/model_states/interface.py` [vllm/v1/worker/gpu/model\_states/interface.py1-50](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_states/interface.py#L1-L50) and specialized subclasses handle architectural variations:

- **`DefaultModelState`**: Manages standard causal models, supporting M-RoPE positions, prompt embeddings (`PromptEmbedsState`), and bidirectional multimodal prefix ranges (`vllm/v1/worker/gpu/model_states/default.py`) [vllm/v1/worker/gpu/model\_states/default.py33-85](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_states/default.py#L33-L85)
- **`EncoderDecoderModelState`**: Coordinates separate encoder and decoder execution paths (`vllm/v1/worker/gpu/model_states/encoder_decoder.py`) [vllm/v1/worker/gpu/model\_states/encoder\_decoder.py1-30](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_states/encoder_decoder.py#L1-L30)
- **`EncoderOnlyModelState`**: Tailored for embedding and pooling tasks where only the encoder pass is executed (`vllm/v1/worker/gpu/model_states/encoder_only.py`) [vllm/v1/worker/gpu/model\_states/encoder\_only.py1-30](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_states/encoder_only.py#L1-L30)
- **`MambaHybridModelState`**: Extends `DefaultModelState` to support stateful recurrence, Mamba-2 blocks, Gated Delta Networks (GDN), short convolutions, speculative acceptance tracking, and prefix caching state copy routines (`vllm/v1/worker/gpu/model_states/mamba_hybrid.py`) [vllm/v1/worker/gpu/model\_states/mamba\_hybrid.py77-125](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_states/mamba_hybrid.py#L77-L125)

```
![架构图/流程图 1](figures/fig_001.svg)
```

### Sources

- `vllm/v1/worker/gpu/model_states/interface.py`: [1-50](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/1-50)
- `vllm/v1/worker/gpu/model_states/default.py`: [33-85](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/33-85)
- `vllm/v1/worker/gpu/model_states/mamba_hybrid.py`: [77-125](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/77-125)

---

## 2. Multimodal Encoder Runner

Multimodal models (such as Vision-Language Models and audio encoders) require processing raw media inputs into patch or token embeddings before feeding them to the language model backbone. The multimodal encoder runner coordinates this pipeline.

In the V1 architecture, encoder execution is separated from the decoder loop. The encoder runner manages `EncoderCache` allocations, dispatches inputs to modality-specific towers (e.g., Vision Transformers, audio feature extractors), and interacts with the model's embedding merger.

```
![架构图/流程图 2](figures/fig_002.svg)
```

### Sources

- `vllm/v1/worker/gpu/mm/encoder_runner.py`: [1-100](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/1-100)
- `vllm/v1/worker/gpu/model_states/default.py`: [151-167](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/151-167)

---

## 3. Encoder CUDA Graphs

Vision encoder inference incurs significant host-side kernel launch overhead, especially for small batch sizes or dynamic tiling setups (e.g., global vs. local patch paths in DeepSeek-OCR). To mitigate this, vLLM supports capturing the encoder forward pass independently as CUDA Graphs via `EncoderCudaGraphManager` [docs/design/cuda\_graphs\_multimodal.md1-68](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/cuda_graphs_multimodal.md?plain=1#L1-L68)

### Budget-Based Capture and Replay Strategy

1. **Token Budgets**: Multiple CUDA graphs are pre-captured at fixed token budget levels (e.g., `[2048, 4096, 8192, 13824]`) during model initialization [docs/design/cuda\_graphs\_multimodal.md65-80](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/cuda_graphs_multimodal.md?plain=1#L65-L80)
2. **`BudgetGraphMetadata`**: Each budget level maintains a captured `torch.cuda.CUDAGraph`, along with pre-allocated input tensors (pixel values, sequence metadata) and output hidden state buffers [docs/design/cuda\_graphs\_multimodal.md78-87](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/cuda_graphs_multimodal.md?plain=1#L78-L87)
3. **Dispatch & Fallback**: At runtime, `EncoderCudaGraphManager` inspects input item dimensions, matches them to the smallest sufficient token budget graph, copies input tensors into the graph's static buffers, and replays the graph. If an item exceeds the maximum captured budget, it falls back to eager execution [vllm/v1/worker/encoder\_cudagraph.py1-120](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/encoder_cudagraph.py#L1-L120)

```
![架构图/流程图 3](figures/fig_003.svg)
```

### Sources

- `vllm/v1/worker/encoder_cudagraph.py`: [1-150](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/1-150)
- `vllm/v1/worker/encoder_cudagraph_defs.py`: [1-60](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/1-60)
- `docs/design/cuda_graphs_multimodal.md`: [1-87](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/1-87)
