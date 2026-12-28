```bash
grep -n 'LEGACY_DRIFT_SR059' /opt/chaos/pod/mail.yaml
sed -i 's|LEGACY_DRIFT_SR059|name: kill-mail|g' /opt/chaos/pod/mail.yaml
cat /opt/chaos/pod/mail.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/mail.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR059`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
