# Fix CrashLoopBackOff Bad Command (fw)

Deployment **`fw-deploy`** in namespace `prod` is stuck in **`CrashLoopBackOff`** because `/opt/k8s-fix/crash-fw.yaml` starts `/bin/broken_cmd`.

1. Inspect `/opt/k8s-fix/crash-fw.yaml`.
2. Replace `broken_cmd` with `sh` so the container runs `command: ["/bin/sh"]`.
3. Confirm the YAML is clean with `cat /opt/k8s-fix/crash-fw.yaml`.
