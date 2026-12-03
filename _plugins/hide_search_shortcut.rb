# The label is hardcoded in al_folio_core's header; strip it here instead of overriding the whole include.
Jekyll::Hooks.register %i[pages documents], :post_render do |doc|
  next unless doc.output_ext == ".html"

  doc.output = doc.output
                  .sub(%r{(<span class="nav-link">)ctrl k (<i class="fa-solid fa-magnifying-glass">)}, '\1\2')
                  .sub(%r{<script[^>]*shortcut-key\.js[^>]*></script>}, "") # would re-add "⌘ k" on Macs
end
