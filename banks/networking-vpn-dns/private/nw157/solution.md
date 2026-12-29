```bash
grep -n 'deprecated_net_rule' /etc/wireguard/wg-jade.conf
sed -i 's|deprecated_net_rule|ListenPort = 51856|g' /etc/wireguard/wg-jade.conf
chmod 0600 /etc/wireguard/wg-jade.conf
cat /etc/wireguard/wg-jade.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-jade.conf` contained a drifted/misconfigured value (`deprecated_net_rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
