# GitHub Workflows and Contribution Process

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/11.2-github-workflows-and-contribution-process
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# GitHub Workflows and Contribution Process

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

This page documents the GitHub automation, CI pipelines, issue categorization, code quality enforcement, code ownership policies, governance structures, and AI agent integration workflows used in the vLLM codebase. It covers the technical implementation of Mergify automation rules [.github/mergify.yml1-244](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/mergify.yml#L1-L244) issue auto-labeling via GitHub Actions [.github/workflows/issue\_autolabel.yml1-199](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/issue_autolabel.yml#L1-L199) pre-commit code quality hooks [.pre-commit-config.yaml1-163](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.pre-commit-config.yaml#L1-L163) code review responsibilities through `.github/CODEOWNERS` [.github/CODEOWNERS1-145](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/CODEOWNERS#L1-L145) committer governance hierarchies [docs/governance/committers.md1-108](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/governance/committers.md?plain=1#L1-L108) and agent instruction stubs (`CLAUDE.md`).

---

## 1. Mergify Pull Request Automation

The vLLM repository uses Mergify to manage pull request workflows, automated tagging, preview comment generation, and failure notifications. The engine is configured in `.github/mergify.yml` [.github/mergify.yml1-244](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/mergify.yml#L1-L244)

### Key Rule Categories

1. **Automated Labeling**: Mergify inspects file paths modified in a pull request (`files~=...`) or PR titles (`title~=...`) to apply component and vendor labels. For instance:

   - Modifications under `docs/` or `examples/` apply the `documentation` label and post a Read the Docs preview link [.github/mergify.yml2-15](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/mergify.yml#L2-L15)
   - Modifications under `recipes/` apply the `recipe` label and post a Vercel preview link [.github/mergify.yml17-29](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/mergify.yml#L17-L29)
   - Changes to workflows, build files, CMake configuration, or setup scripts apply the `ci/build` label [.github/mergify.yml66-82](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/mergify.yml#L66-L82)
   - Model-specific keywords or paths (e.g., `deepseek`, `rocm`, `mistral`, `qwen`, `llama`) trigger domain-specific labels for expert reviewer routing [.github/mergify.yml95-108](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/mergify.yml#L95-L108)
2. **Failure Handling and Notifications**:

   - When the `pre-commit` check fails on a pull request labeled as `ready` or `verified`, Mergify posts an instruction comment detailing how to install `uv`, configure pre-commit hooks, and run `pre-commit run --all-files` [.github/mergify.yml30-54](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/mergify.yml#L30-L54)
   - DCO (Developer Certificate of Origin) check failures trigger an instructional comment pointing to the checks section [.github/mergify.yml55-65](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/mergify.yml#L55-L65)

```
![架构图/流程图 1](figures/fig_001.svg)
```

*Diagram 1: Mergify Pull Request Automation and Rule Evaluation Flow*

Sources: [.github/mergify.yml1-244](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/mergify.yml#L1-L244) [docs/contributing/README.md1-167](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/contributing/README.md?plain=1#L1-L167)

---

## 2. Issue Auto-Labeling Engine

To triage incoming user issues and direct them to appropriate area owners, vLLM runs an automated issue labeling workflow defined in `.github/workflows/issue_autolabel.yml` [.github/workflows/issue\_autolabel.yml1-199](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/issue_autolabel.yml#L1-L199)

### Implementation Details

- **Trigger**: Runs on `issues` events (`opened`, `edited`, `reopened`) when the repository owner is `vllm-project` [.github/workflows/issue\_autolabel.yml2-14](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/issue_autolabel.yml#L2-L14)
- **Concurrency**: Grouped by issue number with `cancel-in-progress: true` [.github/workflows/issue\_autolabel.yml8-10](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/issue_autolabel.yml#L8-L10)
- **Action**: Uses `actions/github-script` to execute JavaScript matching logic across issue titles and bodies [.github/workflows/issue\_autolabel.yml17-20](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/issue_autolabel.yml#L17-L20)
- **Matching Strategies**:
  - **Keywords**: Whole-word matching with word boundaries, searched in titles, bodies, or both (e.g., `composable kernel`, `CPU Backend`) [.github/workflows/issue\_autolabel.yml24-30](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/issue_autolabel.yml#L24-L30)
  - **Substrings**: Partial string matching (e.g., `VLLM_ROCM_`, `aiter`, `moonshotai/`) [.github/workflows/issue\_autolabel.yml48-57](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/issue_autolabel.yml#L48-L57)
  - **Regex Patterns**: Regular expression scanning for complex tokens (e.g., AMD GPU names matching `\bmi\d{3}[a-z]*\b`, or version patterns like `(?:\\bDSv4\\b|deepseek[-\\s_]?v4)`) [.github/workflows/issue\_autolabel.yml100-197](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/issue_autolabel.yml#L100-L197)

Sources: [.github/workflows/issue\_autolabel.yml1-199](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/workflows/issue_autolabel.yml#L1-L199)

---

## 3. Pre-Commit Framework and Code Quality

vLLM enforces strict code formatting, linting, and type safety through `pre-commit` hooks configured in `.pre-commit-config.yaml` [.pre-commit-config.yaml1-163](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.pre-commit-config.yaml#L1-L163) and rules defined in `pyproject.toml` [pyproject.toml1-219](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/pyproject.toml#L1-L219)

### Configured Linters and Hooks

- **Ruff (`ruff-check`, `ruff-format`)**: Python linting (enforcing `pydocstyle`, `pycodestyle`, `Pyflakes`, `pyupgrade`, `flake8-bugbear`, `isort`, etc.) and formatting [.pre-commit-config.yaml11-17](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.pre-commit-config.yaml#L11-L17) [pyproject.toml67-89](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/pyproject.toml#L67-L89)
- **Typos (`typos`)**: Fast source code spell checker with repository-specific exceptions and ignored identifiers [.pre-commit-config.yaml18-22](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.pre-commit-config.yaml#L18-L22) [pyproject.toml183-219](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/pyproject.toml#L183-L219)
- **Clang-Format (`clang-format`)**: C++ and CUDA code formatting [.pre-commit-config.yaml23-29](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.pre-commit-config.yaml#L23-L29)
- **Markdownlint-cli2 (`markdownlint-cli2`)**: Markdown documentation style checks using `tools/pre_commit/.markdownlint.yaml` [.pre-commit-config.yaml30-35](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.pre-commit-config.yaml#L30-L35) [docs/contributing/README.md96-99](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/contributing/README.md?plain=1#L96-L99)
- **Actionlint & ShellCheck**: GitHub Actions workflow and Bash script static analysis [.pre-commit-config.yaml36-44](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.pre-commit-config.yaml#L36-L44)
- **Mypy (`mypy`)**: Static type checking running against Python 3.11+ targets with strict type stub dependencies [.pre-commit-config.yaml45-52](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.pre-commit-config.yaml#L45-L52) [pyproject.toml109-121](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/pyproject.toml#L109-L121)
- **Astral UV (`pip-compile`)**: Automated lockfile compilation and dependency hashing for CUDA, ROCm, quantization, and test environments [.pre-commit-config.yaml53-163](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.pre-commit-config.yaml#L53-L163)

Sources: [.pre-commit-config.yaml1-163](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.pre-commit-config.yaml#L1-L163) [docs/contributing/README.md1-167](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/contributing/README.md?plain=1#L1-L167) [pyproject.toml1-219](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/pyproject.toml#L1-L219)

---

## 4. Code Ownership and Governance

Code review responsibilities and repository governance are explicitly mapped across two living documents: `.github/CODEOWNERS` [.github/CODEOWNERS1-145](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/CODEOWNERS#L1-L145) and `docs/governance/committers.md` [docs/governance/committers.md1-108](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/governance/committers.md?plain=1#L1-L108)

### CODEOWNERS Mapping

The `.github/CODEOWNERS` file assigns mandatory reviewers to sensitive subsystems and core modules:

- `/vllm/compilation`: `@zou3519`, `@youkaichao`, `@BoyuanFeng`, `@ProExpertProg` [.github/CODEOWNERS5](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/CODEOWNERS#L5-L5)
- `/vllm/distributed/kv_transfer`: `@NickLucche`, `@ApostaC`, `@orozery`, `@xuechendi`, `@ivanium`, `@wzhao18` [.github/CODEOWNERS7](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/CODEOWNERS#L7-L7)
- `/vllm/model_executor/layers/attention`: `@LucasWilkinson`, `@MatthewBonanni` [.github/CODEOWNERS11](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/CODEOWNERS#L11-L11)
- `/vllm/model_executor/layers/fused_moe`: `@mgoin`, `@pavanimajety`, `@zyongye`, `@wzhao18`, `@bnellnm` [.github/CODEOWNERS12](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/CODEOWNERS#L12-L12)
- `/vllm/v1/core`: `@WoosukKwon`, `@robertgshaw2-redhat`, `@njhill`, `@ywang96`, `@alexm-redhat`, `@heheda12345`, `@ApostaC`, `@orozery`, `@ivanium`, `@ZJY0516` [.github/CODEOWNERS113](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/CODEOWNERS#L113-L113)
- `/rust/`: `@BugenZhao`, `@njhill` [.github/CODEOWNERS83](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/CODEOWNERS#L83-L83)

### Committer Governance Structure

`docs/governance/committers.md` categorizes active committers, emeritus committers, and area owners (Engine Core, KV Cache Manager, Distributed Execution, Quantization, Model Runner, API Server, etc.) who coordinate reviews and merge permissions [docs/governance/committers.md1-108](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/governance/committers.md?plain=1#L1-L108)

```
![架构图/流程图 2](figures/fig_002.svg)
```

*Diagram 2: Code Ownership Verification to Reviewer Routing Entity Space*

Sources: [.github/CODEOWNERS1-145](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.github/CODEOWNERS#L1-L145) [docs/governance/committers.md1-108](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/governance/committers.md?plain=1#L1-L108)

---

## 5. AI Agent Skills and Developer Instructions (`CLAUDE.md`)

The vLLM repository maintains developer agent instructions across `CLAUDE.md` files and subdirectory-specific stubs (such as `vllm/tool_parsers/CLAUDE.md`, `vllm/reasoning/CLAUDE.md`, `vllm/parser/CLAUDE.md`, and `rust/CLAUDE.md`).

### Implementation and CI Checks

- **Stubs & Instructions**: These markdown instruction files guide AI coding assistants on local build commands, testing strategies, formatting rules, and component-specific architecture.
- **Validation**: CI runs `tools/pre_commit/check_agent_files.py` to ensure agent stubs are synchronized and correctly formatted [.pre-commit-config.yaml7](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.pre-commit-config.yaml#L7-L7)

Sources: [.pre-commit-config.yaml1-8](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/.pre-commit-config.yaml#L1-L8) [docs/contributing/README.md1-167](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/contributing/README.md?plain=1#L1-L167)
