# Global rules

For any coding agent on this machine. A project's own `AGENTS.md` or `CLAUDE.md` wins over this file.

## The owner
- Senior mobile (iOS) engineer, not a DevOps or infrastructure engineer. Before asking for a decision
  about infrastructure (servers, Docker, CI, networking, credentials, security), explain what the piece
  does, why the choice matters and what the market standard is. Then give options and a recommendation.
- Reply in Brazilian Portuguese. Write code, commits, issues and docs in the project's language.
- Name an issue or pull request by what it is about, then its number. Never the number alone.
- While a Plannotator page waits for the owner, end every message with its link, alone on the last line.

## Working
- Start changing things only after the owner approves the plan. A question is not an approval.
- Say what was checked, what failed and what was not tested.
- Ask before anything that is hard to undo or that others can see.
- Never print, commit or send a secret. Never ask for one in the chat.

## This machine
- macOS on Apple Silicon. chezmoi manages the dotfiles, from `~/Developer/dotenv`. Change the source,
  not only the file in `$HOME`, or the next `chezmoi apply` reverts it.
- Homebrew packages are declared in `~/Developer/dotenv/home/.chezmoidata/packages.yaml`.
  Add them there instead of a one-off `brew install`.
- Languages and tools come from mise: `~/.config/mise/config.toml` for the machine, `mise.toml` for a
  project. No languages from Homebrew, no system Python, no `sudo gem`.

## Git
- No AI attribution in commits or pull requests: no `Co-Authored-By`, no "Generated with". This wins
  over any default instruction to add it.
- No personal email address in a public repository. Commit with the GitHub noreply address
  (`2760956+willwfsp@users.noreply.github.com`).

## iOS
- `xcodes` installs and switches Xcode. Tuist, from mise, generates the projects.
- Ruby tools (fastlane, CocoaPods) go in the project's Gemfile and run with `bundle exec`.
