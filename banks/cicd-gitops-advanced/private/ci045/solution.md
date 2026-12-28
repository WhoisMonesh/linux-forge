```bash
grep -n 'LEGACY_DRIFT_CI045' /opt/gitops/gitlab/lunar/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI045|test_lunar:|g' /opt/gitops/gitlab/lunar/.gitlab-ci.yml
cat /opt/gitops/gitlab/lunar/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/lunar/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI045`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
