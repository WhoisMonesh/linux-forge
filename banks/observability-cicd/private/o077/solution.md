```bash
grep -n 'LEGACY_DRIFT_O077' /opt/sre/slos/db-write-durability.md
sed -i 's|LEGACY_DRIFT_O077|99.999%|g' /opt/sre/slos/db-write-durability.md
cat /opt/sre/slos/db-write-durability.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/slos/db-write-durability.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_O077`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
