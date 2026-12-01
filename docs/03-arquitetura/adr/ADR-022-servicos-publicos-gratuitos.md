# ADR-022 · Dados públicos gratuitos: BrasilAPI e OpenStreetMap

| Campo | Valor |
|---|---|
| Status | Aceita |
| Data | 18/11/2026 |
| Autores | Ricardo Guilhen |
| Tarefa Jira | JAG-239 |

## Contexto

Três funções precisam de dados de fora:

- conferir o CNPJ da empresa no cadastro ([ADR-021](ADR-021-verificacao-das-empresas-e-duas-etapas.md));
- ordenar as empresas por distância na busca do app, a partir do CEP;
- mostrar no mapa o caminho do passeio gravado pelo GPS.

O orçamento não comporta serviços pagos por consulta (R07), e o time não quer guardar chave de API de terceiros só para isso.

## Decisão

1. **CNPJ:** BrasilAPI (`/api/cnpj/v1`), que serve os dados abertos da Receita, gratuita e sem chave. A consulta se identifica (`Jaguara/1.0`), porque a BrasilAPI recusa o identificador padrão do Node, e tem limite de 10 segundos.
2. **Distância:** a origem é a localização do aparelho ou, sem ela, o CEP digitado ou o do cadastro do tutor; a BrasilAPI (`/api/cep/v2`) dá as coordenadas aproximadas do CEP. A API guarda em memória o que já consultou, e um CEP sem coordenadas manda a empresa para o fim da lista.
3. **Mapa do passeio:** Leaflet com os mapas do OpenStreetMap, dentro de uma WebView no app, sem chave.
4. **Portas:** cada serviço fica atrás de uma classe (`ConsultaCnpj`, `Geocodificador`), e trocar de fornecedor não mexe nos casos de uso. Nos testes, as portas são simuladas.

## Alternativas consideradas

- **Google Maps e Geocoding:** mais preciso, mas pede chave, cartão e cobra acima da cota gratuita.
- **ReceitaWS e serviços pagos de CNPJ:** mais campos, mas com limite baixo no plano gratuito ou custo por consulta.
- **Guardar a base de CEPs no banco:** sem depender de terceiros, mas é uma base grande para manter atualizada.

## Consequências

- Positiva: custo zero e nenhuma chave de terceiros para guardar.
- Negativa: sem garantia de disponibilidade. Fora do ar, o cadastro da empresa vai para a análise manual, e a busca mostra as empresas sem ordem de distância.
- Negativa: a distância pelo CEP é aproximada (centro do CEP, não o endereço exato).
- Negativa: os mapas do OpenStreetMap têm regra de uso justo; com muitos usuários, será preciso um servidor de mapas próprio ou pago.

## Notas

Decidida com o cadastro seguro e a busca por perto (18/11/2026); a identificação na consulta de CNPJ entrou em 29/11/2026, depois do teste em produção. Registrada em 01/12/2026.
