# Tool Calling and Reasoning Parsers

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/8.3-tool-calling-and-reasoning-parsers
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Tool Calling and Reasoning Parsers

Relevant source files

- [docs/features/reasoning\_outputs.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/reasoning_outputs.md?plain=1)
- [docs/features/tool\_calling.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/tool_calling.md?plain=1)
- [rust/src/parser/src/unified/inkling.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/parser/src/unified/inkling.rs)
- [tests/entrypoints/openai/test\_reasoning\_enable\_thinking.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/openai/test_reasoning_enable_thinking.py)
- [tests/entrypoints/tool\_parsers/test\_functiongemma\_tool\_parser.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/tool_parsers/test_functiongemma_tool_parser.py)
- [tests/parser/engine/replay\_harness.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/parser/engine/replay_harness.py)
- [tests/parser/engine/test\_delegating\_replay.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/parser/engine/test_delegating_replay.py)
- [tests/parser/engine/test\_engine.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/parser/engine/test_engine.py)
- [tests/parser/engine/test\_granite.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/parser/engine/test_granite.py)
- [tests/parser/engine/test\_inkling.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/parser/engine/test_inkling.py)
- [tests/parser/engine/test\_llama\_json.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/parser/engine/test_llama_json.py)
- [tests/parser/engine/test\_nemotron\_v3.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/parser/engine/test_nemotron_v3.py)
- [tests/parser/engine/test\_parser\_engine.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/parser/engine/test_parser_engine.py)
- [tests/parser/engine/test\_replay.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/parser/engine/test_replay.py)
- [tests/parser/engine/test\_token\_id\_scanner.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/parser/engine/test_token_id_scanner.py)
- [tests/parser/engine/trace\_builder.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/parser/engine/trace_builder.py)
- [tests/parser/test\_harmony.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/parser/test_harmony.py)
- [tests/parser/test\_include\_reasoning.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/parser/test_include_reasoning.py)
- [tests/parser/test\_parse.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/parser/test_parse.py)
- [tests/parser/test\_streaming.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/parser/test_streaming.py)
- [tests/reasoning/test\_gptoss\_reasoning\_parser.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/reasoning/test_gptoss_reasoning_parser.py)
- [tests/standalone\_tests/lazy\_imports.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/standalone_tests/lazy_imports.py)
- [tests/tool\_parsers/test\_functiongemma\_tool\_parser.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/tool_parsers/test_functiongemma_tool_parser.py)
- [tests/tool\_parsers/test\_structural\_tag\_registry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/tool_parsers/test_structural_tag_registry.py)
- [tests/utils\_/test\_import\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/utils_/test_import_utils.py)
- [vllm/parser/abstract\_parser.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/parser/abstract_parser.py)
- [vllm/parser/engine/adapters.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/parser/engine/adapters.py)
- [vllm/parser/engine/events.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/parser/engine/events.py)
- [vllm/parser/engine/incremental\_lexer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/parser/engine/incremental_lexer.py)
- [vllm/parser/engine/parser\_engine.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/parser/engine/parser_engine.py)
- [vllm/parser/engine/parser\_engine\_config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/parser/engine/parser_engine_config.py)
- [vllm/parser/engine/registered\_adapters.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/parser/engine/registered_adapters.py)
- [vllm/parser/engine/streaming\_parser\_engine.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/parser/engine/streaming_parser_engine.py)
- [vllm/parser/engine/token\_id\_scanner.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/parser/engine/token_id_scanner.py)
- [vllm/parser/granite.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/parser/granite.py)
- [vllm/parser/harmony.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/parser/harmony.py)
- [vllm/parser/inkling.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/parser/inkling.py)
- [vllm/reasoning/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/reasoning/__init__.py)
- [vllm/reasoning/abs\_reasoning\_parsers.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/reasoning/abs_reasoning_parsers.py)
- [vllm/reasoning/gptoss\_reasoning\_parser.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/reasoning/gptoss_reasoning_parser.py)
- [vllm/tool\_parsers/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/tool_parsers/__init__.py)
- [vllm/tool\_parsers/abstract\_tool\_parser.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/tool_parsers/abstract_tool_parser.py)
- [vllm/tool\_parsers/functiongemma\_tool\_parser.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/tool_parsers/functiongemma_tool_parser.py)
- [vllm/tool\_parsers/gptoss\_tool\_parser.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/tool_parsers/gptoss_tool_parser.py)
- [vllm/tool\_parsers/mimo\_tool\_parser.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/tool_parsers/mimo_tool_parser.py)
- [vllm/tool\_parsers/structural\_tag\_registry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/tool_parsers/structural_tag_registry.py)
- [vllm/utils/import\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/utils/import_utils.py)

This page details the parser engine architecture, abstract tool and reasoning parsers, the structural tag registry, Harmony integration, and per-model parsers within vLLM v0.35.0 study fork.

## Purpose and Scope

vLLM provides robust extraction pipelines to process raw LLM output tokens and stream them into standardized OpenAI-compatible structures (`DeltaMessage`, `ExtractedToolCallInformation`, and reasoning fields). The parser architecture bridges natural language outputs with structured data entities using declarative state machines, Xgrammar structural tags, and specialized model adapters.

```
+-------------------------------------------------------+
|                 Natural Language Space                |
|  Raw Model Output Tokens (, etc.) |
+-------------------------------------------------------+
                           |
                           v
+-------------------------------------------------------+
|                   Parser Abstraction                  |
|          Parser / DelegatingParser / ParserEngine     |
+-------------------------------------------------------+
        |                                       |
        v                                       v
+-----------------------+             +-----------------------+
|    Reasoning Parsers  |             |     Tool Parsers      |
|  ReasoningParser/GptOss |           |  ToolParser / Adapters|
+-----------------------+             +-----------------------+
        |                                       |
        v                                       v
+-------------------------------------------------------+
|                 Code Entity Space                     |
|  OpenAI Chat Protocol / DeltaMessage / FunctionCall   |
+-------------------------------------------------------+
```

Sources: `vllm/parser/abstract_parser.py:112-120` [vllm/parser/abstract\_parser.py112-120](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/parser/abstract_parser.py#L112-L120) `vllm/parser/engine/parser_engine.py:139-144` [vllm/parser/engine/parser\_engine.py139-144](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/parser/engine/parser_engine.py#L139-L144)

---

## Parser Engine Architecture

The parser subsystem is anchored by the base `Parser` class [vllm/parser/abstract\_parser.py112-120](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/parser/abstract_parser.py#L112-L120) and the unified declarative `ParserEngine` [vllm/parser/engine/parser\_engine.py139-144](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/parser/engine/parser_engine.py#L139-L144) The engine uses `StreamingParserEngine` [vllm/parser/engine/streaming\_parser\_engine.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/parser/engine/streaming_parser_engine.py) coupled with `ParserEngineConfig` [vllm/parser/engine/parser\_engine\_config.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/parser/engine/parser_engine_config.py) to track state transitions (e.g., `REASONING`, `CONTENT`, `TOOL_ARGS`) and raise semantic events (`EventType.REASONING_START`, `EventType.TOOL_CALL_START`, etc.) [tests/parser/engine/test\_parser\_engine.py57-95](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/parser/engine/test_parser_engine.py#L57-L95)

```
+-------------------------------------------------------------------+
|                        ParserEngine                               |
|  - Manages tokenizer, tools, StreamState, and StreamingParserEngine|
+-------------------------------------------------------------------+
           |                                         |
           v                                         v
+-----------------------------+     +-------------------------------+
|  StreamingParserEngine      |     |  ParserEngineConfig           |
|  - Incremental lexer        |     |  - Terminals & token IDs      |
|  - State machine matching   |     |  - State transitions          |
+-----------------------------+     +-------------------------------+
           |                                         |
           +--------------------+--------------------+
                                |
                                v
                      +-------------------+
                      |   SemanticEvents  |
                      |   - TEXT_CHUNK    |
                      |   - REASONING_... |
                      |   - TOOL_CALL_... |
                      |   - ARG_VALUE_... |
                      +-------------------+
```

Sources: `vllm/parser/abstract_parser.py:67-110` [vllm/parser/abstract\_parser.py67-110](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/parser/abstract_parser.py#L67-L110) `vllm/parser/engine/parser_engine.py:139-194` [vllm/parser/engine/parser\_engine.py139-194](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/parser/engine/parser_engine.py#L139-L194) `tests/parser/engine/test_parser_engine.py:57-95` [tests/parser/engine/test\_parser\_engine.py57-95](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/parser/engine/test_parser_engine.py#L57-L95)

---

## Abstract Tool and Reasoning Parsers

Legacy setups rely on separate `ReasoningParser` and `ToolParser` implementations bound via `DelegatingParser` [vllm/parser/abstract\_parser.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/parser/abstract_parser.py)

- **`ReasoningParser`**: Extracts internal thinking blocks from models (e.g., ``). Examples include `BaseThinkingReasoningParser` tests/parser/test\_streaming.py:16-36 and `GptOssReasoningParser` [vllm/reasoning/gptoss\_reasoning\_parser.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/reasoning/gptoss_reasoning_parser.py)
- **`ToolParser`**: Parses tool-call syntaxes like JSON blobs, Pythonic function calls, or custom XML blocks. Legacy implementations inherit from `ToolParser` [vllm/tool\_parsers/abstract\_tool\_parser.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/tool_parsers/abstract_tool_parser.py) whereas modern engines use `ParserEngineToolAdapter` [vllm/parser/engine/adapters.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/parser/engine/adapters.py) to bridge declarative token stream parsing.

| Parser Category | Base Class / Interface | Role | Key File |
| --- | --- | --- | --- |
| Reasoning Parser | `ReasoningParser` | Separates chain-of-thought blocks from main content. | `vllm/reasoning/abs_reasoning_parsers.py` [vllm/reasoning/abs\_reasoning\_parsers.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/reasoning/abs_reasoning_parsers.py) |
| Tool Parser | `ToolParser` / `ParserEngineToolAdapter` | Extracts tool call parameters and function signatures. | `vllm/tool_parsers/abstract_tool_parser.py` [vllm/tool\_parsers/abstract\_tool\_parser.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/tool_parsers/abstract_tool_parser.py) |
| Delegating Parser | `DelegatingParser` | Composes a legacy ReasoningParser and ToolParser pair. | `vllm/parser/abstract_parser.py` [vllm/parser/abstract\_parser.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/parser/abstract_parser.py) |

Sources: `vllm/parser/abstract_parser.py:112-155` [vllm/parser/abstract\_parser.py112-155](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/parser/abstract_parser.py#L112-L155) `vllm/reasoning/abs_reasoning_parsers.py` [vllm/reasoning/abs\_reasoning\_parsers.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/reasoning/abs_reasoning_parsers.py) `vllm/tool_parsers/abstract_tool_parser.py` [vllm/tool\_parsers/abstract\_tool\_parser.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/tool_parsers/abstract_tool_parser.py)

---

## Structural Tag Registry

The structural tag registry (`vllm/tool_parsers/structural_tag_registry.py`) integrates Xgrammar formatting rules to enforce schema compliance during generation.

- **`get_model_structural_tag()`**: Returns the `StructuralTag` constraints for supported model families [vllm/tool\_parsers/structural\_tag\_registry.py200-207](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/tool_parsers/structural_tag_registry.py#L200-L207)
- **`resolve_tool_strictness()`**: Pins each tool's strictness attribute according to request parameters and the server-side `--tool-strict-level` configuration [vllm/tool\_parsers/structural\_tag\_registry.py175-198](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/tool_parsers/structural_tag_registry.py#L175-L198)
- **Supported Models**: Includes both Xgrammar built-in models (`llama`, `kimi`, `deepseek_r1`, `qwen_3_5`, etc.) and vLLM built-in models (`hermes`, `glm_4_7`, `kimi_k3`, `longcat`, `plamo3`) [vllm/tool\_parsers/structural\_tag\_registry.py70-87](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/tool_parsers/structural_tag_registry.py#L70-L87)

```
+-------------------------------------------------------------+
|                get_model_structural_tag()                   |
|  - Inspects model name, tool list, tool_choice, strictness  |
+-------------------------------------------------------------+
                               |
       +-----------------------+-----------------------+
       v                                               v
+-------------------------------+             +-------------------------------+
| Xgrammar Built-in Models      |             | vLLM Built-in Models          |
| (llama, kimi, deepseek_r1...) |             | (hermes, glm_4_7, plamo3...)  |
+-------------------------------+             +-------------------------------+
       |                                               |
       +-----------------------+-----------------------+
                               |
                               v
+-------------------------------------------------------------+
|                  xgrammar.StructuralTag                     |
|  Enforces grammar rules on decoding engine (FSM/token masks)|
+-------------------------------------------------------------+
```

Sources: `vllm/tool_parsers/structural_tag_registry.py:70-90` [vllm/tool\_parsers/structural\_tag\_registry.py70-90](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/tool_parsers/structural_tag_registry.py#L70-L90) `vllm/tool_parsers/structural_tag_registry.py:175-207` [vllm/tool\_parsers/structural\_tag\_registry.py175-207](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/tool_parsers/structural_tag_registry.py#L175-L207)

---

## Harmony Integration

`HarmonyParser` implements a structured conversation and tool-calling protocol for OpenAI's `gpt-oss` reasoning and tool-calling architectures (`openai/gpt-oss-20b`) [vllm/parser/harmony.py107-124](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/parser/harmony.py#L107-L124) [tests/parser/test\_harmony.py30](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/parser/test_harmony.py#L30-L30)

- **Channel Mapping**: Uses `_SegmentType.from_channel_and_recipient()` to classify output segments into `TOOL`, `REASONING`, `CONTENT`, or `IGNORE` based on message channels (`analysis`, `commentary`, `final`) and recipients [vllm/parser/harmony.py62-79](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/parser/harmony.py#L62-L79)
- **Streamable Parser**: Lazily instantiates `get_streamable_parser_for_assistant()` from `openai_harmony` to process token sequences and poll completed messages [vllm/parser/harmony.py136-149](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/parser/harmony.py#L136-L149)
- **Error Recovery**: Catches `HarmonyError` upon hitting non-terminal states during `flush()`, falling back to decoding raw accumulated tokens as final content [vllm/parser/harmony.py151-175](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/parser/harmony.py#L151-L175)

Sources: `vllm/parser/harmony.py:62-175` [vllm/parser/harmony.py62-175](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/parser/harmony.py#L62-L175) `tests/parser/test_harmony.py:30-68` [tests/parser/test\_harmony.py30-68](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/parser/test_harmony.py#L30-L68)

---

## Per-Model Parsers

vLLM provides an extensive collection of vendor-specific and model-specific tool parsers mapped in `vllm/tool_parsers/__init__.py` [vllm/tool\_parsers/\_\_init\_\_.py24-262](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/tool_parsers/__init__.py#L24-L262) Each parser caters to specific prompt framing, XML tags, JSON layouts, or Pythonic calling conventions.

| Parser Key | Parser Class | Vendor / Model Family | Key Implementation File |
| --- | --- | --- | --- |
| `deepseek_v3` / `deepseek_v4` | `DeepSeekV3ToolParser`, `DeepSeekV4EngineToolParser` | DeepSeek V3/V4 | `vllm/tool_parsers/deepseekv4_engine_tool_parser.py` [vllm/tool\_parsers/\_\_init\_\_.py29-48](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/tool_parsers/__init__.py#L29-L48) |
| `hermes` / `qwen3_json` | `Hermes2ProToolParser` | Hermes / Qwen JSON format | `vllm/tool_parsers/hermes_tool_parser.py` [vllm/tool\_parsers/\_\_init\_\_.py89-92](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/tool_parsers/__init__.py#L89-L92) |
| `glm47` | `Glm47MoeModelToolParser` | GLM-4 / GLM-4.7 MoE | `vllm/tool_parsers/glm47_moe_tool_parser.py` [vllm/tool\_parsers/\_\_init\_\_.py65-68](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/tool_parsers/__init__.py#L65-L68) |
| `kimi_k3` | `KimiK3ToolParser` | Kimi K3 | `vllm/tool_parsers/kimi_k3_tool_parser.py` [vllm/tool\_parsers/\_\_init\_\_.py129-132](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/tool_parsers/__init__.py#L129-L132) |
| `llama3_json` | `LlamaJsonEngineToolParser` | Llama 3.1/3.3 JSON tools | `vllm/tool_parsers/llama_json_engine_tool_parser.py` [vllm/tool\_parsers/\_\_init\_\_.py137-140](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/tool_parsers/__init__.py#L137-L140) |
| `plamo3` | `Plamo3EngineToolParser` | PLaMo 3 | `vllm/tool_parsers/plamo3_engine_tool_parser.py` [vllm/tool\_parsers/\_\_init\_\_.py177-180](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/tool_parsers/__init__.py#L177-L180) |

Sources: `vllm/tool_parsers/__init__.py:24-262` [vllm/tool\_parsers/\_\_init\_\_.py24-262](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/tool_parsers/__init__.py#L24-L262) `tests/tool_parsers/test_structural_tag_registry.py:40-67` [tests/tool\_parsers/test\_structural\_tag\_registry.py40-67](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/tool_parsers/test_structural_tag_registry.py#L40-L67)
