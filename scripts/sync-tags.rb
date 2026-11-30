# Creates a tags/<slug>.md stub for every tag used in _posts/ that lacks one.
# GitHub Pages can't run tag-generator plugins, so tag pages are static stubs.
require "yaml"
require "date"

root = File.expand_path("..", __dir__)

tags = Dir[File.join(root, "_posts", "*.{md,markdown,html}")].flat_map do |path|
  front = File.read(path)[/\A---\s*\n(.*?)\n---\s*$/m, 1]
  next [] unless front
  data = YAML.safe_load(front, permitted_classes: [Date, Time]) || {}
  Array(data["tags"]).map(&:to_s)
end.uniq

# Mirrors Jekyll's default `slugify` (used for tag links in the layouts).
slugify = ->(s) { s.downcase.gsub(/[^a-z0-9]+/, "-").gsub(/\A-|-\z/, "") }

created = tags.sort.filter_map do |tag|
  file = File.join(root, "tags", "#{slugify.(tag)}.md")
  next if File.exist?(file)
  File.write(file, "---\ntag: #{tag}\n---\n")
  file.delete_prefix("#{root}/")
end

puts created.empty? ? "All tag pages exist." : created.map { "created #{_1}" }
