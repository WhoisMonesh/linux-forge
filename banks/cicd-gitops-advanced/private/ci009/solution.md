```bash
grep -n 'LEGACY_DRIFT_CI009' /opt/gitops/gitlab/apex/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI009|test_apex:|g' /opt/gitops/gitlab/apex/.gitlab-ci.yml
cat /opt/gitops/gitlab/apex/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/apex/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI009`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
