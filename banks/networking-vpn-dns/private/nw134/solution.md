```bash
grep -n 'LEGACY_DRIFT_NW134' /etc/wireguard/wg-cedar.conf
sed -i 's|LEGACY_DRIFT_NW134|ListenPort = 51833|g' /etc/wireguard/wg-cedar.conf
chmod 0600 /etc/wireguard/wg-cedar.conf
cat /etc/wireguard/wg-cedar.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-cedar.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW134`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
