# Buildkite CI Pipelines

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/11.1-buildkite-ci-pipelines
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Buildkite CI Pipelines

Relevant source files

- [.buildkite/ci\_config\_intel.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/ci_config_intel.yaml)
- [.buildkite/hardware\_tests/intel\_xpu\_ci/test-intel.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/hardware_tests/intel_xpu_ci/test-intel.yaml)
- [.buildkite/image\_build/image\_build.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/image_build/image_build.sh)
- [.buildkite/image\_build/image\_build.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/image_build/image_build.yaml)
- [.buildkite/image\_build/image\_build\_arm64.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/image_build/image_build_arm64.sh)
- [.buildkite/image\_build/image\_build\_cpu.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/image_build/image_build_cpu.sh)
- [.buildkite/image\_build/image\_build\_hpu.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/image_build/image_build_hpu.sh)
- [.buildkite/image\_build/image\_build\_torch\_nightly.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/image_build/image_build_torch_nightly.sh)
- [.buildkite/image\_build/image\_build\_xpu.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/image_build/image_build_xpu.sh)
- [.buildkite/image\_build/zstd.hcl](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/image_build/zstd.hcl)
- [.buildkite/intel\_jobs/basic\_correctness\_intel.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/intel_jobs/basic_correctness_intel.yaml)
- [.buildkite/intel\_jobs/benchmarks\_intel.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/intel_jobs/benchmarks_intel.yaml)
- [.buildkite/intel\_jobs/distributed\_intel.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/intel_jobs/distributed_intel.yaml)
- [.buildkite/intel\_jobs/engine\_intel.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/intel_jobs/engine_intel.yaml)
- [.buildkite/intel\_jobs/entrypoints\_intel.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/intel_jobs/entrypoints_intel.yaml)
- [.buildkite/intel\_jobs/expert\_parallelism\_intel.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/intel_jobs/expert_parallelism_intel.yaml)
- [.buildkite/intel\_jobs/kernels\_intel.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/intel_jobs/kernels_intel.yaml)
- [.buildkite/intel\_jobs/lm\_eval\_intel.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/intel_jobs/lm_eval_intel.yaml)
- [.buildkite/intel\_jobs/lora\_intel.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/intel_jobs/lora_intel.yaml)
- [.buildkite/intel\_jobs/misc\_intel.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/intel_jobs/misc_intel.yaml)
- [.buildkite/intel\_jobs/model\_executor\_intel.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/intel_jobs/model_executor_intel.yaml)
- [.buildkite/intel\_jobs/models\_distributed\_intel.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/intel_jobs/models_distributed_intel.yaml)
- [.buildkite/intel\_jobs/models\_language\_intel.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/intel_jobs/models_language_intel.yaml)
- [.buildkite/intel\_jobs/models\_multimodal\_intel.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/intel_jobs/models_multimodal_intel.yaml)
- [.buildkite/intel\_jobs/quantization\_intel.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/intel_jobs/quantization_intel.yaml)
- [.buildkite/intel\_jobs/rust\_frontend\_intel.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/intel_jobs/rust_frontend_intel.yaml)
- [.buildkite/intel\_jobs/samplers\_intel.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/intel_jobs/samplers_intel.yaml)
- [.buildkite/intel\_jobs/test-intel.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/intel_jobs/test-intel.yaml)
- [.buildkite/release-pipeline.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/release-pipeline.yaml)
- [.buildkite/scripts/annotate-image-build.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/annotate-image-build.sh)
- [.buildkite/scripts/cleanup-nightly-builds.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/cleanup-nightly-builds.sh)
- [.buildkite/scripts/docker-build-metadata-args.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/docker-build-metadata-args.sh)
- [.buildkite/scripts/generate-and-upload-nightly-index.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/generate-and-upload-nightly-index.sh)
- [.buildkite/scripts/generate-nightly-index.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/generate-nightly-index.py)
- [.buildkite/scripts/hardware\_ci/run-intel-ci-test.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/hardware_ci/run-intel-ci-test.sh)
- [.buildkite/scripts/publish-release-images.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/publish-release-images.sh)
- [.buildkite/scripts/publish-zstd-image.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/publish-zstd-image.sh)
- [.buildkite/scripts/push-nightly-builds-cpu.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/push-nightly-builds-cpu.sh)
- [.buildkite/scripts/push-nightly-builds.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/push-nightly-builds.sh)
- [.buildkite/scripts/rocm/publish.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/rocm/publish.sh)
- [.buildkite/scripts/upload-rocm-wheels.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/upload-rocm-wheels.sh)
- [.buildkite/scripts/xpu/publish-triton-shim.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/xpu/publish-triton-shim.sh)
- [.buildkite/scripts/xpu/push-nightly-builds-xpu.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/xpu/push-nightly-builds-xpu.sh)
- [.buildkite/test-amd.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test-amd.yaml)
- [.buildkite/test\_areas/attention.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/attention.yaml)
- [.buildkite/test\_areas/basic\_correctness.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/basic_correctness.yaml)
- [.buildkite/test\_areas/benchmarks.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/benchmarks.yaml)
- [.buildkite/test\_areas/disaggregated.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/disaggregated.yaml)
- [.buildkite/test\_areas/distributed.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/distributed.yaml)
- [.buildkite/test\_areas/engine.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/engine.yaml)
- [.buildkite/test\_areas/entrypoints.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/entrypoints.yaml)
- [.buildkite/test\_areas/expert\_parallelism.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/expert_parallelism.yaml)
- [.buildkite/test\_areas/fault\_tolerance.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/fault_tolerance.yaml)
- [.buildkite/test\_areas/kernels.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/kernels.yaml)
- [.buildkite/test\_areas/lm\_eval.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/lm_eval.yaml)
- [.buildkite/test\_areas/lora.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/lora.yaml)
- [.buildkite/test\_areas/misc.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/misc.yaml)
- [.buildkite/test\_areas/models\_basic.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/models_basic.yaml)
- [.buildkite/test\_areas/models\_distributed.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/models_distributed.yaml)
- [.buildkite/test\_areas/models\_language.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/models_language.yaml)
- [.buildkite/test\_areas/models\_multimodal.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/models_multimodal.yaml)
- [.buildkite/test\_areas/pytorch.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/pytorch.yaml)
- [.buildkite/test\_areas/quantization.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/quantization.yaml)
- [.buildkite/test\_areas/rust\_frontend.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/rust_frontend.yaml)
- [.buildkite/test\_areas/spec\_decode.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/spec_decode.yaml)
- [.buildkite/test\_areas/torch\_abi.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/torch_abi.yaml)
- [docker/Dockerfile](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/Dockerfile)
- [docker/Dockerfile.cpu](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/Dockerfile.cpu)
- [docker/docker-bake-xpu.hcl](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/docker-bake-xpu.hcl)
- [docker/entrypoints/test\_vllm\_nonroot\_entrypoint.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/entrypoints/test_vllm_nonroot_entrypoint.sh)
- [docker/entrypoints/vllm-nonroot-entrypoint.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/entrypoints/vllm-nonroot-entrypoint.sh)
- [docker/versions.json](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/versions.json)
- [docs/assets/contributing/dockerfile-stages-dependency.png](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/assets/contributing/dockerfile-stages-dependency.png)
- [docs/benchmarking/README.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/benchmarking/README.md?plain=1)
- [docs/configuration/serve\_args.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/configuration/serve_args.md?plain=1)
- [docs/contributing/ci/nightly\_builds.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/contributing/ci/nightly_builds.md?plain=1)
- [docs/contributing/dockerfile/dockerfile.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/contributing/dockerfile/dockerfile.md?plain=1)
- [docs/deployment/docker.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/deployment/docker.md?plain=1)
- [docs/getting\_started/installation/gpu.cuda.inc.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/getting_started/installation/gpu.cuda.inc.md?plain=1)
- [requirements/cuda.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/cuda.txt)
- [requirements/rubin-prerelease.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/rubin-prerelease.txt)
- [requirements/test/kv\_connectors\_xpu.in](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/kv_connectors_xpu.in)
- [requirements/test/kv\_connectors\_xpu.overrides](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/kv_connectors_xpu.overrides)
- [requirements/test/kv\_connectors\_xpu.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/requirements/test/kv_connectors_xpu.txt)
- [tests/distributed/test\_context\_parallel.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/distributed/test_context_parallel.py)
- [tests/tools/test\_docker\_build\_metadata\_args.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/tools/test_docker_build_metadata_args.py)
- [tools/ci/kernel\_symbol\_map.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tools/ci/kernel_symbol_map.py)
- [tools/pre\_commit/test\_tethering\_allowlist.txt](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tools/pre_commit/test_tethering_allowlist.txt)

## Purpose and Scope

This wiki page details the Buildkite CI infrastructure for the vLLM study repository (`vllm-v0.35.0-study`). It covers the YAML schema used across `test_areas`, cross-platform execution via AMD ROCm and Intel XPU mirrors, selective test filtering via `source_file_dependencies`, test sharding, the language model evaluation harness (`lm-eval`), hardware-specific CI execution scripts, and the multi-architecture release packaging pipeline.

---

## 1. `test_areas` YAML Structure and Step Schema

The vLLM CI pipeline defines test suites modularly using YAML files stored under the `.buildkite/test_areas/` directory (e.g., `kernels.yaml`, `misc.yaml`, `distributed.yaml`, `lm_eval.yaml`). Each file specifies a logical `group` of test cases depending on image builds, followed by a list of step definitions.

The schema supports fields such as `label`, `key`, `automatic_shard`, `timeout_in_minutes`, `device`, `working_dir`, `source_file_dependencies`, and `commands`.

A representative configuration from `.buildkite/test_areas/kernels.yaml` illustrates a core kernel test step with an integrated AMD mirror:

```
```
group: Kernels



depends_on:



- image-build



steps:



- label: ":nvidia: (H200 MIG 35GB) Core Operation Kernels"



device: h200_35gb



key: kernels-core-operation-test



automatic_shard: true



timeout_in_minutes: 120



source_file_dependencies:



- csrc/



- tests/kernels/core



- vllm/kernels/triton/



working_dir: "/vllm-workspace/"



commands:



- pytest -v -s tests/kernels/core --ignore=tests/kernels/core/test_minimax_reduce_rms.py



mirror:



amd:



label: ":amd: (MI300) Core Operation Kernels"



dind: false



automatic_shard: true



device: mi300_1



timeout_in_minutes: 90



commands:



- pytest -v -s tests/kernels/core
```
```

Sources: [.buildkite/test\_areas/kernels.yaml1-90](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/kernels.yaml#L1-L90)

---

## 2. AMD and Intel Hardware Mirrors

To maintain cross-platform parity between NVIDIA, AMD, and Intel architectures without duplicating pipeline definitions, Buildkite configurations utilize embedded mirror blocks and separate hardware execution pipelines.

### AMD ROCm Mirrors

AMD test steps are defined inline beneath the NVIDIA steps using the `mirror.amd` dictionary in files like `.buildkite/test_areas/kernels.yaml` and `.buildkite/test_areas/models_basic.yaml`. These definitions are injected into Jinja templates (such as `test-template-amd.j2`) during pipeline generation [.buildkite/test-amd.yaml4-6](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test-amd.yaml#L4-L6) They configure ROCm-specific devices (e.g., `mi300_1`, `mi355_dpx`), target directories, and alternative dependencies like `vllm/_aiter_ops.py` and `vllm/platforms/rocm.py` [.buildkite/test\_areas/kernels.yaml17-34](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/kernels.yaml#L17-L34)

### Intel XPU Pipelines

Intel XPU integration runs via dedicated pipeline descriptors under `.buildkite/intel_jobs/test-intel.yaml`. These jobs execute containerized tests using specialized Kubernetes resource claim templates and hardware scripts.

Sources: [.buildkite/test-amd.yaml1-6](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test-amd.yaml#L1-L6) [.buildkite/test\_areas/kernels.yaml17-34](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/kernels.yaml#L17-L34) [.buildkite/intel\_jobs/test-intel.yaml1-110](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/intel_jobs/test-intel.yaml#L1-L110)

---

## 3. Source File Dependencies and Incremental Testing

To optimize CI resource consumption, Buildkite steps declare `source_file_dependencies`, a list of path prefixes or exclusion patterns (`!path/`) that dictate when a test step should execute. If a commit does not modify any files matching the dependencies for a given step, that step is skipped.

For instance, the `v1-sample` test step in `.buildkite/test_areas/misc.yaml` depends strictly on engine, configuration, model executor, and V1 code paths, while explicitly excluding KV transfer modules:

```
```
source_file_dependencies: &v1-sample-logits-deps



- vllm/config/



- vllm/distributed/



- "!vllm/distributed/kv_transfer/"



- vllm/engine/



- vllm/v1/



- tests/v1/sample
```
```

Sources: [.buildkite/test\_areas/misc.yaml10-27](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/misc.yaml#L10-L27) [.buildkite/test\_areas/kernels.yaml40-47](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/kernels.yaml#L40-L47)

---

## 4. Sharding and Parallel Execution

Test suites that require distribution or extended execution times are sharded across multiple parallel runners. Sharding is enabled by setting `automatic_shard: true` or specifying `parallelism: N` in step configurations [.buildkite/test-amd.yaml21-22](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test-amd.yaml#L21-L22)

Buildkite provides environment variables like `BUILDKITE_PARALLEL_JOB` and `BUILDKITE_PARALLEL_JOB_COUNT`, which are translated into pytest-native sharding flags:

```
```
export PYTEST_ADDOPTS="--num-shards=$$BUILDKITE_PARALLEL_JOB_COUNT --shard-id=$$BUILDKITE_PARALLEL_JOB"
```
```

This is utilized across Intel XPU V1 test steps and high-throughput model verification suites [.buildkite/intel\_jobs/test-intel.yaml94-105](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/intel_jobs/test-intel.yaml#L94-L105)

Sources: [.buildkite/test-amd.yaml21-22](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test-amd.yaml#L21-L22) [.buildkite/intel\_jobs/test-intel.yaml94-105](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/intel_jobs/test-intel.yaml#L94-L105)

---

## 5. LM-Eval Harness Integration

End-to-end correctness and generation regression tests are evaluated using the Language Model Evaluation Harness (`lm-eval`), configured within `.buildkite/test_areas/lm_eval.yaml`.

Steps in this file switch working directories to `.buildkite/lm-eval-harness` and execute correctness tests against model configuration lists [.buildkite/test\_areas/lm\_eval.yaml36-57](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/lm_eval.yaml#L36-L57):

```
```
- label: ":amd: (MI300 DPX) LM Eval Small Models Harness"



key: amd-lm-eval-small-models-harness



automatic_shard: true



working_dir: /vllm-workspace/.buildkite/lm-eval-harness



commands:



- pytest -s -v test_lm_eval_correctness.py --config-list-file=configs/models-small-rocm.txt
```
```

Similarly, GSM8K and watermarking correctness evaluations are driven via pytest suites:

```
```
pytest -s -v tests/evals/gsm8k/test_gsm8k_correctness.py --config-list-file=configs/models-small.yaml
```
```

Sources: [.buildkite/test\_areas/lm\_eval.yaml36-79](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/lm_eval.yaml#L36-L79)

---

## 6. Hardware CI Scripts

Hardware execution relies on wrapper scripts that set up runtime parameters, environment flags, and backend engines before launching test commands.

- **Intel Execution Wrapper**: `.buildkite/scripts/hardware_ci/run-intel-test.sh` wraps offline inference commands, setting up the XPU device environment and executing generation tests with specified flags (`--enforce-eager`, `-tp 2`, `--quantization`) [.buildkite/intel\_jobs/test-intel.yaml35-50](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/intel_jobs/test-intel.yaml#L35-L50)
- **KV Offload and Connector Scripts**: Scripts such as `/vllm-workspace/.buildkite/scripts/install-kv-offload.sh` and `/vllm-workspace/.buildkite/scripts/check-kv-connectors.sh` prepare peer-to-peer storage mounts and initialize KV connector test fixtures [.buildkite/test\_areas/misc.yaml147-192](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/misc.yaml#L147-L192)

Sources: [.buildkite/intel\_jobs/test-intel.yaml35-50](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/intel_jobs/test-intel.yaml#L35-L50) [.buildkite/test\_areas/misc.yaml147-192](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/test_areas/misc.yaml#L147-L192)

---

## 7. Release Pipeline and Multi-Architecture Wheel Packaging

The release workflow is managed through `.buildkite/release-pipeline.yaml`. It coordinates multi-stage container builds using Docker buildx and `docker/Dockerfile`, compiling custom CUDA extensions across architectures [docker/Dockerfile25-50](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/Dockerfile#L25-L50)

### Architecture Target Variables

The pipeline defines CUDA architecture matrix strings via environment variables:

```
```
env:



CUDA_ARCH_X86: "7.5 8.0 8.6 8.9 9.0 10.0 12.0"



CUDA_ARCH_AARCH64: "8.0 8.7 8.9 9.0 10.0 11.0 12.0"
```
```

### Wheel Compilation and Artifact Publishing

Build steps build wheels inside manylinux builder containers, extract the artifacts, upload them to S3 buckets, and annotate the Buildkite UI [.buildkite/release-pipeline.yaml21-51](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/release-pipeline.yaml#L21-L51):

Sources: [.buildkite/release-pipeline.yaml7-51](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/release-pipeline.yaml#L7-L51) [docker/Dockerfile25-50](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docker/Dockerfile#L25-L50)
