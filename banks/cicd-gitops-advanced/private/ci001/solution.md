```bash
mkdir -p /opt/gitops/gitlab/alpha
cat <<'EOF' > /opt/gitops/gitlab/alpha/.gitlab-ci.yml
stages: [test, build, deploy]
test_alpha:
  stage: test
  script:
    - echo testing alpha
EOF
```
