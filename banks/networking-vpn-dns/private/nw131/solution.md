```bash
grep -n 'LEGACY_DRIFT_NW131' /etc/wireguard/wg-beacon.conf
sed -i 's|LEGACY_DRIFT_NW131|ListenPort = 51830|g' /etc/wireguard/wg-beacon.conf
chmod 0600 /etc/wireguard/wg-beacon.conf
cat /etc/wireguard/wg-beacon.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-beacon.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW131`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
