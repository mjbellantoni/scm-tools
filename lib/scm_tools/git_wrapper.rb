# frozen_string_literal: true

module ScmTools
  class GitWrapper
    def initialize(args)
      @args = args
    end

    def run
      if commit_command?
        message = extract_commit_message
        if message
          validator = CommitMessageValidator.new(message)
          unless validator.valid?
            $stderr.puts "Commit rejected. Fix these issues:\n\n"
            validator.errors.each { |e| $stderr.puts "  \u2022 #{e}" }
            $stderr.puts "\nRules: subject \u226450 chars, body \u226472 chars, no branding."
            exit 1
          end
        end
      end

      exec("git", *@args)
    end

    private

    def commit_command?
      @args.first == "commit"
    end

    def read_message_file(path)
      return nil if path.nil?
      return $stdin.read if path == "-"
      return nil unless File.exist?(path)

      File.read(path)
    end

    def extract_commit_message
      # Handle -m "message" or -m"message" or --message="message" or --message "message"
      @args.each_with_index do |arg, i|
        case arg
        when "-m"
          return @args[i + 1]
        when /^-m(.+)/
          return ::Regexp.last_match(1)
        when /^--message=(.+)/
          return ::Regexp.last_match(1)
        when "--message"
          return @args[i + 1]
        end
      end

      # Handle -F "file" or --file="file" or --file "file"
      @args.each_with_index do |arg, i|
        case arg
        when "-F"
          return read_message_file(@args[i + 1])
        when /^-F(.+)/
          return read_message_file(::Regexp.last_match(1))
        when /^--file=(.+)/
          return read_message_file(::Regexp.last_match(1))
        when "--file"
          return read_message_file(@args[i + 1])
        end
      end

      nil
    end
  end
end
