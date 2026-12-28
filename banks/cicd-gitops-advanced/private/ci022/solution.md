```bash
mkdir -p /opt/gitops/gitlab/echo
cat <<'EOF' > /opt/gitops/gitlab/echo/.gitlab-ci.yml
stages: [test, build, deploy]
test_echo:
  stage: test
  script:
    - echo testing echo
EOF
```
