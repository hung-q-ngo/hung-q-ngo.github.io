# Builds site.data["publications"] from a BibTeX file at build time.
#
# Configure in _config.yml under `publications:` (see comments there). Every
# entry of the .bib file shows up on the Publications page unless its key is
# listed in `exclude`. An entry's category comes from the CV's multibib lists
# (\nociteconf{key}, \nocitearticle{key}, ...) when `cv_tex` is set and the key
# is cited there; otherwise it is derived from the BibTeX entry type.
#
# Extra (non-standard) BibTeX fields understood here; bibtex ignores them, so
# the CV is unaffected:
#   arxiv   = {https://arxiv.org/abs/...}   (also derived from eprint / "arXiv:..." notes)
#   pdf     = {url}
#   slides  = {url}
#   video   = {url}
#   code    = {url}
#   award   = {Best Paper Award}            (shown as a badge)
#   webnote = {free HTML shown under the entry}

require 'bibtex'
require 'latex/decode'
require 'cgi'

module BibPublications
  TYPE_TO_CATEGORY = {
    'article' => 'article',
    'inproceedings' => 'conf', 'conference' => 'conf',
    'incollection' => 'bc', 'inbook' => 'bc',
    'book' => 'book', 'proceedings' => 'book',
    'phdthesis' => 'thesis', 'mastersthesis' => 'thesis', 'techreport' => 'thesis',
    'misc' => 'preprint', 'unpublished' => 'preprint',
  }.freeze

  # Fields that are noise in a copy-paste BibTeX snippet.
  HIDDEN_BIBTEX_FIELDS = %i[arxiv pdf slides video code award webnote bibsource biburl timestamp
                            mrclass mrnumber mrreviewer fjournal annote coden issn].freeze

  def self.sanitize_key(key)
    key.gsub(/[^A-Za-z0-9_:\-\/.+]/, '_')
  end

  def self.decode(str)
    return '' if str.nil?
    s = LaTeX.decode(str.to_s)
    s = s.gsub(/\\textbf\{([^}]*)\}|\\emph\{([^}]*)\}|\\textit\{([^}]*)\}/) { Regexp.last_match.captures.compact.first }
    s.delete('{}').gsub(/\s+/, ' ').strip
  end

  def self.h(str)
    CGI.escapeHTML(str.to_s)
  end

  class Generator < Jekyll::Generator
    safe true
    priority :highest

    def generate(site)
      cfg = site.config['publications'] || {}
      bib_path = File.join(site.source, cfg['bibfile'] || 'CV/HungNgo.bib')
      unless File.exist?(bib_path)
        Jekyll.logger.warn 'Publications:', "#{bib_path} not found"
        return
      end

      categories = cfg['categories'] || {}
      excluded = (cfg['exclude'] || []).map { |k| BibPublications.sanitize_key(k.to_s) }
      me = (cfg['highlight_author'] || []).map { |n| n.downcase.gsub(/[^a-z]/, '') }
      cv_categories = read_cv_categories(site, cfg['cv_tex'])

      text = File.read(bib_path, encoding: 'utf-8')
      text = text.gsub(/(@\w+\s*\{\s*)([^,\s]+)(\s*,)/) { "#{$1}#{BibPublications.sanitize_key($2)}#{$3}" }
      bib = BibTeX.parse(text)
      bib.errors.each { |e| Jekyll.logger.warn 'Publications:', "could not parse #{e.content.to_s[0, 60].inspect}" }

      pubs = []
      bib.each_entry do |e|
        key = e.key.to_s
        next if excluded.include?(key)

        category = cv_categories[key] || TYPE_TO_CATEGORY[e.type.to_s.downcase] || 'preprint'
        year = e[:year].to_s[/\d{4}/].to_i
        pubs << {
          'key' => key,
          'type' => e.type.to_s.downcase,
          'category' => category,
          'category_title' => cat_field(categories, category, 'title'),
          'category_label' => cat_field(categories, category, 'label'),
          'year' => year,
          'month' => month_number(e[:month]),
          'title' => BibPublications.h(BibPublications.decode(e[:title])),
          'authors' => authors_html(e, me),
          'venue' => venue_html(e),
          'links' => links(e),
          'award' => e[:award] ? BibPublications.h(BibPublications.decode(e[:award])) : nil,
          'webnote' => e[:webnote]&.to_s,
          'bibtex' => bibtex_snippet(e),
        }
      end

      order = categories.keys
      pubs.sort_by! do |p|
        [-p['year'], order.index(p['category']) || order.size, -p['month'], p['title']]
      end

      site.data['publications'] = pubs
      site.data['publication_categories'] = order.select { |c| pubs.any? { |p| p['category'] == c } }
                                                 .map { |c| { 'id' => c, 'title' => cat_field(categories, c, 'title'),
                                                              'count' => pubs.count { |p| p['category'] == c } } }
      Jekyll.logger.info 'Publications:', "#{pubs.size} entries from #{cfg['bibfile']}"
    end

    private

    def cat_field(categories, id, field)
      c = categories[id]
      c = c[field] || c['title'] if c.is_a?(Hash)
      (c || id).to_s
    end

    def read_cv_categories(site, tex)
      return {} unless tex
      path = File.join(site.source, tex)
      return {} unless File.exist?(path)

      map = {}
      File.foreach(path, encoding: 'utf-8') do |line|
        next if line.lstrip.start_with?('%')
        line.scan(/\\nocite(\w+)\{([^}]*)\}/) do |cat, keys|
          keys.split(',').each { |k| map[BibPublications.sanitize_key(k.strip)] ||= cat }
        end
      end
      map
    end

    def month_number(m)
      return 0 if m.nil?
      s = m.to_s.downcase
      return s.to_i if s =~ /\A\d+\z/
      %w[jan feb mar apr may jun jul aug sep oct nov dec].index(s[0, 3]).to_i + 1
    end

    def authors_html(e, me)
      names = e.author || e.editor
      return '' unless names.respond_to?(:map)

      list = names.map do |n|
        disp = BibPublications.decode(n.display_order)
        flat = disp.downcase.gsub(/[^a-z]/, '')
        mine = me.include?(flat)
        mine ? "<strong>#{BibPublications.h(disp)}</strong>" : BibPublications.h(disp)
      end
      joined = list.size <= 2 ? list.join(' and ') : "#{list[0..-2].join(', ')}, and #{list[-1]}"
      e.author ? joined : "#{joined} (#{list.size > 1 ? 'eds.' : 'ed.'})"
    end

    def venue_html(e)
      d = ->(f) { e[f] ? BibPublications.decode(e[f]) : nil }
      t = e.type.to_s.downcase
      parts =
        case t
        when 'article'
          vol = d.(:volume)
          vol = "#{vol}(#{d.(:number)})" if vol && d.(:number)
          [d.(:journal) && "<em>#{BibPublications.h(d.(:journal))}</em>", vol, d.(:pages) && "pp. #{d.(:pages)}"]
        when 'inproceedings', 'conference'
          [d.(:booktitle) && "<em>#{BibPublications.h(d.(:booktitle))}</em>", d.(:pages) && "pp. #{d.(:pages)}"]
        when 'incollection', 'inbook'
          [d.(:booktitle) && "In <em>#{BibPublications.h(d.(:booktitle))}</em>", d.(:publisher), d.(:pages) && "pp. #{d.(:pages)}"]
        when 'book', 'proceedings'
          [d.(:series), d.(:publisher), (d.(:note) unless d.(:publisher))]
        when 'phdthesis', 'mastersthesis', 'techreport'
          [d.(:school) || d.(:institution), d.(:note)]
        else
          [d.(:howpublished), d.(:journal), d.(:booktitle)]
        end
      parts = parts.compact.reject(&:empty?)
      parts.map! { |p| p.start_with?('<em>', 'In <em>') ? p : BibPublications.h(p) }
      year = e[:year].to_s[/\d{4}/]
      parts << year if year && parts.none? { |p| p.include?(year) }
      parts.join(', ')
    end

    def links(e)
      out = []
      arxiv = e[:arxiv]&.to_s
      arxiv ||= "https://arxiv.org/abs/#{e[:eprint]}" if e[:eprint] && e[:eprint].to_s =~ /\A[\w.\/-]+\z/
      if arxiv.nil?
        blob = [e[:note], e[:journal], e[:howpublished]].compact.join(' ')
        id = blob[/arXiv:\s*([\w.\/-]+\d)/i, 1]
        arxiv = "https://arxiv.org/abs/#{id}" if id
      end
      out << { 'label' => 'arXiv', 'url' => arxiv } if arxiv
      out << { 'label' => 'PDF', 'url' => e[:pdf].to_s } if e[:pdf]
      doi = e[:doi]&.to_s
      out << { 'label' => 'DOI', 'url' => doi.start_with?('http') ? doi : "https://doi.org/#{doi}" } if doi && !doi.empty?
      url = e[:url]&.to_s
      if url && !url.empty? && out.none? { |l| l['url'] == url } && !(doi && url.include?(doi))
        out << { 'label' => 'Link', 'url' => url }
      end
      out << { 'label' => 'Slides', 'url' => e[:slides].to_s } if e[:slides]
      out << { 'label' => 'Video', 'url' => e[:video].to_s } if e[:video]
      out << { 'label' => 'Code', 'url' => e[:code].to_s } if e[:code]
      out
    end

    def bibtex_snippet(e)
      copy = e.dup
      HIDDEN_BIBTEX_FIELDS.each { |f| copy.delete(f) }
      BibPublications.h(copy.to_s.strip)
    end
  end
end
