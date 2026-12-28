```bash
grep -n 'LEGACY_DRIFT_S090' /etc/audit/rules.d/modules.rules
sed -i 's|LEGACY_DRIFT_S090|-w /sbin/insmod -p x -k modules|g' /etc/audit/rules.d/modules.rules
cat /etc/audit/rules.d/modules.rules
```

**Root cause & fix:** The pre-staged file `/etc/audit/rules.d/modules.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_S090`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
