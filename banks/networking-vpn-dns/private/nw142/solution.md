```bash
grep -n 'LEGACY_DRIFT_NW142' /etc/wireguard/wg-echo.conf
sed -i 's|LEGACY_DRIFT_NW142|ListenPort = 51841|g' /etc/wireguard/wg-echo.conf
chmod 0600 /etc/wireguard/wg-echo.conf
cat /etc/wireguard/wg-echo.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-echo.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW142`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
