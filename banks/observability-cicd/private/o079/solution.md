```bash
grep -n 'LEGACY_DRIFT_O079' /opt/sre/slos/email-dispatch.md
sed -i 's|LEGACY_DRIFT_O079|99.5%|g' /opt/sre/slos/email-dispatch.md
cat /opt/sre/slos/email-dispatch.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/email-dispatch.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_O079`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
