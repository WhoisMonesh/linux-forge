```bash
mkdir -p /opt/gitops/gitlab/cobalt
cat <<'EOF' > /opt/gitops/gitlab/cobalt/.gitlab-ci.yml
stages: [test, build, deploy]
test_cobalt:
  stage: test
  script:
    - echo testing cobalt
EOF
```
