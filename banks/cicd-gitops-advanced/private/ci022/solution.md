```bash
grep -n 'LEGACY_DRIFT_CI022' /opt/gitops/gitlab/echo/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI022|test_echo:|g' /opt/gitops/gitlab/echo/.gitlab-ci.yml
cat /opt/gitops/gitlab/echo/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/echo/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI022`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
