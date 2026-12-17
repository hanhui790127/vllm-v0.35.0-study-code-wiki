# Launchers, Data Parallel Deployment and Security

> 来源：https://deepwiki.com/hanhui790127/vllm-v0.35.0-study/8.5-launchers-data-parallel-deployment-and-security
>
> 项目：hanhui790127/vllm-v0.35.0-study @ DeepWiki（Last indexed: 14 December 2026 (8046d1)）

# Launchers, Data Parallel Deployment and Security

Relevant source files

- [docs/features/disagg\_prefill.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/features/disagg_prefill.md?plain=1)
- [docs/serving/data\_parallel\_deployment.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/serving/data_parallel_deployment.md?plain=1)
- [docs/serving/online\_serving/README.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/serving/online_serving/README.md?plain=1)
- [docs/usage/security.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/docs/usage/security.md?plain=1)
- [examples/disaggregated/example\_connector/README.md](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/disaggregated/example_connector/README.md?plain=1)
- [examples/scale\_out/example\_mm\_serve.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/scale_out/example_mm_serve.py)
- [examples/scale\_out/token\_generation\_client.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/examples/scale_out/token_generation_client.py)
- [tests/entrypoints/common/test\_stale\_rust\_frontend.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/common/test_stale_rust_frontend.py)
- [tests/entrypoints/launchers/api\_server/test\_api\_server\_process\_manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/launchers/api_server/test_api_server_process_manager.py)
- [tests/entrypoints/openai/chat\_completion/test\_chat\_completion.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/openai/chat_completion/test_chat_completion.py)
- [tests/entrypoints/scale\_out/render/test\_render\_multimodal.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/entrypoints/scale_out/render/test_render_multimodal.py)
- [tests/multimodal/media/test\_connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/multimodal/media/test_connector.py)
- [tests/multimodal/media/test\_unprocessable\_entity\_error.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/multimodal/media/test_unprocessable_entity_error.py)
- [tests/test\_audio\_media\_size\_precheck.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/test_audio_media_size_precheck.py)
- [tests/test\_connections.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/test_connections.py)
- [tests/v1/distributed/test\_async\_llm\_dp.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/distributed/test_async_llm_dp.py)
- [tests/v1/engine/test\_core\_engine\_actor\_manager.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/engine/test_core_engine_actor_manager.py)
- [tests/v1/engine/test\_dp\_world\_group\_port.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/engine/test_dp_world_group_port.py)
- [tests/v1/engine/test\_startup\_watch\_processes.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/tests/v1/engine/test_startup_watch_processes.py)
- [vllm/connections.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/connections.py)
- [vllm/entrypoints/cli/serve.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/cli/serve.py)
- [vllm/entrypoints/common/stale\_rust\_frontend.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/entrypoints/common/stale_rust_frontend.py)
- [vllm/multimodal/media/base.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/media/base.py)
- [vllm/multimodal/media/connector.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/multimodal/media/connector.py)
- [vllm/v1/core/sched/interface.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/core/sched/interface.py)
- [vllm/v1/engine/coordinator.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/coordinator.py)
- [vllm/v1/engine/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/engine/utils.py)
- [vllm/v1/utils.py](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/utils.py)

This page covers vLLM's serving launchers, the CLI `serve` subcommand, process management for multi-process API servers, data-parallel (DP) supervision and coordination via ZMQ, and media connector security considerations including Server-Side Request Forgery (SSRF) prevention and resource bounds.

---

## 1. CLI Serve Subcommand and Launchers

The entrypoint for launching vLLM HTTP/gRPC serving is governed by the `ServeSubcommand` class defined in `vllm/entrypoints/cli/serve.py`. When a user runs `vllm serve`, arguments are parsed, validated, and dispatched to specific execution topologies depending on the data-parallel load balancing mode and API server count.

### Dispatch Logic and Load Balancing Modes

`ServeSubcommand.cmd` evaluates runtime flags to configure the serving process topology:

- **Headless mode** (`--headless`): Starts zero API servers, running only the core engine (`vllm/entrypoints/cli/serve.py:70-79`()).
- **Multi-port / External / Hybrid LB modes**: Determines whether to launch a DP supervisor (`run_dp_supervisor`), multi-API servers (`run_multi_api_server`), or a single server instance (`run_server`) (`vllm/entrypoints/cli/serve.py:80-157`()).
- **Elastic EP**: Automatically caps `api_server_count` to at most `1` when elastic expert parallelism is enabled (`vllm/entrypoints/cli/serve.py:140-146`()).

```
![架构图/流程图 1](figures/fig_001.svg)
```

*Figure 1: Mapping of CLI arguments to server launcher entrypoints.*

Sources: `vllm/entrypoints/cli/serve.py:49-158`()

---

## 2. API Server Process Manager (`APIServerProcessManager`)

When running multiple API server workers (e.g., for multi-worker scaling or multi-port DP deployments), vLLM utilizes `APIServerProcessManager` to manage worker subprocess lifecycles, ZMQ listener handoffs, and admission control statistics [vllm/v1/utils.py168-186](https://github.com/hanhui790127/vllm-v0.35.0-study/blob/8046d172/vllm/v1/utils.py#L168-L186)

### Implementation Details

`APIServerProcessManager` handles:

- Spawning worker processes running `target_server_fn` (defaulting to the API server entry worker).
- Adopting inherited ZMQ ROUTER and PULL listener sockets across process boundaries (`tests/entrypoints/launchers/api_server/test_api_server_process_manager.py:158-181`()).
- Monitoring process health and executing clean shutdowns with signal propagation.

```
![架构图/流程图 2](figures/fig_002.svg)
```

*Figure 2: `APIServerProcessManager` process topology.*

Sources: `vllm/v1/utils.py:168-204`(), `tests/entrypoints/launchers/api_server/test_api_server_process_manager.py:76-136`()

---

## 3. Data Parallel Coordinator (`DPCoordinator`)

For data-parallel deployments where `dp_size > 1`, `DPCoordinator` and its companion process loop `DPCoordinatorProc` manage cross-engine coordination, request wave tracking, and load stats broadcasting (`vllm/v1/engine/coordinator.py:23-54`()).

### Key Responsibilities

1. **Stats Aggregation**: Collects running queue lengths, waiting queue lengths, and KV cache usage from each data-parallel engine rank, publishing them to all frontend API servers for load-balancing decisions (`vllm/v1/engine/coordinator.py:29-31`()).
2. **Request Wave Synchronization**: Tracks the global DP "request wave" number, representing how many times workers collectively transition from running to paused states (`vllm/v1/engine/coordinator.py:33-41`()).
3. **Wave Broadcast**: Broadcasts `START_DP_WAVE` messages to engines to transition them from paused to running when new requests arrive (`vllm/v1/engine/coordinator.py:43-46`()).

```
![架构图/流程图 3](figures/fig_003.svg)
```

*Figure 3: Data flow between frontend, `DPCoordinator`, and data-parallel engine ranks.*

Sources: `vllm/v1/engine/coordinator.py:23-140`()

---

## 4. Media Connector and Security Considerations

When serving multimodal models (images, video, and audio), vLLM processes remote and local media payloads through `MediaConnector` (`vllm/multimodal/media/connector.py:161-177`()). Deployments open to untrusted inputs require strict security measures to mitigate Server-Side Request Forgery (SSRF) and resource exhaustion attacks (`docs/usage/security.md:64-112`()).

### SSRF Protection and Domain Allowlists

To prevent attackers from using model inputs to target internal network services, loopback addresses, or cloud metadata endpoints (e.g., `169.254.169.254`), deployments should configure `--allowed-media-domains` (`docs/usage/security.md:64-77`()):

- **Domain Validation**: Restricts outbound media fetching URLs to explicitly allowlisted domains (`docs/usage/security.md:65-67`()).
- **Redirect Disabling**: Setting `VLLM_MEDIA_URL_ALLOW_REDIRECTS=0` prevents HTTP redirect responses from bypassing domain allowlist restrictions (`docs/usage/security.md:85-86`()).

### Resource Exhaustion Guards

vLLM enforces strict caps on download sizes, raster resolutions, and audio/video decoding expansion to prevent Denial of Service (DoS) via decompression bombs (`docs/usage/security.md:88-105`()):

| Environment Variable | Default Limit | Description |
| --- | --- | --- |
| `VLLM_MAX_MEDIA_DOWNLOAD_SIZE_MB` | `256` | Max size in MB for a single remote media response before full body materialization (`docs/usage/security.md:96`()). |
| `VLLM_MAX_IMAGE_PIXELS` | `178,956,970` (~179M pixels) | Max decoded image size in pixels, guarding against decompression bombs (`docs/usage/security.md:98`()). |
| `VLLM_MAX_AUDIO_CLIP_FILESIZE_MB` | `25` | Max compressed filesize for a single audio input file (`docs/usage/security.md:101`()). |
| `VLLM_MAX_EMBED_DECODE_BYTES` | `2 GiB` | Max bytes allowed for client-supplied embedding payloads after densification (`docs/usage/security.md:104`()). |

Sources: `docs/usage/security.md:1-120`(), `vllm/multimodal/media/connector.py:161-196`()
