```bash
mkdir -p /opt/gitops/gitlab/peak
cat <<'EOF' > /opt/gitops/gitlab/peak/.gitlab-ci.yml
stages: [test, build, deploy]
test_peak:
  stage: test
  script:
    - echo testing peak
EOF
```
