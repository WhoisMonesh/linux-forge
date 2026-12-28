```bash
grep -n 'LEGACY_DRIFT_NW171' /etc/wireguard/wg-nexus.conf
sed -i 's|LEGACY_DRIFT_NW171|ListenPort = 51870|g' /etc/wireguard/wg-nexus.conf
chmod 0600 /etc/wireguard/wg-nexus.conf
cat /etc/wireguard/wg-nexus.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-nexus.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW171`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
