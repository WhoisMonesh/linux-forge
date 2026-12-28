```bash
grep -n 'LEGACY_DRIFT_NW133' /etc/wireguard/wg-carbon.conf
sed -i 's|LEGACY_DRIFT_NW133|ListenPort = 51832|g' /etc/wireguard/wg-carbon.conf
chmod 0600 /etc/wireguard/wg-carbon.conf
cat /etc/wireguard/wg-carbon.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-carbon.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW133`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
