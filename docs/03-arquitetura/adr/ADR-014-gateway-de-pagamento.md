# ADR-014 · Gateway de pagamento

| Campo | Valor |
|---|---|
| Status | Aceita |
| Data | 30/11/2026 |
| Autores | Nathan Rodrigues |
| Tarefa Jira | JAG-118 |

## Contexto

A v1.0 cobra pelo app de três formas:

- o tutor paga serviços, pedidos, pacotes e planos de uma empresa (RF66, RF54);
- o tutor assina o plano PANTERA ([ADR-010](ADR-010-decisoes-de-dominio.md));
- a empresa assina um plano do Enterprise (Essencial, Equipe ou Clínica).

O dinheiro de uma empresa tem que cair na conta dela, com a taxa do Jaguara (RF57, RN55); o PANTERA e os planos do Enterprise caem na conta do Jaguara. O [ARQ-03](../ARQ-03-integracoes.md) (seção 3.1) define a porta `GatewayPagamento`, mas nenhuma ADR dizia qual provedor fica atrás dela.

Restrições:

- PIX, cartão e boleto, os meios que o público brasileiro usa;
- o Jaguara não pode ver nem guardar dados de cartão;
- empresas pequenas precisam receber na própria conta, sem o Jaguara intermediar o dinheiro;
- cobrança recorrente no cartão para o PANTERA e os planos;
- orçamento baixo (R07): sem mensalidade fixa, só tarifa por venda.

## Decisão

1. **Provedor:** Mercado Pago, atrás da porta `GatewayPagamento`.
2. **Checkout Pro:** o tutor paga sempre na página do Mercado Pago (PIX, cartão, boleto ou saldo). O app não tem formulário de cartão, e o Jaguara recebe só o resultado do pagamento.
3. **Conta da empresa (marketplace):** a empresa conecta a conta do Mercado Pago por OAuth. O que ela vende cai direto na conta dela, com a taxa do Jaguara em `marketplace_fee`; sem conta conectada, o pagamento é no local (RN55). O token da empresa fica cifrado e é renovado antes de vencer (180 dias).
4. **Conta do Jaguara:** PANTERA e planos do Enterprise caem na conta do Jaguara, configurada e trocada na administração com a verificação em duas etapas; as variáveis `MP_*` do servidor são o plano B.
5. **Recorrência:** "Renovar sozinho no cartão" usa as assinaturas do Mercado Pago (`/preapproval`), autorizadas uma vez pelo tutor ou pela empresa; quem preferir paga só o mês.
6. **Confirmação:** webhook com assinatura validada antes de qualquer processamento, `pagamento.id` como chave de idempotência e conciliação a cada hora das cobranças abertas, para não depender de um webhook perdido.
7. **Sem conta configurada, simulado:** desenvolvimento, testes e a demonstração usam o gateway simulado.

## Alternativas consideradas

- **Stripe:** API muito completa, mas cada empresa precisaria abrir e manter uma conta Stripe para receber, e o Mercado Pago já é a conta que boa parte dos pet shops e clínicas pequenas usa para receber PIX e cartão.
- **InfinitePay ou Stone:** fortes na maquininha da loja, mas o app precisa de checkout on-line, cobrança em nome de outra empresa com taxa da plataforma e assinaturas, num mesmo provedor.
- **Só pagamento no local, sem gateway:** sem tarifa e sem integração, mas sem PANTERA, sem planos pagos e sem pagar antes do atendimento (RF66).

## Consequências

- Positiva: o tutor paga com o meio que já conhece, numa página do próprio Mercado Pago.
- Positiva: o Jaguara fica fora do escopo de dados de cartão (PCI DSS), porque nenhum dado de cartão passa pela API.
- Positiva: a empresa recebe direto, e o Jaguara não guarda dinheiro de terceiros.
- Negativa: dependência das tarifas e da disponibilidade do Mercado Pago; mitigada pela porta `GatewayPagamento` e pelo pagamento que fica PENDENTE quando o gateway cai.
- Negativa: o PIX no Checkout Pro só aparece se a conta que recebe tiver chave PIX cadastrada.
- Negativa: o webhook exige a API acessível pela internet; a conciliação a cada hora cobre os avisos perdidos.

## Notas

Registra a decisão tomada ao integrar o gateway em 21/11/2026 (JAG-118) e ampliada em 25 e 28/11/2026 (Checkout Pro, conta do Jaguara na administração e pagamento direto à empresa). Proposta e aceita em 30/11/2026.
