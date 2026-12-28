```bash
grep -n 'LEGACY_DRIFT_RH171' /etc/systemd/system/app-ha.slice
sed -i 's|LEGACY_DRIFT_RH171|Description=Slice ha|g' /etc/systemd/system/app-ha.slice
cat /etc/systemd/system/app-ha.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-ha.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH171`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
