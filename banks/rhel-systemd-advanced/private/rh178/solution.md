```bash
grep -n 'LEGACY_DRIFT_RH178' /etc/systemd/system/app-inv.slice
sed -i 's|LEGACY_DRIFT_RH178|Description=Slice inv|g' /etc/systemd/system/app-inv.slice
cat /etc/systemd/system/app-inv.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-inv.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH178`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
