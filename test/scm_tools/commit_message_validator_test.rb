# frozen_string_literal: true

require "test_helper"

module ScmTools
  class CommitMessageValidatorTest < Minitest::Test
    def test_allows_subject_that_mentions_the_claude_md_file
      validator = CommitMessageValidator.new("Document commit rules in CLAUDE.md")

      assert validator.valid?, "expected valid, got errors: #{validator.errors.inspect}"
    end

    def test_allows_body_line_that_mentions_the_claude_md_file
      message = "Document commit rules\n\nThe rules now live in CLAUDE.md.\n"
      validator = CommitMessageValidator.new(message)

      assert validator.valid?, "expected valid, got errors: #{validator.errors.inspect}"
    end

    def test_rejects_bare_claude_mention
      validator = CommitMessageValidator.new("Let Claude write the commit")

      refute validator.valid?
    end

    def test_rejects_claude_co_author_trailer
      message = "Fix the thing\n\nCo-Authored-By: Claude <noreply@example.com>\n"
      validator = CommitMessageValidator.new(message)

      refute validator.valid?
    end
  end
end
