```bash
grep -n 'LEGACY_DRIFT_RH172' /etc/systemd/system/app-hook.slice
sed -i 's|LEGACY_DRIFT_RH172|Description=Slice hook|g' /etc/systemd/system/app-hook.slice
cat /etc/systemd/system/app-hook.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-hook.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH172`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
