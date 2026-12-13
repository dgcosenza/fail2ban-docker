#!/usr/bin/env bash
set -euo pipefail
IMAGE="${1:?Usage: $0 <image-ref>}"
CTR="f2b-smoke-$$"
TMPDIR="$(mktemp -d)"

cleanup() {
  docker rm -f "$CTR" >/dev/null 2>&1 || true
  docker run --rm --user 0 -v "${TMPDIR}:/cleanup" --entrypoint sh "$IMAGE" -c 'rm -rf /cleanup/*' >/dev/null 2>&1 || true
  rm -rf "$TMPDIR" 2>/dev/null || true
}
trap cleanup EXIT

mkdir -p "${TMPDIR}/jail.d" "${TMPDIR}/filter.d" "${TMPDIR}/logs"
touch "${TMPDIR}/logs/app.log"
cat > "${TMPDIR}/filter.d/smoke.conf" <<'EOF'
[Definition]
failregex = ^.*AUTHFAIL from <HOST>$
EOF
cat > "${TMPDIR}/jail.d/smoke.conf" <<'EOF'
[smoke]
enabled = true
filter = smoke
backend = polling
logpath = /var/log/smoke/app.log
action = dummy
maxretry = 2
EOF

echo "==> Starting Fail2ban container with smoke jail"
docker run -d --name "$CTR" \
  -v "${TMPDIR}:/data" \
  -v "${TMPDIR}/logs:/var/log/smoke:ro" \
  -e F2B_LOG_LEVEL=INFO \
  "$IMAGE" >/dev/null

echo "==> Waiting for Docker HEALTHCHECK status=healthy"
for _ in $(seq 1 30); do
  st="$(docker inspect -f '{{.State.Health.Status}}' "$CTR")"
  [ "$st" = "healthy" ] && break
  sleep 1
done
if [ "$(docker inspect -f '{{.State.Health.Status}}' "$CTR")" != "healthy" ]; then
  docker logs "$CTR" || true
  exit 1
fi

echo "==> Verifying fail2ban-client ping, active jail, and version"
docker exec "$CTR" fail2ban-client ping | grep "pong" >/dev/null
docker exec "$CTR" fail2ban-client status smoke | grep "Status for the jail: smoke" >/dev/null
docker exec "$CTR" fail2ban-server --version

echo "==> Negative healthcheck test (stopped daemon / missing socket)"
if docker run --rm --entrypoint /usr/local/bin/fail2ban-healthcheck "$IMAGE"; then
  echo "ERROR: healthcheck unexpectedly passed without running daemon!" >&2
  exit 1
fi
echo "==> Fail2ban smoke test PASSED."
