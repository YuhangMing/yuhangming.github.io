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
        rows << [order, [label, "#{venue} #{fields[:year]}".strip, link, title, tags]]
      end
      area.merge('papers' => rows.sort_by(&:first).map(&:last))
    end
  end
end

Liquid::Template.register_filter(SiigPapers)
