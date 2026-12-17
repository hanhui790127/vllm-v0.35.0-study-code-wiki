# OpenAI-Compatible API

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/8.1-openai-compatible-api
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# OpenAI-Compatible API

Relevant source files

- [docs/serving/integrations/claude\_code.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/serving/integrations/claude_code.md?plain=1)
- [tests/entrypoints/anthropic/test\_anthropic\_messages\_conversion.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/anthropic/test_anthropic_messages_conversion.py)
- [tests/entrypoints/anthropic/test\_messages.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/anthropic/test_messages.py)
- [tests/entrypoints/common/test\_cli\_args.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/common/test_cli_args.py)
- [tests/entrypoints/llm/offline\_mode/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/llm/offline_mode/__init__.py)
- [tests/entrypoints/openai/chat\_completion/test\_chat\_error.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/openai/chat_completion/test_chat_error.py)
- [tests/entrypoints/openai/chat\_completion/test\_serving\_chat.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/openai/chat_completion/test_serving_chat.py)
- [tests/entrypoints/openai/completion/test\_completion\_error.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/openai/completion/test_completion_error.py)
- [tests/entrypoints/openai/completion/test\_completion\_text\_offset.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/openai/completion/test_completion_text_offset.py)
- [tests/entrypoints/openai/completion/test\_completion\_with\_prompt\_embeds.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/openai/completion/test_completion_with_prompt_embeds.py)
- [tests/entrypoints/openai/responses/test\_basic.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/openai/responses/test_basic.py)
- [tests/entrypoints/openai/responses/test\_function\_call.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/openai/responses/test_function_call.py)
- [tests/entrypoints/openai/responses/test\_parsable\_context\_unit.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/openai/responses/test_parsable_context_unit.py)
- [tests/entrypoints/openai/responses/test\_protocol.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/openai/responses/test_protocol.py)
- [tests/entrypoints/openai/responses/test\_responses\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/openai/responses/test_responses_utils.py)
- [tests/entrypoints/openai/responses/test\_serving\_responses.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/openai/responses/test_serving_responses.py)
- [tests/entrypoints/openai/responses/test\_streaming\_events.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/openai/responses/test_streaming_events.py)
- [tests/entrypoints/openai/test\_render\_parity.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/openai/test_render_parity.py)
- [tests/entrypoints/openai/test\_tool\_choice\_content\_none.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/openai/test_tool_choice_content_none.py)
- [tests/entrypoints/serve/exception\_handling/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/serve/exception_handling/__init__.py)
- [tests/entrypoints/serve/exception\_handling/test\_error\_sanitization.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/serve/exception_handling/test_error_sanitization.py)
- [tests/entrypoints/serve/exception\_handling/test\_validation\_exception\_handler.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/serve/exception_handling/test_validation_exception_handler.py)
- [tests/entrypoints/serve/sagemaker/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/serve/sagemaker/__init__.py)
- [tests/entrypoints/serve/sagemaker/test\_sagemaker\_handler\_overrides.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/serve/sagemaker/test_sagemaker_handler_overrides.py)
- [tests/entrypoints/serve/sagemaker/test\_sagemaker\_lora\_adapters.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/serve/sagemaker/test_sagemaker_lora_adapters.py)
- [tests/entrypoints/serve/sagemaker/test\_sagemaker\_middleware\_integration.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/serve/sagemaker/test_sagemaker_middleware_integration.py)
- [tests/entrypoints/serve/sagemaker/test\_sagemaker\_stateful\_sessions.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/serve/sagemaker/test_sagemaker_stateful_sessions.py)
- [tests/entrypoints/serve/tokenize/test\_tokenize\_matches\_chat.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/serve/tokenize/test_tokenize_matches_chat.py)
- [tests/entrypoints/serve/utils/test\_api\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/serve/utils/test_api_utils.py)
- [tests/entrypoints/serve/utils/test\_sse\_keep\_alive.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/serve/utils/test_sse_keep_alive.py)
- [tests/entrypoints/unit\_tests/test\_context.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/unit_tests/test_context.py)
- [tests/test\_envs.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/test_envs.py)
- [tests/tool\_use/test\_chat\_completion\_request\_validations.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/tool_use/test_chat_completion_request_validations.py)
- [tests/tool\_use/test\_chat\_completions.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/tool_use/test_chat_completions.py)
- [vllm/entrypoints/anthropic/api\_router.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/anthropic/api_router.py)
- [vllm/entrypoints/anthropic/protocol.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/anthropic/protocol.py)
- [vllm/entrypoints/anthropic/serving.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/anthropic/serving.py)
- [vllm/entrypoints/common/cli\_args.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/common/cli_args.py)
- [vllm/entrypoints/generate/api\_router.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/generate/api_router.py)
- [vllm/entrypoints/generate/base/protocol.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/generate/base/protocol.py)
- [vllm/entrypoints/generate/base/serving.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/generate/base/serving.py)
- [vllm/entrypoints/launchers/api\_server/app\_state.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/launchers/api_server/app_state.py)
- [vllm/entrypoints/launchers/render/app\_state.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/launchers/render/app_state.py)
- [vllm/entrypoints/mcp/tool.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/mcp/tool.py)
- [vllm/entrypoints/openai/chat\_completion/api\_router.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/openai/chat_completion/api_router.py)
- [vllm/entrypoints/openai/chat\_completion/protocol.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/openai/chat_completion/protocol.py)
- [vllm/entrypoints/openai/chat\_completion/serving.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/openai/chat_completion/serving.py)
- [vllm/entrypoints/openai/completion/api\_router.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/openai/completion/api_router.py)
- [vllm/entrypoints/openai/completion/protocol.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/openai/completion/protocol.py)
- [vllm/entrypoints/openai/completion/serving.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/openai/completion/serving.py)
- [vllm/entrypoints/openai/responses/context.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/openai/responses/context.py)
- [vllm/entrypoints/openai/responses/protocol.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/openai/responses/protocol.py)
- [vllm/entrypoints/openai/responses/serving.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/openai/responses/serving.py)
- [vllm/entrypoints/openai/responses/streaming\_events.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/openai/responses/streaming_events.py)
- [vllm/entrypoints/openai/responses/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/openai/responses/utils.py)
- [vllm/entrypoints/serve/engine/protocol.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/serve/engine/protocol.py)
- [vllm/entrypoints/serve/exception\_handling/error\_response.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/serve/exception_handling/error_response.py)
- [vllm/entrypoints/serve/exception\_handling/handlers/validation.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/serve/exception_handling/handlers/validation.py)
- [vllm/entrypoints/serve/exception\_handling/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/serve/exception_handling/utils.py)
- [vllm/entrypoints/serve/tokenize/protocol.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/serve/tokenize/protocol.py)
- [vllm/entrypoints/serve/utils/api\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/serve/utils/api_utils.py)
- [vllm/entrypoints/serve/utils/sse\_keep\_alive.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/serve/utils/sse_keep_alive.py)
- [vllm/envs.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/envs.py)
- [vllm/renderers/online\_renderer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/renderers/online_renderer.py)
- [vllm/v1/engine/exceptions.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/exceptions.py)

## Purpose and Scope

This page details vLLM's OpenAI-compatible serving subsystem, which exposes REST and Server-Sent Events (SSE) endpoints mirroring OpenAI's API specifications (`/v1/chat/completions`, `/v1/completions`, and `/v1/responses`). It covers protocol parsing via Pydantic models, request translation through online rendering layers (`OnlineRenderer`), serving execution loops (`GenerateBaseServing` subclasses), streaming event architectures, and robust error handling/sanitization.

Sources: `vllm/envs.py`, `vllm/entrypoints/openai/chat_completion/protocol.py`, `vllm/entrypoints/openai/chat_completion/serving.py`, `vllm/entrypoints/openai/completion/protocol.py`, `vllm/entrypoints/openai/completion/serving.py`, `vllm/entrypoints/openai/responses/protocol.py`, `vllm/entrypoints/openai/responses/serving.py`, `vllm/renderers/online_renderer.py`

---

## 1. Protocol Definitions and Pydantic Schemas

vLLM defines strict input and output data contracts adhering to OpenAI specifications, implemented using Pydantic v2 models.

- **Chat Completions Protocol (`vllm/entrypoints/openai/chat_completion/protocol.py`)**: Defines `ChatCompletionRequest`, `ChatMessage`, `ChatCompletionResponse`, and streaming response choices. It handles schema validation, tool call coercions (`_coerce_tool_calls_to_list`), and custom serialization fields [vllm/entrypoints/openai/chat\_completion/protocol.py:82-120].
- **Completions Protocol (`vllm/entrypoints/openai/completion/protocol.py`)**: Defines `CompletionRequest`, supporting prompt formats (string, token ID lists, token batches), sampling parameters, logprobs, and structured output formatting (`AnyResponseFormat`) [vllm/entrypoints/openai/completion/protocol.py:53-136].
- **Responses API Protocol (`vllm/entrypoints/openai/responses/protocol.py`)**: Implements complex multi-turn response schemas, tool executions, input token details, and event state items (`ResponseInputOutputItem`, `ResponseUsage`) [vllm/entrypoints/openai/responses/protocol.py:107-158].

*Diagram 1: Protocol Request Schema Mapping to Engine Client*

Sources: `vllm/entrypoints/openai/chat_completion/protocol.py`, `vllm/entrypoints/openai/completion/protocol.py`, `vllm/entrypoints/openai/responses/protocol.py`, `vllm/renderers/online_renderer.py`

---

## 2. Serving Classes and Request Lifecycles

Incoming HTTP routes are dispatched to dedicated serving classes inheriting from `GenerateBaseServing` (`vllm/entrypoints/generate/base/serving.py`).

- **`OpenAIServingChat` (`vllm/entrypoints/openai/chat_completion/serving.py`)**: Manages chat completion lifecycles, parsing conversation templates, tool choice options, reasoning parsers, and prompt token usage details (`_make_prompt_tokens_details`) [vllm/entrypoints/openai/chat\_completion/serving.py:127-183].
- **`OpenAIServingCompletion` (`vllm/entrypoints/openai/completion/serving.py`)**: Handles traditional text completion prompts, echo mode masking (`_get_echoed_prompt_logprobs`), and padded prompt logprobs (`_padded_prompt_logprobs`) [vllm/entrypoints/openai/completion/serving.py:58-86, 135-175].
- **`OpenAIServingResponses` (`vllm/entrypoints/openai/responses/serving.py`)**: Implements conversation contexts (`ConversationContext`, `SimpleContext`, `HarmonyContext`) to handle multi-turn interactions, tool servers, and stateful tracking [vllm/entrypoints/openai/responses/serving.py:105-177].

```
"AsyncLLM / EngineClientvllm/v1/engine/async_llm.py:60""OnlineRenderervllm/renderers/online_renderer.py:176""OpenAIServingChatvllm/entrypoints/openai/chat_completion/serving.py:127""FastAPI App / Routervllm/entrypoints/openai"Client"AsyncLLM / EngineClientvllm/v1/engine/async_llm.py:60""OnlineRenderervllm/renderers/online_renderer.py:176""OpenAIServingChatvllm/entrypoints/openai/chat_completion/serving.py:127""FastAPI App / Routervllm/entrypoints/openai"ClientPOST /v1/chat/completionscreate_chat_completion(request)render_chat_request(request)EngineInput / Promptsgenerate(engine_input, sampling_params, request_id)AsyncGenerator[RequestOutput]Streamed SSE / JSON Response
```

*Diagram 2: Chat Completion Request Lifecycle and Data Flow*

Sources: `vllm/entrypoints/openai/chat_completion/serving.py`, `vllm/entrypoints/openai/completion/serving.py`, `vllm/entrypoints/openai/responses/serving.py`, `vllm/renderers/online_renderer.py`

---

## 3. Streaming Events, SSE Processing, and Probing

Streaming responses are delivered via Server-Sent Events (SSE).

- **Chat Streaming (`ChatStreamProcessor`)**: Manages token-by-token delta aggregation, tool call streaming assembly, and finish reason resolution [vllm/entrypoints/openai/chat\_completion/serving.py:45-47].
- **Completion Probing (`_delta_frame_template` in `vllm/entrypoints/openai/completion/serving.py:94-132`)**: Pre-computes fixed SSE frame templates (`prefix`, `infix`, `suffix`) using a sentinel probe (`_PROBE_TEXT`, `_PROBE_INDEX`) to optimize high-throughput token serialization without repetitive JSON stringification overhead [vllm/entrypoints/openai/completion/serving.py:89-132].
- **Responses Streaming (`SimpleStreamingEventProcessor` in `vllm/entrypoints/openai/responses/streaming_events.py`)**: Emits fine-grained content parts (`ResponseContentPartAddedEvent`, `ResponseOutputItemDoneEvent`, tool deltas) [vllm/entrypoints/openai/responses/streaming\_events.py:58-66].

*Diagram 3: Streaming Event Processors and Code Entities*

Sources: `vllm/entrypoints/openai/completion/serving.py`, `vllm/entrypoints/openai/chat_completion/stream_processor.py`, `vllm/entrypoints/openai/responses/streaming_events.py`

---

## 4. Error Handling, Sanitization, and Validation

Robust exception handling ensures clients receive standard error structures (`ErrorResponse`, `ErrorInfo`) rather than unhandled Python tracebacks.

- **Validation Exceptions (`VLLMValidationError`, `RequestValidationError`)**: Caught by FastAPI exception handlers (`validation_exception_handler`) to format parameter-specific HTTP 400 errors [tests/entrypoints/anthropic/test\_anthropic\_messages\_conversion.py:60-62].
- **Error Sanitization (`sanitize_message` in `vllm/entrypoints/serve/exception_handling/utils.py`)**: Strips sensitive system details, internal paths, or unmasked stack traces from error strings before returning them over the API [vllm/entrypoints/anthropic/serving.py:55].
- **Generation & Queue Errors**: Handles `GenerationError` and `QueueOverflowError` [tests/entrypoints/openai/chat\_completion/test\_serving\_chat.py:48], mapping them to appropriate HTTP status codes (e.g., HTTP 503 or 429).

Sources: `vllm/entrypoints/anthropic/serving.py`, `tests/entrypoints/anthropic/test_anthropic_messages_conversion.py`, `tests/entrypoints/openai/chat_completion/test_serving_chat.py`, `vllm/exceptions.py`
