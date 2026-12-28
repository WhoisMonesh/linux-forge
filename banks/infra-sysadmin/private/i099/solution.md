```bash
sysctl -w vm.max_map_count=262144
```

**Root cause & fix:** The running kernel parameter deviated from baseline for `Raise vm.max_map_count for Elasticsearch`. Setting it live via `sysctl -w` enforces the required security/tuning value immediately.
