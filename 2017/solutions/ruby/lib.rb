# frozen_string_literal: true

require 'benchmark'
require 'dotenv'

Dotenv.load

def get_input(file, raw: false)
  assets_repo = ENV.fetch('ASSETS_REPO') { abort('ASSETS_REPO not set') }
  year = File.basename(File.expand_path('../..', __dir__))
  path = "#{assets_repo}/#{year}/input/#{file}"

  if raw
    File.read(path)
  else
    File.readlines(path).map(&:chomp)
  end
end

def test(description, actual:, expected: nil)
  result = case expected
  when nil
    "\033[0;33m????\033[0m"
  when actual
    "\033[0;32mpass\033[0m"
  else
    "\033[0;31mfail\033[0m"
  end

  output = "#{result} #{description}"

  if expected.nil?
    output += " - got #{actual.inspect}"
  elsif expected && actual != expected
    output += " - expected #{expected.inspect}, got #{actual.inspect}"
  end

  puts output
end

def test_multiple(test_args)
  puts "\n#{Time.now.strftime('%F %T')}"

  test_args.each { |desciption, named| test(desciption, **named) }
end

def benchmark(description: '', times: [1, 10, 100], &block)
  times.each do |count|
    puts "#{description} x #{count}".strip
    puts(Benchmark.measure { count.times { block.call } })
  end
end
