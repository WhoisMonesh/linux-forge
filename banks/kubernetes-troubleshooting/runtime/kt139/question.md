# Fix OOMKilled Low Memory Limit (cache)

Container **`api`** inside `/opt/k8s-fix/oom-cache.yaml` is repeatedly **`OOMKilled`** (exit code 137) due to a `16Mi` memory limit.

Raise the memory limit from `16Mi` to **`512Mi`**.
