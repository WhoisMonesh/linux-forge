```bash
grep -n 'LEGACY_DRIFT_RH177' /etc/systemd/system/app-ing.slice
sed -i 's|LEGACY_DRIFT_RH177|Description=Slice ing|g' /etc/systemd/system/app-ing.slice
cat /etc/systemd/system/app-ing.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-ing.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH177`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
