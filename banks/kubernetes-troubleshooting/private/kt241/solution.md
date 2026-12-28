```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-job.yaml
sed -i 's|wrong-label|job|g' /opt/k8s-fix/svc-job.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `job` restores valid configuration (`app: job`) without duplicating keys or corrupting the file.
