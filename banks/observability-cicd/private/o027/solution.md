```bash
grep -n 'LEGACY_DRIFT_O027' /opt/logging/systemd-journal.yml
sed -i 's|LEGACY_DRIFT_O027|name: systemd-journal|g' /opt/logging/systemd-journal.yml
cat /opt/logging/systemd-journal.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/systemd-journal.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O027`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
