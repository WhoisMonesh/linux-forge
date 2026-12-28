```bash
mkdir -p /opt/gitops/gitlab/cipher
cat <<'EOF' > /opt/gitops/gitlab/cipher/.gitlab-ci.yml
stages: [test, build, deploy]
test_cipher:
  stage: test
  script:
    - echo testing cipher
EOF
```
