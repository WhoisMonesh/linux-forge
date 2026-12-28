```bash
grep -n 'LEGACY_DRIFT_NW132' /etc/wireguard/wg-bridge.conf
sed -i 's|LEGACY_DRIFT_NW132|ListenPort = 51831|g' /etc/wireguard/wg-bridge.conf
chmod 0600 /etc/wireguard/wg-bridge.conf
cat /etc/wireguard/wg-bridge.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-bridge.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW132`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
