module AnyStyle
  maybe_require 'whatlanguage'
  maybe_require 'unicode/scripts'

  class Normalizer
    class Locale < Normalizer
      # Short samples are often misidentified when matched against
      # all supported languages, so we limit the candidates.
      LANGUAGES = %i[
        english french german italian spanish portuguese dutch
        russian ukrainian bulgarian serbian macedonian belarusian
        greek chinese japanese korean thai arabic farsi urdu hebrew hindi
      ].freeze

      def initialize
        if defined?(::WhatLanguage)
          @ld = ::WhatLanguage.new(only: LANGUAGES)
        end
      end

      def normalize(item, **opts)
        sample = item.values_at(
          :title,
          :'container-title',
          :'collection-title',
          :location,
          :journal,
          :publisher,
          :note
        ).flatten.compact.join(' ')

        return item if sample.empty?

        language = detect_language(sample)
        scripts = detect_scripts(sample)

        item[:language] ||= language.to_s unless language.nil?
        item[:scripts] ||= scripts unless scripts.nil?
        item
      end
    end

    def detect_language(string)
      if instance_variable_defined?('@ld')
        @ld.language_iso(string)
      end
    end

    def detect_scripts(string)
      ::Unicode::Scripts.scripts(string) if defined?(::Unicode::Scripts)
    end
  end
end
