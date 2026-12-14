<div align="center">

# FreeLLMAPI

**An OpenAI-compatible gateway that aggregates free LLM providers — upstream project mirror.**

![Upstream](https://img.shields.io/badge/Upstream-tashfeenahmed%2Ffreellmapi-2F6BFF?style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT-green?style=flat-square)
![Platform](https://img.shields.io/badge/Stack-TypeScript-3178C6?style=flat-square&logo=typescript&logoColor=white)

</div>

---

## Important attribution

This repository is a **mirror of [tashfeenahmed/freellmapi](https://github.com/tashfeenahmed/freellmapi)**, licensed under MIT with copyright **Tashfeen Ahmed**. The original, complete documentation (including all translated READMEs) is preserved in **[UPSTREAM_README.md](UPSTREAM_README.md)** and in `docs/`.

The code here is **not** authored by DIPONGKOR. A local helper script for Termux/local setup was added on top of the upstream tree. For authoritative usage, configuration and pricing information, consult the upstream repository.

## Overview

FreeLLMAPI presents multiple free OpenAI-compatible provider endpoints behind a single `/v1` API. The upstream project documents encrypted key storage, model routing with failover, usage tracking and a model catalog that can update from a signed feed. Those capabilities are described by the upstream project rather than independently verified in this mirror.

## Technology stack

| Layer | Technology |
|---|---|
| Language | TypeScript |
| Packaging | Node.js monorepo (`client/`, `server/`, `cli/`, `desktop/`, `docker/`) |
| API | OpenAI-compatible `/v1` endpoints |
| Distribution | Docker, CLI, desktop builds |

## Project structure

```
client/    client library and UI components
server/    API server and routing
cli/       command-line interface
desktop/   desktop application
docker/    container deployment files
docs/      upstream documentation
.env.example
UPSTREAM_README.md   original upstream README (all languages)
```

## Installation and configuration

Follow the upstream setup instructions in [UPSTREAM_README.md](UPSTREAM_README.md) and `docs/en/install/`. Copy `.env.example` to a local environment file and fill in your own values; never commit secrets.

## API documentation

The upstream `/v1` API is OpenAI-compatible; endpoint details live in the upstream documentation linked above.

## Security notes

- No secrets are committed in this repository.
- Keep API keys server-side and follow the upstream security guidance in `SECURITY.md`.
- This mirror may lag behind upstream security fixes; check upstream releases before production use.

## Roadmap

Track upstream releases at <https://github.com/tashfeenahmed/freellmapi/releases>.

## Contributing

Contributions should be made to the upstream project where possible.

## License

MIT — Copyright (c) 2026 Tashfeen Ahmed. See [LICENSE](LICENSE).

## Developer

Upstream developer: **Tashfeen Ahmed**. This account maintains a mirror only.
