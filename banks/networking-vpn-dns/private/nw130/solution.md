```bash
grep -n 'LEGACY_DRIFT_NW130' /etc/wireguard/wg-atlas.conf
sed -i 's|LEGACY_DRIFT_NW130|ListenPort = 51829|g' /etc/wireguard/wg-atlas.conf
chmod 0600 /etc/wireguard/wg-atlas.conf
cat /etc/wireguard/wg-atlas.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-atlas.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW130`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
