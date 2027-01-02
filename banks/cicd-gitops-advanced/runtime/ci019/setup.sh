#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/core
cat <<'EOF' > /opt/gitops/gitlab/core/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-core | cicd-gitops-advanced/ci019)
stages: [test, build, deploy]
legacy_runner_stage
  stage: test
  script:
    - echo testing core
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
