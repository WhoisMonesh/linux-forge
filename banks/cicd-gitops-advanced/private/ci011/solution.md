```bash
mkdir -p /opt/gitops/gitlab/beacon
cat <<'EOF' > /opt/gitops/gitlab/beacon/.gitlab-ci.yml
stages: [test, build, deploy]
test_beacon:
  stage: test
  script:
    - echo testing beacon
EOF
```
