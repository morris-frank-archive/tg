# Working agreement

1. **One file is the tool.** `telegram-send` stays a single standalone bash script with no
   sourced helpers, so the formula installs exactly one file.
2. **Plain text unless asked.** Formatting is opt-in; never make a parse mode the default.
3. **Never print or pass the token on argv.** It reaches curl through a config on stdin.
4. **The formula is HEAD-only.** Don't add release tarballs or a version bump workflow unless asked.

Done means `mise run check` is green (shfmt, shellcheck, gitleaks) and `./telegram-send -n test`
prints a dry run. Commit straight to `main` with Conventional Commits.
