```bash
mkdir -p /opt/gitops/gitlab/horizon
cat <<'EOF' > /opt/gitops/gitlab/horizon/.gitlab-ci.yml
stages: [test, build, deploy]
test_horizon:
  stage: test
  script:
    - echo testing horizon
EOF
```
