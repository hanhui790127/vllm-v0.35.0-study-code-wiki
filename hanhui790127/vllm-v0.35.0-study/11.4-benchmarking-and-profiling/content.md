# Benchmarking and Profiling

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/11.4-benchmarking-and-profiling
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Benchmarking and Profiling

Relevant source files

- [benchmarks/attention\_benchmarks/benchmark.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/attention_benchmarks/benchmark.py)
- [benchmarks/attention\_benchmarks/common.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/attention_benchmarks/common.py)
- [benchmarks/attention\_benchmarks/mla\_runner.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/attention_benchmarks/mla_runner.py)
- [benchmarks/attention\_benchmarks/runner.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/attention_benchmarks/runner.py)
- [benchmarks/backend\_request\_func.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/backend_request_func.py)
- [docs/benchmarking/cli.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/benchmarking/cli.md?plain=1)
- [recipes/models/MiniMaxAI/MiniMax-M3.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/recipes/models/MiniMaxAI/MiniMax-M3.yaml)
- [recipes/models/Qwen/Qwen3.8-2.4T-A95B.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/recipes/models/Qwen/Qwen3.8-2.4T-A95B.yaml)
- [recipes/models/Qwen/Qwen3.8-Flash-Next.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/recipes/models/Qwen/Qwen3.8-Flash-Next.yaml)
- [recipes/models/RecursiveSI/flint.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/recipes/models/RecursiveSI/flint.yaml)
- [recipes/models/deepseek-ai/DeepSeek-V4.1-Flash.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/recipes/models/deepseek-ai/DeepSeek-V4.1-Flash.yaml)
- [recipes/models/inclusionAI/Ling-3.0-flash-VL.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/recipes/models/inclusionAI/Ling-3.0-flash-VL.yaml)
- [recipes/models/inclusionAI/Ling-3.1-flash.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/recipes/models/inclusionAI/Ling-3.1-flash.yaml)
- [recipes/models/inclusionAI/Ming-3.0-asr-tiny.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/recipes/models/inclusionAI/Ming-3.0-asr-tiny.yaml)
- [recipes/models/moonshotai/Kimi-K3.1-Pro.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/recipes/models/moonshotai/Kimi-K3.1-Pro.yaml)
- [recipes/models/moonshotai/Kimi-K3.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/recipes/models/moonshotai/Kimi-K3.yaml)
- [recipes/models/thinkingmachines/Inkling-Small.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/recipes/models/thinkingmachines/Inkling-Small.yaml)
- [recipes/models/thinkingmachines/Inkling.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/recipes/models/thinkingmachines/Inkling.yaml)
- [rust/src/bench/tests/cli\_parity.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/bench/tests/cli_parity.rs)
- [rust/src/bench/tests/python\_serve\_flags.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/bench/tests/python_serve_flags.txt)
- [tests/benchmarks/test\_audio\_dataset.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/benchmarks/test_audio_dataset.py)
- [tests/benchmarks/test\_custom\_dataset\_chat\_template\_kwargs.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/benchmarks/test_custom_dataset_chat_template_kwargs.py)
- [tests/benchmarks/test\_custom\_dataset\_seed.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/benchmarks/test_custom_dataset_seed.py)
- [tests/benchmarks/test\_custom\_image\_dataset.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/benchmarks/test_custom_image_dataset.py)
- [tests/benchmarks/test\_endpoint\_request\_func\_timing.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/benchmarks/test_endpoint_request_func_timing.py)
- [tests/benchmarks/test\_random\_dataset.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/benchmarks/test_random_dataset.py)
- [tests/benchmarks/test\_random\_multimodal\_dataset\_video.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/benchmarks/test_random_multimodal_dataset_video.py)
- [tests/benchmarks/test\_responses\_request\_func.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/benchmarks/test_responses_request_func.py)
- [tests/benchmarks/test\_serve\_cache\_salt.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/benchmarks/test_serve_cache_salt.py)
- [tests/benchmarks/test\_serve\_cli.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/benchmarks/test_serve_cli.py)
- [tests/benchmarks/test\_skip\_tokenizer\_init.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/benchmarks/test_skip_tokenizer_init.py)
- [tests/benchmarks/test\_txt\_slices\_dataset.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/benchmarks/test_txt_slices_dataset.py)
- [tests/entrypoints/speech\_to\_text/correctness/test\_transcription\_api\_correctness.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/speech_to_text/correctness/test_transcription_api_correctness.py)
- [vllm/benchmarks/datasets/datasets.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/benchmarks/datasets/datasets.py)
- [vllm/benchmarks/lib/endpoint\_request\_func.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/benchmarks/lib/endpoint_request_func.py)
- [vllm/benchmarks/serve.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/benchmarks/serve.py)
- [vllm/transformers\_utils/processors/moondream3.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/transformers_utils/processors/moondream3.py)

## Overview and Scope

This page details the implementation of vLLM's benchmarking and profiling subsystems in version v0.35.0. This includes the `vllm bench` CLI client architecture, online serving throughput evaluation, benchmark dataset generators, attention kernel microbenchmarks, model forward timing sweeps, and model recipe configurations used to establish hardware performance baselines.

---

## 1. The `vllm bench` CLI and Serve Benchmarks

The online serving benchmark tool (`vllm bench serve`) evaluates vLLM OpenAI-compatible servers under simulated production traffic patterns [vllm/benchmarks/serve.py3-19](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/benchmarks/serve.py#L3-L19) The client side drives asynchronous concurrency using `aiohttp`, tracking metrics such as Time to First Token (TTFT), Inter-Token Latency (ITL), and Time Per Output Token (TPOT).

### Request Structures and Metrics Accounting

Requests are formulated as `RequestFuncInput` objects and executed via specialized endpoints. The response and its precise performance statistics are captured in `RequestFuncOutput` [vllm/benchmarks/lib/endpoint\_request\_func.py68-113](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/benchmarks/lib/endpoint_request_func.py#L68-L113)

```
```
@dataclass(slots=True)



class RequestFuncOutput:



generated_text: str = ""



success: bool = False



latency: float = 0.0



output_tokens: int = 0



ttft: float = 0.0  # Time to first token



itl: list[float] = field(default_factory=list)  # list of inter-token latencies



tpot: float = 0.0  # avg next-token latencies



prompt_len: int = 0



error: str = ""



status_code: int | None = None



start_time: float = 0.0



client_queue_time: float = 0.0



server_queue_time: float | None = None



server_ttft: float | None = None
```
```

*(See `vllm/benchmarks/lib/endpoint_request_func.py:91-113`)*

Streaming responses utilize `StreamedResponseHandler` to decode Server-Sent Events (SSE) chunks, separating chunk delivery timing to calculate precise decoding latencies [vllm/benchmarks/lib/endpoint\_request\_func.py25-64](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/benchmarks/lib/endpoint_request_func.py#L25-L64)

```
![架构图/流程图 1](figures/fig_001.svg)
```

*Figure 1: Online serving benchmark execution path.*

Sources: [vllm/benchmarks/serve.py3-45](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/benchmarks/serve.py#L3-L45) [vllm/benchmarks/lib/endpoint\_request\_func.py25-113](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/benchmarks/lib/endpoint_request_func.py#L25-L113)

---

## 2. Benchmark Datasets and Request Sampling

Dataset ingestion and prompt generation are coordinated via the `BenchmarkDataset` abstract base class and `SampleRequest` data structure [vllm/benchmarks/datasets/datasets.py73-193](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/benchmarks/datasets/datasets.py#L73-L193)

### Sample Request Definition

```
```
@dataclass(slots=True)



class SampleRequest:



prompt: str | list[str] | list[int] | list[list[int]] | list[dict]



prompt_len: int



expected_output_len: int = 0



multi_modal_data: MultiModalDataDict | dict | list[dict] | None = None



lora_request: LoRARequest | None = None



request_id: str | None = None



timestamp: float | None = None



chat_messages: list[dict[str, Any]] | None = None



request_overrides: dict | None = None
```
```

*(See `vllm/benchmarks/datasets/datasets.py:73-92`)*

### Supported Dataset Types

- **ShareGPT / ShareGPT4V / ShareGPT4Video**: Real-world multi-turn conversation traces containing text, images, or video tensors [docs/benchmarking/cli.md98-102](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/benchmarking/cli.md?plain=1#L98-L102)
- **Random (Synthetic)**: Generates random prompt and output lengths conforming to uniform or normal distributions [docs/benchmarking/cli.md104](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/benchmarking/cli.md?plain=1#L104-L104)
- **BurstGPT**: Poisson and bursty request arrival distributions based on public request logs [docs/benchmarking/cli.md103](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/benchmarking/cli.md?plain=1#L103-L103)
- **HuggingFace Evaluation Datasets**: Specialized suites including MT-Bench, GSM8K, HumanEval, and ASR audio datasets [docs/benchmarking/cli.md109-117](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/benchmarking/cli.md?plain=1#L109-L117)

Sources: [vllm/benchmarks/datasets/datasets.py73-193](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/benchmarks/datasets/datasets.py#L73-L193) [docs/benchmarking/cli.md98-119](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/benchmarking/cli.md?plain=1#L98-L119)

---

## 3. Attention and Kernel Microbenchmarks

Microbenchmarking for attention kernels is handled independently of the serving engine to isolate primitive execution performance across different backends (FlashAttention, FlashInfer, Triton, and Multi-Level Attention / MLA variants) [benchmarks/attention\_benchmarks/benchmark.py5-59](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/attention_benchmarks/benchmark.py#L5-L59)

### Benchmark Dispatch Logic

The universal attention benchmark parses batch specifications (e.g., query, key, value counts) and selects either standard or MLA runner paths [benchmarks/attention\_benchmarks/benchmark.py89-116](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/attention_benchmarks/benchmark.py#L89-L116)

```
```
def run_benchmark(config: BenchmarkConfig, **kwargs) -> BenchmarkResult:



try:



if is_mla_backend(config.backend):



return run_mla_benchmark(config, **kwargs)



else:



return run_standard_attention_benchmark(config)



except Exception as e:



error_msg = str(e) or repr(e)



return BenchmarkResult(



config=config,



mean_time=float("inf"),



median_time=float("inf"),



std_time=0,



min_time=float("inf"),



max_time=float("inf"),



error=error_msg,



)
```
```

*(See `benchmarks/attention_benchmarks/benchmark.py:89-116`)*

```
![架构图/流程图 2](figures/fig_002.svg)
```

*Figure 2: Attention microbenchmark routing.*

Sources: [benchmarks/attention\_benchmarks/benchmark.py5-116](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/attention_benchmarks/benchmark.py#L5-L116) [benchmarks/attention\_benchmarks/common.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/benchmarks/attention_benchmarks/common.py)

---

## 4. Profiler Tools and Model Forward Benchmarks

vLLM provides internal profiling control hooks and forward-pass timing CLIs for deep performance analysis.

### Profiling Endpoints

The endpoint request framework provides asynchronous profiler activation hooks (`async_request_profile`) that trigger server-side torch profiler snapshots via `/start_profile` and `/stop_profile` routes [vllm/benchmarks/lib/endpoint\_request\_func.py183-206](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/benchmarks/lib/endpoint_request_func.py#L183-L206)

```
```
async def async_request_profile(



api_url: str,



session: aiohttp.ClientSession,



extra_headers: dict | None = None,



) -> RequestFuncOutput:



_validate_api_url(



api_url,



"Profiling API",



{"start_profile", "stop_profile"},



)



...
```
```

*(See `vllm/benchmarks/lib/endpoint_request_func.py:183-206`)*

### Model Forward Benchmarks

`vllm bench forward` measures exact-batch execution times without network overhead, bypassing the serving queue [docs/benchmarking/cli.md12-48](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/benchmarking/cli.md?plain=1#L12-L48) It supports synthetic expert routing variations for Mixture-of-Experts (MoE) models using Zipf distributions:

```
```
vllm bench forward --model Qwen/Qwen3-30B-A3B \



--routing zipf --case decode=6*1@8192 --case prefill=2048
```
```

*(See `docs/benchmarking/cli.md:20-22`)*

Sources: [vllm/benchmarks/lib/endpoint\_request\_func.py183-206](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/benchmarks/lib/endpoint_request_func.py#L183-L206) [docs/benchmarking/cli.md12-48](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/benchmarking/cli.md?plain=1#L12-L48)

---

## 5. Model Recipes and Parameter Sweeps

Model recipes in `recipes/models/` store hardware-specific validation configurations, quantization variants (e.g., MXFP4, NVFP4, FP8), and recommended launch parameters used during performance regression suites [recipes/models/moonshotai/Kimi-K3.1-Pro.yaml1-53](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/recipes/models/moonshotai/Kimi-K3.1-Pro.yaml#L1-L53)

### Recipe Configuration Layout

Recipes configure operational flags such as attention backends, custom speculative decoding configurations (`dspark`, `eagle3`), and memory limits:

```
```
model:



model_id: "moonshotai/Kimi-K3.1-Pro"



min_vllm_version: "0.35.0"



architecture: moe



parameter_count: "2.8T"



context_length: 1048576



base_args:



- "--trust-remote-code"



- "--override-generation-config"



- '{"temperature":1.0,"top_p":0.95}'
```
```

*(See `recipes/models/moonshotai/Kimi-K3.1-Pro.yaml:25-53`)*

Sources: [recipes/models/moonshotai/Kimi-K3.1-Pro.yaml1-53](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/recipes/models/moonshotai/Kimi-K3.1-Pro.yaml#L1-L53) [recipes/models/moonshotai/Kimi-K3.yaml1-90](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/recipes/models/moonshotai/Kimi-K3.yaml#L1-L90) [recipes/models/deepseek-ai/DeepSeek-V4.1-Flash.yaml1-79](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/recipes/models/deepseek-ai/DeepSeek-V4.1-Flash.yaml#L1-L79)
