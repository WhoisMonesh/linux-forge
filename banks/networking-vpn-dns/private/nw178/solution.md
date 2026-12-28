```bash
grep -n 'LEGACY_DRIFT_NW178' /etc/wireguard/wg-origin.conf
sed -i 's|LEGACY_DRIFT_NW178|ListenPort = 51877|g' /etc/wireguard/wg-origin.conf
chmod 0600 /etc/wireguard/wg-origin.conf
cat /etc/wireguard/wg-origin.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-origin.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW178`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
