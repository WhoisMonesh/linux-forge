```bash
grep -n 'LEGACY_DRIFT_NW143' /etc/wireguard/wg-edge.conf
sed -i 's|LEGACY_DRIFT_NW143|ListenPort = 51842|g' /etc/wireguard/wg-edge.conf
chmod 0600 /etc/wireguard/wg-edge.conf
cat /etc/wireguard/wg-edge.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-edge.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW143`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
