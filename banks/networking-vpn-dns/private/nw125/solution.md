```bash
grep -n 'LEGACY_DRIFT_NW125' /etc/wireguard/wg-epsilon.conf
sed -i 's|LEGACY_DRIFT_NW125|ListenPort = 51824|g' /etc/wireguard/wg-epsilon.conf
chmod 0600 /etc/wireguard/wg-epsilon.conf
cat /etc/wireguard/wg-epsilon.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-epsilon.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW125`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
