```bash
grep -n 'LEGACY_DRIFT_RH143' /etc/systemd/system/app-cert.slice
sed -i 's|LEGACY_DRIFT_RH143|Description=Slice cert|g' /etc/systemd/system/app-cert.slice
cat /etc/systemd/system/app-cert.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-cert.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH143`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
