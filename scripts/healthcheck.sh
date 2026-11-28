#!/usr/bin/env bash
set -euo pipefail
out="$(/usr/bin/fail2ban-client -s /var/run/fail2ban/fail2ban.sock ping 2>/dev/null || true)"
[ "$out" = "Server replied: pong" ]
