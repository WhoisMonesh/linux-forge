```bash
sed -i 's|wrong-label|job|g' /opt/k8s-fix/svc-job.yaml
cat /opt/k8s-fix/svc-job.yaml
```

**Why:** Replacing `wrong-label` with `job` restores valid configuration (`app: job`) without duplicating keys or corrupting the file.
