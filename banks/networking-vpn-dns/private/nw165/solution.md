```bash
grep -n 'LEGACY_DRIFT_NW165' /etc/wireguard/wg-lunar.conf
sed -i 's|LEGACY_DRIFT_NW165|ListenPort = 51864|g' /etc/wireguard/wg-lunar.conf
chmod 0600 /etc/wireguard/wg-lunar.conf
cat /etc/wireguard/wg-lunar.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-lunar.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW165`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
