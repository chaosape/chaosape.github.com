#!/bin/sh

if command -v bundle >/dev/null 2>&1; then
  bundler=bundle
elif [ -x .bundle/bin/bundle ]; then
  bundler=.bundle/bin/bundle
else
  echo "Bundler is not installed. Run: gem install bundler" >&2
  exit 1
fi

port=${PORT:-$(ruby -rsocket -e '
  (4000..4010).each do |candidate|
    begin
      server = TCPServer.new("0.0.0.0", candidate)
      server.close
      puts candidate
      break
    rescue Errno::EADDRINUSE
    end
  end
')}

if [ -z "$port" ]; then
  echo "No available port found between 4000 and 4010." >&2
  exit 1
fi

"$bundler" exec jekyll serve --host 0.0.0.0 --port "$port"
