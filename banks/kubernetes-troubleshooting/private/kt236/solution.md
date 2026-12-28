```bash
sed -i 's|wrong-label|iam|g' /opt/k8s-fix/svc-iam.yaml
cat /opt/k8s-fix/svc-iam.yaml
```

**Why:** Replacing `wrong-label` with `iam` restores valid configuration (`app: iam`) without duplicating keys or corrupting the file.
