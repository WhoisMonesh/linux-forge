```bash
grep -n 'LEGACY_DRIFT_SE236' /etc/apparmor.d/local/iam
sed -i 's|LEGACY_DRIFT_SE236|/usr/local/bin/iam|g' /etc/apparmor.d/local/iam
cat /etc/apparmor.d/local/iam
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/iam` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE236`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
