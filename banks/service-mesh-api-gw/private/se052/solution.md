```bash
grep -n 'legacy-se052.invalid' /opt/mesh/istio/vs-img.yaml
sed -i 's|legacy-se052.invalid|img.svc.cluster.local|g' /opt/mesh/istio/vs-img.yaml
cat /opt/mesh/istio/vs-img.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-img.yaml` contained a drifted/misconfigured value (`legacy-se052.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
