```bash
grep -n 'LEGACY_DRIFT_NW155' /etc/wireguard/wg-horizon.conf
sed -i 's|LEGACY_DRIFT_NW155|ListenPort = 51854|g' /etc/wireguard/wg-horizon.conf
chmod 0600 /etc/wireguard/wg-horizon.conf
cat /etc/wireguard/wg-horizon.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-horizon.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW155`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
