```bash
grep -n 'LEGACY_DRIFT_NW152' /etc/wireguard/wg-granite.conf
sed -i 's|LEGACY_DRIFT_NW152|ListenPort = 51851|g' /etc/wireguard/wg-granite.conf
chmod 0600 /etc/wireguard/wg-granite.conf
cat /etc/wireguard/wg-granite.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-granite.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW152`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
