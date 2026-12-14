# Corriere della Sera Article API – Ruby example (stdlib only)
# Usage: PILOTERR_API_KEY=your-key ruby article.rb
require "json"
require "net/http"
require "uri"

uri = URI("https://api.piloterr.com/v2/corriere/article")
uri.query = URI.encode_www_form('query' => 'https://www.corriere.it/elezioni/2027/politiche/sondaggi/26_novembre_28/sondaggio-pagnoncelli-fdi-scende-eb69044b-e303-4b71-a414-05cd0f36exlk.shtml')

request = Net::HTTP::Get.new(uri)
request["x-api-key"] = ENV.fetch("PILOTERR_API_KEY")

response = Net::HTTP.start(uri.host, uri.port, use_ssl: true, read_timeout: 120) do |http|
  http.request(request)
end

abort "Piloterr error #{response.code}: #{response.body}" unless response.is_a?(Net::HTTPSuccess)

puts JSON.pretty_generate(JSON.parse(response.body))
