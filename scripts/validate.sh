#!/bin/sh
set -eu

ruby -ryaml -e '
  files = Dir["manifests/*.{yaml,yml}"].sort
  abort "No application manifests found" if files.empty?
  names = []
  files.each do |file|
    YAML.load_stream(File.read(file)).compact.each do |doc|
      abort "#{file}: expected Application" unless doc["kind"] == "Application"
      abort "#{file}: expected research-apps project" unless doc.dig("spec", "project") == "research-apps"
      abort "#{file}: expected prod revision" unless doc.dig("spec", "source", "targetRevision") == "prod"
      names << doc.dig("metadata", "name")
    end
  end
  expected = %w[research-api research-collection-service research-data-platform research-processing-service]
  abort "Application set differs: #{names.sort.inspect}" unless names.sort == expected
  puts "Validated #{names.length} research child applications"
'
