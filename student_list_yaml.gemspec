# frozen_string_literal: true

require_relative "lib/student_list_yaml/version"

Gem::Specification.new do |spec|
  spec.name = "student_list_yaml"
  spec.version = StudentListYaml::VERSION
  spec.authors = ["Violetta Galuza"]
  spec.email = ["Galuzavioletta-2005@mail.ru"]

  spec.summary = "Ruby gem for managing student data using YAML files."
  spec.homepage = "https://zhuk.k-lab.su/polosatik/design-patterns-template/-/tree/test/src/student_list_yaml"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.2.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://zhuk.k-lab.su/polosatik/design-patterns-template/-/tree/test/src/student_list_yaml"

  spec.files = Dir.chdir(File.expand_path('..', __FILE__)) do
    `git ls-files -z`.split("\x0").reject do |f|
      f.match(%r{^(test|spec|features|sig)/})
    end
  end

  spec.bindir = "exe"
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  spec.add_dependency "yaml"

end