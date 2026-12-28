```bash
grep -n 'legacy-se062.invalid' /opt/mesh/istio/vs-meta.yaml
sed -i 's|legacy-se062.invalid|meta.svc.cluster.local|g' /opt/mesh/istio/vs-meta.yaml
cat /opt/mesh/istio/vs-meta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-meta.yaml` contained a drifted/misconfigured value (`legacy-se062.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
