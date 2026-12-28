```bash
mkdir -p /opt/gitops/gitlab/falcon
cat <<'EOF' > /opt/gitops/gitlab/falcon/.gitlab-ci.yml
stages: [test, build, deploy]
test_falcon:
  stage: test
  script:
    - echo testing falcon
EOF
```
