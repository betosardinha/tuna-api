# Be sure to restart your server when you modify this file.

# Handle Cross-Origin Resource Sharing (CORS), so browser apps on other origins can call the API.
# Read more: https://github.com/cyu/rack-cors
#
# Allowed origins come from CORS_ORIGINS, a comma-separated list such as
# "https://app.example.com,http://localhost:5173". When it is empty, no cross-origin
# requests are allowed. Requests that don't come from a browser are not affected.
allowed_origins = ENV.fetch("CORS_ORIGINS", "").split(",").map(&:strip).reject(&:empty?)

if allowed_origins.any?
  Rails.application.config.middleware.insert_before 0, Rack::Cors do
    allow do
      origins(*allowed_origins)

      resource "*",
        headers: :any,
        methods: %i[get post put patch delete options head]
    end
  end
end
