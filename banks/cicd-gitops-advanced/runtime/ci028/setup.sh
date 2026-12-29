#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/forge
cat <<'EOF' > /opt/gitops/gitlab/forge/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-forge | cicd-gitops-advanced/ci028)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing forge
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
