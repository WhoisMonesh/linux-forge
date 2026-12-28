```bash
grep -n 'LEGACY_DRIFT_NW175' /etc/wireguard/wg-oasis.conf
sed -i 's|LEGACY_DRIFT_NW175|ListenPort = 51874|g' /etc/wireguard/wg-oasis.conf
chmod 0600 /etc/wireguard/wg-oasis.conf
cat /etc/wireguard/wg-oasis.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-oasis.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW175`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
