```bash
grep -n 'LEGACY_DRIFT_RH186' /etc/systemd/system/app-meta.slice
sed -i 's|LEGACY_DRIFT_RH186|Description=Slice meta|g' /etc/systemd/system/app-meta.slice
cat /etc/systemd/system/app-meta.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-meta.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH186`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
