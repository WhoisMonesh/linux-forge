```bash
grep -n 'legacy-se011.invalid' /opt/mesh/istio/vs-bill.yaml
sed -i 's|legacy-se011.invalid|bill.svc.cluster.local|g' /opt/mesh/istio/vs-bill.yaml
cat /opt/mesh/istio/vs-bill.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-bill.yaml` contained a drifted/misconfigured value (`legacy-se011.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
