require_relative 'lib/anystyle/version'

Gem::Specification.new do |s|
  s.name         = 'anystyle'
  s.version      = AnyStyle::VERSION.dup
  s.authors      = ['Sylvester Keil']
  s.email        = ['sylvester@keil.or.at']
  s.homepage     = 'https://anystyle.io'
  s.summary      = 'Fast and smart bibliography parser.'
  s.description  = 'A fast and smart parser for bibliographic references, based on trainable CRF models.'
  s.license      = 'BSD-2-Clause'

  s.metadata = {
    'source_code_uri' => 'https://github.com/inukshuk/anystyle',
    'bug_tracker_uri' => 'https://github.com/inukshuk/anystyle/issues',
    'changelog_uri' => 'https://github.com/inukshuk/anystyle/blob/main/HISTORY.md',
    'rubygems_mfa_required' => 'true'
  }

  s.required_ruby_version = '>= 3.3'

  s.add_dependency('bibtex-ruby', '~>6.0')
  s.add_dependency('anystyle-data', '~>1.3')
  s.add_dependency('wapiti', '~>2.1')
  s.add_dependency('namae', '~>1.0')

  s.rdoc_options = %w{
    --line-numbers
    --title AnyStyle
    --main README.md
  }
  s.extra_rdoc_files = %w[HISTORY.md LICENSE README.md]

  s.files = Dir[
    'lib/**/*.{rb,mod,txt}',
    'res/parser/*.xml',
    'res/finder/*.ttx'
  ] + %w[HISTORY.md LICENSE README.md]
end
