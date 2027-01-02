```bash
grep -n 'legacy_runner_stage' /opt/gitops/trivy/granite.yaml
sed -i 's|legacy_runner_stage|scan target: granite|g' /opt/gitops/trivy/granite.yaml
cat /opt/gitops/trivy/granite.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/granite.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
