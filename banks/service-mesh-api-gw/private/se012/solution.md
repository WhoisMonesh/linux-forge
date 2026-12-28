```bash
grep -n 'legacy-se012.invalid' /opt/mesh/istio/vs-blob.yaml
sed -i 's|legacy-se012.invalid|blob.svc.cluster.local|g' /opt/mesh/istio/vs-blob.yaml
cat /opt/mesh/istio/vs-blob.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-blob.yaml` contained a drifted/misconfigured value (`legacy-se012.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
