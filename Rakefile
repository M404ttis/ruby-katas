require "rspec/core/rake_task"

RSpec::Core::RakeTask.new(:spec)

# rake level_1 / level_2 / level_3 / katas
%w[level_1_fundamentals level_2_objects level_3_blocks katas].each do |dir|
  short = dir[/\Alevel_\d/] || dir
  RSpec::Core::RakeTask.new(short) do |t|
    t.pattern = "spec/#{dir}/**/*_spec.rb"
  end
end

task default: :spec
