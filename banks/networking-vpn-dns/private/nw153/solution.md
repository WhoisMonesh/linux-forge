```bash
grep -n 'LEGACY_DRIFT_NW153' /etc/wireguard/wg-harbor.conf
sed -i 's|LEGACY_DRIFT_NW153|ListenPort = 51852|g' /etc/wireguard/wg-harbor.conf
chmod 0600 /etc/wireguard/wg-harbor.conf
cat /etc/wireguard/wg-harbor.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-harbor.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW153`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
