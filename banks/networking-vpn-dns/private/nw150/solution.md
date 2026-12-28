```bash
grep -n 'LEGACY_DRIFT_NW150' /etc/wireguard/wg-fusion.conf
sed -i 's|LEGACY_DRIFT_NW150|ListenPort = 51849|g' /etc/wireguard/wg-fusion.conf
chmod 0600 /etc/wireguard/wg-fusion.conf
cat /etc/wireguard/wg-fusion.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-fusion.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW150`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
