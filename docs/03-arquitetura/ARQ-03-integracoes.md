# ARQ-03 · Integrações externas

| Campo | Valor |
|---|---|
| Projeto | Jaguara |
| Documento | ARQ-03 · Especificação das integrações externas |
| Versão | 1.4 |
| Status | Em revisão |
| Autores | Ricardo Guilhen |
| Data | 01/11/2026 |
| Tarefa Jira | JAG-70 |
| Padrão de referência | arc42 (contexto técnico), padrão portas e adaptadores |

## Histórico de revisões

| Versão | Data | Autor | Descrição |
|---|---|---|---|
| 1.0 | 01/11/2026 | Ricardo Guilhen | Contratos, autenticação, eventos e tratamento de falhas de cada integração. |
| 1.1 | 01/12/2026 | Ricardo Guilhen | Provedores da v1.0: Mercado Pago (API de Orders, marketplace e assinaturas dos planos), Google Agenda, Expo Push, API da Anthropic e armazenamento S3; consulta de CNPJ e coordenadas do CEP pela BrasilAPI. |
| 1.2 | 01/12/2026 | Ricardo Guilhen | Pagamento pela página do Mercado Pago (Checkout Pro), credenciais do Jaguara configuradas e trocadas pela administração (com a verificação em duas etapas na hora), dinheiro de empresa só na conta dela, PANTERA e planos das empresas com cobrança automática. |
| 1.3 | 01/12/2026 | Nathan Rodrigues | Calendário externo pelo link de modelo do Google Agenda, sem OAuth nem sincronização; importar a agenda pessoal saiu, porque traria compromissos que não são do pet. |
| 1.4 | 01/12/2026 | Ricardo Guilhen | Provedores do assistente e do pagamento com as ADRs (ADR-013 e ADR-014) e o contexto do pet enviado ao assistente como está no código. |

## 1. Objetivo

Especificar cada integração do Jaguara com sistemas externos de forma que o provedor possa ser trocado sem alterar o domínio (RNF10). Toda integração é uma **porta** (interface TypeScript) com um **adaptador** por provedor, configurável pelo administrador (UC-27, RN33).

## 2. Visão geral

| Integração | Porta | Provedor na v1.0 | Requisitos | Direção |
|---|---|---|---|---|
| Pagamento | `GatewayPagamento` | Mercado Pago, Checkout Pro: o tutor paga na página do Mercado Pago (PIX, cartão, boleto ou saldo); sem credenciais, um gateway simulado que aprova na hora | RF43, RF44, RF66, RN39, RN55 | Saída e webhook de entrada |
| Recebimento direto | OAuth do marketplace | Mercado Pago: a empresa conecta a própria conta e o pagamento cai nela, com a taxa da plataforma | RF57 | Saída (OAuth 2.0) |
| Assinaturas recorrentes | `GatewayAssinaturas` | Mercado Pago (preapproval): plano Enterprise e PANTERA na conta do Jaguara; planos das empresas na conta de cada empresa | RF54, RF69, RN47, RN54 | Saída e webhook de entrada |
| Calendário | — | Link de modelo do Google Agenda (`calendar.google.com/calendar/render?action=TEMPLATE`), aberto no aparelho do tutor | RF09, RN13 | Saída (sem credencial) |
| E-mail | `EnvioEmail` | Serviço de e-mail transacional com API HTTP; SMTP (Mailpit) em desenvolvimento | RF01, RF03, RF32 | Saída |
| *Push* | `EnvioPush` | Expo Push Service (FCM e APNs) | RF32, RN37 | Saída |
| Assistente virtual | `AssistenteVirtual` | API da Anthropic (modelo em `IA_MODELO`); sem chave, respostas simuladas | RF42 | Saída |
| Arquivos | `ArmazenamentoArquivos` | Armazenamento compatível com S3 | RF33, RF35 | Saída (URL assinada) |
| Webhooks de saída | `PublicadorWebhook` | Implementação própria | RF31, RN36 | Saída |
| Consulta de CNPJ | `ConsultaCnpj` | BrasilAPI (dados da Receita Federal) | RF55, RN44 | Saída |
| Coordenadas do CEP | `Geocodificador` | BrasilAPI (CEP v2) | RF39 (busca por perto) | Saída |

Cada provedor fica atrás da sua porta e pode ser trocado sem mexer no domínio; sem credenciais, os adaptadores simulados mantêm o ambiente funcionando.

## 3. Especificações

### 3.1 Gateway de pagamento

| Item | Especificação |
|---|---|
| Provedor | Mercado Pago, pelo Checkout Pro e pelas assinaturas ([ADR-014](adr/ADR-014-gateway-de-pagamento.md)) |
| Operações | `criarCheckout(pagamento)` (preferência com `external_reference` = id do pagamento), `consultar(idDoPagamento, tokenDoVendedor)`, `buscarPorReferencia(idDoPagamento, tokenDoVendedor)` |
| Autenticação | Token de acesso da conta do Jaguara, cifrado em `configuracao_pagamento` (configurado e trocado na administração com a verificação em duas etapas; as variáveis `MP_*` do servidor são o plano B). Serviço, pedido, pacote e plano de uma empresa usam o token dela (OAuth), com a taxa em `marketplace_fee`; sem conta conectada, não há cobrança pelo app (RN55) |
| Idempotência | `pagamento.id` como chave de idempotência |
| Entrada | Webhook `POST /webhooks/pagamentos` com assinatura validada antes de qualquer processamento |
| Estados | Mapeamento do status do provedor para `StatusPagamento` (RN39): aprovado → ACEITO; rejeitado → RECUSADO; cancelado ou expirado → CANCELADO |
| Falhas | Gateway indisponível: pagamento permanece PENDENTE e o tutor tenta de novo; webhook perdido: a cada hora, `buscarPorReferencia` nas cobranças abertas; sem pagamento em 4 dias, a cobrança expira (CANCELADO) |
| Testes | Ambiente de testes do provedor e cartões de teste |

### 3.2 Calendário externo

| Item | Especificação |
|---|---|
| Operação | O app monta o endereço de modelo do Google Agenda com título, início e fim em UTC (`dates`), fuso de Brasília (`ctz`), local e descrição, e abre no aparelho (`Linking.openURL`) |
| Autenticação | Nenhuma: o Jaguara não conecta a conta do Google nem guarda credencial |
| Regra | Só o compromisso que o tutor escolher vai para o Google, e nada é lido da agenda pessoal (RN13) |
| Execução | Na hora do toque em **Pôr no Google Agenda**; sem *worker* |
| Falhas | Sem o app do Google Agenda, o endereço abre o site no navegador |

### 3.3 E-mail transacional

| Item | Especificação |
|---|---|
| Mensagens | Confirmação de conta (RN02), recuperação de senha (RN05), notificações com canal EMAIL |
| Autenticação | Chave de API; domínio com SPF, DKIM e DMARC |
| Falhas | Até 5 tentativas com espera exponencial (DS-06) |

### 3.4 Notificação *push*

| Item | Especificação |
|---|---|
| Mensagens | Lembretes de medicamentos, vacinas, eventos e agendamentos; mudanças de status de solicitação |
| Registro | O app registra o token do dispositivo ao fazer login |
| Falhas | Token inválido é removido; demais erros seguem a política do DS-06 |

### 3.5 Assistente virtual

| Item | Especificação |
|---|---|
| Acesso | Só com assinatura PANTERA ativa ([ADR-010](adr/ADR-010-decisoes-de-dominio.md)) |
| Provedor | API da Anthropic ([ADR-013](adr/ADR-013-provedor-do-assistente-virtual.md)) |
| Contexto enviado | Do pet da conversa: nome, espécie, raça, idade, sexo, castração, peso, alergias, vacinas, medicamentos em uso, rotinas e próximos agendamentos; nunca dados do tutor (nome, CPF, e-mail, endereço) nem de outros usuários |
| Salvaguardas | Instruções do sistema proíbem diagnóstico e prescrição; aviso fixo de que não substitui o veterinário (risco R08) |
| Limites | Limite de mensagens por dia por assinante para controlar custo |
| Falhas | Indisponibilidade informada na conversa, sem cobrança adicional |

### 3.6 Armazenamento de arquivos

| Item | Especificação |
|---|---|
| Fluxo | A API gera URL assinada de envio (5 min); o app envia direto ao armazenamento; a API registra o `arquivoUrl` |
| Restrições | Documentos e termos: PDF, JPEG e PNG, até 10 MB; fotos do pet e logo da empresa: JPG, PNG, WEBP ou HEIC, até 8 MB |
| Acesso | URL assinada de leitura gerada apenas após verificar a permissão (RN15, RN26) |

### 3.7 Webhooks de saída

| Item | Especificação |
|---|---|
| Eventos | `solicitacao.criada`, `solicitacao.status_alterado`, `agendamento.criado`, `agendamento.cancelado`, `atendimento.finalizado`, `pagamento.confirmado` |
| Segurança | Somente HTTPS; cabeçalho `X-Jaguara-Assinatura` com HMAC-SHA256 do corpo e do carimbo de tempo (RN36) |
| Entrega | Pelo menos uma vez; até 5 tentativas com espera exponencial; identificador do evento para o destinatário descartar duplicatas |

### 3.8 Consulta de CNPJ e coordenadas do CEP

| Item | Especificação |
|---|---|
| Operações | `consultar(cnpj)` devolve situação, razão social, endereço, CNAE e quadro de sócios; `doCep(cep)` devolve latitude e longitude |
| Uso | Cadastro seguro da empresa (CNPJ ativo e do ramo pet, sócio verificado na hora) e busca de empresas por perto |
| Falhas | CNPJ sem resposta: a empresa fica em verificação para a equipe conferir; CEP sem coordenadas: a empresa vai para o fim da busca por perto |
| Testes | `CONSULTA_CNPJ=simulada` e `GEOCODIFICADOR=simulado` sem internet |

## 4. Configuração

Credenciais e parâmetros ficam em `Integracao`, alterados apenas por administradores autorizados (RN33) e auditados (RN31). Nenhuma credencial fica no código ou no repositório.
