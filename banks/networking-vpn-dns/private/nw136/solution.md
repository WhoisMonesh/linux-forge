```bash
grep -n 'LEGACY_DRIFT_NW136' /etc/wireguard/wg-cloud.conf
sed -i 's|LEGACY_DRIFT_NW136|ListenPort = 51835|g' /etc/wireguard/wg-cloud.conf
chmod 0600 /etc/wireguard/wg-cloud.conf
cat /etc/wireguard/wg-cloud.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-cloud.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW136`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
