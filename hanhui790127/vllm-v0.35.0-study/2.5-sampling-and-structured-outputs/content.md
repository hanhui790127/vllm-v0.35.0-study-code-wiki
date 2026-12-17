# Sampling and Structured Outputs

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/2.5-sampling-and-structured-outputs
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Sampling and Structured Outputs

Relevant source files

- [csrc/cpu/shm.cpp](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/cpu/shm.cpp)
- [docs/assets/models/pooling\_models/cheat\_sheet.svg](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/assets/models/pooling_models/cheat_sheet.svg)
- [docs/assets/models/pooling\_models/pooling\_types.svg](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/assets/models/pooling_models/pooling_types.svg)
- [docs/assets/models/pooling\_models/score\_types.svg](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/assets/models/pooling_models/score_types.svg)
- [docs/configuration/README.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/configuration/README.md?plain=1)
- [docs/getting\_started/installation/cpu.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/getting_started/installation/cpu.md?plain=1)
- [docs/getting\_started/installation/gpu.apple.inc.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/getting_started/installation/gpu.apple.inc.md?plain=1)
- [docs/models/generative\_models.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/models/generative_models.md?plain=1)
- [tests/entrypoints/llm/test\_struct\_output\_generate.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/llm/test_struct_output_generate.py)
- [tests/model\_executor/test\_triton\_dispatcher.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/test_triton_dispatcher.py)
- [tests/samplers/test\_beam\_search.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/samplers/test_beam_search.py)
- [tests/samplers/test\_beam\_search\_online.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/samplers/test_beam_search_online.py)
- [tests/utils\_/test\_cpu\_resource\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/utils_/test_cpu_resource_utils.py)
- [tests/v1/e2e/general/accuracy\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/e2e/general/accuracy_utils.py)
- [tests/v1/e2e/general/test\_async\_scheduling\_accuracy.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/e2e/general/test_async_scheduling_accuracy.py)
- [tests/v1/e2e/general/test\_min\_tokens.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/e2e/general/test_min_tokens.py)
- [tests/v1/e2e/spec\_decode/test\_distribution\_shift.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/e2e/spec_decode/test_distribution_shift.py)
- [tests/v1/sample/test\_sampling\_params\_e2e.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/sample/test_sampling_params_e2e.py)
- [tests/v1/sample/test\_topk\_topp\_sampler.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/sample/test_topk_topp_sampler.py)
- [tests/v1/spec\_decode/test\_mtp\_structured\_output.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/spec_decode/test_mtp_structured_output.py)
- [tests/v1/structured\_output/test\_backend\_guidance.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/structured_output/test_backend_guidance.py)
- [tests/v1/structured\_output/test\_backend\_outlines.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/structured_output/test_backend_outlines.py)
- [tests/v1/structured\_output/test\_backend\_xgrammar.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/structured_output/test_backend_xgrammar.py)
- [tests/v1/structured\_output/test\_backend\_xgrammar\_stop\_tokens.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/structured_output/test_backend_xgrammar_stop_tokens.py)
- [tests/v1/structured\_output/test\_grammar\_backends.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/structured_output/test_grammar_backends.py)
- [tests/v1/structured\_output/test\_request.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/structured_output/test_request.py)
- [tests/v1/structured\_output/test\_structured\_output\_manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/structured_output/test_structured_output_manager.py)
- [tests/v1/structured\_output/test\_validation.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/structured_output/test_validation.py)
- [tests/v1/worker/test\_gpu\_bad\_words.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_bad_words.py)
- [tests/v1/worker/test\_gpu\_logit\_bias.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/worker/test_gpu_logit_bias.py)
- [vllm/distributed/device\_communicators/cpu\_communicator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/distributed/device_communicators/cpu_communicator.py)
- [vllm/entrypoints/generate/beam\_search/offline.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/generate/beam_search/offline.py)
- [vllm/entrypoints/generate/beam\_search/online.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/generate/beam_search/online.py)
- [vllm/entrypoints/generate/beam\_search/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/generate/beam_search/utils.py)
- [vllm/sampling\_params.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/sampling_params.py)
- [vllm/triton\_utils/dispatcher.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/triton_utils/dispatcher.py)
- [vllm/utils/cpu\_resource\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/utils/cpu_resource_utils.py)
- [vllm/utils/ompmultiprocessing.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/utils/ompmultiprocessing.py)
- [vllm/v1/core/sched/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/sched/utils.py)
- [vllm/v1/sample/ops/topk\_topp\_sampler.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/sample/ops/topk_topp_sampler.py)
- [vllm/v1/sample/ops/topk\_topp\_triton.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/sample/ops/topk_topp_triton.py)
- [vllm/v1/structured\_output/\_\_init\_\_.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/structured_output/__init__.py)
- [vllm/v1/structured\_output/backend\_guidance.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/structured_output/backend_guidance.py)
- [vllm/v1/structured\_output/backend\_outlines.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/structured_output/backend_outlines.py)
- [vllm/v1/structured\_output/backend\_types.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/structured_output/backend_types.py)
- [vllm/v1/structured\_output/backend\_xgrammar.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/structured_output/backend_xgrammar.py)
- [vllm/v1/structured\_output/request.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/structured_output/request.py)
- [vllm/v1/structured\_output/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/structured_output/utils.py)
- [vllm/v1/worker/cpu/shm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/cpu/shm.py)
- [vllm/v1/worker/cpu\_worker.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/cpu_worker.py)
- [vllm/v1/worker/gpu/sample/bad\_words.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/sample/bad_words.py)
- [vllm/v1/worker/gpu/sample/logit\_bias.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/sample/logit_bias.py)
- [vllm/v1/worker/gpu/sample/penalties.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/sample/penalties.py)
- [vllm/v1/worker/gpu/structured\_outputs.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/structured_outputs.py)

## Purpose and Scope

This page details the sampling and structured output subsystems in vLLM (specifically targeting the V1 engine architecture). It covers configuration parameters (`SamplingParams`, `StructuredOutputsParams`), sampling operations (such as top-k/top-p samplers, penalties, logit bias, and gumbel/random sampling), and integration with structured output backends like `xgrammar`, `outlines`, and `guidance`.

---

## 1. Sampling Parameters and Types

Text generation behavior is controlled by `SamplingParams` defined in `vllm/sampling_params.py`. This class governs standard decoding hyperparameters, constraints, and structured output definitions.

- **Sampling Types (`SamplingType`)**: Distinguishes between greedy decoding (`GREEDY = 0`), random sampling (`RANDOM = 1`), and seeded random sampling (`RANDOM_SEED = 2`) [vllm/sampling\_params.py:94-98].
- **Structured Outputs Configuration**: `StructuredOutputsParams` handles constraints like JSON schemas, regex patterns, choices, grammars, and structural tags [vllm/sampling\_params.py:101-114].
- **Repetition Detection**: `RepetitionDetectionParams` controls N-gram pattern analysis to prevent degenerate repetition [vllm/sampling\_params.py:172-187].

---

## 2. Top-K/Top-P Samplers and Acceleration Kernels

Sampling operators in vLLM V1 execute optimized kernels depending on hardware platform and library support.

- **FlashInfer Sampler**: On CUDA devices with sufficient SMs (>16), vLLM can delegate top-k/top-p sampling to FlashInfer (`vllm/v1/sample/ops/topk_topp_sampler.py`) [vllm/v1/sample/ops/topk\_topp\_sampler.py:70-131].
- **Triton Qrita Kernels**: Combined Top-K and Top-P operations can use Triton-based implementations (`_topk_topp_kernel` in `vllm/v1/sample/ops/topk_topp_triton.py`), applying pivot-based truncation and selection based on Park et al. (2026) [vllm/v1/sample/ops/topk\_topp\_triton.py:3-132].
- **Fallback PyTorch/CPU Path**: When specialized kernels are unavailable or disabled, workers fall back to reference implementations (`apply_top_k_top_p_pytorch` / CPU paths).

---

## 3. Penalties, Logit Biases, and Bad Words

Logit processors modify raw model outputs prior to sampling. These are implemented in worker-side modules (`vllm/v1/worker/gpu/sample/`).

- **Penalties**: Frequency and presence penalties discourage token looping based on history [vllm/v1/worker/gpu/sample/penalties.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/sample/penalties.py)
- **Logit Bias**: Adds fixed or relative weights to explicit token IDs [vllm/v1/worker/gpu/sample/logit\_bias.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/sample/logit_bias.py)
- **Bad Words**: Masks specific token sequences from being generated [vllm/v1/worker/gpu/sample/bad\_words.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/sample/bad_words.py)

---

## 4. Structured Output Backends

The engine coordinates structured output compilation and bitmask generation via `StructuredOutputManager` (`vllm/v1/structured_output/__init__.py`) [vllm/v1/structured\_output/**init**.py:52-115]. Supported backends include:

- **XgrammarBackend (`backend_xgrammar.py`)**: Uses `xgrammar` library to compile JSON schemas, regexes, and grammars into token constraint bitmasks without special token conflicts [vllm/v1/structured\_output/backend\_xgrammar.py:38-162].
- **GuidanceBackend (`backend_guidance.py`)**: Integrates Guidance grammars [vllm/v1/structured\_output/**init**.py:143].
- **OutlinesBackend (`backend_outlines.py`)**: Integrates Outlines regex/JSON compilation [vllm/v1/structured\_output/**init**.py:149-156].

---

## 5. Request Validation and Guardrails

Input requests containing structured outputs or sampling constraints undergo strict validation prior to engine scheduling (`tests/v1/structured_output/test_validation.py`) [tests/v1/structured\_output/test\_validation.py:3-64].

- **Diffusion Guard**: Ensures structured outputs are rejected for diffusion models with appropriate validation errors [tests/v1/structured\_output/test\_validation.py:51-64].
- **Nesting Limits**: Enforces `MAX_STRUCTURED_OUTPUT_JSON_NESTING` (default 64 levels) to prevent recursion exhaustion during grammar generation [vllm/sampling\_params.py:39-42, tests/v1/structured\_output/test\_validation.py:150-184].
- **NUL Byte Checks**: Rejects invalid regex patterns containing NUL bytes (`\x00`) immediately [tests/v1/structured\_output/test\_validation.py:110-133].

Sources: `vllm/sampling_params.py`, `vllm/v1/sample/ops/topk_topp_sampler.py`, `vllm/v1/structured_output/__init__.py`, `vllm/v1/structured_output/backend_xgrammar.py`, `tests/v1/structured_output/test_validation.py`
