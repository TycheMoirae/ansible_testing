This is an example of separate vault file, but its variables are not duplicated elsewhere
Unlike server1, the `ansible_user` variable in the vault is named exactly that and is not in the other, unencrypted, variable file

# The good
- Easy to use with git hook to avoid accidental commits with sensitive information.
- Can potentially hide variables.

# The bad
- Separate file just for sensitive variables.
- Can be cumbersome having to going back and forth between 2 files to see all the variables' values.
- Need to decrypt the whole vault var file to see even 1 variable.
- It's not clear that there are certain variables being applied to host as not all variables are visible.
