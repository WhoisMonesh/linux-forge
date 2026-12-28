```bash
grep -n 'LEGACY_DRIFT_NW135' /etc/wireguard/wg-cipher.conf
sed -i 's|LEGACY_DRIFT_NW135|ListenPort = 51834|g' /etc/wireguard/wg-cipher.conf
chmod 0600 /etc/wireguard/wg-cipher.conf
cat /etc/wireguard/wg-cipher.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-cipher.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW135`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
