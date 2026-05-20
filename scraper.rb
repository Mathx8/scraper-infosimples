require 'mechanize'
require 'json'

def formatacao_preco(preco)
    return nil if preco.nil?
    clean = preco.strip
    return nil if clean.empty?
    return clean.gsub(/R\$/, '').gsub(/\s/, '').gsub('.', '').gsub(',', '.').to_f
end

def contar_estrelas(text)
    text.strip.count('★')
end

URL = "https://infosimples.com/vagas/desafio/stellarcraft/product.html"

agent = Mechanize.new
agent.get(URL)

doc = agent.page.parser
resultado = {}

resultado["title"] = doc.at_css('h1#product_title')&.text&.strip
resultado["brand"] = doc.at_css('.product-brand')&.text&.strip

resultado["categories"] = doc.css('nav[aria-label="breadcrumbs"] a') 
                                .map { |a| a.text.strip }
                                .reject(&:empty?)


resultado["description"] = doc.css('#tab-description p')
                                .map { |p| p.text.strip }
                                .reject(&:empty?)
                                .join("\n\n")

skus = []
doc.css('.variant-btn').each do |card|
    name = card.at_css('.vname')&.text&.strip&.gsub(/\(pre-owned.*?\)/i, '')&.strip
    current_price = formatacao_preco(card.at_css('.vprice')&.text)
    old_price = formatacao_preco(card.at_css('.vprice-old')&.text)
    available = !card['class'].split.include?('unavailable')

    skus << {
        "name" => name,
        "current_price" => current_price,
        "old_price" => old_price,
        "available" => available
    }
end
resultado["skus"] = skus

specs = []
doc.css('.specs-table tr').each do |row|
    cells = row.css('td')
    next if cells.size < 2
    
    specs << {
        "label" => cells[0].text.strip,
        "value" => cells[1].text.strip
    }
end
resultado['specification'] = specs

reviews = []
doc.css('.review-card').each do |card|
    reviews << {
        "name"  => card.at_css('.reviewer-name').text.strip,
        "date"  => card.at_css('.reviewer-date').text.strip,
        "score" => contar_estrelas(card.at_css('.review-stars').text),
        "text"  => card.at_css('.review-text').text.strip
    }
end
resultado['reviews'] = reviews

resultado['reviews_average_score'] = doc.at_css('.avg-score').text.strip.to_f

resultado['url'] = agent.page.uri.to_s

File.open('produto.json', 'w:UTF-8') do |f|
    f.write(JSON.pretty_generate(resultado))
end
 
puts 'Arquivo produto.json salvo com sucesso!'