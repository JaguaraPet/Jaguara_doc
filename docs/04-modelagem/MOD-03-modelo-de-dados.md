# MOD-03 · Modelo de dados

| Campo | Valor |
|---|---|
| Projeto | Jaguara |
| Documento | MOD-03 · Modelo de dados (DER lógico, modelo físico e dicionário de dados) |
| Versão | 1.8 |
| Status | Em revisão |
| Autores | Ricardo Guilhen |
| Data | 14/11/2026 |
| Tarefa Jira | JAG-47 (modelo lógico), JAG-48 (modelo físico), JAG-215, JAG-216, JAG-217 |
| Padrão de referência | Diagrama Entidade-Relacionamento em notação pé de galinha (Information Engineering); PostgreSQL 16 |

## Histórico de revisões

| Versão | Data | Autor | Descrição |
|---|---|---|---|
| 1.0 | 01/11/2026 | Ricardo Guilhen | Modelo derivado do MOD-01: DER por área, dicionário de dados e DDL PostgreSQL. |
| 1.1 | 01/11/2026 | Ricardo Guilhen | `cliente` com dados próprios e conta opcional, tabela `cliente_pet` (ADR-010, item 3). Dicionário de dados passa a ser o próprio script. |
| 1.2 | 14/11/2026 | Ricardo Guilhen | Dicionário de dados de volta ao documento (seção 7) e conferido com o script, com `cliente`, `cliente_pet` e `perfil_permissao`. |
| 1.3 | 14/11/2026 | Ricardo Guilhen | CPF cifrado na aplicação com índice cego (`cpf_cifrado` e `cpf_hash`) em `tutor`, `funcionario_enterprise` e `cliente`, conforme ARQ-02 2.0. |
| 1.4 | 14/11/2026 | Ricardo Guilhen | Consentimento do cliente da empresa como registro próprio (`consentimento.cliente_id`, meio de coleta, evidência e token do link), `termo_uso.tipo` e remoção de `cliente.consentimento_lgpd` (RN41, RN42). |
| 1.5 | 14/11/2026 | Ricardo Guilhen | Tabela `identidade_externa` e `usuario.senha_hash` opcional para o login social (RF46, ADR-012). |
| 1.6 | 01/12/2026 | Ricardo Guilhen | Dicionário, DER e script físico conferidos com o banco da v1.0: verificação em duas etapas, cadastro seguro e perfil público da empresa (com logo), atividade da equipe na auditoria, avaliações, rotinas, quem cuida hoje, fotos e pet perdido, doses registradas, push, assinaturas das empresas, recebimento direto e demonstração; lembretes com vários canais e horários, quem faz cada tarefa do dia, foto de perfil, registro de peso (também pela clínica), diário de sintomas, cio, recado da ficha para quem cuida os escopos PESO, ALIMENTACAO, ROTINAS, SINTOMAS e CIO no compartilhamento, passeios, pet sitter por um período e ração do pacote (85 tabelas). |
| 1.7 | 01/12/2026 | Ricardo Guilhen | Tipos de estabelecimento: `produto`, `pedido`, `item_pedido`, `pacote_diarias` e `registro_estadia`; cobrança por diária no serviço, vagas no recurso, estadia, entrada e saída no agendamento, produto no item do atendimento, recebimento no local no pagamento (pagador opcional, comprovante ou justificativa) e entrega e pagamento antecipado na empresa; saem `memorial`, `item_memorial`, `pet.data_falecimento` e o status FALECIDO (sem falecimento no produto). Visitas e recursos ao mesmo tempo (`servico_recurso`, `agendamento_recurso`, `solicitacao_adicional`, `agendamento.visita_id`), planos mensais das empresas (`plano_cliente`, `item_plano_cliente`, `assinatura_cliente`), renovação automática do PANTERA (`assinatura.gateway_id`), conta do Jaguara (`configuracao_pagamento`) e pagamento pela página do Mercado Pago (`MERCADO_PAGO` em `metodo_pagamento`); sai `pagamento.nota_fiscal_url`, nunca preenchida (78 tabelas). Testes de 26/11: turma da creche (`TURMA` em `tipo_recurso` e `pet_turma`), entrada e saída da diária no serviço (`hora_entrada`, `hora_saida`), profissionais a mais no agendamento (`agendamento_profissional`) e o pet com atendimento na mesma empresa durante a estadia (o `EXCLUDE` por pet separado em atendimentos e estadias) (87 tabelas). Testes de 27/11: histórico do estoque (`movimento_estoque`, `tipo_movimento_estoque` e `produto.estoque_minimo`) e a resposta da empresa ao reembolso (`solicitacao_reembolso.resposta` e `analisado_por_id`) (88 tabelas). |
| 1.8 | 01/12/2026 | Nathan Rodrigues | Sai `calendario_externo` (e `evento_calendario.id_externo`, `calendario_externo_id`, `provedor_calendario` e a origem CALENDARIO_EXTERNO): importar a agenda pessoal saiu, porque traria compromissos que não são do pet. Entram `dispositivo_confiavel` (lembrar o aparelho), `preco_plataforma` (preços das assinaturas do Jaguara) e `notificacao.lida_em` (89 tabelas). |

## 1. Objetivo

Definir como as classes persistentes do [modelo de classes (MOD-01)](MOD-01-modelo-de-classes.md) são armazenadas no PostgreSQL ([ADR-005](../03-arquitetura/adr/ADR-005-banco-de-dados.md)): tabelas, colunas, tipos, chaves, restrições e índices.

## 2. Escopo

- **Modelo lógico:** os DER da seção 4, um por área do domínio.
- **Modelo físico:** o script [`MOD-03-schema.sql`](modelo-de-dados/MOD-03-schema.sql), executável em PostgreSQL 16, e o dicionário de dados da seção 7.
- Fora do escopo: migrações versionadas, que vivem no repositório do backend e são geradas a partir deste modelo (Prisma Migrate, [ADR-004](../03-arquitetura/adr/ADR-004-stack-backend.md)).

## 3. Regras de mapeamento classe → tabela

| Elemento do MOD-01 | Mapeamento | Exemplo |
|---|---|---|
| Classe persistente | Uma tabela com nome em `snake_case` | `SolicitacaoServico` → `solicitacao_servico` |
| Identidade | Coluna `id uuid` gerada pelo banco (`gen_random_uuid()`) | todas as tabelas |
| Herança (`Usuario`, `RegistroClinico`) | Tabela por classe com chave primária compartilhada: a subclasse usa o mesmo `id` da superclasse | `tutor.id` → `usuario.id` |
| Atributo `[0..1]` | Coluna que aceita nulo | `pet.microchip` |
| Atributo `[1..*]` | Coluna do tipo vetor do PostgreSQL | `compartilhamento_pet.escopos escopo_acesso[]` |
| Enumeração | Tipo `ENUM` do PostgreSQL com os mesmos valores | `status_pagamento` |
| `«dataType» Endereco` | Colunas embutidas com prefixo | `tutor.endereco_cep` |
| Associação 1 para N | Chave estrangeira no lado N | `pet.raca_id` |
| Composição | Chave estrangeira com `ON DELETE CASCADE` | `item_pedido.pedido_id` |
| Associação N para N sem atributos | Tabela de junção | `perfil_permissao`, `cliente_pet` |
| Classe de associação | Tabela com as duas chaves estrangeiras e restrição de unicidade | `responsavel_pet` |
| Interface `Notificavel` | Referência polimórfica (`origem_tipo`, `origem_id`) | `notificacao` |
| `{unique}` | `UNIQUE` | `usuario.email` |
| Atributo de nível Restrito ([ARQ-02](../03-arquitetura/ARQ-02-seguranca-e-lgpd.md), seção 3) | Coluna `<nome>_cifrado bytea` cifrada na aplicação e, quando há busca ou unicidade, índice cego `<nome>_hash char(64)` | `Tutor.cpf` → `tutor.cpf_cifrado` e `tutor.cpf_hash` |
| Atributo derivado (`/idade`) | Não é armazenado; calculado na consulta | — |
| Todas as tabelas | `criado_em` e `atualizado_em` para auditoria | — |

## 4. Diagramas ER

Entidades em cinza pertencem a outra área e aparecem só como referência. Colunas com `*` são obrigatórias.

### 4.1 DER-01 · Acesso

![DER-01](modelo-de-dados/img/DER-01-acesso.svg)

### 4.2 DER-02 · Pet e saúde

![DER-02](modelo-de-dados/img/DER-02-pet-e-saude.svg)

### 4.3 DER-03 · Rotina e notificação

![DER-03](modelo-de-dados/img/DER-03-rotina-e-notificacao.svg)

### 4.4 DER-04 · Atendimento (Enterprise)

![DER-04](modelo-de-dados/img/DER-04-atendimento.svg)

### 4.5 DER-05 · Financeiro, comunicação e privacidade

![DER-05](modelo-de-dados/img/DER-05-financeiro-comunicacao-privacidade.svg)

### 4.6 DER-06 · Administração

![DER-06](modelo-de-dados/img/DER-06-administracao.svg)

Fontes: [`modelo-de-dados/`](modelo-de-dados).

## 5. Modelo físico

O script [`MOD-03-schema.sql`](modelo-de-dados/MOD-03-schema.sql) reúne as migrações da API, na ordem em que rodam, e cria os 55 tipos enumerados, as 88 tabelas (86 entidades e as associativas `perfil_permissao` e `cliente_pet`), as 163 chaves estrangeiras, as restrições de negócio e os índices. É o mesmo script que a API aplica no PostgreSQL 16 em cada ambiente.

## 6. Restrições de negócio no banco

As regras que o banco consegue garantir sozinho ficam no banco; as demais ficam nos serviços de domínio ([MOD-01](MOD-01-modelo-de-classes.md), seção 9).

| Restrição | Regra | Implementação |
|---|---|---|
| CPF, CNPJ e e-mail únicos | RN01 | `UNIQUE`; o CPF pelo índice cego `cpf_hash` |
| Conta ativa só com e-mail confirmado | RN02, RC-01 | `CHECK` em `usuario` |
| Responsável e cliente sem duplicidade | RN09, RN25 | `UNIQUE (pet_id, tutor_id)` e `UNIQUE (empresa_id, tutor_id)` |
| Despesa sempre com categoria | RN10 | `categoria_id NOT NULL` |
| Vacinação com responsável | RN17 | `NOT NULL` e `CHECK` de texto não vazio |
| Sem sobreposição de agendamentos ativos | RN14, RN29, RC-19 | `EXCLUDE USING gist` por profissional e recurso; por pet, um para atendimentos e outro para estadias (atendimento na mesma empresa durante a estadia é permitido; em empresas diferentes, a API recusa) |
| Profissional a mais não fica em dois lugares | RN29 | `EXCLUDE USING gist (funcionario_id WITH =, tstzrange(data_hora_inicio, data_hora_fim) WITH &&)` em `agendamento_profissional`; a API confere também contra o profissional principal |
| Entrada e saída da diária juntas | RN50 | `CHECK ((hora_entrada IS NULL) = (hora_saida IS NULL))` em `servico` |
| Horário de atuação de profissional ou de recurso | RC-20 | `CHECK` de exclusividade |
| Pagamento de uma cobrança só | RC-27 | `CHECK (num_nonnulls(agendamento_id, assinatura_id, pedido_id, pacote_id, assinatura_cliente_id) = 1)` |
| Recurso extra não fica em dois lugares | RN29 | `EXCLUDE USING gist (recurso_id WITH =, tstzrange(data_hora_inicio, data_hora_fim) WITH &&)` em `agendamento_recurso` |
| Plano cobre de 1 a 31 vezes por mês | RN54 | `CHECK (quantidade_mes BETWEEN 1 AND 31)` em `item_plano_cliente` |
| Conta do Jaguara é uma só | RN56 | `CHECK (id = 1)` e `CHECK (taxa_plataforma BETWEEN 0 AND 30)` em `configuracao_pagamento` |
| Recebimento no local com prova | RN53 | `CHECK (NOT no_local OR (registrado_por_id IS NOT NULL AND (comprovante_url IS NOT NULL OR justificativa IS NOT NULL)))` |
| Estadia até a capacidade da vaga | RN50 | `capacidade >= 1` em `recurso`; o `EXCLUDE` por recurso não vale para estadias e a capacidade é conferida pelo serviço |
| Pacote não usa mais diárias do que tem | RN51 | `CHECK (diarias_usadas BETWEEN 0 AND diarias_total)` |
| Estoque e preço não negativos | RN52 | `CHECK` em `produto` e `item_pedido` |
| Item do atendimento é serviço ou produto | RF64 | `CHECK (servico_id IS NOT NULL OR produto_id IS NOT NULL)` |
| Pagamento aceito só com confirmação | RN39, RC-26 | `CHECK (status <> 'ACEITO' OR data_confirmacao IS NOT NULL)` |
| Webhook só HTTPS | RN36, RC-29 | `CHECK (url LIKE 'https://%')` |
| Consentimento de um único titular, com prova da coleta | RN41, RC-31 | `CHECK` de exclusividade entre `usuario_id` e `cliente_id`; `CHECK` de evidência na assinatura presencial e de IP nos demais meios |
| Uma versão por tipo de termo | RN42 | `UNIQUE (tipo, versao)` em `termo_uso` |
| Uma conta por identidade de provedor | RF46, RC-32 | `UNIQUE (provedor, id_externo)` em `identidade_externa` |
| Preço contratado imutável | RN27, RC-21 | Coluna própria em `agendamento`; o serviço de domínio não atualiza |
| Pet com histórico não é excluído | RN08 | `ON DELETE RESTRICT` em `registro_clinico`, `despesa` e `agendamento`, mais regra no serviço |

## 7. Dicionário de dados

Colunas de cada tabela, na mesma ordem dos DER da seção 4, geradas a partir do `schema.prisma` da API. Em caso de divergência, vale o script [`MOD-03-schema.sql`](modelo-de-dados/MOD-03-schema.sql), que reúne as migrações na ordem em que rodam.

### DER-01

#### `usuario`

Classe de origem: `Usuario`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `email` | `varchar(255)` | não | UNIQUE |  |
| `senha_hash` | `varchar(255)` | sim |  | Nulo quando a conta só entra por login social (RF46, RC-32) |
| `telefone` | `varchar(255)` | sim |  |  |
| `foto_url` | `varchar(255)` | sim |  | Chave da foto de perfil no armazenamento (aparece para a família no "Quem cuida hoje") |
| `status` | `status_conta` | não |  |  |
| `email_confirmado` | `boolean` | não |  |  |
| `tentativas_login_falhas` | `integer` | não |  |  |
| `bloqueado_ate` | `timestamptz` | sim |  |  |
| `data_cadastro` | `timestamptz` | não |  |  |
| `perfil_id` | `uuid` | não | FK → perfil_acesso.id |  |
| `totp_segredo_cifrado` | `bytea` | sim |  | Verificação em duas etapas (aplicativo autenticador): segredo cifrado, o da configuração em andamento e os códigos de recuperação de uso único (hash) |
| `totp_pendente_cifrado` | `bytea` | sim |  |  |
| `totp_ativado_em` | `timestamptz` | sim |  |  |
| `codigos_recuperacao` | `text[]` | não | DEFAULT '{}' |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `tutor` (especialização de `usuario`, chave compartilhada)

Classe de origem: `Tutor`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, FK → usuario.id | Identificador |
| `nome` | `varchar(255)` | não |  |  |
| `cpf_cifrado` | `bytea` | não |  | CPF cifrado com AES-256-GCM na aplicação (ARQ-02, seção 6) |
| `cpf_hash` | `char(64)` | não | UNIQUE | Índice cego HMAC-SHA256 do CPF, para unicidade e busca (RN01) |
| `data_nascimento` | `date` | sim |  |  |
| `endereco_cep` | `varchar(10)` | sim |  | Endereço: cep |
| `endereco_logradouro` | `varchar(120)` | sim |  | Endereço: logradouro |
| `endereco_numero` | `varchar(10)` | sim |  | Endereço: numero |
| `endereco_complemento` | `varchar(120)` | sim |  | Endereço: complemento |
| `endereco_bairro` | `varchar(120)` | sim |  | Endereço: bairro |
| `endereco_cidade` | `varchar(120)` | sim |  | Endereço: cidade |
| `endereco_uf` | `char(2)` | sim |  | Endereço: uf |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `administrador` (especialização de `usuario`, chave compartilhada)

Classe de origem: `Administrador`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, FK → usuario.id | Identificador |
| `nome` | `varchar(255)` | não |  |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `empresa_enterprise` (especialização de `usuario`, chave compartilhada)

Classe de origem: `EmpresaEnterprise`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, FK → usuario.id | Identificador |
| `cnpj` | `char(14)` | não | UNIQUE |  |
| `razao_social` | `varchar(255)` | não |  |  |
| `nome_fantasia` | `varchar(255)` | não |  |  |
| `logo_url` | `varchar(2048)` | sim |  | Chave da logo no armazenamento; sem logo, a página mostra o nome. |
| `tipo` | `tipo_empresa` | não |  |  |
| `endereco_cep` | `varchar(10)` | não |  | Endereço: cep |
| `endereco_logradouro` | `varchar(120)` | não |  | Endereço: logradouro |
| `endereco_numero` | `varchar(10)` | não |  | Endereço: numero |
| `endereco_complemento` | `varchar(120)` | sim |  | Endereço: complemento |
| `endereco_bairro` | `varchar(120)` | não |  | Endereço: bairro |
| `endereco_cidade` | `varchar(120)` | não |  | Endereço: cidade |
| `endereco_uf` | `char(2)` | não |  | Endereço: uf |
| `verificacao` | `status_verificacao` | não | DEFAULT 'VERIFICADA' | Cadastro seguro: só empresa verificada aparece na busca e recebe pedidos |
| `verificacao_motivo` | `varchar(500)` | sim |  |  |
| `verificada_em` | `timestamptz` | sim |  |  |
| `responsavel_nome` | `varchar(255)` | sim |  |  |
| `cnae` | `char(7)` | sim |  |  |
| `latitude` | `numeric(9, 6)` | sim |  | Coordenadas do endereço (pelo CEP), para a busca por perto |
| `longitude` | `numeric(9, 6)` | sim |  |  |
| `slug` | `varchar(80)` | sim | UNIQUE | Perfil público editado pela empresa (vitrine no app e página /e/{slug}) |
| `descricao` | `text` | sim |  |  |
| `telefone_publico` | `varchar(20)` | sim |  |  |
| `whatsapp` | `varchar(20)` | sim |  |  |
| `instagram` | `varchar(60)` | sim |  |  |
| `horario_funcionamento` | `varchar(255)` | sim |  |  |
| `formas_pagamento` | `text[]` | não | DEFAULT '{}' |  |
| `politica_cancelamento` | `text` | sim |  |  |
| `pagamento_antecipado` | `boolean` | não | DEFAULT false | Pede o pagamento pelo app antes do horário |
| `faz_entrega` | `boolean` | não | DEFAULT false | A própria loja entrega os produtos |
| `regras_entrega` | `varchar(500)` | sim |  | Bairros, taxa e prazo da entrega |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `funcionario_enterprise` (especialização de `usuario`, chave compartilhada)

Classe de origem: `FuncionarioEnterprise`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, FK → usuario.id | Identificador |
| `nome` | `varchar(255)` | não |  |  |
| `cpf_cifrado` | `bytea` | não |  | CPF cifrado com AES-256-GCM na aplicação (ARQ-02, seção 6) |
| `cpf_hash` | `char(64)` | não | UNIQUE | Índice cego HMAC-SHA256 do CPF, para unicidade e busca (RN01) |
| `cargo` | `varchar(255)` | sim |  |  |
| `ativo` | `boolean` | não |  |  |
| `empresa_id` | `uuid` | não | FK → empresa_enterprise.id | empregador |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `sessao`

Classe de origem: `Sessao`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `token` | `varchar(255)` | não | UNIQUE |  |
| `inicio` | `timestamptz` | não |  |  |
| `ultima_atividade` | `timestamptz` | não |  |  |
| `dispositivo` | `varchar(255)` | sim |  |  |
| `usuario_id` | `uuid` | não | FK → usuario.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `dispositivo_confiavel`

Classe de origem: `DispositivoConfiavel`. Aparelho lembrado por 30 dias depois do código da verificação em duas etapas.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `token` | `varchar(255)` | não | UNIQUE | Resumo (hash) do token guardado no aparelho |
| `usuario_id` | `uuid` | não | FK → usuario.id, ON DELETE CASCADE |  |
| `dispositivo` | `varchar(255)` | sim |  | Aparelho e navegador de origem |
| `expira_em` | `timestamptz` | não |  | Fim dos 30 dias |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |

#### `identidade_externa`

Classe de origem: `IdentidadeExterna`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `provedor` | `provedor_identidade` | não |  | Google ou Apple |
| `id_externo` | `varchar(255)` | não |  | Identificador do usuário no provedor (`sub` do OpenID Connect) |
| `email_provedor` | `varchar(255)` | sim |  | E-mail informado pelo provedor |
| `data_vinculo` | `timestamptz` | não |  |  |
| `usuario_id` | `uuid` | não | FK → usuario.id | ON DELETE CASCADE |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `token_acesso`

Classe de origem: `TokenAcesso`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `token` | `varchar(255)` | não | UNIQUE |  |
| `tipo` | `tipo_token` | não |  |  |
| `criado_em` | `timestamptz` | não |  | Auditoria de criação |
| `expira_em` | `timestamptz` | não |  |  |
| `utilizado` | `boolean` | não |  |  |
| `usuario_id` | `uuid` | não | FK → usuario.id |  |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `historico_senha`

Classe de origem: `HistoricoSenha`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `senha_hash` | `varchar(255)` | não |  |  |
| `criada_em` | `timestamptz` | não |  |  |
| `usuario_id` | `uuid` | não | FK → usuario.id | até 3 por usuário (RC-05) |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `perfil_acesso`

Classe de origem: `PerfilAcesso`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `nome` | `varchar(255)` | não |  |  |
| `descricao` | `text` | sim |  |  |
| `escopo` | `escopo_perfil` | não |  |  |
| `empresa_id` | `uuid` | sim | FK → empresa_enterprise.id | nulo = perfil GLOBAL |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `permissao`

Classe de origem: `Permissao`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `codigo` | `varchar(255)` | não | UNIQUE |  |
| `descricao` | `text` | não |  |  |
| `modulo` | `varchar(255)` | não |  |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `perfil_permissao`

Classe de origem: `PerfilPermissao`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `perfil_acesso_id` | `uuid` | não | PK, FK → perfil_acesso.id | ON DELETE CASCADE |
| `permissao_id` | `uuid` | não | PK, FK → permissao.id |  |

### DER-02

#### `pet`

Classe de origem: `Pet`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `nome` | `varchar(255)` | não |  |  |
| `data_nascimento` | `date` | sim |  |  |
| `sexo` | `sexo` | não |  |  |
| `peso_kg` | `numeric(10, 2)` | sim |  |  |
| `cor` | `varchar(255)` | sim |  |  |
| `microchip` | `varchar(255)` | sim | UNIQUE |  |
| `castrado` | `boolean` | não |  |  |
| `foto_url` | `varchar(2048)` | sim |  |  |
| `raca_descricao` | `varchar(80)` | sim |  | Raça escrita pelo tutor quando escolheu "Outra (digitar)". |
| `status` | `status_pet` | não |  |  |
| `perdido_desde` | `timestamptz` | sim |  | Pet perdido: página pública /perdido/{codigoPublico} com cartaz e QR Code |
| `perdido_local` | `varchar(200)` | sim |  |  |
| `perdido_mensagem` | `varchar(500)` | sim |  |  |
| `perdido_telefone` | `varchar(20)` | sim |  |  |
| `codigo_publico` | `varchar(12)` | sim | UNIQUE |  |
| `raca_id` | `uuid` | não | FK → raca.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `especie`

Classe de origem: `Especie`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `nome` | `varchar(255)` | não | UNIQUE |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `raca`

Classe de origem: `Raca`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `nome` | `varchar(255)` | não |  |  |
| `especie_id` | `uuid` | não | FK → especie.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `responsavel_pet`

Classe de origem: `ResponsavelPet`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `tipo` | `tipo_responsavel` | não |  |  |
| `data_vinculo` | `timestamptz` | não |  |  |
| `ativo` | `boolean` | não |  |  |
| `pet_id` | `uuid` | não | FK → pet.id |  |
| `tutor_id` | `uuid` | não | FK → tutor.id | classe de associação |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `compartilhamento_pet`

Classe de origem: `CompartilhamentoPet`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `destinatario_email` | `varchar(255)` | sim |  |  |
| `escopos` | `escopo_acesso[]` | não |  | PESO, ALIMENTACAO e ROTINAS também por e-mail; SINTOMAS, CIO e EDICAO_CLINICA só para empresas |
| `recado` | `varchar(1000)` | sim |  | Recado para quem cuida, no link por e-mail |
| `token` | `varchar(255)` | não | UNIQUE |  |
| `data_concessao` | `timestamptz` | não |  |  |
| `data_expiracao` | `timestamptz` | sim |  |  |
| `status` | `status_compartilhamento` | não |  |  |
| `pet_id` | `uuid` | não | FK → pet.id |  |
| `empresa_id` | `uuid` | sim | FK → empresa_enterprise.id | nulo = destinatário por e-mail |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |


#### `documento_pet`

Classe de origem: `DocumentoPet`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `titulo` | `varchar(255)` | não |  |  |
| `tipo` | `tipo_documento` | não |  |  |
| `arquivo_url` | `varchar(2048)` | não |  |  |
| `data_emissao` | `date` | sim |  |  |
| `data_validade` | `date` | sim |  |  |
| `data_upload` | `timestamptz` | não |  |  |
| `pet_id` | `uuid` | não | FK → pet.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `alergia_restricao`

Classe de origem: `AlergiaRestricao`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `tipo` | `tipo_alergia_restricao` | não |  |  |
| `descricao` | `text` | não |  |  |
| `gravidade` | `gravidade` | não |  |  |
| `data_identificacao` | `date` | sim |  |  |
| `observacoes` | `text` | sim |  |  |
| `pet_id` | `uuid` | não | FK → pet.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `registro_clinico`

Classe de origem: `RegistroClinico`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `data_registro` | `timestamptz` | não |  |  |
| `observacoes` | `text` | sim |  |  |
| `valido` | `boolean` | não |  |  |
| `pet_id` | `uuid` | não | FK → pet.id |  |
| `registrado_por_id` | `uuid` | não | FK → usuario.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `vacinacao` (especialização de `registro_clinico`, chave compartilhada)

Classe de origem: `Vacinacao`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, FK → registro_clinico.id | Identificador |
| `nome_vacina` | `varchar(255)` | não |  |  |
| `fabricante` | `varchar(255)` | sim |  |  |
| `lote` | `varchar(255)` | sim |  |  |
| `data_aplicacao` | `date` | não |  |  |
| `data_proxima_dose` | `date` | sim |  |  |
| `responsavel_aplicacao` | `varchar(255)` | não |  |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `exame` (especialização de `registro_clinico`, chave compartilhada)

Classe de origem: `Exame`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, FK → registro_clinico.id | Identificador |
| `tipo_exame` | `varchar(255)` | não |  |  |
| `data_realizacao` | `date` | não |  |  |
| `laboratorio` | `varchar(255)` | sim |  |  |
| `resultado` | `text` | sim |  |  |
| `arquivo_resultado_url` | `varchar(2048)` | sim |  |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `tratamento_medicamentoso` (especialização de `registro_clinico`, chave compartilhada)

Classe de origem: `TratamentoMedicamentoso`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, FK → registro_clinico.id | Identificador |
| `medicamento` | `varchar(255)` | não |  |  |
| `dosagem` | `varchar(255)` | não |  |  |
| `via_administracao` | `varchar(255)` | não |  |  |
| `intervalo_horas` | `integer` | não |  |  |
| `hora_primeira_dose` | `varchar(5)` | não |  | Hora da primeira dose em Brasília, para o app mostrar as doses do dia. |
| `data_inicio` | `date` | não |  |  |
| `data_fim` | `date` | sim |  |  |
| `status` | `status_tratamento` | não |  |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `foto_pet`

Classe de origem: `FotoPet`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `pet_id` | `uuid` | não | FK → pet.id |  |
| `chave` | `varchar(512)` | não |  |  |
| `legenda` | `varchar(200)` | sim |  |  |
| `tirada_em` | `date` | não |  |  |
| `enviada_por_id` | `uuid` | não | FK → usuario.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |

#### `dose_registrada`

Classe de origem: `DoseRegistrada`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `tratamento_id` | `uuid` | não | FK → tratamento_medicamentoso.id |  |
| `prevista_para` | `timestamptz` | não |  |  |
| `feito_por_id` | `uuid` | não | FK → usuario.id |  |
| `feito_em` | `timestamptz` | não | DEFAULT now() |  |

### DER-03

#### `evento_calendario`

Classe de origem: `EventoCalendario`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `titulo` | `varchar(255)` | não |  |  |
| `descricao` | `text` | sim |  |  |
| `tipo` | `tipo_evento` | não |  |  |
| `data_hora_inicio` | `timestamptz` | não |  |  |
| `data_hora_fim` | `timestamptz` | sim |  |  |
| `local` | `varchar(255)` | sim |  |  |
| `origem` | `origem_evento` | não |  |  |
| `pet_id` | `uuid` | não | FK → pet.id |  |
| `criado_por_id` | `uuid` | não | FK → usuario.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `plano_alimentar`

Classe de origem: `PlanoAlimentar`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `alimento` | `varchar(255)` | não |  |  |
| `meta_diaria_gramas` | `numeric(10, 2)` | não |  |  |
| `limite_diario_gramas` | `numeric(10, 2)` | sim |  |  |
| `refeicoes_por_dia` | `integer` | não |  |  |
| `data_inicio` | `date` | não |  |  |
| `ativo` | `boolean` | não |  |  |
| `pet_id` | `uuid` | não | FK → pet.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `registro_alimentacao`

Classe de origem: `RegistroAlimentacao`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `data_hora` | `timestamptz` | não |  |  |
| `alimento` | `varchar(255)` | não |  |  |
| `quantidade_gramas` | `numeric(10, 2)` | não |  |  |
| `observacao` | `text` | sim |  |  |
| `pet_id` | `uuid` | não | FK → pet.id |  |
| `plano_id` | `uuid` | sim | FK → plano_alimentar.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `registro_peso`

Classe de origem: `RegistroPeso`. Peso do pet num dia (um por dia, `uq_registro_peso`); forma a curva de peso no app, e o mais recente é o `peso_kg` do pet.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `pet_id` | `uuid` | não | FK → pet.id, UNIQUE com `data` |  |
| `data` | `date` | não |  | Dia da pesagem |
| `peso_kg` | `numeric(10, 2)` | não |  | De 0 a 200 kg |
| `observacao` | `varchar(500)` | sim |  |  |
| `tutor_id` | `uuid` | sim | FK → tutor.id (SET NULL) | Quem pesou; vazio quando veio do cadastro feito pela empresa |
| `empresa_id` | `uuid` | sim | FK → empresa_enterprise.id (SET NULL) | Pesado pela clínica no atendimento (outra cor na curva) |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |

#### `registro_sintoma`

Classe de origem: `RegistroSintoma`. Sintoma anotado pela família, para mostrar ao veterinário; não é diagnóstico.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `pet_id` | `uuid` | não | FK → pet.id, índice com `data_hora` |  |
| `data_hora` | `timestamptz` | não |  | Quando aconteceu (até 1 ano antes) |
| `tipo` | `tipo_sintoma` | não |  | VOMITO, DIARREIA, COCEIRA, FALTA_DE_APETITE, TOSSE, ESPIRRO, APATIA, MANCANDO, OUTRO |
| `intensidade` | `intensidade_sintoma` | não |  | LEVE, MODERADA, FORTE |
| `descricao` | `varchar(500)` | sim |  | Obrigatória no tipo OUTRO |
| `foto_chave` | `varchar(255)` | sim |  | Foto no armazenamento |
| `tutor_id` | `uuid` | sim | FK → tutor.id (SET NULL) | Quem anotou |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |

#### `passeio`

Classe de origem: `Passeio`. Passeio gravado pelo GPS; o trajeto fica só com a família (a empresa vê o resumo da semana).

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `pet_id` | `uuid` | não | FK → pet.id, índice com `inicio` |  |
| `tutor_id` | `uuid` | sim | FK → tutor.id (SET NULL) | Quem passeou (família ou pet sitter) |
| `inicio` | `timestamptz` | não |  |  |
| `fim` | `timestamptz` | não |  | Até 6 horas depois do início |
| `duracao_segundos` | `integer` | não |  | Tempo andando, sem as pausas |
| `distancia_metros` | `integer` | não |  | Calculada pelo trajeto |
| `trajeto` | `jsonb` | não | DEFAULT '[]' | [[lat, lng], ...], até 2000 pontos |
| `marcas` | `jsonb` | não | DEFAULT '[]' | Xixi e cocô no caminho |
| `observacao` | `varchar(500)` | sim |  |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |

#### `cuidado_temporario`

Classe de origem: `CuidadoTemporario`. Pet sitter por um período, depois do aceite.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `pet_id` | `uuid` | não | FK → pet.id |  |
| `tutor_id` | `uuid` | não | FK → tutor.id, índice com `status` | O pet sitter |
| `convidado_por_id` | `uuid` | não | FK → tutor.id | O responsável principal |
| `inicio` | `date` | não |  |  |
| `fim` | `date` | não |  | Até 60 dias |
| `escopos` | `text[]` | sim | DEFAULT '{}' | ALIMENTACAO, PESO, SAUDE, DOCUMENTOS (rotinas e remédios sempre) |
| `status` | `status_cuidado` | não | DEFAULT 'PENDENTE' | PENDENTE, ACEITO, RECUSADO, ENCERRADO |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `respondido_em` | `timestamptz` | sim |  |  |

#### `estoque_racao`

Classe de origem: `EstoqueRacao`. Ração do pacote aberto, para lembrar de comprar.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `pet_id` | `uuid` | não | FK → pet.id, UNIQUE | Um por pet |
| `pacote_gramas` | `integer` | não |  | De 100 g a 50 kg |
| `aberto_em` | `date` | não |  |  |
| `consumo_diario_gramas` | `integer` | sim |  | Vazio usa o plano ou a média das refeições |
| `empresa_id` | `uuid` | sim | FK → empresa_enterprise.id (SET NULL) | Loja padrão; vazio é só o aviso |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `registro_cio`

Classe de origem: `RegistroCio`. Ciclo do cio de uma fêmea; a média dos ciclos é só uma conta.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `pet_id` | `uuid` | não | FK → pet.id, UNIQUE com `inicio` |  |
| `inicio` | `date` | não |  |  |
| `fim` | `date` | sim |  | Vazio enquanto em andamento (um por vez) |
| `observacao` | `varchar(500)` | sim |  |  |
| `tutor_id` | `uuid` | sim | FK → tutor.id (SET NULL) | Quem registrou |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |

#### `notificacao`

Classe de origem: `Notificacao`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `titulo` | `varchar(255)` | não |  |  |
| `mensagem` | `text` | não |  |  |
| `canal` | `canal_notificacao` | não |  |  |
| `data_programada` | `timestamptz` | não |  |  |
| `data_envio` | `timestamptz` | sim |  |  |
| `status` | `status_notificacao` | não |  |  |
| `tentativas` | `integer` | não |  |  |
| `destinatario_id` | `uuid` | não | FK → usuario.id |  |
| `origem_tipo` | `varchar(40)` | não |  | classe de origem (Notificavel) |
| `origem_id` | `uuid` | não |  | id do objeto de origem |
| `lida_em` | `timestamptz` | sim |  | Aviso aberto no sino; vazio = não lido (índice parcial dos não lidos por destinatário) |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `configuracao_notificacao`

Classe de origem: `ConfiguracaoNotificacao`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `tipo_evento` | `tipo_evento` | não |  |  |
| `canais` | `canal_notificacao[]` | não | DEFAULT {PUSH} | Por onde avisar: celular, e-mail ou os dois |
| `antecedencias` | `integer[]` | não | DEFAULT {} | Minutos de antecedência de cada aviso (até 5; vazio = padrão do tipo) |
| `ativa` | `boolean` | não |  |  |
| `usuario_id` | `uuid` | não | FK → usuario.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `cuidador_do_dia`

Classe de origem: `CuidadorDoDia`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `pet_id` | `uuid` | não | PK, FK → pet.id |  |
| `data` | `date` | não | PK |  |
| `tutor_id` | `uuid` | não | FK → tutor.id |  |
| `definido_em` | `timestamptz` | não | DEFAULT now() |  |

#### `tarefa_do_dia`

Classe de origem: `TarefaDoDia`. Quem da família faz uma tarefa do dia; sem linha, a tarefa é de quem cuida do dia.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `pet_id` | `uuid` | não | PK, FK → pet.id |  |
| `data` | `date` | não | PK |  |
| `chave` | `varchar(120)` | não | PK | `ROTINA:<rotina>:<HH:MM>` ou `REMEDIO:<tratamento>:<instante>` |
| `tutor_id` | `uuid` | não | FK → tutor.id | Quem faz |
| `definido_em` | `timestamptz` | não | DEFAULT now() |  |

#### `rotina`

Classe de origem: `Rotina`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `pet_id` | `uuid` | não | FK → pet.id |  |
| `titulo` | `varchar(120)` | não |  |  |
| `tipo` | `tipo_rotina` | não |  |  |
| `frequencia` | `frequencia_rotina` | não |  |  |
| `intervalo_dias` | `integer` | sim |  |  |
| `dias_semana` | `integer[]` | não | DEFAULT '{}' |  |
| `horarios` | `text[]` | não | DEFAULT '{}' |  |
| `data_inicio` | `date` | não |  |  |
| `ativa` | `boolean` | não | DEFAULT true |  |
| `criado_por_id` | `uuid` | não | FK → usuario.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `registro_rotina`

Classe de origem: `RegistroRotina`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `rotina_id` | `uuid` | não | FK → rotina.id |  |
| `data` | `date` | não |  |  |
| `horario` | `varchar(5)` | não |  |  |
| `feito_por_id` | `uuid` | não | FK → usuario.id |  |
| `feito_em` | `timestamptz` | não | DEFAULT now() |  |

#### `dispositivo_push`

Classe de origem: `DispositivoPush`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `token` | `varchar(255)` | não | UNIQUE |  |
| `plataforma` | `varchar(20)` | não |  |  |
| `usuario_id` | `uuid` | não | FK → usuario.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

### DER-04

#### `cliente`

Classe de origem: `Cliente`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `codigo` | `varchar(255)` | não |  |  |
| `nome` | `varchar(255)` | não |  |  |
| `cpf_cifrado` | `bytea` | sim |  | CPF cifrado com AES-256-GCM na aplicação (ARQ-02, seção 6) |
| `cpf_hash` | `char(64)` | sim |  | Índice cego HMAC-SHA256 do CPF; liga o cliente à conta do tutor com o mesmo CPF |
| `telefone` | `varchar(20)` | sim |  |  |
| `email` | `varchar(255)` | sim |  | Usado para convidar o cliente a criar conta |
| `data_vinculo` | `date` | não |  |  |
| `observacoes` | `text` | sim |  |  |
| `ativo` | `boolean` | não |  |  |
| `empresa_id` | `uuid` | não | FK → empresa_enterprise.id |  |
| `tutor_id` | `uuid` | sim | FK → tutor.id | Conta do cliente no Jaguara, quando existe; único com empresa_id |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `cliente_pet`

Classe de origem: `ClientePet`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `cliente_id` | `uuid` | não | PK, FK → cliente.id | ON DELETE CASCADE |
| `pet_id` | `uuid` | não | PK, FK → pet.id | Pets de clientes sem conta (ADR-010) |

#### `servico`

Classe de origem: `Servico`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `nome` | `varchar(255)` | não |  |  |
| `descricao` | `text` | não |  |  |
| `categoria` | `categoria_servico` | não |  |  |
| `preco` | `numeric(12, 2)` | não |  |  |
| `duracao_minutos` | `integer` | não |  |  |
| `cobranca` | `cobranca_servico` | não | DEFAULT POR_ATENDIMENTO | Por atendimento ou por diária (estadia) |
| `hora_entrada` | `time` | sim | CHECK junto com a saída | Diária: entrada a partir de (check-in) |
| `hora_saida` | `time` | sim | CHECK junto com a entrada | Diária: saída até (check-out); antes da entrada, no dia seguinte |
| `ativo` | `boolean` | não |  |  |
| `empresa_id` | `uuid` | não | FK → empresa_enterprise.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `recurso`

Classe de origem: `Recurso`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `nome` | `varchar(255)` | não |  |  |
| `tipo` | `tipo_recurso` | não |  | `TURMA` é a turma da creche |
| `capacidade` | `integer` | não | DEFAULT 1, CHECK >= 1 | Pets ao mesmo tempo numa estadia (na turma, por dia) |
| `ativo` | `boolean` | não |  |  |
| `empresa_id` | `uuid` | não | FK → empresa_enterprise.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `horario_atuacao`

Classe de origem: `HorarioAtuacao`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `dia_semana` | `dia_semana` | não |  |  |
| `hora_inicio` | `time(6)` | não |  |  |
| `hora_fim` | `time(6)` | não |  |  |
| `funcionario_id` | `uuid` | sim | FK → funcionario_enterprise.id | xor com recurso_id (RC-20) |
| `recurso_id` | `uuid` | sim | FK → recurso.id | xor com funcionario_id (RC-20) |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `solicitacao_servico`

Classe de origem: `SolicitacaoServico`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `data_solicitacao` | `timestamptz` | não |  |  |
| `data_hora_desejada` | `timestamptz` | não |  |  |
| `status` | `status_solicitacao` | não |  |  |
| `motivo_recusa` | `text` | sim |  |  |
| `observacoes` | `text` | sim |  |  |
| `tutor_id` | `uuid` | não | FK → tutor.id |  |
| `pet_id` | `uuid` | não | FK → pet.id |  |
| `servico_id` | `uuid` | não | FK → servico.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `historico_solicitacao`

Classe de origem: `HistoricoSolicitacao`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `data_hora` | `timestamptz` | não |  |  |
| `status_anterior` | `status_solicitacao` | sim |  |  |
| `status_novo` | `status_solicitacao` | não |  |  |
| `descricao` | `text` | sim |  |  |
| `solicitacao_id` | `uuid` | não | FK → solicitacao_servico.id |  |
| `autor_id` | `uuid` | não | FK → usuario.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `agendamento`

Classe de origem: `Agendamento`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `data_hora_inicio` | `timestamptz` | não |  |  |
| `data_hora_fim` | `timestamptz` | não |  |  |
| `preco_contratado` | `numeric(12, 2)` | não |  |  |
| `status` | `status_agendamento` | não |  |  |
| `confirmado_em` | `timestamptz` | sim |  | Quando um responsável confirmou que vai (lembrete do agendamento). |
| `remarcado_de` | `timestamptz` | sim |  | Remarcado pela empresa, esperando o aceite do tutor |
| `estadia` | `boolean` | não | DEFAULT false | Hospedagem ou creche: ocupa vaga, não a agenda da equipe (RN50) |
| `entrada_em` | `timestamptz` | sim |  | Entrada de fato (check-in) |
| `saida_em` | `timestamptz` | sim |  | Saída de fato (check-out) |
| `pacote_id` | `uuid` | sim | FK → pacote_diarias.id | Estadia paga pelo pacote (RN51) |
| `visita_id` | `uuid` | sim | INDEX | Serviços marcados juntos, um depois do outro (RF67) |
| `assinatura_cliente_id` | `uuid` | sim | FK → assinatura_cliente.id | Coberto pelo plano mensal, preço zero (RN54) |
| `criado_em` | `timestamptz` | não |  | Auditoria de criação |
| `solicitacao_id` | `uuid` | sim | FK → solicitacao_servico.id, UNIQUE | único; origem da solicitação |
| `servico_id` | `uuid` | não | FK → servico.id |  |
| `pet_id` | `uuid` | não | FK → pet.id |  |
| `profissional_id` | `uuid` | sim | FK → funcionario_enterprise.id |  |
| `recurso_id` | `uuid` | sim | FK → recurso.id |  |
| `evento_id` | `uuid` | sim | FK → evento_calendario.id |  |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `atendimento`

Classe de origem: `Atendimento`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `data_hora_inicio` | `timestamptz` | não |  |  |
| `data_hora_fim` | `timestamptz` | sim |  |  |
| `procedimentos_realizados` | `text` | não |  |  |
| `observacoes_clinicas` | `text` | sim |  |  |
| `status` | `status_atendimento` | não |  |  |
| `finalizado_em` | `timestamptz` | sim |  |  |
| `agendamento_id` | `uuid` | sim | FK → agendamento.id, UNIQUE | único |
| `pet_id` | `uuid` | não | FK → pet.id |  |
| `registrado_por_id` | `uuid` | não | FK → usuario.id |  |
| `profissional_id` | `uuid` | sim | FK → funcionario_enterprise.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `item_atendimento`

Classe de origem: `ItemAtendimento`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `quantidade` | `integer` | não |  |  |
| `valor_unitario` | `numeric(12, 2)` | não |  |  |
| `observacao` | `text` | sim |  |  |
| `atendimento_id` | `uuid` | não | FK → atendimento.id |  |
| `servico_id` | `uuid` | sim | FK → servico.id | Serviço ou produto (CHECK) |
| `produto_id` | `uuid` | sim | FK → produto.id | Produto vendido no atendimento |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `avaliacao`

Classe de origem: `Avaliacao`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `agendamento_id` | `uuid` | não | FK → agendamento.id, UNIQUE |  |
| `empresa_id` | `uuid` | não | FK → empresa_enterprise.id |  |
| `autor_id` | `uuid` | não | FK → tutor.id |  |
| `nota` | `integer` | não |  |  |
| `comentario` | `varchar(1000)` | sim |  |  |
| `resposta` | `varchar(1000)` | sim |  |  |
| `respondida_em` | `timestamptz` | sim |  |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `produto`

Classe de origem: `Produto`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `nome` | `varchar(120)` | não |  |  |
| `descricao` | `text` | sim |  |  |
| `categoria` | `categoria_produto` | não |  | Ração, petisco, higiene, acessório, brinquedo, medicamento ou outro |
| `preco` | `numeric(12, 2)` | não | CHECK >= 0 |  |
| `foto_url` | `varchar(2048)` | sim |  | Chave da foto no armazenamento |
| `estoque` | `integer` | sim | CHECK >= 0 | Sem valor, sem controle de estoque |
| `estoque_minimo` | `integer` | sim | CHECK >= 0 | Com o estoque nele ou abaixo, aparece "estoque baixo" |
| `ativo` | `boolean` | não | DEFAULT true | Aparece para os tutores |
| `excluido_em` | `timestamptz` | sim |  | Saiu do catálogo; continua nos pedidos antigos |
| `empresa_id` | `uuid` | não | FK → empresa_enterprise.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `movimento_estoque`

Classe de origem: `MovimentoEstoque`. Cada entrada, saída e contagem à mão e cada baixa da venda, da reserva e da devolução, com o saldo depois.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `produto_id` | `uuid` | não | FK → produto.id, ON DELETE CASCADE | Índice com `criado_em` decrescente |
| `tipo` | `tipo_movimento_estoque` | não |  | ENTRADA, SAIDA, CONTAGEM, VENDA, RESERVA ou DEVOLUCAO |
| `quantidade` | `integer` | não | CHECK <> 0 (menos na contagem) | Com sinal: + entrou, - saiu |
| `saldo` | `integer` | não | CHECK >= 0 | Saldo depois do movimento |
| `motivo` | `varchar(200)` | sim |  | Obrigatório na saída à mão (a API confere) |
| `usuario_id` | `uuid` | sim | FK → usuario.id, ON DELETE SET NULL | Quem fez |
| `pedido_id` | `uuid` | sim | FK → pedido.id, ON DELETE SET NULL | Reserva, balcão ou devolução |
| `atendimento_id` | `uuid` | sim | FK → atendimento.id, ON DELETE SET NULL | Venda no atendimento |
| `criado_em` | `timestamptz` | não | DEFAULT now() |  |

#### `pedido`

Classe de origem: `Pedido`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `codigo` | `varchar(16)` | não | UNIQUE | Código curto para o balcão |
| `status` | `status_pedido` | não | DEFAULT RESERVADO | Reservado, separado, entregue ou cancelado |
| `entrega` | `entrega_pedido` | não | DEFAULT RETIRADA | Retirar ou entrega da própria loja (RN52) |
| `endereco_entrega` | `varchar(255)` | sim |  |  |
| `observacao` | `varchar(500)` | sim |  |  |
| `total` | `numeric(12, 2)` | não | CHECK >= 0 |  |
| `empresa_id` | `uuid` | não | FK → empresa_enterprise.id | Uma loja por pedido (RN52) |
| `tutor_id` | `uuid` | sim | FK → tutor.id | Quem reservou pelo app |
| `cliente_id` | `uuid` | sim | FK → cliente.id | Cliente da empresa (venda no balcão) |
| `pet_id` | `uuid` | sim | FK → pet.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `item_pedido`

Classe de origem: `ItemPedido`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `quantidade` | `integer` | não | CHECK >= 1 |  |
| `valor_unitario` | `numeric(12, 2)` | não |  | Preço no momento da reserva |
| `pedido_id` | `uuid` | não | FK → pedido.id, ON DELETE CASCADE |  |
| `produto_id` | `uuid` | não | FK → produto.id |  |

#### `pacote_diarias`

Classe de origem: `PacoteDiarias`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `diarias_total` | `integer` | não | CHECK >= 1 |  |
| `diarias_usadas` | `integer` | não | DEFAULT 0, CHECK <= diarias_total | Inclui as reservadas em estadias marcadas (RN51) |
| `valor` | `numeric(12, 2)` | não |  |  |
| `valido_ate` | `date` | sim |  |  |
| `cancelado_em` | `timestamptz` | sim |  |  |
| `empresa_id` | `uuid` | não | FK → empresa_enterprise.id |  |
| `servico_id` | `uuid` | não | FK → servico.id | Serviço por diária |
| `pet_id` | `uuid` | não | FK → pet.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `registro_estadia`

Classe de origem: `RegistroEstadia`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `texto` | `varchar(1000)` | não |  | O que a equipe conta do pet |
| `foto_url` | `varchar(2048)` | sim |  | Chave da foto no armazenamento |
| `agendamento_id` | `uuid` | não | FK → agendamento.id, ON DELETE CASCADE | A estadia |
| `autor_id` | `uuid` | não | FK → usuario.id | Quem escreveu |
| `criado_em` | `timestamptz` | não | DEFAULT now() |  |

#### `servico_recurso`

Classe de origem: `ServicoRecurso`. Recursos que o serviço ocupa ao mesmo tempo (RF68).

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `servico_id` | `uuid` | não | PK, FK → servico.id | |
| `recurso_id` | `uuid` | não | PK, FK → recurso.id | Sala ou equipamento exigido |

#### `agendamento_recurso`

Classe de origem: `AgendamentoRecurso`. Recurso extra ocupado pelo agendamento; sai quando ele é cancelado.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `agendamento_id` | `uuid` | não | PK, FK → agendamento.id, ON DELETE CASCADE | |
| `recurso_id` | `uuid` | não | PK, FK → recurso.id, EXCLUDE no intervalo | |
| `data_hora_inicio` | `timestamptz` | não |  | Igual ao do agendamento |
| `data_hora_fim` | `timestamptz` | não | CHECK > início |  |

#### `agendamento_profissional`

Classe de origem: `AgendamentoProfissional`. Profissional a mais no agendamento (cirurgia com anestesista, tosa a quatro mãos); sai quando ele é cancelado.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `agendamento_id` | `uuid` | não | PK, FK → agendamento.id, ON DELETE CASCADE | |
| `funcionario_id` | `uuid` | não | PK, FK → funcionario_enterprise.id, EXCLUDE no intervalo | |
| `data_hora_inicio` | `timestamptz` | não |  | Igual ao do agendamento |
| `data_hora_fim` | `timestamptz` | não | CHECK > início |  |

#### `pet_turma`

Classe de origem: `PetTurma`. Pets de cada turma da creche; a diária usa o horário e a vaga da turma do pet. Um pet fica numa turma por empresa (a API tira da outra).

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `recurso_id` | `uuid` | não | PK, FK → recurso.id, ON DELETE CASCADE | A turma (recurso `TURMA`) |
| `pet_id` | `uuid` | não | PK, FK → pet.id, ON DELETE CASCADE, índice | |
| `desde` | `timestamptz` | não | DEFAULT now() | |

#### `solicitacao_adicional`

Classe de origem: `SolicitacaoAdicional`. Serviços pedidos pelo tutor para depois do principal (RF67).

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `solicitacao_id` | `uuid` | não | PK, FK → solicitacao_servico.id, ON DELETE CASCADE | |
| `ordem` | `integer` | não | PK, CHECK 1 a 5 | Ordem na visita |
| `servico_id` | `uuid` | não | FK → servico.id | |

#### `plano_cliente`

Classe de origem: `PlanoCliente`. Plano mensal da empresa para os clientes (RF69).

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `nome` | `varchar(120)` | não |  |  |
| `descricao` | `varchar(500)` | sim |  |  |
| `valor_mensal` | `numeric(12, 2)` | não | CHECK >= 0 |  |
| `ativo` | `boolean` | não | DEFAULT true | Os tutores veem e assinam |
| `empresa_id` | `uuid` | não | FK → empresa_enterprise.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `item_plano_cliente`

Classe de origem: `ItemPlanoCliente`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `plano_id` | `uuid` | não | PK, FK → plano_cliente.id, ON DELETE CASCADE | |
| `servico_id` | `uuid` | não | PK, FK → servico.id | Serviço por atendimento |
| `quantidade_mes` | `integer` | não | CHECK 1 a 31 | Vezes por mês |

#### `assinatura_cliente`

Classe de origem: `AssinaturaCliente`. Um pet num plano da empresa (RN54).

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `status` | `status_assinatura_cliente` | não | DEFAULT PENDENTE | Pendente, ativa, atrasada ou cancelada |
| `gateway_id` | `varchar(255)` | sim | UNIQUE | Cobrança automática na conta Mercado Pago da empresa |
| `url_autorizacao` | `varchar(2048)` | sim |  | Onde o tutor autoriza, enquanto pendente |
| `periodo_inicio` | `timestamptz` | sim |  |  |
| `periodo_ate` | `timestamptz` | sim |  | Fim do mês pago |
| `cancelada_em` | `timestamptz` | sim |  |  |
| `plano_id` | `uuid` | não | FK → plano_cliente.id |  |
| `pet_id` | `uuid` | não | FK → pet.id, ON DELETE CASCADE |  |
| `tutor_id` | `uuid` | sim | FK → tutor.id, ON DELETE SET NULL | Quem paga |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `configuracao_pagamento`

Classe de origem: `ConfiguracaoPagamento`. Conta Mercado Pago do Jaguara (uma linha só, RN56).

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `integer` | não | PK, CHECK = 1 |  |
| `access_token_cifrado` | `bytea` | sim |  | Cifrado (AES-GCM) |
| `webhook_segredo_cifrado` | `bytea` | sim |  | Assinatura dos avisos do Mercado Pago |
| `client_id` | `varchar(64)` | sim |  | Aplicativo que as empresas autorizam |
| `client_secret_cifrado` | `bytea` | sim |  |  |
| `taxa_plataforma` | `numeric(5, 2)` | não | DEFAULT 0, CHECK 0 a 30 | % sobre os pagamentos às empresas |
| `conta_nome` | `varchar(255)` | sim |  | Apelido da conta conferida no Mercado Pago |
| `conta_id` | `varchar(64)` | sim |  |  |
| `configurada_por_id` | `uuid` | sim | FK → usuario.id, ON DELETE SET NULL |  |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() |  |

#### `preco_plataforma`

Preços mensais das assinaturas do próprio Jaguara, mudados pela administração (sem linha, vale o padrão do sistema).

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `chave` | `varchar(20)` | não | PK, CHECK em PANTERA, ESSENCIAL, EQUIPE, CLINICA | Plano |
| `valor_mensal` | `numeric(10, 2)` | não | CHECK > 0 |  |
| `atualizado_por_id` | `uuid` | sim |  | Administrador que mudou |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() |  |

### DER-05

#### `categoria_despesa`

Classe de origem: `CategoriaDespesa`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `nome` | `varchar(255)` | não | UNIQUE |  |
| `descricao` | `text` | sim |  |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `despesa`

Classe de origem: `Despesa`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `descricao` | `text` | não |  |  |
| `valor` | `numeric(12, 2)` | não |  |  |
| `data` | `date` | não |  |  |
| `comprovante_url` | `varchar(2048)` | sim |  |  |
| `pet_id` | `uuid` | não | FK → pet.id |  |
| `categoria_id` | `uuid` | não | FK → categoria_despesa.id | RN10 |
| `pagamento_id` | `uuid` | sim | FK → pagamento.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `pagamento`

Classe de origem: `Pagamento`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `codigo_transacao` | `varchar(255)` | não | UNIQUE |  |
| `valor` | `numeric(12, 2)` | não |  |  |
| `data_hora` | `timestamptz` | não |  |  |
| `metodo` | `metodo_pagamento` | não |  |  |
| `status` | `status_pagamento` | não |  |  |
| `data_confirmacao` | `timestamptz` | sim |  |  |
| `pagador_id` | `uuid` | sim | FK → tutor.id | Sem pagador quando o cliente não tem conta e pagou no local |
| `recebedor_id` | `uuid` | sim | FK → empresa_enterprise.id |  |
| `agendamento_id` | `uuid` | sim | FK → agendamento.id | Uma cobrança só (RC-27) |
| `assinatura_id` | `uuid` | sim | FK → assinatura.id | Uma cobrança só (RC-27) |
| `pedido_id` | `uuid` | sim | FK → pedido.id | Uma cobrança só (RC-27) |
| `pacote_id` | `uuid` | sim | FK → pacote_diarias.id | Uma cobrança só (RC-27) |
| `assinatura_cliente_id` | `uuid` | sim | FK → assinatura_cliente.id | Mensalidade do plano (uma cobrança só, RC-27) |
| `no_local` | `boolean` | não | DEFAULT false | Recebido no local pela equipe (RN53) |
| `registrado_por_id` | `uuid` | sim | FK → usuario.id | Quem marcou o recebimento no local |
| `comprovante_url` | `varchar(2048)` | sim |  | Chave do comprovante (foto ou PDF) |
| `justificativa` | `varchar(500)` | sim |  | Por que não há comprovante |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `solicitacao_reembolso`

Classe de origem: `SolicitacaoReembolso`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `motivo` | `text` | não |  |  |
| `valor` | `numeric(12, 2)` | não |  |  |
| `data_solicitacao` | `timestamptz` | não |  |  |
| `status` | `status_reembolso` | não |  |  |
| `data_analise` | `timestamptz` | sim |  |  |
| `resposta` | `varchar(500)` | sim |  | Resposta da empresa ao tutor; obrigatória ao negar (a API confere) |
| `analisado_por_id` | `uuid` | sim | FK → usuario.id, ON DELETE SET NULL | Quem aprovou ou negou |
| `pagamento_id` | `uuid` | não | FK → pagamento.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `assinatura`

Classe de origem: `Assinatura`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `plano` | `tipo_plano` | não |  |  |
| `data_inicio` | `date` | não |  |  |
| `data_fim` | `date` | sim |  |  |
| `status` | `status_assinatura` | não |  |  |
| `gateway_id` | `varchar(255)` | sim | UNIQUE | Renovação automática no cartão (assinatura recorrente do Mercado Pago) |
| `tutor_id` | `uuid` | não | FK → tutor.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `conversa`

Classe de origem: `Conversa`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `tipo` | `tipo_conversa` | não |  |  |
| `data_inicio` | `timestamptz` | não |  |  |
| `status` | `status_conversa` | não |  |  |
| `tutor_id` | `uuid` | não | FK → tutor.id |  |
| `empresa_id` | `uuid` | sim | FK → empresa_enterprise.id | nulo = assistente virtual |
| `pet_id` | `uuid` | sim | FK → pet.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `mensagem`

Classe de origem: `Mensagem`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `conteudo` | `text` | não |  |  |
| `data_hora_envio` | `timestamptz` | não |  |  |
| `lida` | `boolean` | não |  |  |
| `anexo_url` | `varchar(2048)` | sim |  |  |
| `conversa_id` | `uuid` | não | FK → conversa.id |  |
| `remetente_id` | `uuid` | sim | FK → usuario.id | nulo = assistente virtual |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `termo_uso`

Classe de origem: `TermoUso`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `tipo` | `tipo_termo` | não |  | Termos de uso do app, termos da Enterprise, política de privacidade, consentimento do cliente ou marketing |
| `versao` | `varchar(255)` | não |  |  |
| `titulo` | `varchar(255)` | não |  |  |
| `conteudo` | `text` | não |  |  |
| `data_vigencia` | `date` | não |  |  |
| `obrigatorio` | `boolean` | não |  |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `consentimento`

Classe de origem: `Consentimento`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `aceito` | `boolean` | não |  |  |
| `data_aceite` | `timestamptz` | não |  |  |
| `data_revogacao` | `timestamptz` | sim |  |  |
| `ip_origem` | `varchar(255)` | sim |  | Obrigatório, salvo na assinatura presencial |
| `meio_coleta` | `meio_coleta` | não |  | Aceite no app, assinatura presencial ou link digital |
| `evidencia_url` | `varchar(2048)` | sim |  | Cópia digitalizada do termo assinado; obrigatória na assinatura presencial |
| `token_link` | `varchar(255)` | sim | UNIQUE | Token do link de aceite e de revogação enviado ao cliente sem conta |
| `usuario_id` | `uuid` | sim | FK → usuario.id | Titular com conta; exclusivo com cliente_id |
| `cliente_id` | `uuid` | sim | FK → cliente.id | Cliente da empresa; exclusivo com usuario_id |
| `registrado_por_id` | `uuid` | sim | FK → funcionario_enterprise.id | Funcionário que registrou o consentimento presencial |
| `termo_id` | `uuid` | não | FK → termo_uso.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `solicitacao_privacidade`

Classe de origem: `SolicitacaoPrivacidade`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `tipo` | `tipo_solicitacao_privacidade` | não |  |  |
| `data_solicitacao` | `timestamptz` | não |  |  |
| `status` | `status_solicitacao_privacidade` | não |  |  |
| `data_conclusao` | `timestamptz` | sim |  |  |
| `usuario_id` | `uuid` | não | FK → usuario.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `assinatura_empresa`

Classe de origem: `AssinaturaEmpresa`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `empresa_id` | `uuid` | não | FK → empresa_enterprise.id, UNIQUE |  |
| `plano` | `plano_empresa` | não |  |  |
| `status` | `status_assinatura_empresa` | não |  |  |
| `teste_ate` | `timestamptz` | não |  |  |
| `periodo_ate` | `timestamptz` | sim |  |  |
| `gateway_id` | `varchar(255)` | sim | UNIQUE | Assinatura recorrente no gateway (preapproval do Mercado Pago). |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `conta_recebimento`

Classe de origem: `ContaRecebimento`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `empresa_id` | `uuid` | não | FK → empresa_enterprise.id, UNIQUE |  |
| `conta_gateway_id` | `varchar(64)` | não |  |  |
| `token_cifrado` | `bytea` | não |  |  |
| `renovacao_cifrada` | `bytea` | sim |  |  |
| `expira_em` | `timestamptz` | não |  |  |
| `conectada_em` | `timestamptz` | não | DEFAULT now() |  |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

### DER-06

#### `log_auditoria`

Classe de origem: `LogAuditoria`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `data_hora` | `timestamptz` | não |  |  |
| `acao` | `varchar(255)` | não |  |  |
| `entidade` | `varchar(255)` | não |  |  |
| `entidade_id` | `varchar(255)` | não |  |  |
| `detalhes` | `text` | sim |  |  |
| `nivel` | `nivel_log` | não |  |  |
| `ip_origem` | `varchar(255)` | sim |  |  |
| `autor_id` | `uuid` | sim | FK → usuario.id |  |
| `empresa_id` | `uuid` | sim |  | Empresa de quem fez a ação (conta da empresa ou funcionário), para a atividade da equipe. |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `chamado_suporte`

Classe de origem: `ChamadoSuporte`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `protocolo` | `varchar(255)` | não | UNIQUE |  |
| `titulo` | `varchar(255)` | não |  |  |
| `descricao` | `text` | não |  |  |
| `status` | `status_chamado` | não |  |  |
| `data_abertura` | `timestamptz` | não |  |  |
| `data_fechamento` | `timestamptz` | sim |  |  |
| `solicitante_id` | `uuid` | não | FK → usuario.id |  |
| `atendente_id` | `uuid` | sim | FK → administrador.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `intervencao_suporte`

Classe de origem: `IntervencaoSuporte`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `data_hora` | `timestamptz` | não |  |  |
| `descricao` | `text` | não |  |  |
| `acao_executada` | `varchar(255)` | não |  |  |
| `chamado_id` | `uuid` | não | FK → chamado_suporte.id |  |
| `executada_por_id` | `uuid` | não | FK → administrador.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `integracao`

Classe de origem: `Integracao`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `nome` | `varchar(255)` | não |  |  |
| `tipo` | `tipo_integracao` | não |  |  |
| `endpoint_url` | `varchar(2048)` | não |  |  |
| `credenciais_cifradas` | `varchar(255)` | não |  |  |
| `parametros` | `text` | sim |  |  |
| `ativa` | `boolean` | não |  |  |
| `configurada_por_id` | `uuid` | não | FK → administrador.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `webhook`

Classe de origem: `Webhook`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `url` | `varchar(2048)` | não |  |  |
| `eventos` | `varchar(255)[]` | não |  |  |
| `segredo_assinatura` | `varchar(255)` | não |  |  |
| `metodo_autenticacao` | `varchar(255)` | não |  |  |
| `ativo` | `boolean` | não |  |  |
| `configurado_por_id` | `uuid` | não | FK → administrador.id |  |
| `integracao_id` | `uuid` | sim | FK → integracao.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `relatorio`

Classe de origem: `Relatorio`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `tipo` | `tipo_relatorio` | não |  |  |
| `periodo_inicio` | `date` | não |  |  |
| `periodo_fim` | `date` | não |  |  |
| `filtros` | `text` | sim |  |  |
| `formato` | `formato_relatorio` | não |  |  |
| `gerado_em` | `timestamptz` | não |  |  |
| `gerado_por_id` | `uuid` | não | FK → usuario.id |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `atualizado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de alteração |

#### `demonstracao`

Classe de origem: `Demonstracao`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `empresa_id` | `uuid` | não | FK → empresa_enterprise.id, UNIQUE |  |
| `tutor_id` | `uuid` | não | FK → tutor.id |  |
| `codigo_tutor` | `char(64)` | não | UNIQUE |  |
| `ip_origem` | `varchar(255)` | sim |  |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
| `expira_em` | `timestamptz` | não |  |  |
| `encerrada` | `boolean` | não | DEFAULT false |  |

#### `contestacao_cnpj`

Classe de origem: `ContestacaoCnpj`.

| Coluna | Tipo | Nulo | Restrição | Observação |
|---|---|---|---|---|
| `id` | `uuid` | não | PK, DEFAULT gen_random_uuid() | Identificador |
| `cnpj` | `char(14)` | não |  |  |
| `nome` | `varchar(255)` | não |  |  |
| `email` | `varchar(255)` | não |  |  |
| `telefone` | `varchar(20)` | sim |  |  |
| `mensagem` | `varchar(2000)` | não |  |  |
| `resolvida_em` | `timestamptz` | sim |  |  |
| `criado_em` | `timestamptz` | não | DEFAULT now() | Auditoria de criação |
