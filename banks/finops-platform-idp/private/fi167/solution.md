```bash
grep -n 'LEGACY_DRIFT_FI167' /opt/idp/keda/git.yaml
sed -i 's|LEGACY_DRIFT_FI167|name: git-scale|g' /opt/idp/keda/git.yaml
cat /opt/idp/keda/git.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/git.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI167`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
