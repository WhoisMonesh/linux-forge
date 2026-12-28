```bash
grep -n 'LEGACY_DRIFT_NW154' /etc/wireguard/wg-helix.conf
sed -i 's|LEGACY_DRIFT_NW154|ListenPort = 51853|g' /etc/wireguard/wg-helix.conf
chmod 0600 /etc/wireguard/wg-helix.conf
cat /etc/wireguard/wg-helix.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-helix.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW154`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
