#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/drift
cat <<'EOF' > /opt/gitops/gitlab/drift/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-drift | cicd-gitops-advanced/ci021)
stages: [test, build, deploy]
legacy_runner_stage
  stage: test
  script:
    - echo testing drift
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
