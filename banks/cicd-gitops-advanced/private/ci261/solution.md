```bash
grep -n 'legacy_runner_stage' /opt/gitops/trivy/drift.yaml
sed -i 's|legacy_runner_stage|scan target: drift|g' /opt/gitops/trivy/drift.yaml
cat /opt/gitops/trivy/drift.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/drift.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
