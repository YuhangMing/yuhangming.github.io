require 'bibtex'

# Only invoked by /siig/. New entries use siig_area and optional siig_name and siig_tags.
module SiigPapers
  def siig_papers(areas)
    site = @context.registers[:site]
    path = File.join(site.source, '_bibliography', 'papers.bib')
    entries = BibTeX.open(path).entries.values
    areas.map do |area|
      rows = []
      entries.each_with_index do |entry, index|
        fields = entry.fields.transform_values { |value| value.to_s.strip }
        names = fields[:siig_area].to_s.split(/[,;]/).map(&:strip)
        next unless names.any? { |n| n.casecmp?(area['name']) }

        title = fields[:title].to_s.gsub('$^{2}$', '²').delete('{}')
        label = fields[:siig_name] || title.split(':', 2).first
        tags = fields[:siig_tags].to_s.split(/[,;]/).map { |tag| tag.strip.capitalize }
        tags &= %w[Unified Generalized Robust]
        book = fields[:booktitle].to_s
        venue = fields[:abbr] || book[/\(([A-Z0-9-]+)\)/, 1] || fields[:journal] || book
        link = if fields[:arxiv]
                 "https://arxiv.org/abs/#{fields[:arxiv]}"
               elsif fields[:doi]
                 "https://doi.org/#{fields[:doi].sub(%r{\Ahttps?://(dx\.)?doi\.org/}i, '')}"
               else
                 [fields[:url], fields[:website], fields[:html]].compact.find { |url| url.match?(%r{\Ahttps?://}) } ||
                   "#{site.config['baseurl']}/publications/##{entry.key}"
               end
        order = [-fields[:year].to_i, index]
        selection = fields[:siig_featured].to_s.downcase.split(/[,;]/).map(&:strip)
        featured = selection.include?('true') || selection.include?(area['name'].downcase)
        priority = selection.empty? ? nil : featured
        rows << [order, priority, [label, "#{venue} #{fields[:year]}".strip, link, title, tags]]
      end
      # Explicit selections replace the default three newest papers per area.
      rows.sort_by!(&:first)
      visible, hidden = rows.partition { |row| row[1] == true }
      if visible.empty?
        visible = rows.reject { |row| row[1] == false }.first(3)
        hidden = rows - visible
      end
      area.merge('papers' => (visible + hidden).map(&:last), 'visible_count' => visible.size)
    end
  end
end

Liquid::Template.register_filter(SiigPapers)
