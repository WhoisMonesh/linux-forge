```bash
grep -n 'LEGACY_DRIFT_NW169' /etc/wireguard/wg-mesh.conf
sed -i 's|LEGACY_DRIFT_NW169|ListenPort = 51868|g' /etc/wireguard/wg-mesh.conf
chmod 0600 /etc/wireguard/wg-mesh.conf
cat /etc/wireguard/wg-mesh.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-mesh.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW169`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
