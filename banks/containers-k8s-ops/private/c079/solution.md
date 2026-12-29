```bash
grep -n 'deprecated_k8s_val' /opt/k8s/poddisruptionbudget-api-pdb.yaml
sed -i 's|deprecated_k8s_val|kind: PodDisruptionBudget|g' /opt/k8s/poddisruptionbudget-api-pdb.yaml
cat /opt/k8s/poddisruptionbudget-api-pdb.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/poddisruptionbudget-api-pdb.yaml` contained a drifted/misconfigured value (`deprecated_k8s_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
