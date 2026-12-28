```bash
grep -n 'LEGACY_DRIFT_RH161' /etc/systemd/system/app-fin.slice
sed -i 's|LEGACY_DRIFT_RH161|Description=Slice fin|g' /etc/systemd/system/app-fin.slice
cat /etc/systemd/system/app-fin.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-fin.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH161`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
