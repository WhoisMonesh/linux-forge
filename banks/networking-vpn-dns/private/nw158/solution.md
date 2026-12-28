```bash
grep -n 'LEGACY_DRIFT_NW158' /etc/wireguard/wg-jet.conf
sed -i 's|LEGACY_DRIFT_NW158|ListenPort = 51857|g' /etc/wireguard/wg-jet.conf
chmod 0600 /etc/wireguard/wg-jet.conf
cat /etc/wireguard/wg-jet.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-jet.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW158`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
