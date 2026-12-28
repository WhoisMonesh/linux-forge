```bash
grep -n 'LEGACY_DRIFT_RH079' /etc/systemd/system/watch-cart.path
sed -i 's|LEGACY_DRIFT_RH079|PathChanged=/opt/watch/cart|g' /etc/systemd/system/watch-cart.path
cat /etc/systemd/system/watch-cart.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-cart.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH079`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
