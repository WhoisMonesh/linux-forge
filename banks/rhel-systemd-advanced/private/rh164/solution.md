```bash
grep -n 'LEGACY_DRIFT_RH164' /etc/systemd/system/app-form.slice
sed -i 's|LEGACY_DRIFT_RH164|Description=Slice form|g' /etc/systemd/system/app-form.slice
cat /etc/systemd/system/app-form.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-form.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH164`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
