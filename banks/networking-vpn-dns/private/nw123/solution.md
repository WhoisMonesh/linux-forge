```bash
grep -n 'legacy_accept_all_rule' /etc/wireguard/wg-gamma.conf
sed -i 's|legacy_accept_all_rule|ListenPort = 51822|g' /etc/wireguard/wg-gamma.conf
chmod 0600 /etc/wireguard/wg-gamma.conf
cat /etc/wireguard/wg-gamma.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-gamma.conf` contained a drifted/misconfigured value (`legacy_accept_all_rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
