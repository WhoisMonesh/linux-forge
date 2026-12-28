```bash
grep -n 'LEGACY_DRIFT_NW160' /etc/wireguard/wg-kite.conf
sed -i 's|LEGACY_DRIFT_NW160|ListenPort = 51859|g' /etc/wireguard/wg-kite.conf
chmod 0600 /etc/wireguard/wg-kite.conf
cat /etc/wireguard/wg-kite.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-kite.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW160`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
