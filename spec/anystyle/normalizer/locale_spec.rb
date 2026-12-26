module AnyStyle
  describe Normalizer::Locale do
    def language(title)
      subject.normalize({ title: [title] })[:language]
    end

    it 'detects the language of titles' do
      expect(language('The structure of scientific revolutions')).to eq('en')
      expect(language('L’écriture et la différence')).to eq('fr')
      expect(language('Lernen in heterogenen Gruppen oder Inklusion')).to eq('de')
      expect(language('Преступление и наказание')).to eq('ru')
    end

    it 'detects languages in non-Latin scripts' do
      expect(language('吾輩は猫である')).to eq('ja')
      expect(language('סיפור על אהבה וחושך')).to eq('he')
    end

    it 'does not guess the language of very short titles' do
      expect(subject.normalize({ title: ['Emma'] })).not_to have_key(:language)
    end

    it 'does not override an existing language' do
      item = { title: ['L’écriture et la différence'], language: 'en' }
      expect(subject.normalize(item)[:language]).to eq('en')
    end
  end
end
