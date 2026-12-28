```bash
grep -n 'LEGACY_DRIFT_NW141' /etc/wireguard/wg-drift.conf
sed -i 's|LEGACY_DRIFT_NW141|ListenPort = 51840|g' /etc/wireguard/wg-drift.conf
chmod 0600 /etc/wireguard/wg-drift.conf
cat /etc/wireguard/wg-drift.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-drift.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW141`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
