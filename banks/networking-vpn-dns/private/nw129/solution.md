```bash
grep -n 'LEGACY_DRIFT_NW129' /etc/wireguard/wg-apex.conf
sed -i 's|LEGACY_DRIFT_NW129|ListenPort = 51828|g' /etc/wireguard/wg-apex.conf
chmod 0600 /etc/wireguard/wg-apex.conf
cat /etc/wireguard/wg-apex.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-apex.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW129`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
