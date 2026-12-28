```bash
grep -n 'LEGACY_DRIFT_NW146' /etc/wireguard/wg-fiber.conf
sed -i 's|LEGACY_DRIFT_NW146|ListenPort = 51845|g' /etc/wireguard/wg-fiber.conf
chmod 0600 /etc/wireguard/wg-fiber.conf
cat /etc/wireguard/wg-fiber.conf
```

**Root cause & fix:** The pre-staged file `/etc/wireguard/wg-fiber.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_NW146`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
