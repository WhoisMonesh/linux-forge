```bash
grep -n 'LEGACY_DRIFT_NW161' /etc/wireguard/wg-lantern.conf
sed -i 's|LEGACY_DRIFT_NW161|ListenPort = 51860|g' /etc/wireguard/wg-lantern.conf
chmod 0600 /etc/wireguard/wg-lantern.conf
cat /etc/wireguard/wg-lantern.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-lantern.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW161`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
