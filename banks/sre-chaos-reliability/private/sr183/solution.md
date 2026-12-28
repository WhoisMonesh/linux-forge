```bash
grep -n 'LEGACY_DRIFT_SR183' /opt/sre/budgets/mail.yaml
sed -i 's|LEGACY_DRIFT_SR183|service: mail|g' /opt/sre/budgets/mail.yaml
cat /opt/sre/budgets/mail.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/mail.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR183`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
