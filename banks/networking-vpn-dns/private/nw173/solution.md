```bash
grep -n 'LEGACY_DRIFT_NW173' /etc/wireguard/wg-node.conf
sed -i 's|LEGACY_DRIFT_NW173|ListenPort = 51872|g' /etc/wireguard/wg-node.conf
chmod 0600 /etc/wireguard/wg-node.conf
cat /etc/wireguard/wg-node.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-node.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW173`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
