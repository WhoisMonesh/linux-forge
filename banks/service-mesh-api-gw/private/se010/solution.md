```bash
grep -n 'legacy-se010.invalid' /opt/mesh/istio/vs-batch.yaml
sed -i 's|legacy-se010.invalid|batch.svc.cluster.local|g' /opt/mesh/istio/vs-batch.yaml
cat /opt/mesh/istio/vs-batch.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-batch.yaml` contained a drifted/misconfigured value (`legacy-se010.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
