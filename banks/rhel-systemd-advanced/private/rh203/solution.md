```bash
grep -n 'LEGACY_DRIFT_RH203' /etc/tmpfiles.d/cart.conf
sed -i 's|LEGACY_DRIFT_RH203|/run/cart|g' /etc/tmpfiles.d/cart.conf
cat /etc/tmpfiles.d/cart.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/cart.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH203`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
