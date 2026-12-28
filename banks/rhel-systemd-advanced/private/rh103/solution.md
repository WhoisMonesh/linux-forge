```bash
grep -n 'LEGACY_DRIFT_RH103' /etc/systemd/system/watch-fw.path
sed -i 's|LEGACY_DRIFT_RH103|PathChanged=/opt/watch/fw|g' /etc/systemd/system/watch-fw.path
cat /etc/systemd/system/watch-fw.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-fw.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH103`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
