```bash
grep -n 'LEGACY_DRIFT_NW180' /etc/wireguard/wg-peak.conf
sed -i 's|LEGACY_DRIFT_NW180|ListenPort = 51879|g' /etc/wireguard/wg-peak.conf
chmod 0600 /etc/wireguard/wg-peak.conf
cat /etc/wireguard/wg-peak.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-peak.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW180`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
