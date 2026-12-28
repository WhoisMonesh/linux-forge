```bash
grep -n 'LEGACY_DRIFT_NW179' /etc/wireguard/wg-oxide.conf
sed -i 's|LEGACY_DRIFT_NW179|ListenPort = 51878|g' /etc/wireguard/wg-oxide.conf
chmod 0600 /etc/wireguard/wg-oxide.conf
cat /etc/wireguard/wg-oxide.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-oxide.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW179`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
