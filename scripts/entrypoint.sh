#!/usr/bin/env bash
set -euo pipefail

mkdir -p /data/db /data/jail.d /data/filter.d /data/action.d /var/run/fail2ban

# Merge custom /data overrides into /etc/fail2ban
for sub in jail.d filter.d action.d; do
  if [ -d "/data/${sub}" ]; then
    for f in "/data/${sub}"/*; do
      [ -e "$f" ] || continue
      ln -sf "$f" "/etc/fail2ban/${sub}/$(basename "$f")"
    done
  fi
done

cat > /etc/fail2ban/fail2ban.local <<EOF
[Definition]
loglevel = ${F2B_LOG_LEVEL:-INFO}
logtarget = ${F2B_LOG_TARGET:-STDOUT}
dbfile = /data/db/fail2ban.sqlite3
dbpurgeage = ${F2B_DB_PURGE_AGE:-1d}
EOF

BANACTION="nftables-multiport"
if [ "${F2B_IPTABLES_MODE:-nftables}" = "iptables" ]; then
  BANACTION="iptables-multiport"
fi

cat > /etc/fail2ban/jail.local <<EOF
[DEFAULT]
bantime = ${F2B_BAN_TIME:-10m}
findtime = ${F2B_FIND_TIME:-10m}
maxretry = ${F2B_MAX_RETRY:-5}
chain = ${F2B_IPTABLES_CHAIN:-DOCKER-USER}
banaction = ${BANACTION}
EOF

exec /usr/bin/fail2ban-server -f -x -v start
