```bash
grep -n 'LEGACY_DRIFT_SE105' /opt/devsec/kyverno/git.yaml
sed -i 's|LEGACY_DRIFT_SE105|name: enforce-git|g' /opt/devsec/kyverno/git.yaml
cat /opt/devsec/kyverno/git.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/git.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE105`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
