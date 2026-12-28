```bash
grep -n 'legacy-se006.invalid' /opt/mesh/istio/vs-arch.yaml
sed -i 's|legacy-se006.invalid|arch.svc.cluster.local|g' /opt/mesh/istio/vs-arch.yaml
cat /opt/mesh/istio/vs-arch.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-arch.yaml` contained a drifted/misconfigured value (`legacy-se006.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
