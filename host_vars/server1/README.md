This is an example variable file for host server1
Notice that the variable `ansible_user` is pointing to another variable named `vault_ansible_user`
This other variable is in the other variable file called "vault.yml" in the same directory (so it applies to the same host)

# The good
- All variables are visible.
- Sensitive variables are clearly marked with `vault_` prefix.
- Easy to use with git hook to avoid accidental commits with sensitive information.
- When editing the vault var file, it's easy to tell which variable each entry is for.

# The bad
- Separate file just for sensitive variables.
- Can be cumbersome having to going back and forth between 2 files to see all the .variables' values.
- Need to decrypt the whole vault var file to see even 1 variable.