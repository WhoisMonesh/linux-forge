```bash
grep -n 'LEGACY_DRIFT_NW170' /etc/wireguard/wg-meteor.conf
sed -i 's|LEGACY_DRIFT_NW170|ListenPort = 51869|g' /etc/wireguard/wg-meteor.conf
chmod 0600 /etc/wireguard/wg-meteor.conf
cat /etc/wireguard/wg-meteor.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-meteor.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW170`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
