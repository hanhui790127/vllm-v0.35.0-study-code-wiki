# Multimodal Models and Processing

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/6.4-multimodal-models-and-processing
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Multimodal Models and Processing

Relevant source files

- [docs/contributing/model/transcription.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/contributing/model/transcription.md?plain=1)
- [docs/design/cuda\_graphs\_multimodal.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/cuda_graphs_multimodal.md?plain=1)
- [docs/features/multimodal\_inputs.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/multimodal_inputs.md?plain=1)
- [docs/usage/troubleshooting.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/usage/troubleshooting.md?plain=1)
- [examples/disaggregated/disaggregated\_encoder/README.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/disaggregated/disaggregated_encoder/README.md?plain=1)
- [examples/disaggregated/disaggregated\_encoder/disagg\_epd\_proxy.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/disaggregated/disaggregated_encoder/disagg_epd_proxy.py)
- [examples/generate/multimodal/vision\_language\_multi\_image\_offline.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/generate/multimodal/vision_language_multi_image_offline.py)
- [examples/generate/multimodal/vision\_language\_offline.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/generate/multimodal/vision_language_offline.py)
- [tests/distributed/test\_deepseek\_v41\_multimodal\_pcp.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_deepseek_v41_multimodal_pcp.py)
- [tests/entrypoints/multimodal/openai/chat\_completion/test\_chat\_completion\_with\_image\_embeds.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/multimodal/openai/chat_completion/test_chat_completion_with_image_embeds.py)
- [tests/entrypoints/multimodal/openai/chat\_completion/test\_vision.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/multimodal/openai/chat_completion/test_vision.py)
- [tests/entrypoints/scale\_out/ec\_integration/README.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/scale_out/ec_integration/README.md?plain=1)
- [tests/entrypoints/scale\_out/ec\_integration/run\_scale\_out\_ec\_e2e\_test.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/scale_out/ec_integration/run_scale_out_ec_e2e_test.sh)
- [tests/entrypoints/speech\_to\_text/realtime/test\_realtime\_validation.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/speech_to_text/realtime/test_realtime_validation.py)
- [tests/entrypoints/speech\_to\_text/test\_speech\_to\_text\_cancellation.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/speech_to_text/test_speech_to_text_cancellation.py)
- [tests/entrypoints/speech\_to\_text/transcription/test\_chunk\_timestamp\_offset.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/speech_to_text/transcription/test_chunk_timestamp_offset.py)
- [tests/entrypoints/speech\_to\_text/transcription/test\_transcription\_inter\_chunk\_spacing.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/speech_to_text/transcription/test_transcription_inter_chunk_spacing.py)
- [tests/entrypoints/speech\_to\_text/transcription/test\_transcription\_validation\_whisper.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/speech_to_text/transcription/test_transcription_validation_whisper.py)
- [tests/kernels/attention/test\_flashinfer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_flashinfer.py)
- [tests/model\_executor/test\_minicpmv.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/test_minicpmv.py)
- [tests/model\_executor/test\_qwen3\_omni.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/test_qwen3_omni.py)
- [tests/model\_executor/test\_qwen3\_omni\_mrope.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/test_qwen3_omni_mrope.py)
- [tests/models/glm5next/test\_epd\_metadata.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/glm5next/test_epd_metadata.py)
- [tests/models/multimodal/generation/test\_gemma\_ragged\_audio.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/generation/test_gemma_ragged_audio.py)
- [tests/models/multimodal/generation/test\_unlimited\_ocr.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/generation/test_unlimited_ocr.py)
- [tests/models/multimodal/generation/test\_vit\_cudagraph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/generation/test_vit_cudagraph.py)
- [tests/models/multimodal/generation\_ppl\_test/test\_glm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/generation_ppl_test/test_glm.py)
- [tests/models/multimodal/pooling/test\_clef\_omni.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/pooling/test_clef_omni.py)
- [tests/models/multimodal/processing/test\_audio\_in\_video.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/processing/test_audio_in_video.py)
- [tests/models/multimodal/processing/test\_cosmos3\_edge.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/processing/test_cosmos3_edge.py)
- [tests/models/multimodal/processing/test\_deepseek\_ocr.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/processing/test_deepseek_ocr.py)
- [tests/models/multimodal/processing/test\_gemma4.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/processing/test_gemma4.py)
- [tests/models/multimodal/processing/test\_gemma4\_unified.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/processing/test_gemma4_unified.py)
- [tests/models/multimodal/processing/test\_glm5next.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/processing/test_glm5next.py)
- [tests/models/multimodal/processing/test\_hy\_v4.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/processing/test_hy_v4.py)
- [tests/models/multimodal/processing/test\_minicpm\_ocr.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/processing/test_minicpm_ocr.py)
- [tests/models/multimodal/processing/test\_minicpmv.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/processing/test_minicpmv.py)
- [tests/models/multimodal/processing/test\_phi3v.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/processing/test_phi3v.py)
- [tests/models/multimodal/processing/test\_qwen2\_5\_omni\_embed.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/processing/test_qwen2_5_omni_embed.py)
- [tests/models/multimodal/processing/test\_qwen2\_vl.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/processing/test_qwen2_vl.py)
- [tests/models/multimodal/processing/test\_qwen3\_asr.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/processing/test_qwen3_asr.py)
- [tests/models/multimodal/processing/test\_qwen3\_omni.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/processing/test_qwen3_omni.py)
- [tests/models/multimodal/processing/test\_qwen3\_vl.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/processing/test_qwen3_vl.py)
- [tests/models/multimodal/processing/test\_unlimited\_ocr.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/processing/test_unlimited_ocr.py)
- [tests/models/multimodal/processing/test\_video\_budget.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/processing/test_video_budget.py)
- [tests/models/multimodal/test\_mapping.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/test_mapping.py)
- [tests/multimodal/media/test\_audio.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/multimodal/media/test_audio.py)
- [tests/multimodal/media/test\_image.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/multimodal/media/test_image.py)
- [tests/multimodal/media/test\_video.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/multimodal/media/test_video.py)
- [tests/multimodal/test\_gpu\_ipc\_memory.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/multimodal/test_gpu_ipc_memory.py)
- [tests/multimodal/test\_image.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/multimodal/test_image.py)
- [tests/multimodal/test\_processing.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/multimodal/test_processing.py)
- [tests/multimodal/test\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/multimodal/test_utils.py)
- [tests/multimodal/test\_video.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/multimodal/test_video.py)
- [tests/multimodal/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/multimodal/utils.py)
- [tests/renderers/test\_prompt\_embeds\_payload\_validation.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/renderers/test_prompt_embeds_payload_validation.py)
- [tests/renderers/test\_sparse\_tensor\_concurrent\_race.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/renderers/test_sparse_tensor_concurrent_race.py)
- [tests/renderers/test\_sparse\_tensor\_validation.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/renderers/test_sparse_tensor_validation.py)
- [tests/v1/attention/test\_unlimited\_ocr2.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_unlimited_ocr2.py)
- [tests/v1/cudagraph/test\_encoder\_cudagraph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/cudagraph/test_encoder_cudagraph.py)
- [tests/v1/cudagraph/test\_encoder\_only\_full\_cudagraph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/cudagraph/test_encoder_only_full_cudagraph.py)
- [tests/v1/ec\_connector/unit/test\_ec\_example\_connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/ec_connector/unit/test_ec_example_connector.py)
- [tests/v1/ec\_connector/unit/test\_epd\_proxy.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/ec_connector/unit/test_epd_proxy.py)
- [tests/v1/ec\_connector/unit/test\_epd\_proxy\_retry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/ec_connector/unit/test_epd_proxy_retry.py)
- [tests/v1/ec\_connector/unit/test\_epd\_proxy\_round\_robin.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/ec_connector/unit/test_epd_proxy_round_robin.py)
- [tests/v1/ec\_connector/unit/test\_scheduler\_nixl\_producer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/ec_connector/unit/test_scheduler_nixl_producer.py)
- [tests/v1/worker/test\_encoder\_runner.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_encoder_runner.py)
- [vllm/distributed/ec\_transfer/ec\_connector/cpu/protocol.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/ec_transfer/ec_connector/cpu/protocol.py)
- [vllm/distributed/ec\_transfer/ec\_connector/example\_connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/ec_transfer/ec_connector/example_connector.py)
- [vllm/distributed/ec\_transfer/ec\_connector/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/ec_transfer/ec_connector/utils.py)
- [vllm/entrypoints/speech\_to\_text/base/serving.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/speech_to_text/base/serving.py)
- [vllm/model\_executor/models/clef\_flash.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/clef_flash.py)
- [vllm/model\_executor/models/clef\_joint\_schema.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/clef_joint_schema.py)
- [vllm/model\_executor/models/clef\_omni.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/clef_omni.py)
- [vllm/model\_executor/models/cosmos3.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/cosmos3.py)
- [vllm/model\_executor/models/cosmos3\_edge.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/cosmos3_edge.py)
- [vllm/model\_executor/models/deepseek\_ocr.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/deepseek_ocr.py)
- [vllm/model\_executor/models/deepseek\_ocr2.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/deepseek_ocr2.py)
- [vllm/model\_executor/models/diffusion\_gemma.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/diffusion_gemma.py)
- [vllm/model\_executor/models/dots\_ocr.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/dots_ocr.py)
- [vllm/model\_executor/models/embedding\_gemma2.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/embedding_gemma2.py)
- [vllm/model\_executor/models/ernie45\_vl.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/ernie45_vl.py)
- [vllm/model\_executor/models/gemma3\_mm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/gemma3_mm.py)
- [vllm/model\_executor/models/gemma3n\_mm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/gemma3n_mm.py)
- [vllm/model\_executor/models/gemma4\_mm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/gemma4_mm.py)
- [vllm/model\_executor/models/gemma4\_unified.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/gemma4_unified.py)
- [vllm/model\_executor/models/glm4\_1v.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/glm4_1v.py)
- [vllm/model\_executor/models/glm\_ocr.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/glm_ocr.py)
- [vllm/model\_executor/models/interfaces.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/interfaces.py)
- [vllm/model\_executor/models/lfm3\_omni.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/lfm3_omni.py)
- [vllm/model\_executor/models/lfm3\_vl.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/lfm3_vl.py)
- [vllm/model\_executor/models/minicpm\_ocr.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/minicpm_ocr.py)
- [vllm/model\_executor/models/minicpmv.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/minicpmv.py)
- [vllm/model\_executor/models/minicpmv4\_6.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/minicpmv4_6.py)
- [vllm/model\_executor/models/qwen2\_5\_omni\_thinker.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/qwen2_5_omni_thinker.py)
- [vllm/model\_executor/models/qwen2\_5\_vl.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/qwen2_5_vl.py)
- [vllm/model\_executor/models/qwen2\_vl.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/qwen2_vl.py)
- [vllm/model\_executor/models/qwen3\_asr.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/qwen3_asr.py)
- [vllm/model\_executor/models/qwen3\_omni\_moe\_thinker.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/qwen3_omni_moe_thinker.py)
- [vllm/model\_executor/models/qwen3\_vl.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/qwen3_vl.py)
- [vllm/model\_executor/models/step3\_vl.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/step3_vl.py)
- [vllm/model\_executor/models/terratorch.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/terratorch.py)
- [vllm/model\_executor/models/unlimited\_ocr.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/unlimited_ocr.py)
- [vllm/models/glm5next/common/multimodal.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/glm5next/common/multimodal.py)
- [vllm/models/hy\_v4/common/mm\_preprocess.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/hy_v4/common/mm_preprocess.py)
- [vllm/models/minimax\_m3/common/mm\_preprocess.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/minimax_m3/common/mm_preprocess.py)
- [vllm/multimodal/encoder\_budget.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/encoder_budget.py)
- [vllm/multimodal/gpu\_ipc\_memory.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/gpu_ipc_memory.py)
- [vllm/multimodal/image.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/image.py)
- [vllm/multimodal/inputs.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/inputs.py)
- [vllm/multimodal/media/audio.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/media/audio.py)
- [vllm/multimodal/media/image.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/media/image.py)
- [vllm/multimodal/media/video.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/media/video.py)
- [vllm/multimodal/processing/context.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/processing/context.py)
- [vllm/multimodal/processing/inputs.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/processing/inputs.py)
- [vllm/multimodal/processing/processor.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/processing/processor.py)
- [vllm/multimodal/video.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/video.py)
- [vllm/multimodal/video\_decoders/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/video_decoders/__init__.py)
- [vllm/multimodal/video\_decoders/base.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/video_decoders/base.py)
- [vllm/multimodal/video\_decoders/deepstream.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/video_decoders/deepstream.py)
- [vllm/multimodal/video\_decoders/opencv.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/video_decoders/opencv.py)
- [vllm/multimodal/video\_decoders/pynvvideocodec.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/video_decoders/pynvvideocodec.py)
- [vllm/multimodal/video\_decoders/torchcodec.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/video_decoders/torchcodec.py)
- [vllm/renderers/embed\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/renderers/embed_utils.py)
- [vllm/transformers\_utils/processors/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/transformers_utils/processors/__init__.py)
- [vllm/transformers\_utils/processors/lfm3\_vl.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/transformers_utils/processors/lfm3_vl.py)
- [vllm/utils/sparse\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/utils/sparse_utils.py)
- [vllm/v1/attention/ops/dash\_attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/ops/dash_attention.py)
- [vllm/v1/worker/cpu/encoder\_runner.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/cpu/encoder_runner.py)
- [vllm/v1/worker/encoder\_cudagraph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/encoder_cudagraph.py)
- [vllm/v1/worker/encoder\_cudagraph\_defs.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/encoder_cudagraph_defs.py)
- [vllm/v1/worker/gpu/mm/encoder\_runner.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/mm/encoder_runner.py)
- [vllm/v1/worker/gpu/model\_states/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_states/__init__.py)
- [vllm/v1/worker/gpu/model\_states/default.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_states/default.py)
- [vllm/v1/worker/gpu/model\_states/encoder\_decoder.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_states/encoder_decoder.py)
- [vllm/v1/worker/gpu/model\_states/encoder\_only.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_states/encoder_only.py)
- [vllm/v1/worker/gpu/model\_states/interface.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/model_states/interface.py)

## Purpose and Scope

This page documents the multimodal subsystem in vLLM (`vllm-v0.35.0-study`), covering the multimodal registry framework, media loading pipelines for images, audio, and video, key vendor architectures (Qwen-VL, Gemma, MiniCPM, and OCR models), and encoder token budget allocation with CUDA Graph caching (`EncoderCudaGraphManager`).

---

## 1. Multimodal Registry, Processors, and Parsing Framework

The vLLM multimodal framework abstracts raw multimodal inputs (PIL images, audio arrays, video files) into tensor representations that fit into the language model's embedding space. The architecture is built around several core abstractions:

- `MULTIMODAL_REGISTRY` [vllm/model\_executor/models/qwen3\_vl.py90](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/qwen3_vl.py#L90-L90): The global registry binding model classes to their corresponding processors, processing info, and dummy input builders.
- `BaseMultiModalProcessor` [vllm/multimodal/processing/processor.py78-84](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/processing/processor.py#L78-L84): The abstract base processor responsible for parsing prompt structures, computing image/video patch dimensions, and applying prompt text replacements (`PromptUpdate`) [vllm/multimodal/processing/processor.py81-90](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/processing/processor.py#L81-L90)
- `BaseProcessingInfo` [vllm/multimodal/processing/processor.py80](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/processing/processor.py#L80-L80): Provides helper methods to query HuggingFace configurations, token counts, and feature dimensions.
- `BaseDummyInputsBuilder` [vllm/multimodal/processing/dummy\_inputs.py48](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/processing/dummy_inputs.py#L48-L48): Generates dummy multimodal tokens and tensors for benchmarking and CUDA Graph warm-up.

```
![架构图/流程图 1](figures/fig_001.svg)
```

\*Sources: [vllm/multimodal/registry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/registry.py) [vllm/multimodal/processing/processor.py78-84](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/processing/processor.py#L78-L84) [vllm/multimodal/processing/context.py47-48](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/processing/context.py#L47-L48) \*

---

## 2. Media Loading: Image, Audio, and Video Backends

Multimodal data ingestion relies on modular loaders for images, audio, and videos. Video ingestion uses `VIDEO_LOADER_REGISTRY` [vllm/multimodal/video.py205-207](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/video.py#L205-L207) to dispatch to specific decoder backends.

```
![架构图/流程图 2](figures/fig_002.svg)
```

\*Sources: [vllm/multimodal/media/image.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/media/image.py) [vllm/multimodal/media/audio.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/media/audio.py) [vllm/multimodal/video.py44-210](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/video.py#L44-L210) \*

The video loading subsystem supports multiple hardware-accelerated and CPU decoders. `VIDEO_LOADER_REGISTRY` [vllm/multimodal/video.py44-101](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/video.py#L44-L101) coordinates registration of custom loaders and determines GPU memory requirements per backend.

---

## 3. Multimodal Model Zoo: Qwen-VL, Gemma, MiniCPM, and OCR Models

vLLM integrates numerous vendor multimodal architectures. Each architecture implements model-specific embedding projection and vision encoder forward passes.

### Qwen-VL Family (Qwen2-VL, Qwen2.5-VL, Qwen3-VL)

Qwen vision-language models use dynamic resolution vision transformers with Multimodal Rotary Position Embedding (`SupportsMRoPE`) [vllm/model\_executor/models/interfaces.py143](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/interfaces.py#L143-L143)

- `Qwen3VLForConditionalGeneration` [vllm/model\_executor/models/qwen3\_vl.py142-148](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/qwen3_vl.py#L142-L148) integrates Triton kernels for fused bilinear position-embedding interpolation [vllm/model\_executor/models/qwen3\_vl.py186-190](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/qwen3_vl.py#L186-L190) and `MMEncoderAttention` [vllm/model\_executor/models/qwen3\_vl.py70-72](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/qwen3_vl.py#L70-L72)
- Supports Vision Data Parallel (`is_vit_use_data_parallel`) [vllm/model\_executor/models/vision.py175](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/vision.py#L175-L175) and distributed sharded MRoPE vision models [vllm/model\_executor/models/vision.py176](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/vision.py#L176-L176)

### Gemma Family (Gemma3, Gemma4, DiffusionGemma)

- `Gemma4ForConditionalGeneration` [vllm/model\_executor/models/gemma4\_mm.py142-146](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/gemma4_mm.py#L142-L146) adds vision and audio towers with multimodal embedders on top of text-only Gemma backbones. Videos are decomposed into timestamped image frames and fed through the vision tower [vllm/model\_executor/models/gemma4\_mm.py10-15](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/gemma4_mm.py#L10-L15)
- `DiffusionGemmaForConditionalGeneration` [vllm/model\_executor/models/diffusion\_gemma.py142-146](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/diffusion_gemma.py#L142-L146) runs a single Gemma backbone in dual encoder/decoder modes (causal attention during encoding, bidirectional attention with self-conditioning during decoding) [vllm/model\_executor/models/diffusion\_gemma.py3-15](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/diffusion_gemma.py#L3-L15)

### MiniCPM-V Family

MiniCPM-V (versions 2.5, 2.6, 4.0) utilizes specialized image resamplers and ChatML-style prompt templates [tests/models/multimodal/processing/test\_vit\_cudagraph.py102-105](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/multimodal/processing/test_vit_cudagraph.py#L102-L105) to align vision features with the language model backbone.

### OCR Models and Two-Tower Architectures

- DeepSeek-OCR and other two-tower architectures employ dual-path encoders (e.g., global image path + local patch path) with independent token budgets [docs/design/cuda\_graphs\_multimodal.md5](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/cuda_graphs_multimodal.md?plain=1#L5-L5)
- `GLM-5.3-Flash` (`Glm5NextForConditionalGeneration`) mandates the Rust frontend for multimodal preprocessing [docs/features/multimodal\_inputs.md16-24](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/multimodal_inputs.md?plain=1#L16-L24)

\*Sources: [vllm/model\_executor/models/qwen3\_vl.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/qwen3_vl.py) [vllm/model\_executor/models/gemma4\_mm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/gemma4_mm.py) [vllm/model\_executor/models/diffusion\_gemma.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/diffusion_gemma.py) [docs/design/cuda\_graphs\_multimodal.md1-40](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/cuda_graphs_multimodal.md?plain=1#L1-L40) \*

---

## 4. Encoder Budget Management, Caching, and CUDA Graphs

Vision encoder execution incurs significant host launch overhead for small batches. vLLM addresses this via `EncoderCudaGraphManager` [vllm/v1/worker/encoder\_cudagraph.py33-35](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/encoder_cudagraph.py#L33-L35) capturing vision encoder forward passes across fixed token budget levels [docs/design/cuda\_graphs\_multimodal.md56-62](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/cuda_graphs_multimodal.md?plain=1#L56-L62)

```
![架构图/流程图 3](figures/fig_003.svg)
```

\*Sources: [docs/design/cuda\_graphs\_multimodal.md64-86](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/cuda_graphs_multimodal.md?plain=1#L64-L86) [tests/v1/cudagraph/test\_encoder\_cudagraph.py3-18](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/cudagraph/test_encoder_cudagraph.py#L3-L18) \*

### Key Encoder CUDA Graph Components

- `SupportsEncoderCudaGraph` [vllm/model\_executor/models/interfaces.py93](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/models/interfaces.py#L93-L93): Protocol implemented by vision models to expose budget ranges, item specs, and capture/replay hooks [tests/v1/cudagraph/test\_encoder\_cudagraph.py105-171](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/cudagraph/test_encoder_cudagraph.py#L105-L171)
- `BudgetGraphMetadata` [docs/design/cuda\_graphs\_multimodal.md78-86](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/cuda_graphs_multimodal.md?plain=1#L78-L86): Holds the captured `torch.cuda.CUDAGraph` instance, pre-allocated input tensors (`input_buffers`), and output hidden state buffers [docs/design/cuda\_graphs\_multimodal.md79-86](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/cuda_graphs_multimodal.md?plain=1#L79-L86)
- Dual-path graph support allows models like DeepSeek-OCR to capture global and local vision paths independently, avoiding massive padding penalties [docs/design/cuda\_graphs\_multimodal.md5-63](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/cuda_graphs_multimodal.md?plain=1#L5-L63)

\*Sources: [docs/design/cuda\_graphs\_multimodal.md1-86](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/cuda_graphs_multimodal.md?plain=1#L1-L86) [vllm/v1/worker/encoder\_cudagraph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/encoder_cudagraph.py) [tests/v1/cudagraph/test\_encoder\_cudagraph.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/cudagraph/test_encoder_cudagraph.py) \*
