```bash
grep -n 'LEGACY_DRIFT_RH154' /etc/systemd/system/app-docs.slice
sed -i 's|LEGACY_DRIFT_RH154|Description=Slice docs|g' /etc/systemd/system/app-docs.slice
cat /etc/systemd/system/app-docs.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-docs.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH154`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
