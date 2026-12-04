# frozen_string_literal: true
require 'rails_helper'

# TODO: investigate turning this into a view spec
RSpec.describe 'dashboard', js: true do
  let(:user) { FactoryBot.create(:user) }
  let(:admin) { FactoryBot.create(:admin) }

  context 'for guest users' do
    it 'redirects to login' do
      logout
      visit('/dashboard')
      expect(page).to have_current_path(new_user_session_path(locale: nil))
    end
  end

  context 'for regular users' do
    before do
      sign_in user
      visit('dashboard')
    end

    it 'has a works section' do
      expect(page).to have_link('Works', href: %r{/dashboard/my/works})
    end

    it 'restricts admin-only menus' do
      expect(page).to have_no_selector('#dashboard-sidebar-reports')
    end
  end

  context 'for admin users' do
    before do
      sign_in admin
      visit('dashboard')
    end

    it 'displays a reports menu' do
      expect(page).to have_selector('#dashboard-sidebar-reports')
    end

    it 'displays an archive management menu' do
      expect(page).to have_selector('#dashboard-sidebar-exports')
    end

    # We need an engine routing test because Hrax namespaced controllers
    # don't access tenejo routes as expected
    it 'allows Hyrax controllers to access Cypripedium paths' do
      sign_in admin
      visit('dashboard/my/works')
      # Hyrax controllers should render sidebar with main app links
      expect(page).to have_link(id: 'dashboard-sidebar-reports', href: /reports/)
    end

    # We've removed TinyMCE from public pages, so we need to ensure it still loads
    # for admin users.
    it 'renders the TinyMCE editor on the content blocks form' do
      visit Hyrax::Engine.routes.url_helpers.edit_content_blocks_path
      expect(page).to have_css('.tox-tinymce')
    end
  end
end
