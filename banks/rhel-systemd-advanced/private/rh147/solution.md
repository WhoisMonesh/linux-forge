```bash
grep -n 'LEGACY_DRIFT_RH147' /etc/systemd/system/app-cms.slice
sed -i 's|LEGACY_DRIFT_RH147|Description=Slice cms|g' /etc/systemd/system/app-cms.slice
cat /etc/systemd/system/app-cms.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-cms.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH147`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
