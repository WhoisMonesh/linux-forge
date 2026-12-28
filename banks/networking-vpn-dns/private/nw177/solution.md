```bash
grep -n 'LEGACY_DRIFT_NW177' /etc/wireguard/wg-orbit.conf
sed -i 's|LEGACY_DRIFT_NW177|ListenPort = 51876|g' /etc/wireguard/wg-orbit.conf
chmod 0600 /etc/wireguard/wg-orbit.conf
cat /etc/wireguard/wg-orbit.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-orbit.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW177`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
