```bash
grep -n 'LEGACY_DRIFT_RH165' /etc/systemd/system/app-fw.slice
sed -i 's|LEGACY_DRIFT_RH165|Description=Slice fw|g' /etc/systemd/system/app-fw.slice
cat /etc/systemd/system/app-fw.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-fw.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH165`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
