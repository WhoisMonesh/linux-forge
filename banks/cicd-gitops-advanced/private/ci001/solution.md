```bash
grep -n 'LEGACY_DRIFT_CI001' /opt/gitops/gitlab/alpha/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI001|test_alpha:|g' /opt/gitops/gitlab/alpha/.gitlab-ci.yml
cat /opt/gitops/gitlab/alpha/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/alpha/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI001`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
