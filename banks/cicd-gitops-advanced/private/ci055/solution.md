```bash
grep -n 'LEGACY_DRIFT_CI055' /opt/gitops/gitlab/oasis/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI055|test_oasis:|g' /opt/gitops/gitlab/oasis/.gitlab-ci.yml
cat /opt/gitops/gitlab/oasis/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/oasis/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI055`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
