# frozen_string_literal: true
require 'rails_helper'

RSpec.describe 'TinyMCE', type: :request do
  it 'is not loaded on public pages' do
    get '/'
    script_paths = Nokogiri::HTML(response.body).css('script[src^="/"]').map { |tag| tag['src'] }

    # TinyMCE's core declares its version as `majorVersion:"5",minorVersion:"10.9"`.
    # We assume no other scripts match this structure.
    version_markers = script_paths.each_with_object({}) do |path, found|
      get path
      marker = response.body[/majorVersion[\W\d]+minorVersion[\W\d]+/]&.squish
      found[path.sub(/-\h{64}\.js\z/, '.js')] = marker if marker
    end

    expect(script_paths).to include(a_string_starting_with('/assets/application'))
    expect(version_markers).to eq({})
  end
end
