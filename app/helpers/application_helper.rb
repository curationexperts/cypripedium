# frozen_string_literal: true

module ApplicationHelper
  SAME_CONTEXT_TARGETS = %w[_self _parent _top].freeze
  NOOPENER_RELS = %w[noopener].freeze

  # Adds rel="noopener" to links that open a new browsing context.
  # Hyrax partials emit target="_blank" without rel.
  def link_to(name = nil, options = nil, html_options = nil, &block)
    if block
      super(name, with_noopener_rel(options), &block)
    else
      super(name, options, with_noopener_rel(html_options))
    end
  end

  private

  def with_noopener_rel(html_options)
    return html_options unless html_options.is_a?(Hash)

    target = html_options[:target] || html_options['target']
    return html_options if target.blank? || SAME_CONTEXT_TARGETS.include?(target.to_s.downcase)

    rel_key = html_options.key?('rel') ? 'rel' : :rel
    rels = html_options[rel_key].to_s.split | NOOPENER_RELS

    html_options.merge(rel_key => rels.join(' '))
  end
end
