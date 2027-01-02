#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/delta
cat <<'EOF' > /opt/gitops/gitlab/delta/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-delta | cicd-gitops-advanced/ci004)
stages: [test, build, deploy]
legacy_runner_stage
  stage: test
  script:
    - echo testing delta
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
