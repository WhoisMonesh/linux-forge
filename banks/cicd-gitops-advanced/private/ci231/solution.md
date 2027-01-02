```bash
grep -n 'legacy_runner_stage' /opt/gitops/flux/nexus.yaml
sed -i 's|legacy_runner_stage|name: nexus|g' /opt/gitops/flux/nexus.yaml
cat /opt/gitops/flux/nexus.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/nexus.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
