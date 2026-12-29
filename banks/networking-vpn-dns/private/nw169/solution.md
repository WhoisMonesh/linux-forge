```bash
grep -n 'deprecated_net_rule' /etc/wireguard/wg-mesh.conf
sed -i 's|deprecated_net_rule|ListenPort = 51868|g' /etc/wireguard/wg-mesh.conf
chmod 0600 /etc/wireguard/wg-mesh.conf
cat /etc/wireguard/wg-mesh.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-mesh.conf` contained a drifted/misconfigured value (`deprecated_net_rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
