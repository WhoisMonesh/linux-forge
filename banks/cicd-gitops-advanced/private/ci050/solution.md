```bash
mkdir -p /opt/gitops/gitlab/meteor
cat <<'EOF' > /opt/gitops/gitlab/meteor/.gitlab-ci.yml
stages: [test, build, deploy]
test_meteor:
  stage: test
  script:
    - echo testing meteor
EOF
```
