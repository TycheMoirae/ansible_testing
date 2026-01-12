This branch is an example of Git Pre Commit hook, Ansible groups and host vars, and vaults

# Git Pre Commit Hook
See more info here: https://pre-commit.com/

- Install pre-commit with `pip install pre-commit` then run `pre-commit install` (Only need to do this when setting it up).
- The `.pre-commit-config.yaml` tells the git repo what to do before commit (i.e., run a script called `check_vault_encryption.sh`)
- The `check_vault_encryption.sh` script look for all staged file named `vault.yml` and make sure they start with `$ANSIBLE_VAULT;` and fails the commit if not.

# Group and Host Variables
The `inventory` file has been updated with all variables removed. Shared variables are in `group_vars` and host-specific variables are in `host_vars`

See here for how the file structure should look: https://docs.ansible.com/projects/ansible/latest/tips_tricks/sample_setup.html

If your playbooks are working, you can literally just run the same `ansible-playbook` command as before and it should work with the way these variables are setup. That is, their values have not changed.

# Ansible Vault
Run `ansible-vault decrypt /path/to/vault.yml` to decrypt the file or copy the value and run `echo -e '$ANSIBLE_VAULT;1.1;AES25662613... | ansible-vault decrypt` to decrypt a single value.

`ansible.cfg` has been updated so that Ansible knows the password is in `vault_password`. However, usually this should be in your user Ansible config (i.e., `~/.ansible.cfg`), or just add on the flag `--vault-pasword-file` and/or `--ask-vault-pass` to type it in (similar to `--ask-become-pass`)

There are a few ways to hide sensitive variable values:
- `server1` variables are set up so the sensitive info is in the vault, with the actual variable in plain text in `main.yml`
- `server2` variables are encrypted in-line in the same file as other plain text variables
- `server3` variables are split up: sensitive variables in `vault.yml` and the rest in `main.yml`