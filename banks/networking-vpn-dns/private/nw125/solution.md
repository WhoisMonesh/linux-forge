```bash
grep -n 'legacy_accept_all_rule' /etc/wireguard/wg-epsilon.conf
sed -i 's|legacy_accept_all_rule|ListenPort = 51824|g' /etc/wireguard/wg-epsilon.conf
chmod 0600 /etc/wireguard/wg-epsilon.conf
cat /etc/wireguard/wg-epsilon.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-epsilon.conf` contained a drifted/misconfigured value (`legacy_accept_all_rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
