```bash
grep -n 'LEGACY_DRIFT_RH229' /etc/tmpfiles.d/git.conf
sed -i 's|LEGACY_DRIFT_RH229|/run/git|g' /etc/tmpfiles.d/git.conf
cat /etc/tmpfiles.d/git.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/git.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH229`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
