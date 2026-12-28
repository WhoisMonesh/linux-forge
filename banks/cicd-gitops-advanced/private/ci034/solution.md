```bash
mkdir -p /opt/gitops/gitlab/helix
cat <<'EOF' > /opt/gitops/gitlab/helix/.gitlab-ci.yml
stages: [test, build, deploy]
test_helix:
  stage: test
  script:
    - echo testing helix
EOF
```
