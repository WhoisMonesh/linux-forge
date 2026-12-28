```bash
grep -n 'LEGACY_DRIFT_C079' /opt/k8s/poddisruptionbudget-api-pdb.yaml
sed -i 's|LEGACY_DRIFT_C079|kind: PodDisruptionBudget|g' /opt/k8s/poddisruptionbudget-api-pdb.yaml
cat /opt/k8s/poddisruptionbudget-api-pdb.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/poddisruptionbudget-api-pdb.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C079`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
