#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/cipher
cat <<'EOF' > /opt/gitops/gitlab/cipher/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-ciphe | cicd-gitops-advanced/ci015)
stages: [test, build, deploy]
legacy_runner_stage
  stage: test
  script:
    - echo testing cipher
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
