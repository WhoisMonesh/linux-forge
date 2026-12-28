```bash
mkdir -p /opt/gitops/gitlab/jade
cat <<'EOF' > /opt/gitops/gitlab/jade/.gitlab-ci.yml
stages: [test, build, deploy]
test_jade:
  stage: test
  script:
    - echo testing jade
EOF
```
