# frozen_string_literal: true

# Hyrax bundles TinyMCE into application.js, which puts it on every public page.
# application.js stubs it out (`//= stub tinymce`), so load the standalone
# tinymce.js only on pages that actually draw an editor.
module TinymceHelper
  # Overrides TinyMCE::Rails::Helper#tinymce (tinymce-rails 5.10.9, helper.rb:18).
  # The script tag has to come before the inline TinyMCERails.initialize(...) call.
  def tinymce(config = :default, options = {})
    safe_join([tinymce_assets, super])
  end
end
