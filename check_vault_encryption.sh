#!/bin/bash

# Check each staged file named vault.yml
FILES=$(git diff --cached --name-only --diff-filter=ACM | grep 'vault\.yml$')

EXIT_CODE=0

for file in $FILES; do
  if ! grep -q '^$ANSIBLE_VAULT;' "$file"; then
    echo "❌ Error: $file is not encrypted with Ansible Vault!"
    EXIT_CODE=1
  else
    echo "✅ $file is encrypted."
  fi
done

exit $EXIT_CODE