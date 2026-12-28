```bash
grep -n 'LEGACY_DRIFT_NW127' /etc/wireguard/wg-theta.conf
sed -i 's|LEGACY_DRIFT_NW127|ListenPort = 51826|g' /etc/wireguard/wg-theta.conf
chmod 0600 /etc/wireguard/wg-theta.conf
cat /etc/wireguard/wg-theta.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-theta.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW127`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
