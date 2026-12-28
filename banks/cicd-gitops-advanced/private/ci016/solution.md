```bash
mkdir -p /opt/gitops/gitlab/cloud
cat <<'EOF' > /opt/gitops/gitlab/cloud/.gitlab-ci.yml
stages: [test, build, deploy]
test_cloud:
  stage: test
  script:
    - echo testing cloud
EOF
```
