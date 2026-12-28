```bash
grep -n 'LEGACY_DRIFT_SE203' /etc/apparmor.d/local/cart
sed -i 's|LEGACY_DRIFT_SE203|/usr/local/bin/cart|g' /etc/apparmor.d/local/cart
cat /etc/apparmor.d/local/cart
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/cart` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE203`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
