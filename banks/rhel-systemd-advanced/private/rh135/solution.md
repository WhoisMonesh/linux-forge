```bash
grep -n 'LEGACY_DRIFT_RH135' /etc/systemd/system/app-bill.slice
sed -i 's|LEGACY_DRIFT_RH135|Description=Slice bill|g' /etc/systemd/system/app-bill.slice
cat /etc/systemd/system/app-bill.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-bill.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH135`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
