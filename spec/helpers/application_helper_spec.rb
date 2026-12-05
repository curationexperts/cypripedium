# frozen_string_literal: true
require 'rails_helper'

RSpec.describe ApplicationHelper, type: :helper do
  let(:link) { helper.link_to('test', 'http://example.com', target: target) }

  describe '#link_to' do
    context 'without target' do
      let(:target) { nil }
      it 'does not add any rel attribute' do
        expect(link).to eq '<a href="http://example.com">test</a>'
      end
    end

    context 'with target="_self"' do
      let(:target) { '_self' }
      it 'does not add any rel attribute' do
        expect(link).to eq '<a target="_self" href="http://example.com">test</a>'
      end
    end

    context 'with rel="noopener"' do
      let(:link) { helper.link_to('test', 'http://example.com', target: '_blank', rel: 'noopener') }
      it 'does not modify the rel attribute' do
        expect(link).to eq '<a target="_blank" rel="noopener" href="http://example.com">test</a>'
      end
    end

    context 'with target="_new"' do
      let(:target) { '_new' }
      it 'adds the rel="noopener" attribute' do
        expect(link).to eq '<a target="_new" rel="noopener" href="http://example.com">test</a>'
      end
    end

    context 'with target="_blank"' do
      let(:target) { '_blank' }
      it 'adds the rel="noopener" attribute' do
        expect(link).to eq '<a target="_blank" rel="noopener" href="http://example.com">test</a>'
      end
    end

    context 'with target: :_blank' do
      let(:target) { :_blank }
      it 'adds the rel="noopener" attribute' do
        expect(link).to eq '<a target="_blank" rel="noopener" href="http://example.com">test</a>'
      end
    end

    # rubocop:disable Rails/LinkToBlank
    context 'with rel="nofollow"' do
      let(:link) { helper.link_to('test', 'http://example.com', target: '_blank', rel: 'nofollow') }
      it 'appends "noopener" to rel' do
        expect(link).to eq '<a target="_blank" rel="nofollow noopener" href="http://example.com">test</a>'
      end
    end

    context 'in block form with target="_blank"' do
      let(:link) { helper.link_to('http://example.com', target: '_blank') { 'test' } }
      it 'adds the rel="noopener" attribute' do
        expect(link).to eq '<a target="_blank" rel="noopener" href="http://example.com">test</a>'
      end
    end

    context 'with string key "target"=>"_blank"' do
      let(:link) { helper.link_to('test', 'http://example.com', 'target' => '_blank') }
      it 'adds the rel="noopener" attribute' do
        expect(link).to eq '<a target="_blank" rel="noopener" href="http://example.com">test</a>'
      end
    end
    # rubocop:enable Rails/LinkToBlank
  end
end
