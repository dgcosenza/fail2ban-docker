# Changelog

All notable changes to this image are documented in this file.
Maintainer: **Daniel G. Cosenza from FNX Labs**.

<!-- changelog:auto -->

## [1.1.1] — 2026-11-28

### Automated Daily Build
- Verified components: Fail2ban `1.1.1`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: no new upstream release since previous build; refreshed base OS and dependencies.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (24 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR): `dgcosenza/fail2ban@sha256:22fa85acadbb20c3e02429f1da8663a2e4199baf2f76212e929bc5dc646a4be8` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

---

## [1.1.1] — 2026-11-27

### Added
- Initial hardened multi-arch (`linux/amd64`, `linux/arm64`) Debian 13 (`trixie-slim`) Fail2ban `1.1.1` image with `nftables`/`iptables`, live `fail2ban-client ping` healthcheck, Cosign OIDC signing, SPDX/CycloneDX SBOMs, and SLSA Build L3 provenance.
