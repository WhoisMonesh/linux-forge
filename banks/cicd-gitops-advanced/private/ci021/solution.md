```bash
mkdir -p /opt/gitops/gitlab/drift
cat <<'EOF' > /opt/gitops/gitlab/drift/.gitlab-ci.yml
stages: [test, build, deploy]
test_drift:
  stage: test
  script:
    - echo testing drift
EOF
```
