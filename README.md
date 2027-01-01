# Fail2ban - Hardened Debian 13 (trixie-slim) Intrusion Prevention

[![Daily CI](https://github.com/dgcosenza/fail2ban-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/fail2ban-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/fail2ban-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/fail2ban-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/fail2ban-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/fail2ban-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/fail2ban-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/fail2ban-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/fail2ban-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/fail2ban-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/fail2ban-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/fail2ban-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/17211/badge)](https://www.bestpractices.dev/projects/17211)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Ffail2ban%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/fail2ban-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Ffail2ban%2Fsupply-chain.json)](https://github.com/dgcosenza/fail2ban-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Ffail2ban%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/fail2ban-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/fail2ban-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/fail2ban-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/fail2ban-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/fail2ban-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/fail2ban-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/fail2ban-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/fail2ban-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/fail2ban-docker?label=version&logo=github)](https://github.com/dgcosenza/fail2ban-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/fail2ban-docker?label=released&logo=github)](https://github.com/dgcosenza/fail2ban-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/fail2ban-docker?logo=github)](https://github.com/dgcosenza/fail2ban-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/fail2ban?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/fail2ban)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/fail2ban/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/fail2ban)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/fail2ban-docker/pkgs/container/fail2ban)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/fail2ban-docker/blob/main/LICENSE)
[![Upstream License](https://img.shields.io/badge/upstream-GPL--2.0--or--later-green?logo=opensourceinitiative&logoColor=white)](https://github.com/fail2ban/fail2ban/blob/master/COPYING)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/fail2ban-docker?logo=github)](https://github.com/dgcosenza/fail2ban-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

> **What it is for (Networking, DNS & VPN):** Intrusion prevention daemon that scans service logs for brute-force or abusive login attempts and automatically bans offending IPs via nftables or iptables.

A hardened, multi-arch **Fail2ban** container built on **Debian 13 (`trixie-slim`)** from SHA-256-verified official `fail2ban/fail2ban` releases - maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/fail2ban`](https://hub.docker.com/r/dgcosenza/fail2ban)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/fail2ban`](https://github.com/dgcosenza/fail2ban-docker/pkgs/container/fail2ban) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/fail2ban`](https://gitlab.com/dgcosenza/containers/container_registry/13089845) (identical signed digest)
- **Source Repository:** [`dgcosenza/fail2ban-docker`](https://github.com/dgcosenza/fail2ban-docker)

## Overview

`dgcosenza/fail2ban` monitors host or container log files and enforces dynamic `nftables` or `iptables` ban rules on the host network namespace. It installs the official SHA-256-verified upstream Fail2ban package with Python 3.13 (`python3-systemd`, `python3-pyinotify`, and Fail2ban's built-in asyncore/asynchat compatibility), drops unused tools, runs under `tini` PID 1, and exposes a live `fail2ban-client ping` `HEALTHCHECK`.

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| Fail2ban | `1.1.1` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Uncompressed size (per arch) | `amd64: 51.1 MB, arm64: 166.9 MB` |
| Last verified build (UTC) | `2027-01-01` |
| Published multi-arch digest | `dgcosenza/fail2ban@sha256:7349aeea5bb80d113a395a35abe9038730e3be7e2c99039676c5ef3898b9f641` |
| GHCR mirror | `ghcr.io/dgcosenza/fail2ban@sha256:7349aeea5bb80d113a395a35abe9038730e3be7e2c99039676c5ef3898b9f641` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/fail2ban@sha256:7349aeea5bb80d113a395a35abe9038730e3be7e2c99039676c5ef3898b9f641` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (32 upstream-unfixed) |
<!-- versions:end -->

## Supported Tags

Identical signed multi-arch digests are published to **Docker Hub** (`dgcosenza/fail2ban`), **GHCR** (`ghcr.io/dgcosenza/fail2ban`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/fail2ban`).

| Tag | Policy | Description |
| --- | --- | --- |
| `latest` | Moving | Latest verified multi-arch build passing all CVE, Dive, and smoke gates. |
| `<version>` (e.g. `1.1.1`) | Moving | Latest verified build for that upstream release. |
| `<version>-<YYYYMMDD>` | **Immutable** | Date-stamped daily security rebuild. |
| `sha-<short>` | **Immutable** | Git commit tag from this repository. |

**Retention policy:** Floating/series tags (`latest`, version series) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays - see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).
## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Live daemon + jail smoke test, Dive >= 95%, Trivy + Grype 0 fixable CVEs, Cosign OIDC, SLSA L3. |
| `linux/arm64` | **Published & natively tested** | Live daemon + jail smoke test, Dive >= 95%, Trivy + Grype 0 fixable CVEs, Cosign OIDC, SLSA L3. |

## Quick Start

> **Volume ownership note:** `docker-compose.example.yml` defaults to a named Docker volume so non-root runtime permissions (`1000:1000`) are initialized automatically; if switching to a host bind mount, pre-create the directory owned by `1000:1000` (`mkdir -p ./data && chown 1000:1000 ./data`) before `docker compose up -d`.

```bash
docker run -d --name fail2ban --network host --restart unless-stopped \
  --cap-drop ALL --cap-add NET_ADMIN --cap-add NET_RAW \
  -v "$(pwd)/data:/data" -v /var/log:/var/log:ro \
  -e F2B_IPTABLES_MODE=nftables \
  dgcosenza/fail2ban:latest
```

## Compose Example

See [`docker-compose.example.yml`](https://github.com/dgcosenza/fail2ban-docker/blob/main/docker-compose.example.yml).

## Configuration

| Variable | Default | Description |
| --- | --- | --- |
| `F2B_LOG_LEVEL` | `INFO` | Fail2ban log level (`CRITICAL`, `ERROR`, `WARNING`, `NOTICE`, `INFO`, `DEBUG`). |
| `F2B_LOG_TARGET` | `STDOUT` | Log destination (`STDOUT`, `STDERR`, `SYSLOG`, or file path). |
| `F2B_DB_PURGE_AGE` | `1d` | SQLite ban database purge age (`/data/db/fail2ban.sqlite3`). |
| `F2B_MAX_RETRY` | `5` | Default failures before ban. |
| `F2B_FIND_TIME` | `10m` | Default failure observation window. |
| `F2B_BAN_TIME` | `10m` | Default ban duration. |
| `F2B_IPTABLES_CHAIN` | `DOCKER-USER` | Default firewall chain. |
| `F2B_IPTABLES_MODE` | `nftables` | Default ban backend (`nftables` or `iptables`). |
| `TZ` | `Etc/UTC` | Container timezone. |

**Volumes:** `/data` (`jail.d/`, `filter.d/`, `action.d/`, `db/`), plus read-only log mounts (`/var/log:ro`). **Ports:** None (runs on host network with `NET_ADMIN`/`NET_RAW` to manipulate host firewall rules). **PID 1:** `tini`.

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
  CMD ["/usr/local/bin/fail2ban-healthcheck"]
```

Runs `fail2ban-client -s /var/run/fail2ban/fail2ban.sock ping` and verifies `Server replied: pong`. Verified on `amd64` and `arm64`; do not disable in Compose.

## Upgrade / Migration from `crazymax/fail2ban`

1. Mount your existing `/data` (`jail.d/`, `filter.d/`, `action.d/`, `db/`) and read-only log directories.
2. Keep the same `F2B_*` environment variables and switch the image to `dgcosenza/fail2ban@sha256:<digest>`.

## Supply-Chain Verification

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/fail2ban-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/fail2ban:latest

# Identical signed digests are also verifiable on Docker Hub (dgcosenza/fail2ban:latest) and GitLab (registry.gitlab.com/dgcosenza/containers/fail2ban:latest)

gh attestation verify oci://ghcr.io/dgcosenza/fail2ban:latest --owner dgcosenza
```

## Security

- **0 fixable vulnerabilities of any severity:** Hard-gated by **Trivy** (`UNKNOWN`–`CRITICAL`, `--ignore-unfixed`, exit 1) and **Grype** on Syft SPDX SBOM (`--only-fixed --fail-on negligible`) on both `amd64` and `arm64`.
- **SHA-256 verified upstream release:** Official `fail2ban/fail2ban` release package verified against exact GitHub release SHA-256 before installation.
- **Minimal capabilities:** Drop all capabilities and add only `NET_ADMIN` + `NET_RAW`.
- Report issues via [`SECURITY.md`](https://github.com/dgcosenza/fail2ban-docker/blob/main/SECURITY.md).

## Build Locally

```bash
docker buildx build --platform linux/amd64 --load -t dgcosenza/fail2ban:local .
./tests/smoke.sh dgcosenza/fail2ban:local
```

## Update Policy

[`.github/workflows/daily.yml`](https://github.com/dgcosenza/fail2ban-docker/blob/main/.github/workflows/daily.yml) runs daily at **05:27 UTC** with `--no-cache`: resolves latest `fail2ban/fail2ban` release + SHA-256 and `debian:13.8-slim` digest; runs live jail smoke + Dive + Trivy + Grype gates on `amd64` and `arm64`; publishes identical Cosign-signed SLSA L3 digests to Docker Hub, GHCR, and GitLab Container Registry; syncs docs & Hub overview; and manages a single `ci-failure` issue.

## Design Decisions

- **Official upstream `.deb` on Debian 13:** Guarantees full compatibility with Python 3.13 (`python3-systemd`, `python3-pyinotify`) and clean dpkg/Trivy visibility without unpinned pip installs.
- **`nftables` default with `iptables` fallback:** Matches modern Debian 13 / Ubuntu 24.04–26.04 kernel netfilter stacks.

## License

- **Packaging, scripts, workflows, and documentation (`packaging: MIT`):** [MIT License](https://github.com/dgcosenza/fail2ban-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**.
- **Upstream `fail2ban/fail2ban` (`upstream: GPL-2.0-or-later`):** [GPL-2.0](https://github.com/fail2ban/fail2ban/blob/master/COPYING). See [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/fail2ban-docker/blob/main/THIRD-PARTY-NOTICES.md).

## Credits

Maintained by **Daniel G. Cosenza from FNX Labs**. Upstream: [fail2ban/fail2ban](https://github.com/fail2ban/fail2ban).
