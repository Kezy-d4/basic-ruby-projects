require_relative '../caesar-cipher'

describe CaesarCipher do
  let(:dummy_class) { Class.new { extend CaesarCipher } }

  # Query method: test the return value
  describe '#is_lower_letter?' do
    it 'returns true when given letter is lowercase' do
      lowercase_letter = 'a'
      result = dummy_class.is_lower_letter?(lowercase_letter)
      expect(result).to be(true)
    end

    it 'returns false when given letter is uppercase' do
      uppercase_letter = 'Z'
      result = dummy_class.is_lower_letter?(uppercase_letter)
      expect(result).to be(false)
    end

    it 'returns false when given argument is not a letter' do
      word = 'an'
      result = dummy_class.is_lower_letter?(word)
      expect(result).to be(false)
    end
  end

  # Query method: test the return value
  describe '#is_upper_letter' do
    it 'returns false when given letter is lowercase' do
      lowercase_letter = 'a'
      result = dummy_class.is_upper_letter?(lowercase_letter)
      expect(result).to be(false)
    end

    it 'returns true when given letter is uppercase' do
      uppercase_letter = 'Z'
      result = dummy_class.is_upper_letter?(uppercase_letter)
      expect(result).to be(true)
    end

    it 'returns false when given argument is not a letter' do
      word = 'an'
      result = dummy_class.is_upper_letter?(word)
      expect(result).to be(false)
    end
  end

  # Query method: test the return value
  describe '#is_letter?' do 
    it 'returns true when given argument is either an upper or lower case letter' do
      lowercase_letter = 'a'
      uppercase_letter = 'Z'
      lower_result = dummy_class.is_letter?(lowercase_letter)
      upper_result = dummy_class.is_letter?(uppercase_letter)
      expect([lower_result, upper_result]).to all be(true)
    end

    it 'returns false when given argument is not a letter' do
      word = 'an'
      result = dummy_class.is_letter?(word)
      expect(result).to be(false)
    end
  end

  # Query method: test the return value
  describe '#find_letter_index' do
    it 'returns 0 when given letter is a' do 
      letter = 'a'
      index = dummy_class.find_letter_index(letter)
      expect(index).to eq(0)
    end

    it 'returns 25 when given letter is Z' do
      letter = 'Z'
      index = dummy_class.find_letter_index(letter)
      expect(index).to eq(25)
    end

    it 'returns nil when given argument is not a letter' do
      word = 'an'
      result = dummy_class.find_letter_index(word)
      expect(result).to be_nil
    end
  end

  # Query method: test the return value
  describe '#shift_letter' do
    it 'returns e when given letter is a and given shift is 4' do
      letter = 'a'
      forward_shift = 4
      result = dummy_class.shift_letter(letter, forward_shift)
      expect(result).to eq('e')
    end

    it 'returns G when given letter is Z and given shift is 7' do 
      letter = 'Z'
      forward_shift = 7
      result = dummy_class.shift_letter(letter, forward_shift)
      expect(result).to eq('G')
    end
  end

  # Query method: test the return value
  describe '#caesar_cipher' do
    context 'when given string is "What a string!" and given shift is 5' do
      before do
        string = 'What a string!'
        forward_shift = '5'
        allow(dummy_class).to receive(:gets).and_return(string, forward_shift)
        allow(dummy_class).to receive(:puts) # to silence #puts statements in test output
      end

      it 'returns "Bmfy f xywnsl!"' do
        result = dummy_class.caesar_cipher
        expect(result).to eq('Bmfy f xywnsl!')
      end
    end
  end
end
