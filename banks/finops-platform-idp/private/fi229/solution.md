```bash
grep -n 'LEGACY_DRIFT_FI229' /opt/idp/karpenter/git.yaml
sed -i 's|LEGACY_DRIFT_FI229|name: pool-git|g' /opt/idp/karpenter/git.yaml
cat /opt/idp/karpenter/git.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/karpenter/git.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI229`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
