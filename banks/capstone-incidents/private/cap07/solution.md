```bash
sed -i 's|broken_cmd|sh|g' /opt/k8s-fix/api-deploy.yaml
sed -i 's|wrong-label|api-prod|g' /opt/k8s-fix/api-svc.yaml
sed -i 's|privileged: true|privileged: false|g' /opt/k8s-fix/security.yaml
kubectl get pods -A
```

**Root cause & fix:** A broken container entrypoint caused CrashLoopBackOff, a mismatched Service selector dropped endpoints, and `privileged: true` violated Pod Security Admission.
