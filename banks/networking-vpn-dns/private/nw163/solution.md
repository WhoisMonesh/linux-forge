```bash
grep -n 'LEGACY_DRIFT_NW163' /etc/wireguard/wg-legacy.conf
sed -i 's|LEGACY_DRIFT_NW163|ListenPort = 51862|g' /etc/wireguard/wg-legacy.conf
chmod 0600 /etc/wireguard/wg-legacy.conf
cat /etc/wireguard/wg-legacy.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-legacy.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW163`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
