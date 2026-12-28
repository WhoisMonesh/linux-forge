```bash
grep -n 'LEGACY_DRIFT_NW147' /etc/wireguard/wg-flare.conf
sed -i 's|LEGACY_DRIFT_NW147|ListenPort = 51846|g' /etc/wireguard/wg-flare.conf
chmod 0600 /etc/wireguard/wg-flare.conf
cat /etc/wireguard/wg-flare.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-flare.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW147`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
