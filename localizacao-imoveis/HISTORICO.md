# Localização de imóveis: histórico e melhorias

Resumo da sessão "Localização do imóvel" (rodando no PC do Cleo, de 08/10 a 28/10/2026), puxado em 02/11/2026.

A skill usada é a `localizar-imovel`. Ela fica no PC, em `C:\Users\Cleo\.claude\skills\localizar-imovel\SKILL.md`, com os scripts `extrai_coords.py`, `ruas_osm.py` e `cnefe.py` e a referência `troca-de-nome.md`. Ela não está neste repositório.

## Regras combinadas

- Link primeiro, resposta curta. Aprofundar só quando pedir.
- Não desistir de caso difícil. Conferir troca de nome de rua e coordenadas impressas em fotos, arquivos e sites.
- Quando algo falhar, dizer claramente.
- Toda resposta fecha com a linha `RECIBO:`. Declara ⏭️curador-de-producao, porque localização não é peça.
- Entregar o link assim que houver coordenada candidata (memória `entregar-link-assim-que-achar.md`).
- "Pronto" só vale com o resultado no destino final, validador passando (`node ~/.claude/scripts/valida-skill.mjs localizar-imovel`, hoje 6/6) e conferência ao vivo.

## Casos

### Resolvidos e validados

| Caso | Resultado | Como fechou |
|---|---|---|
| Beberibe, Eusébio, Caucaia, Águas Lindas | Localizados | Casos iniciais |
| Fortaleza, Rua H nº 161, Planalto da Galiléia II | Localizado | Carimbo de GPS no chão da foto da Caixa, ampliado 8 a 14 vezes |
| Campo Grande/MS, casa 57 em condomínio na Av. Guaicurus | Localizado | CNEFE guardou as 236 casas com lat/lng |
| Águas Claras/DF, apto 1404, Q.107 | Localizado | Nome do prédio na penhora do condomínio |
| Águas Claras/DF, Quadra 201 | Localizado | Carimbo da foto corrigido de 15°30' para 15°50' e Street View |
| Timon/MA, nº 384 | Localizado | Fachada no Street View |
| Cuiabá/MT, Rua 19, QD 13 LT 41 | Localizado | Fachada no Street View |
| Anápolis/GO, Cururupé | Localizado | Carimbo corrigido de -16.667598 para -16.337598 pelo CNEFE |
| Indaiatuba/SP, Rua Aristi Barnabé, 421 | Localizado (27/10) | Coordenada impressa na foto e Street View de abr/2025. Ressalva: o vizinho da esquerda mudou |
| Cuiabá/MT, Rua do Flamengo, 477 (Mega Leilões X130819, Santander) | Localizado (28/10) na **Rua do Castelo**, lado noroeste da rotatória da Praça Paris, -15.60250, -56.08062 | Inscrição buscada no SmartGIS da prefeitura (você abriu no Chrome) e fachada no Street View de mar/2026. O cadastro chama o trecho de Rua do Flamengo, mas Google, OSM e as placas chamam de Rua do Castelo |
| Campo Grande/MS, Rua Luís Braille, 197, Monte Castelo (Superbid 5061126) | Localizado (28/10), lado norte da rua, -20.44581, -54.60825 | CEP nos Correios e fotos do anúncio comparadas com o Street View (placa 197, garagem, árvores, prédio). A coordenada da Superbid caía 3,5 km ao sul |

**Campo Grande, Luís Braille 197:** a 2ª praça encerra em **03/11, às 15h**, com lance inicial de R$ 325.875,63 (41% abaixo da 1ª praça). O vendedor é a Vert Securitizadora (Creditas) e não havia lances.

**Cuiabá, Rua do Flamengo 477:** a matrícula é a 86.135 do 6º RI. O imóvel tem 866,25 m² (quadra 13, lotes 08 e 09) e o Santander é dono desde 2017. O IPTU tem saldo credor de R$ 700,75. A área construída é de 338,23 m² na matrícula e de 235,23 m² no cadastro.

### Parciais ou em aberto

- **Itamaracá/PE, Pontal da Ilha, lote 17:** candidato forte em -7.70002, -34.83866 (±15 m), sem validação.
- **Taguatinga/DF, QC 07:** ponto pelo carimbo e fachada parecida. Falta conferir pela matrícula 73030 e pela inscrição 30901839.
- **Samambaia/DF, QR 414 Cj 10A apto 305:** prédio provável, sem validação.
- **Timon/MA, Beco Projetado 1308 (Caixa 1444408864144):** não localizado. Não há CNEFE, OSM nem carimbo. Opções: varrer o Parque Piauí no Street View, perguntar ao corretor ou pedir a inscrição 9183 na prefeitura.

### Nova Lima/MG, lote 141 do Condomínio Estância Serrana

Dados: Comprei PGFN bem 1502011, matrícula 24.512, cerca de 7.000 m². Avaliação de R$ 490.000, mínimo de R$ 367.500, encerramento em **05/12/2026**.

**Localização:** o centro aproximado é -20.002867, -43.955948 (±60 a 100 m). Ainda não há o contorno real. Foram entregues dois KML: `lote141-estancia-serrana.kml` e `estancia-serrana-plano-diretor.kml`. O segundo traz o perímetro, as vias e a hidrografia tirados do PDF vetorial do Plano Diretor, com erro de uns 10 m.

**Zoneamento:** ZOR 3 no Plano Diretor de 2007. Não é ZEPAM. Falta confirmar a revisão do Plano Diretor.

**Ação civil pública da Promutuca (Av-4), processo 0230396-21.2004.8.13.0188:** está extinta. A sentença de 05/02/2026 homologou a desistência e mandou cancelar a averbação. A certidão de 07/10/2026 ainda mostra a Av-4.

**Executada:** a EPC Engenharia não aparece como loteadora. A penhora R-3 e a indisponibilidade Av-5 continuam.

**Restrição ambiental:**
- O lote está inteiro na APA Sul RMBH. Quem autoriza o corte de mata é o IEF.
- É Mata Atlântica (Floresta Estacional Semidecidual Montana). O quanto se pode construir depende do estágio da mata, aferido por inventário:
  - **Inicial:** corte de até cerca de 70%, como no lote 28.
  - **Médio:** preservar 30% e compensar.
  - **Avançado:** preservar 50% e compensar.
- Há um córrego a uns 59 m do centro do lote. A APP pode tocar a borda sudoeste.

**Próximos passos:** foi montado o roteiro do diligente (cartório, Política Urbana, Fazenda, Meio Ambiente e condomínio, com endereços) e a mensagem de WhatsApp. Falta a vistoria de um engenheiro florestal. Também falta pedir a planta do loteamento (registro 11.094, Livro 3-L) para desenhar o contorno.

## Melhorias registradas na skill (cicatrizes)

| Data | Problema | Regra que entrou |
|---|---|---|
| 08/10 | A foto e a decisão eram de imóveis diferentes do link | Conferir que foto, arquivo e anúncio são o mesmo imóvel antes de buscar |
| 08/10 | O Street View sem chave (`GeoPhotoService`) foi desativado | Street View só pelo navegador |
| 08/10 | "Rua A, SN, Pau Pombo" não estava no OSM nem no CNEFE | Matrícula pública da Caixa → loteamento → planta da prefeitura → satélite |
| 08/10 | A coordenada de agregador (Chaves na Mão) caía 2,6 km fora | Coordenada de agregador serve só para achar o bairro |
| 19/10 | Águas Claras: só havia a matrícula | O nome do condomínio na penhora, no IPTU ou na cobrança é a chave. Buscar `/maps/search/<prédio> <bairro>` |
| 19/10 | Fortaleza: o carimbo de GPS da foto era ilegível a olho nu | Recortar a linha, ampliar 8 a 14 vezes (LANCZOS, autocontraste, nitidez) e ler lat e lon separadas |
| 19/10 | Fortaleza: o endereço municipal estava escondido na matrícula | Ler todas as páginas. A AV de construção traz o endereço da prefeitura e a inscrição |
| 19/10 | O número do anúncio passava do fim da rua no CNEFE | Calibrar metros por número com os vizinhos. Se passar do fim, a rua é outra ou foi renomeada |
| 20/10 | Campo Grande: casa em condomínio fechado de casas | Buscar no CNEFE pelo número da portaria: cada casa vem com lat/lng |
| 20/10 | Itamaracá: horas perdidas contando quadras | Lote de loteamento antigo: pedir cedo os anexos do auto de penhora no PJe (ficha do IPTU, planta da quadra, fotos do oficial) |
| 20/10 | Timon/MA | Cicatriz registrada |
| 26/10 | Mapa do Plano Diretor em PDF | PDF vetorial → camadas por cor e espessura → grade UTM → KML (não dá o lote) |
| 26/10 | Ação averbada na matrícula | Técnica TJMG/PJe (número antigo para CNJ, consulta pública sem captcha). Ler a sentença antes de opinar |
| 28/10 | Cuiabá: o número não existia na rua | Buscar a inscrição no mapa cadastral da prefeitura (SmartGIS) antes de varrer o Street View. Atenção a trechos com nome diferente no cadastro e no Google |

### Pendentes de registrar na skill

- Fotos de anúncio de banco podem não ser do imóvel.
- O rótulo de número do Street View é estimado, não é confiável.
- O cadastro antigo da prefeitura pode guardar uma numeração que a rua não usa mais.
- A coordenada da Superbid é geocodificação genérica. Fotos de anúncio podem ser capturas do próprio Street View.

## Limites conhecidos

- **Cloudflare ou captcha:** a verificação humana do SmartGIS, o Jusbrasil e a jurisprudência do TJMG precisam do usuário.
- **APIs com token:** não são contornadas. A coordenada passa a ser calculada pela escala do mapa.
- **Firecrawl:** chave inválida.
- **IDE-Sisema:** devolve 404.
- **Nova Lima:** não tem geoportal público.
