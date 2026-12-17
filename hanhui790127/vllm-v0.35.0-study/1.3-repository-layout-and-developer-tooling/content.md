# Repository Layout and Developer Tooling

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/1.3-repository-layout-and-developer-tooling
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Repository Layout and Developer Tooling

Relevant source files

- [.agents/skills/add-cli-arg/SKILL.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.agents/skills/add-cli-arg/SKILL.md?plain=1)
- [.buildkite/image\_build/amd\_rocm\_cache.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/image_build/amd_rocm_cache.yaml)
- [.buildkite/scripts/rocm/build.sh](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.buildkite/scripts/rocm/build.sh)
- [.github/CODEOWNERS](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/CODEOWNERS)
- [.github/mergify.yml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/mergify.yml)
- [.github/workflows/\_reusable-add-label-automerge.yml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/_reusable-add-label-automerge.yml)
- [.github/workflows/\_reusable-notify-ci-authorized.yml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/_reusable-notify-ci-authorized.yml)
- [.github/workflows/\_reusable-pre-commit.yml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/_reusable-pre-commit.yml)
- [.github/workflows/\_reusable-record-ci-approval.yml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/_reusable-record-ci-approval.yml)
- [.github/workflows/\_reusable-rocm-image-cache.yml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/_reusable-rocm-image-cache.yml)
- [.github/workflows/\_reusable-run-ci-command.yml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/_reusable-run-ci-command.yml)
- [.github/workflows/add\_label\_automerge.yml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/add_label_automerge.yml)
- [.github/workflows/buf.yml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/buf.yml)
- [.github/workflows/ci-command-tests.yml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/ci-command-tests.yml)
- [.github/workflows/issue\_autolabel.yml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/issue_autolabel.yml)
- [.github/workflows/macos-smoke-test.yml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/macos-smoke-test.yml)
- [.github/workflows/new\_pr\_bot.yml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/new_pr_bot.yml)
- [.github/workflows/notify-ci-authorized.yml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/notify-ci-authorized.yml)
- [.github/workflows/pre-commit.yml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/pre-commit.yml)
- [.github/workflows/proto-crate.yml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/proto-crate.yml)
- [.github/workflows/recipes-preview.yml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/recipes-preview.yml)
- [.github/workflows/record-ci-approval.yml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/record-ci-approval.yml)
- [.github/workflows/rocm-image-cache.yml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/rocm-image-cache.yml)
- [.github/workflows/run-ci-command.yml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/run-ci-command.yml)
- [.github/workflows/scripts/run\_ci\_command.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/scripts/run_ci_command.py)
- [.github/workflows/scripts/test\_model\_labels.cjs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/scripts/test_model_labels.cjs)
- [.github/workflows/scripts/test\_run\_ci\_command.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/scripts/test_run_ci_command.py)
- [.github/workflows/stale.yml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/stale.yml)
- [.gitignore](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.gitignore)
- [.pre-commit-config.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.pre-commit-config.yaml)
- [CLAUDE.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/CLAUDE.md?plain=1)
- [SECURITY.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/SECURITY.md?plain=1)
- [csrc/CLAUDE.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/CLAUDE.md?plain=1)
- [docs/benchmarking/dashboard.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/benchmarking/dashboard.md?plain=1)
- [docs/community/reviewers.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/community/reviewers.md?plain=1)
- [docs/contributing/README.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/contributing/README.md?plain=1)
- [docs/contributing/editing-agent-instructions.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/contributing/editing-agent-instructions.md?plain=1)
- [docs/contributing/labels.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/contributing/labels.md?plain=1)
- [docs/contributing/vulnerability\_management.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/contributing/vulnerability_management.md?plain=1)
- [docs/features/quantization/llm\_compressor/fp8.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/quantization/llm_compressor/fp8.md?plain=1)
- [docs/features/speculative\_decoding/README.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/speculative_decoding/README.md?plain=1)
- [docs/features/speculative\_decoding/draft\_model.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/speculative_decoding/draft_model.md?plain=1)
- [docs/features/speculative\_decoding/fly.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/speculative_decoding/fly.md?plain=1)
- [docs/features/speculative\_decoding/n\_gram.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/speculative_decoding/n_gram.md?plain=1)
- [docs/governance/committers.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/governance/committers.md?plain=1)
- [docs/governance/process.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/governance/process.md?plain=1)
- [pyproject.toml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/pyproject.toml)
- [rust/CLAUDE.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/CLAUDE.md?plain=1)
- [rust/proto/Cargo.toml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/proto/Cargo.toml)
- [rust/proto/README.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/proto/README.md?plain=1)
- [rust/proto/buf.yaml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/proto/buf.yaml)
- [rust/proto/build.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/proto/build.rs)
- [rust/proto/src/lib.rs](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/proto/src/lib.rs)
- [rust/src/bench/CLAUDE.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/bench/CLAUDE.md?plain=1)
- [tests/CLAUDE.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/CLAUDE.md?plain=1)
- [tests/tools/test\_check\_agent\_files.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/tools/test_check_agent_files.py)
- [tests/tools/test\_rocm\_build.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/tools/test_rocm_build.py)
- [tools/pre\_commit/check\_agent\_files.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tools/pre_commit/check_agent_files.py)
- [tools/pre\_commit/check\_label\_rules.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tools/pre_commit/check_label_rules.py)
- [tools/pre\_commit/model\_label\_cases.json](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tools/pre_commit/model_label_cases.json)
- [vllm/models/deepseek\_v41/nvidia/specialized\_decode/CLAUDE.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/models/deepseek_v41/nvidia/specialized_decode/CLAUDE.md?plain=1)
- [vllm/parser/CLAUDE.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/parser/CLAUDE.md?plain=1)
- [vllm/reasoning/CLAUDE.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/reasoning/CLAUDE.md?plain=1)
- [vllm/tool\_parsers/CLAUDE.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/tool_parsers/CLAUDE.md?plain=1)
- [vllm/v1/worker/gpu/spec\_decode/fly.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/worker/gpu/spec_decode/fly.py)

## Purpose and Scope

This page provides a comprehensive tour of the vLLM v0.35.0 repository structure, top-level directory responsibilities, agent instruction infrastructure, pre-commit quality gates, and the end-to-end contribution workflow. Understanding this layout is essential for navigating the codebase, writing native extensions, configuring developer environments, and submitting pull requests that satisfy automated continuous integration (CI) checks.

---

## 1. Top-Level Directory Tour

The vLLM codebase is organized into a modular monorepo containing Python serving infrastructure, Rust client/server bindings, native C++/CUDA kernels, tests, examples, and CI/build tooling.

### Directory Breakdown

- **`vllm/`**: The main Python package containing the serving engine core (`vllm/v1/core/`), workers (`vllm/v1/worker/`), model definitions (`vllm/model_executor/models/`), attention backends (`vllm/v1/attention/`), quantization layers, and OpenAI-compatible entrypoints (`vllm/entrypoints/`).
- **`rust/`**: The Rust workspace (`vllm-rs`) containing a high-performance CLI, Axum-based HTTP server (`rust/src/server/`), chat and text rendering engine (`rust/src/chat/`), tokenizer bindings, and ZeroMQ/gRPC engine core clients (`rust/src/bench/`) [github/CODEOWNERS83](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/github/CODEOWNERS#L83-L83) [rust/src/bench/CLAUDE.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/src/bench/CLAUDE.md?plain=1)
- **`csrc/`**: C++ and CUDA source files implementing custom fused attention kernels, FlashAttention wrappers, MoE top-k softmax and dispatch operations, and CPU extensions [csrc/CLAUDE.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/CLAUDE.md?plain=1)
- **`tests/`**: Comprehensive pytest test suites covering model accuracy, distributed serving, entrypoints, tokenizers, quantization, and V1 engine behavior [pyproject.toml110](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/pyproject.toml#L110-L110) [tests/CLAUDE.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/CLAUDE.md?plain=1)
- **`examples/`**: Standalone Python scripts and YAML recipes illustrating offline batch inference, OpenAI API server usage, multimodal prompt execution, and speculative decoding [docs/contributing/README.md141](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/contributing/README.md?plain=1#L141-L141)
- **`tools/`**: Developer and CI utility scripts, including pre-commit checks (`tools/pre_commit/`), agent file validators (`tools/pre_commit/check_agent_files.py`), and Rust build helpers (`tools/build_rust.sh`) [docs/contributing/README.md50](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/contributing/README.md?plain=1#L50-L50) [.pre-commit-config.yaml7](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.pre-commit-config.yaml#L7-L7) [tools/pre\_commit/check\_agent\_files.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tools/pre_commit/check_agent_files.py)

Sources: [.pre-commit-config.yaml7](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.pre-commit-config.yaml#L7-L7) [pyproject.toml54](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/pyproject.toml#L54-L54) [rust/proto/Cargo.toml](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/proto/Cargo.toml) [csrc/CLAUDE.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/csrc/CLAUDE.md?plain=1) [tests/CLAUDE.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/CLAUDE.md?plain=1) [docs/contributing/README.md50](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/contributing/README.md?plain=1#L50-L50)

---

## 2. Agent Instruction Files (`CLAUDE.md`) and Validation

vLLM utilizes localized `CLAUDE.md` stubs across package subdirectories to guide AI agents and developers working on specific components (such as parser engines, tool parsers, reasoning modules, and rust crates) [vllm/tool\_parsers/CLAUDE.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/tool_parsers/CLAUDE.md?plain=1) [vllm/reasoning/CLAUDE.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/reasoning/CLAUDE.md?plain=1) [rust/CLAUDE.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/rust/CLAUDE.md?plain=1)

### Validation Logic

- These instruction files are excluded from standard linting rules but are explicitly validated by `tools/pre_commit/check_agent_files.py` during CI `--all-files` runs [.pre-commit-config.yaml7-8](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.pre-commit-config.yaml#L7-L8) [tests/tools/test\_check\_agent\_files.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/tools/test_check_agent_files.py)
- The validation script ensures that agent files conform to formatting standards and correctly map to their corresponding source directories.

Sources: [.pre-commit-config.yaml7-8](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.pre-commit-config.yaml#L7-L8) [tools/pre\_commit/check\_agent\_files.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tools/pre_commit/check_agent_files.py) [tests/tools/test\_check\_agent\_files.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/tools/test_check_agent_files.py)

---

## 3. Developer Tooling and Pre-Commit Configuration

vLLM enforces strict code quality and formatting standards using `pre-commit` hooks defined in `.pre-commit-config.yaml` [docs/contributing/README.md82](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/contributing/README.md?plain=1#L82-L82) [.pre-commit-config.yaml1](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.pre-commit-config.yaml#L1-L1)

### Pre-Commit Hook Suite

- **`ruff-check` & `ruff-format`**: Performs blazing-fast Python linting (`--output-format github --fix`) and code formatting across `vllm/` and `tests/` [.pre-commit-config.yaml11-17](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.pre-commit-config.yaml#L11-L17)
- **`mypy`**: Enforces static type checking for Python files using the oldest supported Python version (`3.11`) with strict plugin configurations for `pydantic` and PyTorch [.pre-commit-config.yaml45-52](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.pre-commit-config.yaml#L45-L52) [pyproject.toml109](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/pyproject.toml#L109-L109)
- **`clang-format`**: Automatically formats C++ and CUDA source files under `csrc/` using `.clang-format` rules [.pre-commit-config.yaml23-29](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.pre-commit-config.yaml#L23-L29)
- **`typos`**: Scans the repository for common spelling mistakes while respecting exclusions in `pyproject.toml` [.pre-commit-config.yaml18-22](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.pre-commit-config.yaml#L18-L22) [pyproject.toml189](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/pyproject.toml#L189-L189)
- **`uv pip-compile`**: Automatically generates and updates locked dependency hashes for CUDA, ROCm, quantization, and test environments in `requirements/` [.pre-commit-config.yaml53-70](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.pre-commit-config.yaml#L53-L70)

Sources: [.pre-commit-config.yaml1-100](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.pre-commit-config.yaml#L1-L100) [docs/contributing/README.md82](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/contributing/README.md?plain=1#L82-L82) [pyproject.toml109](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/pyproject.toml#L109-L109) [setup.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/setup.py)

---

## 4. Contribution Workflow, Governance, and CI Automation

The contribution lifecycle relies on GitHub Actions, Buildkite pipelines, Mergify automation, and explicit code ownership definitions.

### Automation & Review Infrastructure

- **Mergify Automation (`.github/mergify.yml`)**: Automatically labels pull requests based on changed file paths (e.g., `docs/`, `recipes/`, `vllm/entrypoints/`, `rust/`) and manages ReadTheDocs preview comments [.github/mergify.yml1-29](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/mergify.yml#L1-L29)
- **CI Comment Dispatch (`.github/workflows/scripts/run_ci_command.py`)**: Parses PR comments such as `/ci run`, `/ci run all`, or `/amd-ci run`, verifies user permissions (`write`, `maintain`, `admin`), and triggers appropriate Buildkite pipelines [.github/workflows/scripts/run\_ci\_command.py18-66](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/scripts/run_ci_command.py#L18-L66)
- **Code Ownership (`.github/CODEOWNERS`)**: Maps specific repository subpaths (such as `/vllm/compilation`, `/vllm/distributed/kv_transfer`, `/vllm/lora`, and `/rust/`) to designated core maintainers for required code reviews [.github/CODEOWNERS5-88](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/CODEOWNERS#L5-L88)

Sources: [.github/mergify.yml1-30](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/mergify.yml#L1-L30) [.github/workflows/pre-commit.yml1-21](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/pre-commit.yml#L1-L21) [.github/workflows/scripts/run\_ci\_command.py18-63](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/scripts/run_ci_command.py#L18-L63) [.github/CODEOWNERS1-88](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/CODEOWNERS#L1-L88)
