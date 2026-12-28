```bash
grep -n 'LEGACY_DRIFT_O045' /opt/logging/ansible-runs.yml
sed -i 's|LEGACY_DRIFT_O045|name: ansible-runs|g' /opt/logging/ansible-runs.yml
cat /opt/logging/ansible-runs.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/ansible-runs.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O045`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
