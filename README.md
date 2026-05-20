# Take-Home Coding Challenge — Infosimples 2026

Web scraping é um processo relevante porque a maior parte dos dados disponíveis publicamente na web não vem acompanhada de APIs — especialmente em portais governamentais, e-commerces e sistemas legados. Ele permite automatizar em segundos o que levaria horas de coleta manual, viabilizando processos como análise de crédito, compliance, monitoramento de preços e enriquecimento de dados. Entretanto, a dificuldade de manter um scraper funcionando ocorre pois sites podem mudar sua estrutura, assim quebrado seletores silenciosamente; bloqueios por IP; CAPTCHAs e/ou rate limiting dificultam o acesso. Por isso, um scraper é um sistema que depende inteiramente de terceiros, tornando a manutenção tão importante quanto o desenvolvimento inicial.

## Instalação

```bash
gem install mechanize
```

## Como usar

```bash
ruby scraper.rb
```

O arquivo `produto.json` será gerado na mesma pasta.

## Dados extraídos

| Campo | Tipo | Descrição |
|---|---|---|
| `title` | String | Título do produto |
| `brand` | String | Marca |
| `categories` | Array de Strings | Categorias do breadcrumb |
| `description` | String | Descrição do produto |
| `skus` | Array de Objetos | Variações (nome, preços, disponibilidade) |
| `specification` | Array de Objetos | Especificações técnicas (label/value) |
| `reviews` | Array de Objetos | Avaliações (nome, data, score, texto) |
| `reviews_average_score` | Float | Média das avaliações |
| `url` | String | URL da página |