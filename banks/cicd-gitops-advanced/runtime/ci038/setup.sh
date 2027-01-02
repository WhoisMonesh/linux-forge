#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/jet
cat <<'EOF' > /opt/gitops/gitlab/jet/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-jet | cicd-gitops-advanced/ci038)
stages: [test, build, deploy]
legacy_runner_stage
  stage: test
  script:
    - echo testing jet
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
