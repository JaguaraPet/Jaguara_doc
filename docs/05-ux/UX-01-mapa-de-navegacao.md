# UX-01 · Mapa de navegação

| Campo | Valor |
|---|---|
| Projeto | Jaguara |
| Documento | UX-01 · Mapa de navegação e fluxos de tela |
| Versão | 1.5 |
| Status | Em revisão |
| Autores | Ricardo Guilhen |
| Data | 14/11/2026 |
| Tarefa Jira | JAG-71, JAG-216, JAG-217 |
| Padrão de referência | Mapa de navegação (sitemap) e fluxos de usuário; WCAG 2.2 |

## Histórico de revisões

| Versão | Data | Autor | Descrição |
|---|---|---|---|
| 1.0 | 01/11/2026 | Ricardo Guilhen | Telas do app do tutor e da web Enterprise e administração, ligadas aos casos de uso. |
| 1.1 | 14/11/2026 | Ricardo Guilhen | Aceite dos termos no cadastro e em nova versão (RN42), termo de consentimento e clientes pendentes na web Enterprise e página pública do termo do cliente (RN41). |
| 1.2 | 14/11/2026 | Ricardo Guilhen | Entrada por login social no app do tutor (RF46). |
| 1.3 | 01/12/2026 | Ricardo Guilhen | Telas conferidas com a v1.0: tela Hoje e menu por área na Enterprise, plano, avaliações, horários, perfil da empresa, atividade da equipe e Configurações (meus dados, aparência, segurança e privacidade); no app, início em abas com o botão de +, perfil do pet em abas, rotinas, álbum, pet perdido, Configurações e Meus dados; site público, página do termo do cliente e verificação de empresas na administração. Memorial fora do produto. Testes de 26/11: a pílula do topo do Início (+, Pantera e sino) em todas as telas do app; seletores de data, hora e número nos campos; na Enterprise, o aceite do pedido numa janela, a aba Pets da turma no recurso, a turma no perfil do pet e a janela de histórico de cada cartão das abas Saúde e Dia a dia. Testes de 27/11: Hospedagem e creche no menu Gestão (abas Diárias, Turmas da creche e Baias e quartos, cada cartão em janela), o pedido aberto pelo cartão, a janela do estoque no Catálogo, a resposta ao reembolso em Pagamentos e, no app, a gaveta do atendimento na linha do tempo. |
| 1.4 | 01/12/2026 | Nathan Rodrigues | Na Agenda, Pôr no Google Agenda (UC-09) no lugar da tela de conectar o Google. |
| 1.5 | 01/12/2026 | Ricardo Guilhen | Site em uma página só (Como funciona, Planos, Dúvidas e Baixe o app), com Android pelo APK e iPhone pelo guia de instalação. |

## 1. Objetivo

Listar todas as telas da versão 1.0, como se navega entre elas e qual caso de uso cada uma atende. É a base para os protótipos do Figma ([UX-03](UX-03-prototipos.md)) e para os manuais ([ENT-02](../07-entrega/ENT-02-manual-tutor.md), [ENT-03](../07-entrega/ENT-03-manual-enterprise.md)).

## 2. Princípios

- Tarefas principais do tutor em até 3 toques a partir da tela inicial (RNF06).
- Navegação por abas no app (Início, Pets, Agenda, Serviços, Perfil) e menu lateral na web, com o topo e o menu parados e as listas rolando por dentro.
- Telas com muitas partes usam abas; formulários longos, etapas; toda tela aberta a partir de outra tem o voltar no topo (UX-02, seção 8).
- Toda tela de dados do pet mostra antes as alergias graves (UC-37).
- Ações destrutivas pedem confirmação; ações sem volta (excluir conta) pedem a senha.

## 3. App do tutor

```mermaid
flowchart LR
  A[Boas-vindas] --> B[Cadastro UC-01]
  B --> BT[Termos de uso e política de privacidade RN42]
  A --> C[Login UC-02]
  A --> SO[Continuar com Google ou Apple RF46]
  SO --> B
  SO --> H
  C --> C1[Recuperar senha UC-03]
  C --> NT[Aceite de nova versão dos termos UC-46]
  NT --> H
  C --> H((Início))
  A --> DM[Demonstração pelo link da Enterprise]
  DM --> H
  H --> HR[Abas Rotina, Agenda e Vacinas]
  H --> MAIS[Botão +: rotina, refeição, remédio, vacina, despesa, agendar, novo pet]
  H --> NO[Notificações UC-31]
  H --> P[Pets]
  H --> AG[Agenda]
  H --> S[Serviços]
  H --> PF[Perfil]
  P --> P1[Novo pet em 3 etapas UC-04]
  P --> P2[Perfil do pet UC-04]
  P2 --> PR[Resumo: dados, alergias e vacinas]
  P2 --> PE[Editar dados, arquivar e excluir UC-04]
  P2 --> SA[Aba Saúde]
  SA --> V[Vacinas UC-12 / UC-13]
  SA --> M[Medicamentos em 2 etapas UC-14]
  SA --> EX[Exames UC-36]
  SA --> AL[Alergias UC-37]
  SA --> LT[Linha do tempo UC-35]
  SA --> DOC[Documentos UC-34]
  P2 --> DD[Aba Dia a dia]
  DD --> RO[Rotinas]
  DD --> ALI[Alimentação e ração UC-08]
  DD --> PAS[Passeios com mapa UC-51]
  DD --> PES[Peso: curva UC-08]
  DD --> SIN[Sintomas UC-51]
  DD --> CIO[Cio UC-51]
  DD --> RES[Resumo para a consulta UC-35]
  DD --> ALB[Álbum]
  DD --> DESP[Despesas UC-06]
  DESP --> REL[Relatório UC-07]
  P2 --> FA[Aba Família]
  FA --> RESP[Responsáveis e pet sitter UC-05]
  FA --> COMP[Compartilhar UC-11]
  FA --> PERD[Pet perdido: cartaz e QR Code]
  AG --> EV[Evento UC-10]
  AG --> CAL[Pôr no Google Agenda UC-09]
  S --> CAT[Página da empresa UC-33]
  CAT --> SOL[Solicitar agendamento UC-40]
  CAT --> CH[Conversa com a empresa UC-43]
  H --> MS[Minhas solicitações UC-42]
  MS --> PAG[Pagar UC-44]
  PF --> MD[Meus dados]
  PF --> CF[Configurações]
  CF --> AP[Aparência: igual ao celular, claro ou escuro]
  CF --> NOT[Notificações UC-31]
  CF --> PRIV[Privacidade e dados UC-46]
  PF --> PG[Pagamentos UC-45]
  PF --> PAN[Plano PANTERA e assistente UC-43]
```

| Tela | Caso de uso | Toques a partir do Início |
|---|---|---|
| Registrar vacina | UC-13 | 2 (+ → Vacina) |
| Registrar medicamento | UC-14 | 2 (+ → Remédio) |
| Criar evento | UC-10 | 2 (Agenda → novo) |
| Solicitar serviço | UC-40 | 3 (Serviços → empresa → serviço) |
| Acompanhar solicitação | UC-42 | 2 |

## 4. Web Enterprise

```mermaid
flowchart LR
  L[Login UC-02] --> D((Hoje))
  CE[Cadastro da empresa em 4 etapas UC-32] --> L
  CE --> CT[Termos da Enterprise e política de privacidade RN42]
  DE[Demonstração] --> D
  D --> HL[Abas Pedidos, Vacinas e Cobranças]
  D --> AGD[Agenda semanal UC-24]
  AGD --> NA[Novo agendamento UC-39]
  AGD --> AT[Registrar atendimento em etapas UC-23]
  D --> SO[Pedidos UC-41]
  D --> CL[Clientes UC-21]
  CL --> CLT[Termo de consentimento: anexar ou enviar link RN41]
  CL --> CLP[Clientes pendentes UC-21]
  D --> PV[Pets UC-20]
  PV --> NP[Cadastrar pet: tutor já cadastrado ou novo tutor UC-21]
  PV --> PP[Perfil do pet UC-22]
  PP --> EX[Exames UC-36]
  PP --> AL[Alergias UC-37]
  D --> AV[Avaliações]
  D --> CH[Conversas UC-43]
  D --> CA[Catálogo: serviços, salas, produtos e planos UC-38]
  D --> HO[Horários UC-38]
  D --> FN[Equipe: abas Pessoas UC-19, Perfis de acesso UC-16 e Atividade]
  D --> PG[Pagamentos recebidos UC-45]
  D --> BI[Indicadores: abas Painel UC-17 e Relatórios UC-18]
  D --> PEMP[Perfil da empresa: abas e logo]
  D --> PL[Plano]
  D --> CF[Configurações]
  CF --> MD[Meus dados]
  CF --> AP[Aparência]
  CF --> SEG[Segurança: verificação em duas etapas]
  CF --> PR[Privacidade UC-46]
```

O menu é dividido em **Operação** (Hoje, Agenda, Pedidos), **Clientes** (Clientes, Pets, Avaliações, Conversas), **Gestão** (Catálogo, Expediente, Equipe, com as abas Pessoas, Perfis de acesso e Atividade, Pagamentos e Indicadores, com as abas Painel e Relatórios) e **Conta** (Perfil da empresa, Plano, Configurações). Funcionários veem apenas os itens liberados pelo seu perfil (RN20). O topo traz o voltar, a logo e o nome da empresa, quem está logado e a engrenagem das Configurações. Em **Pedidos**, o cartão inteiro abre a janela do pedido (aceitar, propor outra data ou recusar); **Hospedagem e creche** (menu Gestão) tem as abas Diárias, Turmas da creche e Baias e quartos, cada cartão abrindo na janela; no Catálogo, o estoque do produto abre a janela de entradas, saídas e histórico; em Pagamentos, **Responder** abre a resposta ao reembolso; no perfil do pet, cada cartão das abas Saúde e Dia a dia abre a janela do histórico completo; no recurso do tipo Turma, a janela ganha a aba **Pets da turma**.

### 4.1 Página pública do termo do cliente

O cliente sem conta recebe um link (`/termo/<código>` na web Enterprise) que abre uma página sem login, com o termo ([JUR-04](../08-juridico/JUR-04-termo-consentimento-cliente.md)), os dados da empresa e os botões "Concordo" e, depois do aceite, "Revogar consentimento" (UC-21, RN41).

```mermaid
flowchart LR
  LK[Link ou código QR] --> TP[Termo da empresa]
  TP --> AC[Concordo]
  AC --> CP[Comprovante por e-mail]
  CP --> RV[Revogar consentimento]
```

### 4.2 Site público

```mermaid
flowchart LR
  IN((Página inicial: tutores e empresas)) --> CF[Como funciona]
  IN --> PL[Planos]
  IN --> DV[Dúvidas]
  IN --> BX[Baixe o app]
  BX --> APK[Android: APK do site]
  BX --> IOS[iPhone: guia de instalação no Safari]
  IN --> DEM[Demonstração da empresa e como tutor]
  EMPS[/empresas antigo/] --> IN
  VT[Página da empresa /e/endereço] --> APP[Agendar pelo app]
  PP[Pet perdido /perdido/código] --> CONT[Falar com o tutor]
```

## 5. Web de administração

```mermaid
flowchart LR
  L[Login UC-02] --> D((Painel admin))
  D --> MO[Monitoramento e logs UC-25]
  D --> VE[Verificação de empresas e contestações de CNPJ]
  D --> SU[Chamados de suporte UC-26]
  D --> IN[Integrações UC-27]
  D --> CO[Contas de usuários UC-28]
  D --> PE[Permissões globais UC-29]
  D --> WH[Webhooks UC-30]
```

## 6. Inventário de telas

| Aplicação | Telas | Casos de uso cobertos |
|---|---|---|
| App do tutor | 42 | UC-01 a UC-14, UC-31, UC-33 a UC-37, UC-40, UC-42 a UC-46 |
| Web Enterprise | 28 | UC-02, UC-03, UC-16 a UC-24, UC-32, UC-35 a UC-39, UC-41, UC-43, UC-45, UC-46 |
| Página do termo do cliente | 1 | UC-21 |
| Site público | 4 | Divulgação, página da empresa e pet perdido |
| Web de administração | 9 | UC-02, UC-25 a UC-30 |

Os casos de uso têm pelo menos uma tela, menos o UC-15 (memorial), que saiu do produto na v1.0.
