source 'https://rubygems.org'
gemspec

group :development, :test do
  #gem 'anystyle-data', github: 'inukshuk/anystyle-data'
  #gem 'wapiti', github: 'inukshuk/wapiti-ruby'
  gem 'rake'
  gem 'rspec'
  gem 'debug', require: false
end

group :coverage do
  gem 'simplecov', '>= 1.3', require: false
end

group :profile do
  gem 'benchmark', require: false
  gem 'ruby-prof', require: false
  gem 'gnuplot', require: false
end

group :extra do
  gem 'redis'
  gem 'redis-namespace'
  gem 'citeproc'
  gem 'edtf'
  gem 'unicode-scripts'
  gem 'cld3' if RUBY_VERSION < '3.5' # cld3 does not support Ruby 3.5+
end
