```bash
grep -n 'LEGACY_DRIFT_CI186' /opt/gitops/flux/zeta.yaml
sed -i 's|LEGACY_DRIFT_CI186|name: zeta|g' /opt/gitops/flux/zeta.yaml
cat /opt/gitops/flux/zeta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/zeta.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI186`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
