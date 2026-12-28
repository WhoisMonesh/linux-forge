# Fix CrashLoopBackOff Bad Command (git)

Kubernetes incident on **`git`**: fix `broken_cmd` in `/opt/k8s-fix/crash-git.yaml` to `command: ["/bin/sh"]`.
