require 'tmpdir'

module AnyStyle
  describe PDFUtils do
    let(:utils) { Class.new { include PDFUtils }.new }

    describe 'pdf_to_text' do
      it 'does not pass the file path through a shell' do
        Dir.mktmpdir do |dir|
          path = File.join(dir, 'x$(touch pwned).pdf')
          File.write(path, 'not a pdf')

          Dir.chdir(dir) do
            utils.send(:pdf_to_text, path)
          rescue RuntimeError, SystemCallError
            # not a real PDF, or pdftotext is not installed
          end

          expect(File.exist?(File.join(dir, 'pwned'))).to be(false)
        end
      end
    end
  end
end
