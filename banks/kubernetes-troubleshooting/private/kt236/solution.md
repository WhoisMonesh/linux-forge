```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-iam.yaml
sed -i 's|wrong-label|iam|g' /opt/k8s-fix/svc-iam.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `iam` restores valid configuration (`app: iam`) without duplicating keys or corrupting the file.
