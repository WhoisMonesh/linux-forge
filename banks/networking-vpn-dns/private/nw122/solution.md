```bash
grep -n 'deprecated_net_rule' /etc/wireguard/wg-beta.conf
sed -i 's|deprecated_net_rule|ListenPort = 51821|g' /etc/wireguard/wg-beta.conf
chmod 0600 /etc/wireguard/wg-beta.conf
cat /etc/wireguard/wg-beta.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-beta.conf` contained a drifted/misconfigured value (`deprecated_net_rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
