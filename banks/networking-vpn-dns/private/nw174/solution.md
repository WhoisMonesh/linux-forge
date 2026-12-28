```bash
grep -n 'LEGACY_DRIFT_NW174' /etc/wireguard/wg-nova.conf
sed -i 's|LEGACY_DRIFT_NW174|ListenPort = 51873|g' /etc/wireguard/wg-nova.conf
chmod 0600 /etc/wireguard/wg-nova.conf
cat /etc/wireguard/wg-nova.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-nova.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW174`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
