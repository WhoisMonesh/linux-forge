```bash
mkdir -p /opt/gitops/gitlab/jet
cat <<'EOF' > /opt/gitops/gitlab/jet/.gitlab-ci.yml
stages: [test, build, deploy]
test_jet:
  stage: test
  script:
    - echo testing jet
EOF
```
