```bash
grep -n 'LEGACY_DRIFT_NW167' /etc/wireguard/wg-meadow.conf
sed -i 's|LEGACY_DRIFT_NW167|ListenPort = 51866|g' /etc/wireguard/wg-meadow.conf
chmod 0600 /etc/wireguard/wg-meadow.conf
cat /etc/wireguard/wg-meadow.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-meadow.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW167`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
