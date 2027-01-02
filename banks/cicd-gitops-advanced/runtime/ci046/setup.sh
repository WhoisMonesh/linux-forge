#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/matrix
cat <<'EOF' > /opt/gitops/gitlab/matrix/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-matri | cicd-gitops-advanced/ci046)
stages: [test, build, deploy]
legacy_runner_stage
  stage: test
  script:
    - echo testing matrix
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
