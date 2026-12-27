require 'net/http'
require 'json'
require 'uri'
require 'fileutils'

USERNAME = 'drnewkirk'

COLORS = {
  'Java' => '#b07219',
  'JavaScript' => '#f1e05a',
  'TypeScript' => '#3178c6',
  'Python' => '#3572A5',
  'C++' => '#f34b7d',
  'C#' => '#178600',
  'HTML' => '#e34c26',
  'CSS' => '#663399',
  'Shell' => '#89e051',
  'Ruby' => '#701516',
  'Other' => '#808080'
}

def github_api(path)
  uri = URI("https://api.github.com#{path}")

  request = Net::HTTP::Get.new(uri)
  request['User-Agent'] = 'DN-Portfolio'
  request['Accept'] = 'application/vnd.github+json'

  token = ENV['GITHUB_TOKEN']
  request['Authorization'] = "Bearer #{token}" unless token.to_s.empty?

  response = Net::HTTP.start(
    uri.host,
    uri.port,
    use_ssl: true,
    open_timeout: 10,
    read_timeout: 30
  ) { |http| http.request(request) }

  abort "GitHub API error: #{response.code}" unless response.is_a?(Net::HTTPSuccess)

  JSON.parse(response.body)
end

totals = Hash.new(0)
page = 1

loop do
  repos = github_api(
    "/users/#{USERNAME}/repos?type=owner&per_page=100&page=#{page}"
  )

  repos.reject { |repo| repo['fork'] || repo['private'] }.each do |repo|
    languages = github_api("/repos/#{repo['full_name']}/languages")

    languages.each do |language, bytes|
      totals[language] += bytes
    end
  end

  break if repos.length < 100
  page += 1
end

total = totals.values.sum
abort 'No language data found.' if total.zero?

sorted = totals.sort_by { |_, bytes| -bytes }

if sorted.length > 10
  other = sorted.drop(9).sum { |_, bytes| bytes }
  sorted = sorted.first(9) + [['Other', other]]
end

offset = 0.0

languages = sorted.map do |name, bytes|
  percent = bytes.to_f / total * 100

  entry = {
    name: name,
    percent: percent.round(1),
    length: percent.round(6),
    offset: -offset.round(6),
    color: COLORS.fetch(name, '#64748b')
  }

  offset += percent
  entry
end

FileUtils.mkdir_p('_data')
File.write('_data/github_languages.json', JSON.pretty_generate(languages))

puts 'GitHub language distribution generated successfully.'
