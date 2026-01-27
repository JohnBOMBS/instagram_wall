# Use official Ruby image
FROM ruby:3.2

# Install dependencies
RUN apt-get update -qq && \
    apt-get install -y build-essential libpq-dev nodejs npm sqlite3 libsqlite3-dev curl && \
    rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Set bundler config to use system gems when available
ENV BUNDLE_FORCE_RUBY_PLATFORM=false

# Copy Gemfile
COPY Gemfile Gemfile.lock ./

# Configure bundler to use mirror and install gems
RUN bundle config mirror.https://rubygems.org https://gems.ruby-china.com && \
    bundle install --jobs 4 --retry 3

# Copy application code
COPY . .

# Expose port
EXPOSE 3000

# Start server
CMD ["bash", "-c", "rm -f tmp/pids/server.pid && bundle exec rails db:migrate && bundle exec rails server -b 0.0.0.0"]
