#!/usr/bin/env bash
# Serve the site locally from this checkout.
set -euo pipefail
cd "$(dirname "$0")"
export PATH="$PWD/vendor/bin:$PATH"
export BUNDLE_PATH="${BUNDLE_PATH:-$PWD/vendor/bundle}"

if ! ruby -rrubygems -e 'exit(Gem::Version.new(RUBY_VERSION) >= Gem::Version.new("3.3"))' 2>/dev/null; then
  echo "Local preview requires Ruby 3.3 or newer. See SETUP.md." >&2
  exit 1
fi
if ! command -v bundle >/dev/null || ! command -v node >/dev/null; then
  echo "Install Bundler and Node.js for local preview. See SETUP.md." >&2
  exit 1
fi

bundle check || bundle install
exec bundle exec jekyll serve --host 127.0.0.1 "$@"
