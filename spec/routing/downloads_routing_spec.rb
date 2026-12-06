# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Download routes', type: :routing do
  it 'sends /downloads/:id to hyrax/downloads#show' do
    expect(get: '/downloads/abc123def').to route_to('hyrax/downloads#show', id: 'abc123def')
  end

  it 'sends explicit format requests to pages#error_404' do
    expect(get: '/downloads/abc123def.zip').to route_to('pages#error_404', id: 'abc123def', extension: 'zip')
  end
end
