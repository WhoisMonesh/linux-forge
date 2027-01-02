```bash
grep -n 'legacy_runner_stage' /opt/gitops/gitlab/crown/.gitlab-ci.yml
sed -i 's|legacy_runner_stage|test_crown:|g' /opt/gitops/gitlab/crown/.gitlab-ci.yml
cat /opt/gitops/gitlab/crown/.gitlab-ci.yml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/gitlab/crown/.gitlab-ci.yml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
