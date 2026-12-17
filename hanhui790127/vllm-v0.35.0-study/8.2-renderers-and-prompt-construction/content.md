# Renderers and Prompt Construction

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/8.2-renderers-and-prompt-construction
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Renderers and Prompt Construction

Relevant source files

- [docs/serving/online\_serving/derenderer.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/serving/online_serving/derenderer.md?plain=1)
- [docs/serving/online\_serving/openai\_compatible\_server.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/serving/online_serving/openai_compatible_server.md?plain=1)
- [docs/serving/online\_serving/renderer.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/serving/online_serving/renderer.md?plain=1)
- [docs/serving/online\_serving/token\_in\_token\_out.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/serving/online_serving/token_in_token_out.md?plain=1)
- [examples/tool\_chat\_template\_granite\_20b\_fc.jinja](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/tool_chat_template_granite_20b_fc.jinja)
- [tests/entrypoints/openai/chat\_completion/test\_batched\_chat\_completions.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/openai/chat_completion/test_batched_chat_completions.py)
- [tests/entrypoints/openai/chat\_completion/test\_include\_reasoning.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/openai/chat_completion/test_include_reasoning.py)
- [tests/entrypoints/openai/completion/test\_completion.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/openai/completion/test_completion.py)
- [tests/entrypoints/openai/test\_render\_token\_offsets.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/openai/test_render_token_offsets.py)
- [tests/entrypoints/scale\_out/derender/test\_derender.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/scale_out/derender/test_derender.py)
- [tests/entrypoints/scale\_out/derender/test\_derender\_parity.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/scale_out/derender/test_derender_parity.py)
- [tests/entrypoints/scale\_out/derender/test\_derender\_stream.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/scale_out/derender/test_derender_stream.py)
- [tests/entrypoints/scale\_out/derender/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/scale_out/derender/utils.py)
- [tests/entrypoints/scale\_out/render/test\_launch\_render.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/scale_out/render/test_launch_render.py)
- [tests/entrypoints/scale\_out/render/test\_render.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/scale_out/render/test_render.py)
- [tests/entrypoints/scale\_out/token\_in\_token\_out/test\_generate\_stream.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/scale_out/token_in_token_out/test_generate_stream.py)
- [tests/entrypoints/scale\_out/token\_in\_token\_out/test\_mm\_serde.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/scale_out/token_in_token_out/test_mm_serde.py)
- [tests/entrypoints/scale\_out/token\_in\_token\_out/test\_protocol.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/scale_out/token_in_token_out/test_protocol.py)
- [tests/entrypoints/scale\_out/token\_in\_token\_out/test\_serving\_multimodal\_tokens.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/scale_out/token_in_token_out/test_serving_multimodal_tokens.py)
- [tests/entrypoints/scale\_out/token\_in\_token\_out/test\_serving\_tokens.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/scale_out/token_in_token_out/test_serving_tokens.py)
- [tests/entrypoints/serve/tokenize/test\_max\_tokenize\_tokens.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/serve/tokenize/test_max_tokenize_tokens.py)
- [tests/renderers/test\_completions.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/renderers/test_completions.py)
- [tests/renderers/test\_executor\_replace.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/renderers/test_executor_replace.py)
- [tests/renderers/test\_hf.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/renderers/test_hf.py)
- [tests/renderers/test\_process\_multi\_modal\_uuids.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/renderers/test_process_multi_modal_uuids.py)
- [tests/renderers/test\_token\_offsets.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/renderers/test_token_offsets.py)
- [vllm/entrypoints/openai/chat\_completion/batch\_serving.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/openai/chat_completion/batch_serving.py)
- [vllm/entrypoints/scale\_out/derender/serving.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/scale_out/derender/serving.py)
- [vllm/entrypoints/scale\_out/factories.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/scale_out/factories.py)
- [vllm/entrypoints/scale\_out/render/api\_router.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/scale_out/render/api_router.py)
- [vllm/entrypoints/scale\_out/render/serving.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/scale_out/render/serving.py)
- [vllm/entrypoints/scale\_out/token\_in\_token\_out/mm\_features.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/scale_out/token_in_token_out/mm_features.py)
- [vllm/entrypoints/scale\_out/token\_in\_token\_out/protocol.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/scale_out/token_in_token_out/protocol.py)
- [vllm/entrypoints/scale\_out/token\_in\_token\_out/serving.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/scale_out/token_in_token_out/serving.py)
- [vllm/inputs/engine.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/inputs/engine.py)
- [vllm/inputs/llm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/inputs/llm.py)
- [vllm/renderers/base.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/renderers/base.py)
- [vllm/renderers/hf.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/renderers/hf.py)
- [vllm/renderers/online\_derenderer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/renderers/online_derenderer.py)
- [vllm/renderers/params.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/renderers/params.py)

## Purpose and Scope

This page covers the architecture of vLLM's prompt construction and rendering subsystem. It details how raw text and chat message histories are parsed, templated using Jinja2 Hugging Face chat templates (`vllm/renderers/hf.py`), executed via base renderer infrastructure (`vllm/renderers/base.py`), handled online (`OnlineRenderer` and `OnlineDerenderer`), converted into engine-ready inputs (`vllm/inputs/`), and finally detokenized or derendered back into structured API responses (including scale-out Tokens-In / Tokens-Out architectures).

---

## 1. Renderer Base Architecture and HF Templating

The rendering subsystem is anchored by the `BaseRenderer` class and specialized by the `HfRenderer` class. `BaseRenderer` manages background worker thread pools (`_SwappableExecutor`), tokenizer wrappers, and exit stack resource cleanups [vllm/renderers/base.py92-176](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/renderers/base.py#L92-L176)

`HfRenderer` extends `BaseRenderer` to apply Hugging Face Jinja2 chat templates, parse chat messages into conversation structures, manage prompt embedding placeholders (`PROMPT_EMBEDS_PLACEHOLDER_TOKEN`), and map multimodal features into prompt replacements.

```
![架构图/流程图 1](figures/fig_001.svg)
```

*Diagram 1: Request Rendering Flow bridging Natural Language Space to Code Entity Space.*

Sources: `vllm/renderers/base.py:117-176](), [vllm/renderers/hf.py:1-118`

---

## 2. Online Renderer and Derenderer

The `OnlineRenderer` bridges inbound FastAPI requests (such as OpenAI-compatible chat completions or completions) with the rendering engine. It validates chat templates, maps tools and tool choices, and handles multimodal ingestion.

Conversely, `OnlineDerenderer` handles the postprocessing pipeline (`vllm/renderers/online_derenderer.py`). It takes raw token outputs or streaming token deltas from the engine, applies incremental detokenization, executes tool/reasoning parsers (`ParserManager`), and reconstructs OpenAI/Anthropic-compliant completion structures (`ChatCompletionResponse`, `CompletionResponse`).

```
![架构图/流程图 2](figures/fig_002.svg)
```

*Diagram 2: Output Derendering Flow bridging Token Space back to Structured API Responses.*

Sources: `vllm/renderers/online_derenderer.py:76-126](), [vllm/entrypoints/scale_out/token_in_token_out/serving.py:186-200`

---

## 3. Input Processing and Prompt Construction Data Flow

Inputs flowing into the engine are encapsulated under `vllm/inputs/`. The primary data containers include:

| Input Class | Description |
| --- | --- |
| `TextPrompt` | Raw string text prompt. |
| `TokensPrompt` | Pre-tokenized prompt integers (`prompt_token_ids`). |
| `SingletonInput` | Union of text or token inputs with optional multimodal data dictionaries. |
| `EncoderDecoderInput` | Structured input for encoder-decoder models containing both encoder and decoder components. |
| `EngineInput` | Resolved canonical input format ingested directly by the scheduling and model runner layers. |

Sources: `vllm/inputs/__init__.py](), [vllm/inputs/engine.py`

---

## 4. Tokenizers Registry and Utilities

Tokenizers are managed through `vllm/tokenizers/`. They wrap Hugging Face `transformers` tokenizers or Rust-backed fast tokenizers (`HfTokenizer`) while providing thread-safe wrappers, special token injection, and incremental detokenization buffers (`detokenize_incrementally`).

Sources: `vllm/tokenizers/__init__.py](), [vllm/tokenizers/hf.py`

---

## 5. Scale-Out Serving: Tokens-In / Tokens-Out and Render/Derender API

In disaggregated or scale-out architectures, rendering and model execution are decoupled across services via `/render` and `/derender` endpoints (`vllm/entrypoints/scale_out/token_in_token_out/protocol.py`).

```
```
class ParseContext(BaseModel):



tools: list[ChatCompletionToolsParam] | None = None



tool_choice: Literal["none", "auto", "required"] | ChatCompletionNamedToolChoiceParam | None = "none"



include_reasoning: bool = True



chat_template_kwargs: dict[str, JsonValue] = Field(default_factory=dict)
```
```

*`ParseContext` captures chat state required by the generate server for downstream derendering.* [vllm/entrypoints/scale\_out/token\_in\_token\_out/protocol.py60-84](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/scale_out/token_in_token_out/protocol.py#L60-L84)

Sources: `vllm/entrypoints/scale_out/token_in_token_out/protocol.py:60-112](), [vllm/entrypoints/scale_out/token_in_token_out/serving.py:1-200`
