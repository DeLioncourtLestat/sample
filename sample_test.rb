require 'rspec'
require 'securerandom'
require_relative 'sample.rb'

RSpec.describe 'sample' do
  describe 'payout' do
    let(:sumbol) {Cherry.new}

    it 'returns correct payout for cluster size 5' do 
      expect(symbol.payout(5)).to eq(1.00)
    end
  end
end