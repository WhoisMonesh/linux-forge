```bash
grep -n 'LEGACY_DRIFT_NW156' /etc/wireguard/wg-iron.conf
sed -i 's|LEGACY_DRIFT_NW156|ListenPort = 51855|g' /etc/wireguard/wg-iron.conf
chmod 0600 /etc/wireguard/wg-iron.conf
cat /etc/wireguard/wg-iron.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-iron.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW156`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
