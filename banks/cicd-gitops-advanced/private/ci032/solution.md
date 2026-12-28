```bash
grep -n 'LEGACY_DRIFT_CI032' /opt/gitops/gitlab/granite/.gitlab-ci.yml
sed -i 's|LEGACY_DRIFT_CI032|test_granite:|g' /opt/gitops/gitlab/granite/.gitlab-ci.yml
cat /opt/gitops/gitlab/granite/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/granite/.gitlab-ci.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI032`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
