# scm-tools

A git wrapper that validates commit messages before passing them to git.

## Validation Rules

- Subject line: max 50 characters
- Body lines: max 72 characters (URLs and indented code exempted)
- No branding (Co-Authored-By, Signed-off-by, Claude, Anthropic, AI, etc.)
  - References to the `CLAUDE.md` file are allowed

## Installation

Add to your Gemfile's development group:

```ruby
group :development do
  gem "scm-tools", github: "mjbellantoni/scm-tools"
end
```

Then install and create the binstub:

```bash
bundle install
bundle binstubs scm-tools --path bin --force
```

This creates `bin/scm-tools-git` in your project.

**IMPORTANT:** Do NOT name the binstub `git` - this can cause recursive calls and fork storms.

## Usage

Use `bin/scm-tools-git` instead of `git` for commits:

```bash
bin/scm-tools-git commit -m "Fix login bug"
```

All git commands pass through. Only `commit` commands have message validation.

## Example

```bash
$ bin/scm-tools-git commit -m "This subject line is way too long and will be rejected by the validator"
Commit rejected. Fix these issues:

  • Subject line is 73 chars (max 50): This subject line is way too long and will be rejected b...

Rules: subject ≤50 chars, body ≤72 chars, no branding.
```
