```bash
grep -n 'LEGACY_DRIFT_NW159' /etc/wireguard/wg-kernel.conf
sed -i 's|LEGACY_DRIFT_NW159|ListenPort = 51858|g' /etc/wireguard/wg-kernel.conf
chmod 0600 /etc/wireguard/wg-kernel.conf
cat /etc/wireguard/wg-kernel.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-kernel.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW159`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
