#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/meadow
cat <<'EOF' > /opt/gitops/gitlab/meadow/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-meado | cicd-gitops-advanced/ci047)
stages: [test, build, deploy]
legacy_runner_stage
  stage: test
  script:
    - echo testing meadow
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
