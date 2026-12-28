```bash
grep -n 'LEGACY_DRIFT_NW151' /etc/wireguard/wg-glide.conf
sed -i 's|LEGACY_DRIFT_NW151|ListenPort = 51850|g' /etc/wireguard/wg-glide.conf
chmod 0600 /etc/wireguard/wg-glide.conf
cat /etc/wireguard/wg-glide.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-glide.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW151`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
