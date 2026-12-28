```bash
grep -n 'LEGACY_DRIFT_NW144' /etc/wireguard/wg-ember.conf
sed -i 's|LEGACY_DRIFT_NW144|ListenPort = 51843|g' /etc/wireguard/wg-ember.conf
chmod 0600 /etc/wireguard/wg-ember.conf
cat /etc/wireguard/wg-ember.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-ember.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW144`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
