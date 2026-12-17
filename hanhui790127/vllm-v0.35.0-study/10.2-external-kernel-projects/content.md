# External Kernel Projects

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/10.2-external-kernel-projects
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# External Kernel Projects

Relevant source files

- [.buildkite/check-torch-abi.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/check-torch-abi.py)
- [.buildkite/ci\_config.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/ci_config.yaml)
- [cmake/external\_projects/deepgemm.cmake](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/external_projects/deepgemm.cmake)
- [cmake/external\_projects/flashkda.cmake](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/external_projects/flashkda.cmake)
- [cmake/external\_projects/vllm\_flash\_attn.cmake](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/external_projects/vllm_flash_attn.cmake)
- [csrc/flashkda\_registration.cpp](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/flashkda_registration.cpp)
- [docs/design/attention\_backends.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/design/attention_backends.md?plain=1)
- [tests/kernels/attention/test\_attention\_selector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_attention_selector.py)
- [tests/kernels/attention/test\_flash\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_flash_attn.py)
- [tests/kernels/attention/test\_flash\_attn\_interface.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_flash_attn_interface.py)
- [tests/kernels/attention/test\_triton\_unified\_attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_triton_unified_attention.py)
- [tests/kernels/attention/test\_use\_trtllm\_attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/attention/test_use_trtllm_attention.py)
- [tests/kernels/moe/test\_deep\_gemm\_mega\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/kernels/moe/test_deep_gemm_mega_moe.py)
- [tests/model\_executor/test\_deep\_gemm\_warmup.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/model_executor/test_deep_gemm_warmup.py)
- [tests/models/quantization/test\_fp8.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/models/quantization/test_fp8.py)
- [tests/quantization/test\_per\_token\_kv\_cache.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/quantization/test_per_token_kv_cache.py)
- [tests/v1/attention/test\_attention\_backends.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_attention_backends.py)
- [tests/v1/attention/test\_flashinfer\_dcp\_spec\_reorder.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_flashinfer_dcp_spec_reorder.py)
- [tests/v1/attention/test\_flashinfer\_mla\_sparse\_sm90.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_flashinfer_mla_sparse_sm90.py)
- [tests/v1/attention/test\_mm\_prefix.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_mm_prefix.py)
- [tests/v1/attention/test\_triton\_attn\_metadata\_builder.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_triton_attn_metadata_builder.py)
- [tests/v1/attention/test\_triton\_attn\_segments.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_triton_attn_segments.py)
- [tests/v1/attention/test\_trtllm\_attention\_integration.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/attention/test_trtllm_attention_integration.py)
- [tools/build\_deepgemm\_C.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tools/build_deepgemm_C.py)
- [tools/check\_wheel\_deepgemm.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tools/check_wheel_deepgemm.py)
- [vllm/model\_executor/layers/fused\_moe/deep\_gemm\_mega\_moe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/deep_gemm_mega_moe.py)
- [vllm/model\_executor/layers/fused\_moe/prepare\_megamoe.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/fused_moe/prepare_megamoe.py)
- [vllm/model\_executor/layers/quantization/kv\_cache.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/layers/quantization/kv_cache.py)
- [vllm/model\_executor/warmup/deep\_gemm\_warmup.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/warmup/deep_gemm_warmup.py)
- [vllm/v1/attention/backend.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backend.py)
- [vllm/v1/attention/backends/composite.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/composite.py)
- [vllm/v1/attention/backends/fa\_utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/fa_utils.py)
- [vllm/v1/attention/backends/flash\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/flash_attn.py)
- [vllm/v1/attention/backends/flash\_attn\_diffkv.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/flash_attn_diffkv.py)
- [vllm/v1/attention/backends/flashinfer.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/flashinfer.py)
- [vllm/v1/attention/backends/mla/flashinfer\_mla\_sparse\_sm90.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/mla/flashinfer_mla_sparse_sm90.py)
- [vllm/v1/attention/backends/registry.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/registry.py)
- [vllm/v1/attention/backends/triton\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/triton_attn.py)
- [vllm/v1/attention/backends/triton\_flash\_attn.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/triton_flash_attn.py)
- [vllm/v1/attention/backends/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/utils.py)
- [vllm/v1/attention/ops/int4\_per\_token\_head.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/ops/int4_per_token_head.py)
- [vllm/v1/attention/ops/triton\_attention\_helpers.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/ops/triton_attention_helpers.py)
- [vllm/v1/attention/ops/triton\_reshape\_and\_cache\_flash.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/ops/triton_reshape_and_cache_flash.py)
- [vllm/v1/attention/ops/triton\_unified\_attention.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/ops/triton_unified_attention.py)
- [vllm/vllm\_flash\_attn/flash\_attn\_interface.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/vllm_flash_attn/flash_attn_interface.py)

This page details the integration, build pipelines, binary packaging, and warmup mechanisms for external kernel projects utilized by vLLM v0.35.0-study. These external dependencies—including `vllm_flash_attn`, FlashMLA, DeepGEMM, and FlashKDA—are managed via isolated CMake modules (`cmake/external_projects/`), strict PyTorch stable ABI verification `.buildkite/check-torch-abi.py`, and specialized JIT kernel warmup phases [vllm/model\_executor/warmup/deep\_gemm\_warmup.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/warmup/deep_gemm_warmup.py) to eliminate runtime compilation latency.

---

## 1. External Project CMake Integrations

vLLM delegates the compilation of high-performance custom attention and matrix multiplication operators to vendored and fetched external repositories using CMake's `FetchContent` and custom build wrappers.

### `vllm_flash_attn` Integration

The `vllm_flash_attn` project provides optimized FlashAttention implementations (FA2, FA3, and FA4 CuteDSL kernels) [cmake/external\_projects/vllm\_flash\_attn.cmake](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/external_projects/vllm_flash_attn.cmake)

- **Architecture Mapping**: It parses `CUDA_ARCHS` to configure `VLLM_GPU_ARCHES` with real architectures (`-real`) since CUDA compilation flags are set per-file [cmake/external\_projects/vllm\_flash\_attn.cmake1-10](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/external_projects/vllm_flash_attn.cmake#L1-L10)
- **Source Override**: Local development is supported by setting the `VLLM_FLASH_ATTN_SRC_DIR` environment variable, which overrides the upstream git repository `https://github.com/vllm-project/flash-attention.git` [cmake/external\_projects/vllm\_flash\_attn.cmake24-46](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/external_projects/vllm_flash_attn.cmake#L24-L46)
- **Component Packaging**: Install rules segment the build into specific components (`_vllm_fa2_C`, `_vllm_fa3_C`, and `_vllm_fa4_cutedsl_C`), rewriting imports dynamically to match vLLM's package structure [cmake/external\_projects/vllm\_flash\_attn.cmake19-116](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/external_projects/vllm_flash_attn.cmake#L19-L116)

### DeepGEMM Integration

DeepGEMM supplies FP8 and mixed-precision block-scaled general matrix multiplication routines for Hopper (SM90) and Blackwell (SM100/SM120) architectures [cmake/external\_projects/deepgemm.cmake76-98](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/external_projects/deepgemm.cmake#L76-L98)

- **Local vs Upstream**: Controlled via `DEEPGEMM_SRC_DIR`, defaulting to upstream repository `https://github.com/vllm-project/DeepGEMM.git` pinned at tag `44cba7d28066182852005c59052f035ebc18e211` [cmake/external\_projects/deepgemm.cmake7-48](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/external_projects/deepgemm.cmake#L7-L48)
- **Extension Build Pipeline**: The custom target `_deep_gemm_C` invokes `tools/build_deepgemm_C.py` to compile a CPython limited-API extension (`_C_extension.abi3.so`) [cmake/external\_projects/deepgemm.cmake133-146](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/external_projects/deepgemm.cmake#L133-L146) and install it into `vllm/third_party/deep_gemm/` [cmake/external\_projects/deepgemm.cmake148-153](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/external_projects/deepgemm.cmake#L148-L153)

### FlashKDA Integration

FlashKDA [cmake/external\_projects/flashkda.cmake](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/external_projects/flashkda.cmake) and [csrc/flashkda\_registration.cpp](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/flashkda_registration.cpp) integrate recurrent kernel bindings and metadata routers for linear and recurrent attention architectures (e.g., Gated Delta Networks and KDA variants).

Sources: [cmake/external\_projects/vllm\_flash\_attn.cmake1-116](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/external_projects/vllm_flash_attn.cmake#L1-L116), [cmake/external\_projects/deepgemm.cmake1-159](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/external_projects/deepgemm.cmake#L1-L159), [cmake/external\_projects/flashkda.cmake1-40](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/external_projects/flashkda.cmake#L1-L40)

---

## 2. Torch Stable ABI Verification

To maintain binary compatibility across PyTorch releases without requiring recompilation of every native extension, vLLM enforces strict stable ABI checks in CI.

- **Check Script**: The script [.buildkite/check-torch-abi.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/check-torch-abi.py) verifies that compiled modules (such as DeepGEMM and attention extensions) conform to CPython limited API (`abi3`) standards and reference stable PyTorch entry points.
- **ABI Compliance**: Extensions link against the PyTorch 2.11 stable ABI headers while requiring PyTorch 2.14+ runtime environments, ensuring symbol resolution avoids private or version-locked internal PyTorch symbols [cmake/external\_projects/deepgemm.cmake47](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/external_projects/deepgemm.cmake#L47-L47)

Sources: [.buildkite/check-torch-abi.py1-80](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/check-torch-abi.py#L1-L80), [cmake/external\_projects/deepgemm.cmake45-48](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/cmake/external_projects/deepgemm.cmake#L45-L48)

---

## 3. Warmup of JIT Kernels

JIT-compiled kernels (such as DeepGEMM's block-scaled GEMMs and FA4 dense attention kernels) require explicit warmup phases during worker initialization to compile PTX/SASS and populate internal driver caches before serving inference requests.

### DeepGEMM Warmup Pipeline

DeepGEMM kernels are JIT-compiled dynamically based on runtime matrix dimensions ($M, N, K$) and block configurations. The warmup engine [vllm/model\_executor/warmup/deep\_gemm\_warmup.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/warmup/deep_gemm_warmup.py) preemptively triggers these JIT compilations:

1. **Optimal $M$ Generation**: `_generate_optimal_warmup_m_values()` computes discrete batch sizes and wave quantization boundaries matching DeepGEMM heuristic layout candidates [vllm/model\_executor/warmup/deep\_gemm\_warmup.py57-102](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/warmup/deep_gemm_warmup.py#L57-L102)
2. **MoE & Linear Extraction**: `_fused_moe_grouped_gemm_may_use_deep_gemm()` and `_deep_gemm_linear_data()` inspect model layers (e.g., DeepSeek-V4, Qwen4-Exp Mega MoE blocks) to extract weights and block scales [vllm/model\_executor/warmup/deep\_gemm\_warmup.py132-169](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/warmup/deep_gemm_warmup.py#L132-L169)
3. **Execution**: Warmup dispatchers invoke `fp8_gemm_nt()` and `m_grouped_fp8_gemm_nt_contiguous()` across the generated $M$ values [vllm/model\_executor/warmup/deep\_gemm\_warmup.py32-40](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/warmup/deep_gemm_warmup.py#L32-L40)

### FA4 Dense Attention Kernel JIT Warmup

The FA4 attention backend implements `FA4DenseAttentionKernel`, subclassing `VllmJitKernel` [vllm/v1/attention/backends/flash\_attn.py99-101](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/flash_attn.py#L99-L101)

- **Compile Keys**: `FA4DenseAttentionKernel.CompileKey` defines configuration dimensions including query stage, precision dtype, head count ratios, head dimension, page size, window spans, softcap values, and SplitKV splits [vllm/v1/attention/backends/flash\_attn.py102-120](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/flash_attn.py#L102-L120)
- **Warmup Execution**: `get_warmup_keys()` iterates over supported hardware capabilities (Hopper/Blackwell SM90/SM100) and compiles corresponding attention variants during worker startup [vllm/v1/attention/backends/flash\_attn.py167-203](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/flash_attn.py#L167-L203)

Sources: [vllm/model\_executor/warmup/deep\_gemm\_warmup.py57-144](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/model_executor/warmup/deep_gemm_warmup.py#L57-L144), [vllm/v1/attention/backends/flash\_attn.py99-203](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/attention/backends/flash_attn.py#L99-L203)
