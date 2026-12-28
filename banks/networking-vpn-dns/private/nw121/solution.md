```bash
grep -n 'LEGACY_DRIFT_NW121' /etc/wireguard/wg-alpha.conf
sed -i 's|LEGACY_DRIFT_NW121|ListenPort = 51820|g' /etc/wireguard/wg-alpha.conf
chmod 0600 /etc/wireguard/wg-alpha.conf
cat /etc/wireguard/wg-alpha.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-alpha.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW121`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
