```bash
grep -n 'LEGACY_DRIFT_RH141' /etc/systemd/system/app-cart.slice
sed -i 's|LEGACY_DRIFT_RH141|Description=Slice cart|g' /etc/systemd/system/app-cart.slice
cat /etc/systemd/system/app-cart.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-cart.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH141`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
