```bash
grep -n 'LEGACY_DRIFT_O086' /opt/sre/slos/tls-renewal-lead.md
sed -i 's|LEGACY_DRIFT_O086|30d|g' /opt/sre/slos/tls-renewal-lead.md
cat /opt/sre/slos/tls-renewal-lead.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/tls-renewal-lead.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_O086`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
