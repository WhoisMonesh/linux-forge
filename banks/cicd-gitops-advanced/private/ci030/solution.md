```bash
grep -n 'LEGACY_DRIFT_CI030' /opt/gitops/gitlab/fusion/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI030|test_fusion:|g' /opt/gitops/gitlab/fusion/.gitlab-ci.yml
cat /opt/gitops/gitlab/fusion/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/fusion/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI030`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
