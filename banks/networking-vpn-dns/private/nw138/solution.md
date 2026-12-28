```bash
grep -n 'LEGACY_DRIFT_NW138' /etc/wireguard/wg-comet.conf
sed -i 's|LEGACY_DRIFT_NW138|ListenPort = 51837|g' /etc/wireguard/wg-comet.conf
chmod 0600 /etc/wireguard/wg-comet.conf
cat /etc/wireguard/wg-comet.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-comet.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW138`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
