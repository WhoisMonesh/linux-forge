```bash
grep -n 'LEGACY_DRIFT_S100' /etc/issue.net
sed -i 's|LEGACY_DRIFT_S100|Authorized access only|g' /etc/issue.net
cat /etc/issue.net
```

**Root cause & fix:** The pre-staged file `/etc/issue.net` contained a drifted/misconfigured value (`LEGACY_DRIFT_S100`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
