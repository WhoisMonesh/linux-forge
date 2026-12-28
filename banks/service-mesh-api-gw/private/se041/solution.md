```bash
grep -n 'legacy-se041.invalid' /opt/mesh/istio/vs-fw.yaml
sed -i 's|legacy-se041.invalid|fw.svc.cluster.local|g' /opt/mesh/istio/vs-fw.yaml
cat /opt/mesh/istio/vs-fw.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-fw.yaml` contained a drifted/misconfigured value (`legacy-se041.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
