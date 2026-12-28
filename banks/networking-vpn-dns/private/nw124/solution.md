```bash
grep -n 'LEGACY_DRIFT_NW124' /etc/wireguard/wg-delta.conf
sed -i 's|LEGACY_DRIFT_NW124|ListenPort = 51823|g' /etc/wireguard/wg-delta.conf
chmod 0600 /etc/wireguard/wg-delta.conf
cat /etc/wireguard/wg-delta.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-delta.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW124`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
