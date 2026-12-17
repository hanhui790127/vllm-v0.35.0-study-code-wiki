# Pooling, Embedding and Speech Endpoints

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/8.4-pooling-embedding-and-speech-endpoints
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Pooling, Embedding and Speech Endpoints

Relevant source files

- [docs/contributing/model/transcription.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/contributing/model/transcription.md?plain=1)
- [docs/design/fused\_moe\_modular\_kernel.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/fused_moe_modular_kernel.md?plain=1)
- [docs/features/multimodal\_inputs.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/multimodal_inputs.md?plain=1)
- [docs/models/pooling\_models/README.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/models/pooling_models/README.md?plain=1)
- [docs/models/pooling\_models/scoring.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/models/pooling_models/scoring.md?plain=1)
- [docs/models/pooling\_models/specific\_models.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/models/pooling_models/specific_models.md?plain=1)
- [docs/models/pooling\_models/token\_embed.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/models/pooling_models/token_embed.md?plain=1)
- [examples/pooling/token\_embed/jina\_reranker\_v3\_online.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/pooling/token_embed/jina_reranker_v3_online.py)
- [examples/pooling/token\_embed/late\_chunking\_retrieval\_online.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/pooling/token_embed/late_chunking_retrieval_online.py)
- [tests/entrypoints/multimodal/openai/chat\_completion/test\_chat\_completion\_with\_image\_embeds.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/multimodal/openai/chat_completion/test_chat_completion_with_image_embeds.py)
- [tests/entrypoints/multimodal/openai/chat\_completion/test\_vision.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/multimodal/openai/chat_completion/test_vision.py)
- [tests/entrypoints/pooling/basic/test\_encode.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/pooling/basic/test_encode.py)
- [tests/entrypoints/pooling/basic/test\_truncation.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/pooling/basic/test_truncation.py)
- [tests/entrypoints/pooling/embed/test\_io\_processor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/pooling/embed/test_io_processor.py)
- [tests/entrypoints/pooling/embed/test\_offline.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/pooling/embed/test_offline.py)
- [tests/entrypoints/pooling/embed/test\_online.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/pooling/embed/test_online.py)
- [tests/entrypoints/pooling/embed/test\_online\_long\_text.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/pooling/embed/test_online_long_text.py)
- [tests/entrypoints/pooling/embed/test\_protocol.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/pooling/embed/test_protocol.py)
- [tests/entrypoints/pooling/scoring/test\_bi\_encoder\_offline.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/pooling/scoring/test_bi_encoder_offline.py)
- [tests/entrypoints/pooling/scoring/test\_bi\_encoder\_online.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/pooling/scoring/test_bi_encoder_online.py)
- [tests/entrypoints/pooling/scoring/test\_cross\_encoder\_correctness\_mteb.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/pooling/scoring/test_cross_encoder_correctness_mteb.py)
- [tests/entrypoints/pooling/scoring/test\_cross\_encoder\_offline.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/pooling/scoring/test_cross_encoder_offline.py)
- [tests/entrypoints/pooling/scoring/test\_cross\_encoder\_online.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/pooling/scoring/test_cross_encoder_online.py)
- [tests/entrypoints/pooling/scoring/test\_cross\_encoder\_online\_vision.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/pooling/scoring/test_cross_encoder_online_vision.py)
- [tests/entrypoints/pooling/scoring/test\_io\_processor\_unit.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/pooling/scoring/test_io_processor_unit.py)
- [tests/entrypoints/pooling/scoring/test\_jina\_ranking\_io\_processor\_unit.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/pooling/scoring/test_jina_ranking_io_processor_unit.py)
- [tests/entrypoints/pooling/scoring/test\_late\_interaction\_offline.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/pooling/scoring/test_late_interaction_offline.py)
- [tests/entrypoints/pooling/scoring/test\_late\_interaction\_offline\_vision.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/pooling/scoring/test_late_interaction_offline_vision.py)
- [tests/entrypoints/pooling/scoring/test\_late\_interaction\_serving.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/pooling/scoring/test_late_interaction_serving.py)
- [tests/entrypoints/pooling/scoring/test\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/pooling/scoring/test_utils.py)
- [tests/entrypoints/pooling/scoring/util.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/pooling/scoring/util.py)
- [tests/entrypoints/pooling/test\_factories.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/pooling/test_factories.py)
- [tests/entrypoints/pooling/test\_io\_processor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/pooling/test_io_processor.py)
- [tests/entrypoints/pooling/token\_embed/test\_online.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/pooling/token_embed/test_online.py)
- [tests/entrypoints/serve/lora/test\_serving\_models.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/serve/lora/test_serving_models.py)
- [tests/entrypoints/serve/utils/test\_request\_logger.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/serve/utils/test_request_logger.py)
- [tests/entrypoints/speech\_to\_text/realtime/test\_realtime\_validation.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/speech_to_text/realtime/test_realtime_validation.py)
- [tests/entrypoints/speech\_to\_text/test\_speech\_to\_text\_cancellation.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/speech_to_text/test_speech_to_text_cancellation.py)
- [tests/entrypoints/speech\_to\_text/transcription/test\_chunk\_timestamp\_offset.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/speech_to_text/transcription/test_chunk_timestamp_offset.py)
- [tests/entrypoints/speech\_to\_text/transcription/test\_transcription\_inter\_chunk\_spacing.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/speech_to_text/transcription/test_transcription_inter_chunk_spacing.py)
- [tests/entrypoints/speech\_to\_text/transcription/test\_transcription\_validation\_whisper.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/speech_to_text/transcription/test_transcription_validation_whisper.py)
- [tests/models/language/pooling/test\_jina\_reranker\_v3.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/language/pooling/test_jina_reranker_v3.py)
- [tests/models/multimodal/pooling/test\_colqwen3.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/pooling/test_colqwen3.py)
- [tests/models/multimodal/pooling/test\_colultravbert.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/pooling/test_colultravbert.py)
- [tests/multimodal/media/test\_audio.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/multimodal/media/test_audio.py)
- [tests/multimodal/media/test\_image.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/multimodal/media/test_image.py)
- [tests/multimodal/media/test\_video.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/multimodal/media/test_video.py)
- [tests/multimodal/test\_gpu\_ipc\_memory.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/multimodal/test_gpu_ipc_memory.py)
- [tests/multimodal/test\_image.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/multimodal/test_image.py)
- [tests/multimodal/test\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/multimodal/test_utils.py)
- [tests/multimodal/test\_video.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/multimodal/test_video.py)
- [tests/multimodal/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/multimodal/utils.py)
- [tests/plugins\_tests/test\_oot\_registration\_offline.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/plugins_tests/test_oot_registration_offline.py)
- [tests/renderers/test\_prompt\_embeds\_payload\_validation.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/renderers/test_prompt_embeds_payload_validation.py)
- [tests/renderers/test\_sparse\_tensor\_concurrent\_race.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/renderers/test_sparse_tensor_concurrent_race.py)
- [tests/renderers/test\_sparse\_tensor\_validation.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/renderers/test_sparse_tensor_validation.py)
- [tests/v1/core/test\_kv\_sharing.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/core/test_kv_sharing.py)
- [vllm/config/pooler.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/config/pooler.py)
- [vllm/entrypoints/openai/models/serving.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/openai/models/serving.py)
- [vllm/entrypoints/pooling/base/io\_processor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/pooling/base/io_processor.py)
- [vllm/entrypoints/pooling/base/protocol.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/pooling/base/protocol.py)
- [vllm/entrypoints/pooling/base/serving.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/pooling/base/serving.py)
- [vllm/entrypoints/pooling/embed/io\_processor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/pooling/embed/io_processor.py)
- [vllm/entrypoints/pooling/embed/protocol.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/pooling/embed/protocol.py)
- [vllm/entrypoints/pooling/factories.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/pooling/factories.py)
- [vllm/entrypoints/pooling/offline.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/pooling/offline.py)
- [vllm/entrypoints/pooling/pooling/io\_processor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/pooling/pooling/io_processor.py)
- [vllm/entrypoints/pooling/pooling/protocol.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/pooling/pooling/protocol.py)
- [vllm/entrypoints/pooling/scoring/io\_processor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/pooling/scoring/io_processor.py)
- [vllm/entrypoints/pooling/scoring/protocol.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/pooling/scoring/protocol.py)
- [vllm/entrypoints/pooling/scoring/serving.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/pooling/scoring/serving.py)
- [vllm/entrypoints/pooling/scoring/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/pooling/scoring/utils.py)
- [vllm/entrypoints/pooling/types.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/pooling/types.py)
- [vllm/entrypoints/serve/engine/serving.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/serve/engine/serving.py)
- [vllm/entrypoints/serve/utils/request\_logger.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/serve/utils/request_logger.py)
- [vllm/entrypoints/speech\_to\_text/base/serving.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/speech_to_text/base/serving.py)
- [vllm/model\_executor/models/bert\_with\_rope.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/bert_with_rope.py)
- [vllm/model\_executor/models/colultravbert.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/colultravbert.py)
- [vllm/models/minimax\_m3/common/mm\_preprocess.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/minimax_m3/common/mm_preprocess.py)
- [vllm/multimodal/gpu\_ipc\_memory.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/gpu_ipc_memory.py)
- [vllm/multimodal/image.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/image.py)
- [vllm/multimodal/inputs.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/inputs.py)
- [vllm/multimodal/media/audio.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/media/audio.py)
- [vllm/multimodal/media/image.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/media/image.py)
- [vllm/multimodal/media/video.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/media/video.py)
- [vllm/multimodal/video.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/video.py)
- [vllm/multimodal/video\_decoders/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/video_decoders/__init__.py)
- [vllm/multimodal/video\_decoders/base.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/video_decoders/base.py)
- [vllm/multimodal/video\_decoders/deepstream.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/video_decoders/deepstream.py)
- [vllm/multimodal/video\_decoders/opencv.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/video_decoders/opencv.py)
- [vllm/multimodal/video\_decoders/pynvvideocodec.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/video_decoders/pynvvideocodec.py)
- [vllm/multimodal/video\_decoders/torchcodec.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/video_decoders/torchcodec.py)
- [vllm/renderers/embed\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/renderers/embed_utils.py)
- [vllm/transformers\_utils/configs/colultravbert.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/transformers_utils/configs/colultravbert.py)
- [vllm/utils/sparse\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/utils/sparse_utils.py)

This page details the implementation of non-generative serving paths in vLLM v0.35.0, focusing on pooling, text embedding, scoring/reranking, and speech-to-text (ASR/translation) endpoints. It covers the IO processor abstractions, tokenization and batching pipelines, plugin registries, and audio preprocessing mechanisms that adapt raw requests into engine inputs.

---

## 1. Pooling and Embedding IO Processors Architecture

The vLLM pooling and embedding serving layer separates HTTP request parsing from model execution through the `PoolingIOProcessor` base class and its specialized subclasses [vllm/entrypoints/pooling/base/io\_processor.py43-48](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/pooling/base/io_processor.py#L43-L48)

### Core Classes and Request Lifecycle

- `PoolingIOProcessor`: Base class handling chat and completion style input parsing, tokenization parameters setup, and threadpool-backed asynchronous request rendering [vllm/entrypoints/pooling/base/io\_processor.py43-78](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/pooling/base/io_processor.py#L43-L78)
- `EmbedIOProcessor`: Specialized subclass for embedding generation [vllm/entrypoints/pooling/embed/io\_processor.py73-77](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/pooling/embed/io_processor.py#L73-L77) It manages chunked processing for long texts [vllm/entrypoints/pooling/embed/io\_processor.py81-126](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/pooling/embed/io_processor.py#L81-L126) task instruction retrieval from Hugging Face or Sentence-Transformers configs [vllm/entrypoints/pooling/embed/io\_processor.py83-91](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/pooling/embed/io_processor.py#L83-L91) and Cohere-compatible request formats [vllm/entrypoints/pooling/embed/io\_processor.py96-111](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/pooling/embed/io_processor.py#L96-L111)

Sources: `vllm/entrypoints/pooling/base/io_processor.py:43-85](), [vllm/entrypoints/pooling/embed/io_processor.py:73-127]()`

---

## 2. Scoring, Classification and Rerank IO Processors

Scoring tasks (cross-encoders, late-interaction, and bi-encoders) are handled by `ScoringIOProcessor` [vllm/entrypoints/pooling/scoring/io\_processor.py109-118](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/pooling/scoring/io_processor.py#L109-L118) and its variants. It processes paired inputs such as queries and documents to compute similarity scores, MaxSim operations, or classification logits.

### Scoring Modes and Token Mapping

- **Cross-Encoder / Reranker**: Evaluates prompt pairs using sequence classification models. It supports special token constraints and truncation side configurations [vllm/entrypoints/pooling/scoring/io\_processor.py70-106](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/pooling/scoring/io_processor.py#L70-L106)
- **Late-Interaction**: Computes token-level embedding similarity (e.g., MaxSim) via token-embed pooling tasks [vllm/entrypoints/pooling/scoring/io\_processor.py56](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/pooling/scoring/io_processor.py#L56-L56)
- **Bi-Encoder**: Independently embeds queries and documents, combining them via cosine similarity [vllm/entrypoints/pooling/scoring/io\_processor.py17-18](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/pooling/scoring/io_processor.py#L17-L18)

Sources: `vllm/entrypoints/pooling/scoring/io_processor.py:70-123](), [tests/entrypoints/pooling/scoring/test_io_processor_unit.py:11-40]()`

---

## 3. Speech-to-Text and Audio Endpoints

Speech-to-text features (transcription and translation) are managed by `SpeechToTextBaseServing` [vllm/entrypoints/speech\_to\_text/base/serving.py93-96](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/speech_to_text/base/serving.py#L93-L96) which coordinates audio decoding, duration validation, resample methods, and streaming post-processors.

### Audio Pipeline and Execution

Audio data is decoded via a dedicated preprocessing thread pool [vllm/entrypoints/speech\_to\_text/base/serving.py144-154](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/speech_to_text/base/serving.py#L144-L154) using backends like PyAV, soundfile, or torchcodec [vllm/multimodal/media/audio.py68](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/media/audio.py#L68-L68) to protect against decompression bombs and validate duration/byte limits [vllm/entrypoints/speech\_to\_text/base/serving.py126-127](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/speech_to_text/base/serving.py#L126-L127)

Sources: `vllm/entrypoints/speech_to_text/base/serving.py:126-176](), [vllm/multimodal/media/audio.py:65-118]()`

---

## 4. Plugin IO Processors and Modality Extensibility

vLLM provides extensible registry patterns for video, audio, and image loaders, allowing custom backends or processor bindings to be injected dynamically.

### Video Loader Registry

The `VideoLoaderRegistry` handles dynamic loading and capability mapping for video processors and backend codecs [vllm/multimodal/video.py44-99](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/video.py#L44-L99) (e.g., `opencv`, `torchcodec`, `pynvvideocodec`, `deepstream`).

Sources: `vllm/multimodal/video.py:44-105](), [vllm/multimodal/media/video.py:42-132]()`
