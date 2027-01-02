```bash
grep -n 'legacy_accept_all_rule' /etc/wireguard/wg-nova.conf
sed -i 's|legacy_accept_all_rule|ListenPort = 51873|g' /etc/wireguard/wg-nova.conf
chmod 0600 /etc/wireguard/wg-nova.conf
cat /etc/wireguard/wg-nova.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-nova.conf` contained a drifted/misconfigured value (`legacy_accept_all_rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
