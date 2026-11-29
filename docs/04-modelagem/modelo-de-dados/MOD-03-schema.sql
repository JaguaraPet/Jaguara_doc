-- MOD-03 · Script físico do banco do Jaguara (PostgreSQL 16).
-- Reúne as migrações da API (backend/prisma/migrations) na ordem em que rodam.

-- ===== 20261115120000_inicial =====
-- Migração inicial: modelo físico do MOD-03 (PostgreSQL 16), copiado de
-- Jaguara_doc/docs/04-modelagem/modelo-de-dados/MOD-03-schema.sql.
-- Inclui as restrições que o Prisma não expressa no schema: CHECK e EXCLUDE (MOD-03, seção 6).

-- Jaguara · MOD-03 Modelo físico (PostgreSQL 16)
-- Gerado a partir do MOD-01. Restrições de negócio adicionais: ver MOD-03, seção 6.

CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TYPE canal_notificacao AS ENUM ('PUSH', 'EMAIL', 'SMS');
CREATE TYPE categoria_servico AS ENUM ('CONSULTA', 'EXAME', 'CIRURGIA', 'VACINACAO', 'BANHO_TOSA', 'HOSPEDAGEM', 'PET_SITTER', 'CRECHE', 'OUTRO');
CREATE TYPE dia_semana AS ENUM ('SEGUNDA', 'TERCA', 'QUARTA', 'QUINTA', 'SEXTA', 'SABADO', 'DOMINGO');
CREATE TYPE escopo_acesso AS ENUM ('PERFIL_BASICO', 'VACINAS', 'EXAMES', 'MEDICAMENTOS', 'ALERGIAS', 'DOCUMENTOS', 'LINHA_DO_TEMPO', 'EDICAO_CLINICA');
CREATE TYPE escopo_perfil AS ENUM ('GLOBAL', 'EMPRESA');
CREATE TYPE formato_relatorio AS ENUM ('TELA', 'PDF');
CREATE TYPE gravidade AS ENUM ('LEVE', 'MODERADA', 'GRAVE');
CREATE TYPE meio_coleta AS ENUM ('ACEITE_NO_APP', 'ASSINATURA_PRESENCIAL', 'LINK_DIGITAL');
CREATE TYPE metodo_pagamento AS ENUM ('CARTAO_CREDITO', 'CARTAO_DEBITO', 'PIX', 'BOLETO');
CREATE TYPE nivel_log AS ENUM ('INFO', 'ALERTA', 'CRITICO');
CREATE TYPE origem_evento AS ENUM ('MANUAL', 'AGENDAMENTO');
CREATE TYPE provedor_identidade AS ENUM ('GOOGLE', 'APPLE');
CREATE TYPE sexo AS ENUM ('MACHO', 'FEMEA');
CREATE TYPE status_agendamento AS ENUM ('AGENDADO', 'CANCELADO', 'REALIZADO', 'NAO_COMPARECEU');
CREATE TYPE status_assinatura AS ENUM ('ATIVA', 'CANCELADA', 'EXPIRADA');
CREATE TYPE status_atendimento AS ENUM ('EM_ANDAMENTO', 'FINALIZADO');
CREATE TYPE status_chamado AS ENUM ('ABERTO', 'EM_ANALISE', 'AGUARDANDO_INFORMACAO', 'RESOLVIDO', 'FECHADO');
CREATE TYPE status_compartilhamento AS ENUM ('ATIVO', 'REVOGADO', 'EXPIRADO');
CREATE TYPE status_conta AS ENUM ('PENDENTE_CONFIRMACAO', 'ATIVA', 'BLOQUEADA', 'SUSPENSA', 'INATIVA');
CREATE TYPE status_conversa AS ENUM ('ABERTA', 'ENCERRADA');
CREATE TYPE status_notificacao AS ENUM ('AGENDADA', 'ENVIADA', 'FALHOU', 'CANCELADA');
CREATE TYPE status_pagamento AS ENUM ('PENDENTE', 'ACEITO', 'CANCELADO', 'RECUSADO');
CREATE TYPE status_pet AS ENUM ('ATIVO', 'ARQUIVADO', 'FALECIDO');
CREATE TYPE status_reembolso AS ENUM ('EM_ANALISE', 'APROVADO', 'NEGADO');
CREATE TYPE status_solicitacao AS ENUM ('PENDENTE', 'ACEITA', 'RECUSADA', 'CANCELADA', 'CONCLUIDA', 'ENCERRADA');
CREATE TYPE status_solicitacao_privacidade AS ENUM ('ABERTA', 'EM_PROCESSAMENTO', 'CONCLUIDA', 'NEGADA');
CREATE TYPE status_tratamento AS ENUM ('ATIVO', 'FINALIZADO', 'SUSPENSO');
CREATE TYPE tipo_alergia_restricao AS ENUM ('ALERGIA', 'RESTRICAO_ALIMENTAR', 'RESTRICAO_MEDICAMENTOSA', 'OUTRA');
CREATE TYPE tipo_conversa AS ENUM ('EMPRESA', 'ASSISTENTE_VIRTUAL');
CREATE TYPE tipo_documento AS ENUM ('RG_ANIMAL', 'CARTEIRA_VACINACAO', 'ATESTADO', 'RECEITA', 'LAUDO', 'PEDIGREE', 'OUTRO');
CREATE TYPE tipo_empresa AS ENUM ('CLINICA_VETERINARIA', 'PET_SHOP', 'HOTEL_PET', 'CRECHE', 'CASA_DE_CUIDADO');
CREATE TYPE tipo_evento AS ENUM ('CONSULTA', 'VACINA', 'MEDICAMENTO', 'EXAME', 'CIRURGIA', 'BANHO_TOSA', 'HOSPEDAGEM', 'COMPROMISSO', 'OUTRO');
CREATE TYPE tipo_integracao AS ENUM ('CALENDARIO', 'PAGAMENTO', 'PLATAFORMA_VETERINARIA', 'NOTIFICACAO', 'OUTRA');
CREATE TYPE tipo_item_memorial AS ENUM ('FOTO', 'TEXTO', 'HOMENAGEM');
CREATE TYPE tipo_plano AS ENUM ('GRATUITO', 'PANTERA');
CREATE TYPE tipo_recurso AS ENUM ('SALA', 'EQUIPAMENTO', 'BAIA', 'VEICULO', 'OUTRO');
CREATE TYPE tipo_relatorio AS ENUM ('DESPESAS', 'OPERACIONAL', 'GERENCIAL');
CREATE TYPE tipo_responsavel AS ENUM ('PRINCIPAL', 'ADICIONAL');
CREATE TYPE tipo_solicitacao_privacidade AS ENUM ('EXPORTACAO_DADOS', 'EXCLUSAO_DADOS', 'CORRECAO_DADOS');
CREATE TYPE tipo_termo AS ENUM ('TERMOS_USO_APP', 'TERMOS_ENTERPRISE', 'POLITICA_PRIVACIDADE', 'CONSENTIMENTO_CLIENTE', 'COMUNICACAO_MARKETING');
CREATE TYPE tipo_token AS ENUM ('CONFIRMACAO_EMAIL', 'RECUPERACAO_SENHA');

CREATE TABLE perfil_acesso (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  nome varchar(255) NOT NULL,
  descricao text,
  escopo escopo_perfil NOT NULL,
  empresa_id uuid,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE usuario (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  email varchar(255) NOT NULL UNIQUE,
  senha_hash varchar(255),
  telefone varchar(255),
  status status_conta NOT NULL,
  email_confirmado boolean NOT NULL,
  tentativas_login_falhas integer NOT NULL,
  bloqueado_ate timestamptz,
  data_cadastro timestamptz NOT NULL,
  perfil_id uuid NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE tutor (
  id uuid PRIMARY KEY,
  nome varchar(255) NOT NULL,
  cpf_cifrado bytea NOT NULL,
  cpf_hash char(64) NOT NULL UNIQUE,
  data_nascimento date,
  endereco_cep varchar(10),
  endereco_logradouro varchar(120),
  endereco_numero varchar(10),
  endereco_complemento varchar(120),
  endereco_bairro varchar(120),
  endereco_cidade varchar(120),
  endereco_uf char(2),
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE administrador (
  id uuid PRIMARY KEY,
  nome varchar(255) NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE empresa_enterprise (
  id uuid PRIMARY KEY,
  cnpj char(14) NOT NULL UNIQUE,
  razao_social varchar(255) NOT NULL,
  nome_fantasia varchar(255) NOT NULL,
  tipo tipo_empresa NOT NULL,
  endereco_cep varchar(10) NOT NULL,
  endereco_logradouro varchar(120) NOT NULL,
  endereco_numero varchar(10) NOT NULL,
  endereco_complemento varchar(120),
  endereco_bairro varchar(120) NOT NULL,
  endereco_cidade varchar(120) NOT NULL,
  endereco_uf char(2) NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE funcionario_enterprise (
  id uuid PRIMARY KEY,
  nome varchar(255) NOT NULL,
  cpf_cifrado bytea NOT NULL,
  cpf_hash char(64) NOT NULL UNIQUE,
  cargo varchar(255),
  ativo boolean NOT NULL,
  empresa_id uuid NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE sessao (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  token varchar(255) NOT NULL UNIQUE,
  inicio timestamptz NOT NULL,
  ultima_atividade timestamptz NOT NULL,
  dispositivo varchar(255),
  usuario_id uuid NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE identidade_externa (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  provedor provedor_identidade NOT NULL,
  id_externo varchar(255) NOT NULL,
  email_provedor varchar(255),
  data_vinculo timestamptz NOT NULL,
  usuario_id uuid NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE token_acesso (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  token varchar(255) NOT NULL UNIQUE,
  tipo tipo_token NOT NULL,
  criado_em timestamptz NOT NULL,
  expira_em timestamptz NOT NULL,
  utilizado boolean NOT NULL,
  usuario_id uuid NOT NULL,
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE historico_senha (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  senha_hash varchar(255) NOT NULL,
  criada_em timestamptz NOT NULL,
  usuario_id uuid NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE permissao (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  codigo varchar(255) NOT NULL UNIQUE,
  descricao text NOT NULL,
  modulo varchar(255) NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE especie (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  nome varchar(255) NOT NULL UNIQUE,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE raca (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  nome varchar(255) NOT NULL,
  especie_id uuid NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE pet (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  nome varchar(255) NOT NULL,
  data_nascimento date,
  sexo sexo NOT NULL,
  peso_kg numeric(10,2),
  cor varchar(255),
  microchip varchar(255) UNIQUE,
  castrado boolean NOT NULL,
  foto_url varchar(2048),
  status status_pet NOT NULL,
  data_falecimento date,
  raca_id uuid NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE responsavel_pet (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tipo tipo_responsavel NOT NULL,
  data_vinculo timestamptz NOT NULL,
  ativo boolean NOT NULL,
  pet_id uuid NOT NULL,
  tutor_id uuid NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE compartilhamento_pet (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  destinatario_email varchar(255),
  escopos escopo_acesso[] NOT NULL,
  token varchar(255) NOT NULL UNIQUE,
  data_concessao timestamptz NOT NULL,
  data_expiracao timestamptz,
  status status_compartilhamento NOT NULL,
  pet_id uuid NOT NULL,
  empresa_id uuid,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE memorial (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  mensagem text NOT NULL,
  data_criacao timestamptz NOT NULL,
  publico boolean NOT NULL,
  pet_id uuid NOT NULL UNIQUE,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE item_memorial (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tipo tipo_item_memorial NOT NULL,
  conteudo text,
  arquivo_url varchar(2048),
  data_registro timestamptz NOT NULL,
  memorial_id uuid NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE documento_pet (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  titulo varchar(255) NOT NULL,
  tipo tipo_documento NOT NULL,
  arquivo_url varchar(2048) NOT NULL,
  data_emissao date,
  data_validade date,
  data_upload timestamptz NOT NULL,
  pet_id uuid NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE alergia_restricao (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tipo tipo_alergia_restricao NOT NULL,
  descricao text NOT NULL,
  gravidade gravidade NOT NULL,
  data_identificacao date,
  observacoes text,
  pet_id uuid NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE registro_clinico (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  data_registro timestamptz NOT NULL,
  observacoes text,
  valido boolean NOT NULL,
  pet_id uuid NOT NULL,
  registrado_por_id uuid NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE vacinacao (
  id uuid PRIMARY KEY,
  nome_vacina varchar(255) NOT NULL,
  fabricante varchar(255),
  lote varchar(255),
  data_aplicacao date NOT NULL,
  data_proxima_dose date,
  responsavel_aplicacao varchar(255) NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE exame (
  id uuid PRIMARY KEY,
  tipo_exame varchar(255) NOT NULL,
  data_realizacao date NOT NULL,
  laboratorio varchar(255),
  resultado text,
  arquivo_resultado_url varchar(2048),
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE tratamento_medicamentoso (
  id uuid PRIMARY KEY,
  medicamento varchar(255) NOT NULL,
  dosagem varchar(255) NOT NULL,
  via_administracao varchar(255) NOT NULL,
  intervalo_horas integer NOT NULL,
  data_inicio date NOT NULL,
  data_fim date,
  status status_tratamento NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE evento_calendario (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  titulo varchar(255) NOT NULL,
  descricao text,
  tipo tipo_evento NOT NULL,
  data_hora_inicio timestamptz NOT NULL,
  data_hora_fim timestamptz,
  local varchar(255),
  origem origem_evento NOT NULL,
  pet_id uuid NOT NULL,
  criado_por_id uuid NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE plano_alimentar (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  alimento varchar(255) NOT NULL,
  meta_diaria_gramas numeric(10,2) NOT NULL,
  limite_diario_gramas numeric(10,2),
  refeicoes_por_dia integer NOT NULL,
  data_inicio date NOT NULL,
  ativo boolean NOT NULL,
  pet_id uuid NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE registro_alimentacao (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  data_hora timestamptz NOT NULL,
  alimento varchar(255) NOT NULL,
  quantidade_gramas numeric(10,2) NOT NULL,
  observacao text,
  pet_id uuid NOT NULL,
  plano_id uuid,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE notificacao (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  titulo varchar(255) NOT NULL,
  mensagem text NOT NULL,
  canal canal_notificacao NOT NULL,
  data_programada timestamptz NOT NULL,
  data_envio timestamptz,
  status status_notificacao NOT NULL,
  tentativas integer NOT NULL,
  destinatario_id uuid NOT NULL,
  origem_tipo varchar(40) NOT NULL,
  origem_id uuid NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE configuracao_notificacao (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tipo_evento tipo_evento NOT NULL,
  canal canal_notificacao NOT NULL,
  antecedencia_minutos integer NOT NULL,
  ativa boolean NOT NULL,
  usuario_id uuid NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE cliente (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  codigo varchar(255) NOT NULL,
  nome varchar(255) NOT NULL,
  cpf_cifrado bytea,
  cpf_hash char(64),
  telefone varchar(20),
  email varchar(255),
  data_vinculo date NOT NULL,
  observacoes text,
  ativo boolean NOT NULL,
  empresa_id uuid NOT NULL,
  tutor_id uuid,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE cliente_pet (
  cliente_id uuid NOT NULL,
  pet_id uuid NOT NULL,
  PRIMARY KEY (cliente_id, pet_id)
);
CREATE TABLE servico (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  nome varchar(255) NOT NULL,
  descricao text NOT NULL,
  categoria categoria_servico NOT NULL,
  preco numeric(12,2) NOT NULL,
  duracao_minutos integer NOT NULL,
  ativo boolean NOT NULL,
  empresa_id uuid NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE recurso (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  nome varchar(255) NOT NULL,
  tipo tipo_recurso NOT NULL,
  ativo boolean NOT NULL,
  empresa_id uuid NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE horario_atuacao (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  dia_semana dia_semana NOT NULL,
  hora_inicio time NOT NULL,
  hora_fim time NOT NULL,
  funcionario_id uuid,
  recurso_id uuid,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE solicitacao_servico (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  data_solicitacao timestamptz NOT NULL,
  data_hora_desejada timestamptz NOT NULL,
  status status_solicitacao NOT NULL,
  motivo_recusa text,
  observacoes text,
  tutor_id uuid NOT NULL,
  pet_id uuid NOT NULL,
  servico_id uuid NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE historico_solicitacao (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  data_hora timestamptz NOT NULL,
  status_anterior status_solicitacao,
  status_novo status_solicitacao NOT NULL,
  descricao text,
  solicitacao_id uuid NOT NULL,
  autor_id uuid NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE agendamento (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  data_hora_inicio timestamptz NOT NULL,
  data_hora_fim timestamptz NOT NULL,
  preco_contratado numeric(12,2) NOT NULL,
  status status_agendamento NOT NULL,
  criado_em timestamptz NOT NULL,
  solicitacao_id uuid UNIQUE,
  servico_id uuid NOT NULL,
  pet_id uuid NOT NULL,
  profissional_id uuid,
  recurso_id uuid,
  evento_id uuid,
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE atendimento (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  data_hora_inicio timestamptz NOT NULL,
  data_hora_fim timestamptz,
  procedimentos_realizados text NOT NULL,
  observacoes_clinicas text,
  status status_atendimento NOT NULL,
  finalizado_em timestamptz,
  agendamento_id uuid UNIQUE,
  pet_id uuid NOT NULL,
  registrado_por_id uuid NOT NULL,
  profissional_id uuid,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE item_atendimento (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  quantidade integer NOT NULL,
  valor_unitario numeric(12,2) NOT NULL,
  observacao text,
  atendimento_id uuid NOT NULL,
  servico_id uuid NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE categoria_despesa (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  nome varchar(255) NOT NULL UNIQUE,
  descricao text,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE despesa (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  descricao text NOT NULL,
  valor numeric(12,2) NOT NULL,
  data date NOT NULL,
  comprovante_url varchar(2048),
  pet_id uuid NOT NULL,
  categoria_id uuid NOT NULL,
  pagamento_id uuid,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE pagamento (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  codigo_transacao varchar(255) NOT NULL UNIQUE,
  valor numeric(12,2) NOT NULL,
  data_hora timestamptz NOT NULL,
  metodo metodo_pagamento NOT NULL,
  status status_pagamento NOT NULL,
  data_confirmacao timestamptz,
  nota_fiscal_url varchar(2048),
  pagador_id uuid NOT NULL,
  recebedor_id uuid,
  agendamento_id uuid,
  assinatura_id uuid,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE solicitacao_reembolso (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  motivo text NOT NULL,
  valor numeric(12,2) NOT NULL,
  data_solicitacao timestamptz NOT NULL,
  status status_reembolso NOT NULL,
  data_analise timestamptz,
  pagamento_id uuid NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE assinatura (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  plano tipo_plano NOT NULL,
  data_inicio date NOT NULL,
  data_fim date,
  status status_assinatura NOT NULL,
  tutor_id uuid NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE conversa (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tipo tipo_conversa NOT NULL,
  data_inicio timestamptz NOT NULL,
  status status_conversa NOT NULL,
  tutor_id uuid NOT NULL,
  empresa_id uuid,
  pet_id uuid,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE mensagem (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  conteudo text NOT NULL,
  data_hora_envio timestamptz NOT NULL,
  lida boolean NOT NULL,
  anexo_url varchar(2048),
  conversa_id uuid NOT NULL,
  remetente_id uuid,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE termo_uso (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tipo tipo_termo NOT NULL,
  versao varchar(255) NOT NULL,
  titulo varchar(255) NOT NULL,
  conteudo text NOT NULL,
  data_vigencia date NOT NULL,
  obrigatorio boolean NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE consentimento (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  aceito boolean NOT NULL,
  data_aceite timestamptz NOT NULL,
  data_revogacao timestamptz,
  ip_origem varchar(255),
  meio_coleta meio_coleta NOT NULL,
  evidencia_url varchar(2048),
  token_link varchar(255) UNIQUE,
  usuario_id uuid,
  cliente_id uuid,
  registrado_por_id uuid,
  termo_id uuid NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE solicitacao_privacidade (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tipo tipo_solicitacao_privacidade NOT NULL,
  data_solicitacao timestamptz NOT NULL,
  status status_solicitacao_privacidade NOT NULL,
  data_conclusao timestamptz,
  usuario_id uuid NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE log_auditoria (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  data_hora timestamptz NOT NULL,
  acao varchar(255) NOT NULL,
  entidade varchar(255) NOT NULL,
  entidade_id varchar(255) NOT NULL,
  detalhes text,
  nivel nivel_log NOT NULL,
  ip_origem varchar(255),
  autor_id uuid,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE chamado_suporte (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  protocolo varchar(255) NOT NULL UNIQUE,
  titulo varchar(255) NOT NULL,
  descricao text NOT NULL,
  status status_chamado NOT NULL,
  data_abertura timestamptz NOT NULL,
  data_fechamento timestamptz,
  solicitante_id uuid NOT NULL,
  atendente_id uuid,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE intervencao_suporte (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  data_hora timestamptz NOT NULL,
  descricao text NOT NULL,
  acao_executada varchar(255) NOT NULL,
  chamado_id uuid NOT NULL,
  executada_por_id uuid NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE integracao (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  nome varchar(255) NOT NULL,
  tipo tipo_integracao NOT NULL,
  endpoint_url varchar(2048) NOT NULL,
  credenciais_cifradas varchar(255) NOT NULL,
  parametros text,
  ativa boolean NOT NULL,
  configurada_por_id uuid NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE webhook (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  url varchar(2048) NOT NULL,
  eventos varchar(255)[] NOT NULL,
  segredo_assinatura varchar(255) NOT NULL,
  metodo_autenticacao varchar(255) NOT NULL,
  ativo boolean NOT NULL,
  configurado_por_id uuid NOT NULL,
  integracao_id uuid,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);
CREATE TABLE relatorio (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  tipo tipo_relatorio NOT NULL,
  periodo_inicio date NOT NULL,
  periodo_fim date NOT NULL,
  filtros text,
  formato formato_relatorio NOT NULL,
  gerado_em timestamptz NOT NULL,
  gerado_por_id uuid NOT NULL,
  criado_em timestamptz NOT NULL DEFAULT now(),
  atualizado_em timestamptz NOT NULL DEFAULT now()
);

ALTER TABLE funcionario_enterprise ADD CONSTRAINT fk_funcionario_enterprise_empresa_id FOREIGN KEY (empresa_id) REFERENCES empresa_enterprise(id) ON DELETE RESTRICT;
ALTER TABLE sessao ADD CONSTRAINT fk_sessao_usuario_id FOREIGN KEY (usuario_id) REFERENCES usuario(id) ON DELETE RESTRICT;
ALTER TABLE identidade_externa ADD CONSTRAINT fk_identidade_externa_usuario_id FOREIGN KEY (usuario_id) REFERENCES usuario(id) ON DELETE CASCADE;
ALTER TABLE token_acesso ADD CONSTRAINT fk_token_acesso_usuario_id FOREIGN KEY (usuario_id) REFERENCES usuario(id) ON DELETE RESTRICT;
ALTER TABLE historico_senha ADD CONSTRAINT fk_historico_senha_usuario_id FOREIGN KEY (usuario_id) REFERENCES usuario(id) ON DELETE RESTRICT;
ALTER TABLE usuario ADD CONSTRAINT fk_usuario_perfil_id FOREIGN KEY (perfil_id) REFERENCES perfil_acesso(id) ON DELETE RESTRICT;
ALTER TABLE perfil_acesso ADD CONSTRAINT fk_perfil_acesso_empresa_id FOREIGN KEY (empresa_id) REFERENCES empresa_enterprise(id) ON DELETE RESTRICT;
ALTER TABLE raca ADD CONSTRAINT fk_raca_especie_id FOREIGN KEY (especie_id) REFERENCES especie(id) ON DELETE RESTRICT;
ALTER TABLE pet ADD CONSTRAINT fk_pet_raca_id FOREIGN KEY (raca_id) REFERENCES raca(id) ON DELETE RESTRICT;
ALTER TABLE responsavel_pet ADD CONSTRAINT fk_responsavel_pet_pet_id FOREIGN KEY (pet_id) REFERENCES pet(id) ON DELETE CASCADE;
ALTER TABLE responsavel_pet ADD CONSTRAINT fk_responsavel_pet_tutor_id FOREIGN KEY (tutor_id) REFERENCES tutor(id) ON DELETE RESTRICT;
ALTER TABLE compartilhamento_pet ADD CONSTRAINT fk_compartilhamento_pet_pet_id FOREIGN KEY (pet_id) REFERENCES pet(id) ON DELETE CASCADE;
ALTER TABLE compartilhamento_pet ADD CONSTRAINT fk_compartilhamento_pet_empresa_id FOREIGN KEY (empresa_id) REFERENCES empresa_enterprise(id) ON DELETE RESTRICT;
ALTER TABLE memorial ADD CONSTRAINT fk_memorial_pet_id FOREIGN KEY (pet_id) REFERENCES pet(id) ON DELETE CASCADE;
ALTER TABLE item_memorial ADD CONSTRAINT fk_item_memorial_memorial_id FOREIGN KEY (memorial_id) REFERENCES memorial(id) ON DELETE CASCADE;
ALTER TABLE documento_pet ADD CONSTRAINT fk_documento_pet_pet_id FOREIGN KEY (pet_id) REFERENCES pet(id) ON DELETE CASCADE;
ALTER TABLE alergia_restricao ADD CONSTRAINT fk_alergia_restricao_pet_id FOREIGN KEY (pet_id) REFERENCES pet(id) ON DELETE CASCADE;
ALTER TABLE registro_clinico ADD CONSTRAINT fk_registro_clinico_pet_id FOREIGN KEY (pet_id) REFERENCES pet(id) ON DELETE RESTRICT;
ALTER TABLE registro_clinico ADD CONSTRAINT fk_registro_clinico_registrado_por_id FOREIGN KEY (registrado_por_id) REFERENCES usuario(id) ON DELETE RESTRICT;
ALTER TABLE evento_calendario ADD CONSTRAINT fk_evento_calendario_pet_id FOREIGN KEY (pet_id) REFERENCES pet(id) ON DELETE CASCADE;
ALTER TABLE evento_calendario ADD CONSTRAINT fk_evento_calendario_criado_por_id FOREIGN KEY (criado_por_id) REFERENCES usuario(id) ON DELETE RESTRICT;
ALTER TABLE plano_alimentar ADD CONSTRAINT fk_plano_alimentar_pet_id FOREIGN KEY (pet_id) REFERENCES pet(id) ON DELETE CASCADE;
ALTER TABLE registro_alimentacao ADD CONSTRAINT fk_registro_alimentacao_pet_id FOREIGN KEY (pet_id) REFERENCES pet(id) ON DELETE CASCADE;
ALTER TABLE registro_alimentacao ADD CONSTRAINT fk_registro_alimentacao_plano_id FOREIGN KEY (plano_id) REFERENCES plano_alimentar(id) ON DELETE RESTRICT;
ALTER TABLE configuracao_notificacao ADD CONSTRAINT fk_configuracao_notificacao_usuario_id FOREIGN KEY (usuario_id) REFERENCES usuario(id) ON DELETE RESTRICT;
ALTER TABLE notificacao ADD CONSTRAINT fk_notificacao_destinatario_id FOREIGN KEY (destinatario_id) REFERENCES usuario(id) ON DELETE RESTRICT;
ALTER TABLE cliente ADD CONSTRAINT fk_cliente_empresa_id FOREIGN KEY (empresa_id) REFERENCES empresa_enterprise(id) ON DELETE RESTRICT;
ALTER TABLE cliente ADD CONSTRAINT fk_cliente_tutor_id FOREIGN KEY (tutor_id) REFERENCES tutor(id) ON DELETE RESTRICT;
ALTER TABLE cliente_pet ADD CONSTRAINT fk_cliente_pet_cliente_id FOREIGN KEY (cliente_id) REFERENCES cliente(id) ON DELETE CASCADE;
ALTER TABLE cliente_pet ADD CONSTRAINT fk_cliente_pet_pet_id FOREIGN KEY (pet_id) REFERENCES pet(id) ON DELETE RESTRICT;
ALTER TABLE servico ADD CONSTRAINT fk_servico_empresa_id FOREIGN KEY (empresa_id) REFERENCES empresa_enterprise(id) ON DELETE RESTRICT;
ALTER TABLE recurso ADD CONSTRAINT fk_recurso_empresa_id FOREIGN KEY (empresa_id) REFERENCES empresa_enterprise(id) ON DELETE RESTRICT;
ALTER TABLE horario_atuacao ADD CONSTRAINT fk_horario_atuacao_funcionario_id FOREIGN KEY (funcionario_id) REFERENCES funcionario_enterprise(id) ON DELETE RESTRICT;
ALTER TABLE horario_atuacao ADD CONSTRAINT fk_horario_atuacao_recurso_id FOREIGN KEY (recurso_id) REFERENCES recurso(id) ON DELETE RESTRICT;
ALTER TABLE solicitacao_servico ADD CONSTRAINT fk_solicitacao_servico_tutor_id FOREIGN KEY (tutor_id) REFERENCES tutor(id) ON DELETE RESTRICT;
ALTER TABLE solicitacao_servico ADD CONSTRAINT fk_solicitacao_servico_pet_id FOREIGN KEY (pet_id) REFERENCES pet(id) ON DELETE RESTRICT;
ALTER TABLE solicitacao_servico ADD CONSTRAINT fk_solicitacao_servico_servico_id FOREIGN KEY (servico_id) REFERENCES servico(id) ON DELETE RESTRICT;
ALTER TABLE historico_solicitacao ADD CONSTRAINT fk_historico_solicitacao_solicitacao_id FOREIGN KEY (solicitacao_id) REFERENCES solicitacao_servico(id) ON DELETE CASCADE;
ALTER TABLE historico_solicitacao ADD CONSTRAINT fk_historico_solicitacao_autor_id FOREIGN KEY (autor_id) REFERENCES usuario(id) ON DELETE RESTRICT;
ALTER TABLE agendamento ADD CONSTRAINT fk_agendamento_solicitacao_id FOREIGN KEY (solicitacao_id) REFERENCES solicitacao_servico(id) ON DELETE RESTRICT;
ALTER TABLE agendamento ADD CONSTRAINT fk_agendamento_servico_id FOREIGN KEY (servico_id) REFERENCES servico(id) ON DELETE RESTRICT;
ALTER TABLE agendamento ADD CONSTRAINT fk_agendamento_pet_id FOREIGN KEY (pet_id) REFERENCES pet(id) ON DELETE RESTRICT;
ALTER TABLE agendamento ADD CONSTRAINT fk_agendamento_profissional_id FOREIGN KEY (profissional_id) REFERENCES funcionario_enterprise(id) ON DELETE RESTRICT;
ALTER TABLE agendamento ADD CONSTRAINT fk_agendamento_recurso_id FOREIGN KEY (recurso_id) REFERENCES recurso(id) ON DELETE RESTRICT;
ALTER TABLE agendamento ADD CONSTRAINT fk_agendamento_evento_id FOREIGN KEY (evento_id) REFERENCES evento_calendario(id) ON DELETE RESTRICT;
ALTER TABLE atendimento ADD CONSTRAINT fk_atendimento_agendamento_id FOREIGN KEY (agendamento_id) REFERENCES agendamento(id) ON DELETE RESTRICT;
ALTER TABLE atendimento ADD CONSTRAINT fk_atendimento_pet_id FOREIGN KEY (pet_id) REFERENCES pet(id) ON DELETE RESTRICT;
ALTER TABLE atendimento ADD CONSTRAINT fk_atendimento_registrado_por_id FOREIGN KEY (registrado_por_id) REFERENCES usuario(id) ON DELETE RESTRICT;
ALTER TABLE atendimento ADD CONSTRAINT fk_atendimento_profissional_id FOREIGN KEY (profissional_id) REFERENCES funcionario_enterprise(id) ON DELETE RESTRICT;
ALTER TABLE item_atendimento ADD CONSTRAINT fk_item_atendimento_atendimento_id FOREIGN KEY (atendimento_id) REFERENCES atendimento(id) ON DELETE CASCADE;
ALTER TABLE item_atendimento ADD CONSTRAINT fk_item_atendimento_servico_id FOREIGN KEY (servico_id) REFERENCES servico(id) ON DELETE RESTRICT;
ALTER TABLE despesa ADD CONSTRAINT fk_despesa_pet_id FOREIGN KEY (pet_id) REFERENCES pet(id) ON DELETE RESTRICT;
ALTER TABLE despesa ADD CONSTRAINT fk_despesa_categoria_id FOREIGN KEY (categoria_id) REFERENCES categoria_despesa(id) ON DELETE RESTRICT;
ALTER TABLE despesa ADD CONSTRAINT fk_despesa_pagamento_id FOREIGN KEY (pagamento_id) REFERENCES pagamento(id) ON DELETE RESTRICT;
ALTER TABLE pagamento ADD CONSTRAINT fk_pagamento_pagador_id FOREIGN KEY (pagador_id) REFERENCES tutor(id) ON DELETE RESTRICT;
ALTER TABLE pagamento ADD CONSTRAINT fk_pagamento_recebedor_id FOREIGN KEY (recebedor_id) REFERENCES empresa_enterprise(id) ON DELETE RESTRICT;
ALTER TABLE pagamento ADD CONSTRAINT fk_pagamento_agendamento_id FOREIGN KEY (agendamento_id) REFERENCES agendamento(id) ON DELETE RESTRICT;
ALTER TABLE pagamento ADD CONSTRAINT fk_pagamento_assinatura_id FOREIGN KEY (assinatura_id) REFERENCES assinatura(id) ON DELETE RESTRICT;
ALTER TABLE solicitacao_reembolso ADD CONSTRAINT fk_solicitacao_reembolso_pagamento_id FOREIGN KEY (pagamento_id) REFERENCES pagamento(id) ON DELETE RESTRICT;
ALTER TABLE assinatura ADD CONSTRAINT fk_assinatura_tutor_id FOREIGN KEY (tutor_id) REFERENCES tutor(id) ON DELETE RESTRICT;
ALTER TABLE conversa ADD CONSTRAINT fk_conversa_tutor_id FOREIGN KEY (tutor_id) REFERENCES tutor(id) ON DELETE RESTRICT;
ALTER TABLE conversa ADD CONSTRAINT fk_conversa_empresa_id FOREIGN KEY (empresa_id) REFERENCES empresa_enterprise(id) ON DELETE RESTRICT;
ALTER TABLE conversa ADD CONSTRAINT fk_conversa_pet_id FOREIGN KEY (pet_id) REFERENCES pet(id) ON DELETE CASCADE;
ALTER TABLE mensagem ADD CONSTRAINT fk_mensagem_conversa_id FOREIGN KEY (conversa_id) REFERENCES conversa(id) ON DELETE CASCADE;
ALTER TABLE mensagem ADD CONSTRAINT fk_mensagem_remetente_id FOREIGN KEY (remetente_id) REFERENCES usuario(id) ON DELETE RESTRICT;
ALTER TABLE consentimento ADD CONSTRAINT fk_consentimento_usuario_id FOREIGN KEY (usuario_id) REFERENCES usuario(id) ON DELETE RESTRICT;
ALTER TABLE consentimento ADD CONSTRAINT fk_consentimento_termo_id FOREIGN KEY (termo_id) REFERENCES termo_uso(id) ON DELETE RESTRICT;
ALTER TABLE consentimento ADD CONSTRAINT fk_consentimento_cliente_id FOREIGN KEY (cliente_id) REFERENCES cliente(id) ON DELETE RESTRICT;
ALTER TABLE consentimento ADD CONSTRAINT fk_consentimento_registrado_por_id FOREIGN KEY (registrado_por_id) REFERENCES funcionario_enterprise(id) ON DELETE SET NULL;
ALTER TABLE solicitacao_privacidade ADD CONSTRAINT fk_solicitacao_privacidade_usuario_id FOREIGN KEY (usuario_id) REFERENCES usuario(id) ON DELETE RESTRICT;
ALTER TABLE log_auditoria ADD CONSTRAINT fk_log_auditoria_autor_id FOREIGN KEY (autor_id) REFERENCES usuario(id) ON DELETE RESTRICT;
ALTER TABLE chamado_suporte ADD CONSTRAINT fk_chamado_suporte_solicitante_id FOREIGN KEY (solicitante_id) REFERENCES usuario(id) ON DELETE RESTRICT;
ALTER TABLE chamado_suporte ADD CONSTRAINT fk_chamado_suporte_atendente_id FOREIGN KEY (atendente_id) REFERENCES administrador(id) ON DELETE RESTRICT;
ALTER TABLE intervencao_suporte ADD CONSTRAINT fk_intervencao_suporte_chamado_id FOREIGN KEY (chamado_id) REFERENCES chamado_suporte(id) ON DELETE CASCADE;
ALTER TABLE intervencao_suporte ADD CONSTRAINT fk_intervencao_suporte_executada_por_id FOREIGN KEY (executada_por_id) REFERENCES administrador(id) ON DELETE RESTRICT;
ALTER TABLE integracao ADD CONSTRAINT fk_integracao_configurada_por_id FOREIGN KEY (configurada_por_id) REFERENCES administrador(id) ON DELETE RESTRICT;
ALTER TABLE webhook ADD CONSTRAINT fk_webhook_configurado_por_id FOREIGN KEY (configurado_por_id) REFERENCES administrador(id) ON DELETE RESTRICT;
ALTER TABLE webhook ADD CONSTRAINT fk_webhook_integracao_id FOREIGN KEY (integracao_id) REFERENCES integracao(id) ON DELETE RESTRICT;
ALTER TABLE relatorio ADD CONSTRAINT fk_relatorio_gerado_por_id FOREIGN KEY (gerado_por_id) REFERENCES usuario(id) ON DELETE RESTRICT;
ALTER TABLE tutor ADD CONSTRAINT fk_tutor_heranca FOREIGN KEY (id) REFERENCES usuario(id) ON DELETE CASCADE;
ALTER TABLE administrador ADD CONSTRAINT fk_administrador_heranca FOREIGN KEY (id) REFERENCES usuario(id) ON DELETE CASCADE;
ALTER TABLE empresa_enterprise ADD CONSTRAINT fk_empresa_enterprise_heranca FOREIGN KEY (id) REFERENCES usuario(id) ON DELETE CASCADE;
ALTER TABLE funcionario_enterprise ADD CONSTRAINT fk_funcionario_enterprise_heranca FOREIGN KEY (id) REFERENCES usuario(id) ON DELETE CASCADE;
ALTER TABLE vacinacao ADD CONSTRAINT fk_vacinacao_heranca FOREIGN KEY (id) REFERENCES registro_clinico(id) ON DELETE CASCADE;
ALTER TABLE exame ADD CONSTRAINT fk_exame_heranca FOREIGN KEY (id) REFERENCES registro_clinico(id) ON DELETE CASCADE;
ALTER TABLE tratamento_medicamentoso ADD CONSTRAINT fk_tratamento_medicamentoso_heranca FOREIGN KEY (id) REFERENCES registro_clinico(id) ON DELETE CASCADE;
CREATE TABLE perfil_permissao (
  perfil_acesso_id uuid NOT NULL REFERENCES perfil_acesso(id) ON DELETE CASCADE,
  permissao_id uuid NOT NULL REFERENCES permissao(id) ON DELETE RESTRICT,
  PRIMARY KEY (perfil_acesso_id, permissao_id)
);

-- Restrições de negócio (MOD-01, seção 9)
ALTER TABLE responsavel_pet ADD CONSTRAINT uq_responsavel_pet UNIQUE (pet_id, tutor_id);
ALTER TABLE cliente ADD CONSTRAINT uq_cliente UNIQUE (empresa_id, tutor_id);
ALTER TABLE cliente ADD CONSTRAINT uq_cliente_cpf UNIQUE (empresa_id, cpf_hash);
ALTER TABLE termo_uso ADD CONSTRAINT uq_termo_uso_versao UNIQUE (tipo, versao);
ALTER TABLE identidade_externa ADD CONSTRAINT uq_identidade_externa UNIQUE (provedor, id_externo);  -- RC-32
ALTER TABLE consentimento ADD CONSTRAINT ck_consentimento_titular CHECK ((usuario_id IS NULL) <> (cliente_id IS NULL));  -- RC-31
ALTER TABLE consentimento ADD CONSTRAINT ck_consentimento_evidencia CHECK (meio_coleta <> 'ASSINATURA_PRESENCIAL' OR evidencia_url IS NOT NULL);  -- RC-31 / RN41
ALTER TABLE consentimento ADD CONSTRAINT ck_consentimento_ip CHECK (meio_coleta = 'ASSINATURA_PRESENCIAL' OR ip_origem IS NOT NULL);  -- RC-31
ALTER TABLE horario_atuacao ADD CONSTRAINT ck_horario_xor CHECK ((funcionario_id IS NULL) <> (recurso_id IS NULL));  -- RC-20
ALTER TABLE pagamento ADD CONSTRAINT ck_pagamento_xor CHECK ((agendamento_id IS NULL) <> (assinatura_id IS NULL));  -- RC-27
ALTER TABLE pagamento ADD CONSTRAINT ck_pagamento_aceito CHECK (status <> 'ACEITO' OR data_confirmacao IS NOT NULL);  -- RC-26 / RN39
ALTER TABLE pagamento ADD CONSTRAINT ck_pagamento_valor CHECK (valor > 0);
ALTER TABLE despesa ADD CONSTRAINT ck_despesa_valor CHECK (valor > 0);
ALTER TABLE agendamento ADD CONSTRAINT ck_agendamento_intervalo CHECK (data_hora_inicio < data_hora_fim);
ALTER TABLE webhook ADD CONSTRAINT ck_webhook_https CHECK (url LIKE 'https://%');  -- RC-29 / RN36
ALTER TABLE usuario ADD CONSTRAINT ck_usuario_ativo CHECK (status <> 'ATIVA' OR email_confirmado);  -- RC-01 / RN02
ALTER TABLE vacinacao ADD CONSTRAINT ck_vacinacao_responsavel CHECK (length(trim(responsavel_aplicacao)) > 0);  -- RN17

-- RC-19 / RN14 / RN29: sem sobreposição de agendamentos ativos para o mesmo pet, profissional ou recurso
CREATE EXTENSION IF NOT EXISTS btree_gist;
ALTER TABLE agendamento ADD CONSTRAINT ex_agendamento_pet EXCLUDE USING gist (pet_id WITH =, tstzrange(data_hora_inicio, data_hora_fim) WITH &&) WHERE (status = 'AGENDADO');
ALTER TABLE agendamento ADD CONSTRAINT ex_agendamento_profissional EXCLUDE USING gist (profissional_id WITH =, tstzrange(data_hora_inicio, data_hora_fim) WITH &&) WHERE (status = 'AGENDADO' AND profissional_id IS NOT NULL);
ALTER TABLE agendamento ADD CONSTRAINT ex_agendamento_recurso EXCLUDE USING gist (recurso_id WITH =, tstzrange(data_hora_inicio, data_hora_fim) WITH &&) WHERE (status = 'AGENDADO' AND recurso_id IS NOT NULL);

-- Índices para as consultas principais
CREATE INDEX ix_pet_raca ON pet (raca_id);
CREATE INDEX ix_registro_clinico_pet_data ON registro_clinico (pet_id, data_registro DESC);
CREATE INDEX ix_evento_pet_inicio ON evento_calendario (pet_id, data_hora_inicio);
CREATE INDEX ix_notificacao_pendente ON notificacao (data_programada) WHERE status = 'AGENDADA';
CREATE INDEX ix_solicitacao_servico_status ON solicitacao_servico (servico_id, status);
CREATE INDEX ix_agendamento_inicio ON agendamento (data_hora_inicio);
CREATE INDEX ix_pagamento_pagador ON pagamento (pagador_id, data_hora DESC);
CREATE INDEX ix_log_auditoria_data ON log_auditoria (data_hora DESC, nivel);
CREATE INDEX ix_mensagem_conversa ON mensagem (conversa_id, data_hora_envio);

-- ===== 20261121090000_assinatura_pendente =====
-- Assinatura PANTERA aguardando a confirmação do pagamento (JAG-192, RN39).
ALTER TYPE "status_assinatura" ADD VALUE 'PENDENTE' BEFORE 'ATIVA';

-- ===== 20261124090000_dispositivo_push =====
-- Aparelhos do usuário para notificações push pelo Expo (JAG-157, UC-31).
CREATE TABLE "dispositivo_push" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "token" VARCHAR(255) NOT NULL,
    "plataforma" VARCHAR(20) NOT NULL,
    "usuario_id" UUID NOT NULL,
    "criado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "atualizado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "dispositivo_push_pkey" PRIMARY KEY ("id")
);

CREATE UNIQUE INDEX "dispositivo_push_token_key" ON "dispositivo_push"("token");

CREATE INDEX "ix_dispositivo_push_usuario" ON "dispositivo_push"("usuario_id");

ALTER TABLE "dispositivo_push" ADD CONSTRAINT "fk_dispositivo_push_usuario_id" FOREIGN KEY ("usuario_id") REFERENCES "usuario"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- ===== 20261127090000_demonstracao =====
-- Clínica de demonstração por visitante (link enviado a veterinários e na homepage).
CREATE TABLE "demonstracao" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "empresa_id" UUID NOT NULL,
    "tutor_id" UUID NOT NULL,
    "codigo_tutor" CHAR(64) NOT NULL,
    "ip_origem" VARCHAR(255),
    "criado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "expira_em" TIMESTAMPTZ(6) NOT NULL,
    "encerrada" BOOLEAN NOT NULL DEFAULT false,

    CONSTRAINT "demonstracao_pkey" PRIMARY KEY ("id")
);

CREATE UNIQUE INDEX "demonstracao_empresa_id_key" ON "demonstracao"("empresa_id");
CREATE UNIQUE INDEX "demonstracao_codigo_tutor_key" ON "demonstracao"("codigo_tutor");
CREATE INDEX "ix_demonstracao_expira" ON "demonstracao"("expira_em");

ALTER TABLE "demonstracao" ADD CONSTRAINT "fk_demonstracao_empresa_id" FOREIGN KEY ("empresa_id") REFERENCES "empresa_enterprise"("id") ON DELETE CASCADE ON UPDATE NO ACTION;
ALTER TABLE "demonstracao" ADD CONSTRAINT "fk_demonstracao_tutor_id" FOREIGN KEY ("tutor_id") REFERENCES "tutor"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- ===== 20261127100000_confirmacao_agendamento =====
-- Confirmação de presença pelo tutor a partir do lembrete do agendamento.
ALTER TABLE "agendamento" ADD COLUMN "confirmado_em" TIMESTAMPTZ(6);
-- Remarcado pela empresa e esperando o aceite do tutor no app: o início anterior.
ALTER TABLE "agendamento" ADD COLUMN "remarcado_de" TIMESTAMPTZ(6);

-- ===== 20261127110000_perfil_publico_empresa =====
-- Perfil público editado pela empresa: vitrine no app e página /e/{slug}.
ALTER TABLE "empresa_enterprise"
    ADD COLUMN "slug" VARCHAR(80),
    ADD COLUMN "descricao" TEXT,
    ADD COLUMN "telefone_publico" VARCHAR(20),
    ADD COLUMN "whatsapp" VARCHAR(20),
    ADD COLUMN "instagram" VARCHAR(60),
    ADD COLUMN "horario_funcionamento" VARCHAR(255),
    ADD COLUMN "formas_pagamento" TEXT[] DEFAULT ARRAY[]::TEXT[],
    ADD COLUMN "politica_cancelamento" TEXT;

CREATE UNIQUE INDEX "empresa_enterprise_slug_key" ON "empresa_enterprise"("slug");

-- ===== 20261127120000_rotinas_e_doses =====
-- Criador de rotinas, rotina do dia e registro de doses dadas (quem fez o quê, para a família).
-- CreateEnum
CREATE TYPE "tipo_rotina" AS ENUM ('PASSEIO', 'BANHO', 'ANTIPULGAS', 'VERMIFUGO', 'ESCOVACAO', 'AREIA', 'ALIMENTACAO', 'OUTRO');

-- CreateEnum
CREATE TYPE "frequencia_rotina" AS ENUM ('DIARIA', 'SEMANAL', 'MENSAL', 'INTERVALO_DIAS');

-- CreateTable
CREATE TABLE "rotina" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "pet_id" UUID NOT NULL,
    "titulo" VARCHAR(120) NOT NULL,
    "tipo" "tipo_rotina" NOT NULL,
    "frequencia" "frequencia_rotina" NOT NULL,
    "intervalo_dias" INTEGER,
    "dias_semana" INTEGER[] DEFAULT ARRAY[]::INTEGER[],
    "horarios" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "data_inicio" DATE NOT NULL,
    "ativa" BOOLEAN NOT NULL DEFAULT true,
    "criado_por_id" UUID NOT NULL,
    "criado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "atualizado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "rotina_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "registro_rotina" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "rotina_id" UUID NOT NULL,
    "data" DATE NOT NULL,
    "horario" VARCHAR(5) NOT NULL DEFAULT '',
    "feito_por_id" UUID NOT NULL,
    "feito_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "registro_rotina_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "dose_registrada" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "tratamento_id" UUID NOT NULL,
    "prevista_para" TIMESTAMPTZ(6) NOT NULL,
    "feito_por_id" UUID NOT NULL,
    "feito_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "dose_registrada_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "ix_rotina_pet" ON "rotina"("pet_id", "ativa");

-- CreateIndex
CREATE UNIQUE INDEX "uq_registro_rotina" ON "registro_rotina"("rotina_id", "data", "horario");

-- CreateIndex
CREATE UNIQUE INDEX "uq_dose_registrada" ON "dose_registrada"("tratamento_id", "prevista_para");

-- AddForeignKey
ALTER TABLE "rotina" ADD CONSTRAINT "fk_rotina_pet_id" FOREIGN KEY ("pet_id") REFERENCES "pet"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "rotina" ADD CONSTRAINT "fk_rotina_criado_por_id" FOREIGN KEY ("criado_por_id") REFERENCES "usuario"("id") ON DELETE RESTRICT ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "registro_rotina" ADD CONSTRAINT "fk_registro_rotina_rotina_id" FOREIGN KEY ("rotina_id") REFERENCES "rotina"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "registro_rotina" ADD CONSTRAINT "fk_registro_rotina_feito_por_id" FOREIGN KEY ("feito_por_id") REFERENCES "usuario"("id") ON DELETE RESTRICT ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "dose_registrada" ADD CONSTRAINT "fk_dose_registrada_tratamento_id" FOREIGN KEY ("tratamento_id") REFERENCES "tratamento_medicamentoso"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "dose_registrada" ADD CONSTRAINT "fk_dose_registrada_feito_por_id" FOREIGN KEY ("feito_por_id") REFERENCES "usuario"("id") ON DELETE RESTRICT ON UPDATE NO ACTION;


-- Hora da primeira dose do tratamento (antes só usada para programar os lembretes).
ALTER TABLE "tratamento_medicamentoso" ADD COLUMN "hora_primeira_dose" VARCHAR(5) NOT NULL DEFAULT '08:00';

-- ===== 20261127130000_avaliacoes =====
-- Avaliação do atendimento pelo tutor (nota de 1 a 5, comentário e resposta da empresa).
-- CreateTable
CREATE TABLE "avaliacao" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "agendamento_id" UUID NOT NULL,
    "empresa_id" UUID NOT NULL,
    "autor_id" UUID NOT NULL,
    "nota" INTEGER NOT NULL,
    "comentario" VARCHAR(1000),
    "resposta" VARCHAR(1000),
    "respondida_em" TIMESTAMPTZ(6),
    "criado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "atualizado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "avaliacao_pkey" PRIMARY KEY ("id"),
    CONSTRAINT "ck_avaliacao_nota" CHECK ("nota" BETWEEN 1 AND 5)
);

-- CreateIndex
CREATE UNIQUE INDEX "avaliacao_agendamento_id_key" ON "avaliacao"("agendamento_id");

-- CreateIndex
CREATE INDEX "ix_avaliacao_empresa" ON "avaliacao"("empresa_id", "criado_em" DESC);

-- AddForeignKey
ALTER TABLE "avaliacao" ADD CONSTRAINT "fk_avaliacao_agendamento_id" FOREIGN KEY ("agendamento_id") REFERENCES "agendamento"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "avaliacao" ADD CONSTRAINT "fk_avaliacao_empresa_id" FOREIGN KEY ("empresa_id") REFERENCES "empresa_enterprise"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "avaliacao" ADD CONSTRAINT "fk_avaliacao_autor_id" FOREIGN KEY ("autor_id") REFERENCES "tutor"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- ===== 20261127140000_pet_raca_descricao =====
-- Raça escrita pelo tutor quando a do pet não está na lista.
ALTER TABLE "pet" ADD COLUMN "raca_descricao" VARCHAR(80);

-- ===== 20261127150000_importacao_clientes =====
-- Clientes importados por planilha, com a declaração de consentimento da empresa.
ALTER TYPE "meio_coleta" ADD VALUE 'IMPORTACAO';

-- ===== 20261127160000_localizacao_empresa =====
-- Coordenadas do endereço da empresa, para a busca por perto no app.
ALTER TABLE "empresa_enterprise" ADD COLUMN "latitude" DECIMAL(9,6),
ADD COLUMN "longitude" DECIMAL(9,6);

-- ===== 20261127170000_planos_e_recebimentos =====
-- Planos da empresa (teste grátis, assinatura mensal e limites) e conta do Mercado Pago
-- conectada por OAuth, para o pagamento cair direto na empresa.
-- CreateEnum
CREATE TYPE "plano_empresa" AS ENUM ('ESSENCIAL', 'EQUIPE', 'CLINICA');

-- CreateEnum
CREATE TYPE "status_assinatura_empresa" AS ENUM ('TESTE', 'PENDENTE', 'ATIVA', 'ATRASADA', 'CANCELADA');

-- CreateTable
CREATE TABLE "assinatura_empresa" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "empresa_id" UUID NOT NULL,
    "plano" "plano_empresa" NOT NULL,
    "status" "status_assinatura_empresa" NOT NULL,
    "teste_ate" TIMESTAMPTZ(6) NOT NULL,
    "periodo_ate" TIMESTAMPTZ(6),
    "gateway_id" VARCHAR(255),
    "criado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "atualizado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "assinatura_empresa_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "conta_recebimento" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "empresa_id" UUID NOT NULL,
    "conta_gateway_id" VARCHAR(64) NOT NULL,
    "token_cifrado" BYTEA NOT NULL,
    "renovacao_cifrada" BYTEA,
    "expira_em" TIMESTAMPTZ(6) NOT NULL,
    "conectada_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "atualizado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "conta_recebimento_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "assinatura_empresa_empresa_id_key" ON "assinatura_empresa"("empresa_id");

-- CreateIndex
CREATE UNIQUE INDEX "assinatura_empresa_gateway_id_key" ON "assinatura_empresa"("gateway_id");

-- CreateIndex
CREATE UNIQUE INDEX "conta_recebimento_empresa_id_key" ON "conta_recebimento"("empresa_id");

-- AddForeignKey
ALTER TABLE "assinatura_empresa" ADD CONSTRAINT "fk_assinatura_empresa_empresa_id" FOREIGN KEY ("empresa_id") REFERENCES "empresa_enterprise"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "conta_recebimento" ADD CONSTRAINT "fk_conta_recebimento_empresa_id" FOREIGN KEY ("empresa_id") REFERENCES "empresa_enterprise"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- ===== 20261127180000_cadastro_seguro_empresa =====
-- Cadastro seguro da empresa: CNPJ conferido na base pública, verificação antes de aparecer
-- na busca e contestação de CNPJ já cadastrado. As empresas existentes ficam verificadas.
-- CreateEnum
CREATE TYPE "status_verificacao" AS ENUM ('EM_VERIFICACAO', 'VERIFICADA', 'RECUSADA');

-- AlterTable
ALTER TABLE "empresa_enterprise" ADD COLUMN     "cnae" CHAR(7),
ADD COLUMN     "responsavel_nome" VARCHAR(255),
ADD COLUMN     "verificacao" "status_verificacao" NOT NULL DEFAULT 'VERIFICADA',
ADD COLUMN     "verificacao_motivo" VARCHAR(500),
ADD COLUMN     "verificada_em" TIMESTAMPTZ(6);

-- CreateTable
CREATE TABLE "contestacao_cnpj" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "cnpj" CHAR(14) NOT NULL,
    "nome" VARCHAR(255) NOT NULL,
    "email" VARCHAR(255) NOT NULL,
    "telefone" VARCHAR(20),
    "mensagem" VARCHAR(2000) NOT NULL,
    "resolvida_em" TIMESTAMPTZ(6),
    "criado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "contestacao_cnpj_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "ix_contestacao_cnpj" ON "contestacao_cnpj"("cnpj");

-- ===== 20261127190000_dois_fatores =====
-- Verificação em duas etapas por aplicativo autenticador (TOTP) e códigos de recuperação.
-- AlterTable
ALTER TABLE "usuario" ADD COLUMN     "codigos_recuperacao" TEXT[] DEFAULT ARRAY[]::TEXT[],
ADD COLUMN     "totp_ativado_em" TIMESTAMPTZ(6),
ADD COLUMN     "totp_pendente_cifrado" BYTEA,
ADD COLUMN     "totp_segredo_cifrado" BYTEA;

-- ===== 20261128090000_fotos_do_pet =====
-- Álbum de fotos do pet, que aparece na linha do tempo.
-- CreateTable
CREATE TABLE "foto_pet" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "pet_id" UUID NOT NULL,
    "chave" VARCHAR(512) NOT NULL,
    "legenda" VARCHAR(200),
    "tirada_em" DATE NOT NULL,
    "enviada_por_id" UUID NOT NULL,
    "criado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "foto_pet_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "ix_foto_pet" ON "foto_pet"("pet_id", "tirada_em" DESC);

-- AddForeignKey
ALTER TABLE "foto_pet" ADD CONSTRAINT "fk_foto_pet_pet_id" FOREIGN KEY ("pet_id") REFERENCES "pet"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "foto_pet" ADD CONSTRAINT "fk_foto_pet_enviada_por_id" FOREIGN KEY ("enviada_por_id") REFERENCES "usuario"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- ===== 20261128100000_cuidador_do_dia =====
-- "Quem cuida hoje": o responsável escolhido pela família para cuidar do pet em cada dia.
-- CreateTable
CREATE TABLE "cuidador_do_dia" (
    "pet_id" UUID NOT NULL,
    "data" DATE NOT NULL,
    "tutor_id" UUID NOT NULL,
    "definido_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "cuidador_do_dia_pkey" PRIMARY KEY ("pet_id","data")
);

-- AddForeignKey
ALTER TABLE "cuidador_do_dia" ADD CONSTRAINT "fk_cuidador_do_dia_pet_id" FOREIGN KEY ("pet_id") REFERENCES "pet"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "cuidador_do_dia" ADD CONSTRAINT "fk_cuidador_do_dia_tutor_id" FOREIGN KEY ("tutor_id") REFERENCES "tutor"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- ===== 20261128110000_pet_perdido =====
-- Pet perdido: aviso com página pública, cartaz e QR Code.
-- AlterTable
ALTER TABLE "pet" ADD COLUMN     "codigo_publico" VARCHAR(12),
ADD COLUMN     "perdido_desde" TIMESTAMPTZ(6),
ADD COLUMN     "perdido_local" VARCHAR(200),
ADD COLUMN     "perdido_mensagem" VARCHAR(500),
ADD COLUMN     "perdido_telefone" VARCHAR(20);

-- CreateIndex
CREATE UNIQUE INDEX "pet_codigo_publico_key" ON "pet"("codigo_publico");

-- ===== 20261128120000_atividade_da_equipe =====
-- Atividade da equipe: cada ação de quem usa a Enterprise fica registrada com a empresa.
-- AlterTable
ALTER TABLE "log_auditoria" ADD COLUMN     "empresa_id" UUID;

-- CreateIndex
CREATE INDEX "ix_log_auditoria_empresa" ON "log_auditoria"("empresa_id", "data_hora" DESC);

-- ===== 20261128130000_logo_da_empresa =====
-- Logo da empresa: aparece na página pública, no app e no topo da Enterprise.
-- AlterTable
ALTER TABLE "empresa_enterprise" ADD COLUMN     "logo_url" VARCHAR(2048);

-- ===== 20261128180000_tipos_estadias_produtos_pagamentos =====
-- Tipos de estabelecimento por inteiro: hospedagem e creche por diária (com vagas por sala ou
-- baia, entrada e saída de fato, diário da estadia e pacotes de diárias), produtos com reserva
-- para retirar ou entrega da própria loja, e pagamento recebido no local com comprovante ou
-- justificativa. O perfil Proprietário passa a ser só da conta da empresa; a equipe com acesso
-- total usa o perfil Administrador.


-- CreateEnum
CREATE TYPE "cobranca_servico" AS ENUM ('POR_ATENDIMENTO', 'POR_DIARIA');

-- CreateEnum
CREATE TYPE "categoria_produto" AS ENUM ('ALIMENTACAO', 'PETISCO', 'HIGIENE', 'ACESSORIO', 'BRINQUEDO', 'MEDICAMENTO', 'OUTRO');

-- CreateEnum
CREATE TYPE "status_pedido" AS ENUM ('RESERVADO', 'SEPARADO', 'ENTREGUE', 'CANCELADO');

-- CreateEnum
CREATE TYPE "entrega_pedido" AS ENUM ('RETIRADA', 'ENTREGA_DA_LOJA');

-- AlterEnum
ALTER TYPE "metodo_pagamento" ADD VALUE 'DINHEIRO';

-- AlterTable
ALTER TABLE "agendamento" ADD COLUMN     "entrada_em" TIMESTAMPTZ(6),
ADD COLUMN     "estadia" BOOLEAN NOT NULL DEFAULT false,
ADD COLUMN     "pacote_id" UUID,
ADD COLUMN     "saida_em" TIMESTAMPTZ(6);

-- AlterTable
ALTER TABLE "empresa_enterprise" ADD COLUMN     "pagamento_antecipado" BOOLEAN NOT NULL DEFAULT false,
ADD COLUMN     "faz_entrega" BOOLEAN NOT NULL DEFAULT false,
ADD COLUMN     "regras_entrega" VARCHAR(500);

-- AlterTable
ALTER TABLE "item_atendimento" ADD COLUMN     "produto_id" UUID,
ALTER COLUMN "servico_id" DROP NOT NULL;

-- AlterTable
ALTER TABLE "pagamento" ADD COLUMN     "comprovante_url" VARCHAR(2048),
ADD COLUMN     "justificativa" VARCHAR(500),
ADD COLUMN     "no_local" BOOLEAN NOT NULL DEFAULT false,
ADD COLUMN     "pacote_id" UUID,
ADD COLUMN     "pedido_id" UUID,
ADD COLUMN     "registrado_por_id" UUID,
ALTER COLUMN "pagador_id" DROP NOT NULL;

-- AlterTable
ALTER TABLE "recurso" ADD COLUMN     "capacidade" INTEGER NOT NULL DEFAULT 1;

-- AlterTable
ALTER TABLE "servico" ADD COLUMN     "cobranca" "cobranca_servico" NOT NULL DEFAULT 'POR_ATENDIMENTO';

-- AlterTable
ALTER TABLE "solicitacao_servico" ADD COLUMN     "diarias" INTEGER;

-- CreateTable
CREATE TABLE "produto" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "nome" VARCHAR(120) NOT NULL,
    "descricao" TEXT,
    "categoria" "categoria_produto" NOT NULL,
    "preco" DECIMAL(12,2) NOT NULL,
    "foto_url" VARCHAR(2048),
    "estoque" INTEGER,
    "ativo" BOOLEAN NOT NULL DEFAULT true,
    "excluido_em" TIMESTAMPTZ(6),
    "empresa_id" UUID NOT NULL,
    "criado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "atualizado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "produto_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pedido" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "codigo" VARCHAR(16) NOT NULL,
    "status" "status_pedido" NOT NULL DEFAULT 'RESERVADO',
    "entrega" "entrega_pedido" NOT NULL DEFAULT 'RETIRADA',
    "endereco_entrega" VARCHAR(255),
    "observacao" VARCHAR(500),
    "total" DECIMAL(12,2) NOT NULL,
    "empresa_id" UUID NOT NULL,
    "tutor_id" UUID,
    "cliente_id" UUID,
    "pet_id" UUID,
    "criado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "atualizado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "pedido_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "item_pedido" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "quantidade" INTEGER NOT NULL,
    "valor_unitario" DECIMAL(12,2) NOT NULL,
    "pedido_id" UUID NOT NULL,
    "produto_id" UUID NOT NULL,

    CONSTRAINT "item_pedido_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "pacote_diarias" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "diarias_total" INTEGER NOT NULL,
    "diarias_usadas" INTEGER NOT NULL DEFAULT 0,
    "valor" DECIMAL(12,2) NOT NULL,
    "valido_ate" DATE,
    "cancelado_em" TIMESTAMPTZ(6),
    "empresa_id" UUID NOT NULL,
    "servico_id" UUID NOT NULL,
    "pet_id" UUID NOT NULL,
    "criado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "atualizado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "pacote_diarias_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "registro_estadia" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "texto" VARCHAR(1000) NOT NULL,
    "foto_url" VARCHAR(2048),
    "agendamento_id" UUID NOT NULL,
    "autor_id" UUID NOT NULL,
    "criado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "registro_estadia_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE INDEX "ix_produto_empresa" ON "produto"("empresa_id", "ativo");

-- CreateIndex
CREATE UNIQUE INDEX "pedido_codigo_key" ON "pedido"("codigo");

-- CreateIndex
CREATE INDEX "ix_pedido_empresa" ON "pedido"("empresa_id", "criado_em" DESC);

-- CreateIndex
CREATE INDEX "ix_pacote_diarias_pet" ON "pacote_diarias"("pet_id");

-- CreateIndex
CREATE INDEX "ix_registro_estadia_agendamento" ON "registro_estadia"("agendamento_id", "criado_em");

-- AddForeignKey
ALTER TABLE "agendamento" ADD CONSTRAINT "fk_agendamento_pacote_id" FOREIGN KEY ("pacote_id") REFERENCES "pacote_diarias"("id") ON DELETE SET NULL ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "item_atendimento" ADD CONSTRAINT "fk_item_atendimento_produto_id" FOREIGN KEY ("produto_id") REFERENCES "produto"("id") ON DELETE RESTRICT ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "pagamento" ADD CONSTRAINT "fk_pagamento_pedido_id" FOREIGN KEY ("pedido_id") REFERENCES "pedido"("id") ON DELETE RESTRICT ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "pagamento" ADD CONSTRAINT "fk_pagamento_pacote_id" FOREIGN KEY ("pacote_id") REFERENCES "pacote_diarias"("id") ON DELETE RESTRICT ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "pagamento" ADD CONSTRAINT "fk_pagamento_registrado_por_id" FOREIGN KEY ("registrado_por_id") REFERENCES "usuario"("id") ON DELETE SET NULL ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "produto" ADD CONSTRAINT "fk_produto_empresa_id" FOREIGN KEY ("empresa_id") REFERENCES "empresa_enterprise"("id") ON DELETE RESTRICT ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "pedido" ADD CONSTRAINT "fk_pedido_empresa_id" FOREIGN KEY ("empresa_id") REFERENCES "empresa_enterprise"("id") ON DELETE RESTRICT ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "pedido" ADD CONSTRAINT "fk_pedido_tutor_id" FOREIGN KEY ("tutor_id") REFERENCES "tutor"("id") ON DELETE SET NULL ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "pedido" ADD CONSTRAINT "fk_pedido_cliente_id" FOREIGN KEY ("cliente_id") REFERENCES "cliente"("id") ON DELETE SET NULL ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "pedido" ADD CONSTRAINT "fk_pedido_pet_id" FOREIGN KEY ("pet_id") REFERENCES "pet"("id") ON DELETE SET NULL ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "item_pedido" ADD CONSTRAINT "fk_item_pedido_pedido_id" FOREIGN KEY ("pedido_id") REFERENCES "pedido"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "item_pedido" ADD CONSTRAINT "fk_item_pedido_produto_id" FOREIGN KEY ("produto_id") REFERENCES "produto"("id") ON DELETE RESTRICT ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "pacote_diarias" ADD CONSTRAINT "fk_pacote_diarias_empresa_id" FOREIGN KEY ("empresa_id") REFERENCES "empresa_enterprise"("id") ON DELETE RESTRICT ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "pacote_diarias" ADD CONSTRAINT "fk_pacote_diarias_servico_id" FOREIGN KEY ("servico_id") REFERENCES "servico"("id") ON DELETE RESTRICT ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "pacote_diarias" ADD CONSTRAINT "fk_pacote_diarias_pet_id" FOREIGN KEY ("pet_id") REFERENCES "pet"("id") ON DELETE RESTRICT ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "registro_estadia" ADD CONSTRAINT "fk_registro_estadia_agendamento_id" FOREIGN KEY ("agendamento_id") REFERENCES "agendamento"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "registro_estadia" ADD CONSTRAINT "fk_registro_estadia_autor_id" FOREIGN KEY ("autor_id") REFERENCES "usuario"("id") ON DELETE RESTRICT ON UPDATE NO ACTION;


-- Regras que o Prisma não descreve
ALTER TABLE "recurso" ADD CONSTRAINT "ck_recurso_capacidade" CHECK ("capacidade" >= 1);
ALTER TABLE "solicitacao_servico" ADD CONSTRAINT "ck_solicitacao_diarias" CHECK ("diarias" IS NULL OR "diarias" >= 1);
ALTER TABLE "item_atendimento" ADD CONSTRAINT "ck_item_atendimento_servico_ou_produto" CHECK ("servico_id" IS NOT NULL OR "produto_id" IS NOT NULL);
ALTER TABLE "produto" ADD CONSTRAINT "ck_produto_preco" CHECK ("preco" >= 0);
ALTER TABLE "produto" ADD CONSTRAINT "ck_produto_estoque" CHECK ("estoque" IS NULL OR "estoque" >= 0);
ALTER TABLE "item_pedido" ADD CONSTRAINT "ck_item_pedido_quantidade" CHECK ("quantidade" >= 1);
ALTER TABLE "pedido" ADD CONSTRAINT "ck_pedido_total" CHECK ("total" >= 0);
ALTER TABLE "pacote_diarias" ADD CONSTRAINT "ck_pacote_diarias" CHECK ("diarias_total" >= 1 AND "diarias_usadas" >= 0 AND "diarias_usadas" <= "diarias_total");
-- Pagamento de exatamente uma cobrança: agendamento, assinatura, pedido ou pacote (RC-27 ampliada).
ALTER TABLE "pagamento" DROP CONSTRAINT "ck_pagamento_xor";
ALTER TABLE "pagamento" ADD CONSTRAINT "ck_pagamento_xor" CHECK (num_nonnulls("agendamento_id", "assinatura_id", "pedido_id", "pacote_id") = 1);
-- Recebido no local sempre tem quem marcou e o comprovante ou a justificativa.
ALTER TABLE "pagamento" ADD CONSTRAINT "ck_pagamento_no_local" CHECK (NOT "no_local" OR ("registrado_por_id" IS NOT NULL AND ("comprovante_url" IS NOT NULL OR "justificativa" IS NOT NULL)));

-- Numa estadia, a sala ou baia recebe vários pets até a capacidade (conferida pela API); fora
-- dela, continua um agendamento por vez em cada recurso.
ALTER TABLE agendamento DROP CONSTRAINT ex_agendamento_recurso;
ALTER TABLE agendamento ADD CONSTRAINT ex_agendamento_recurso EXCLUDE USING gist (recurso_id WITH =, tstzrange(data_hora_inicio, data_hora_fim) WITH &&) WHERE (status = 'AGENDADO' AND recurso_id IS NOT NULL AND NOT estadia);

-- Permissões novas (a API também sincroniza o catálogo ao subir; aqui entram antes, para os perfis).
INSERT INTO "permissao" ("codigo", "descricao", "modulo")
VALUES
  ('pagamento:registrar', 'Registrar pagamento recebido no local, com comprovante ou justificativa', 'financeiro'),
  ('produto:editar', 'Cadastrar e alterar produtos', 'atendimento'),
  ('pedido:gerenciar', 'Atender pedidos de produtos e vender no balcão', 'atendimento')
ON CONFLICT ("codigo") DO NOTHING;

-- Proprietário (de cada empresa) e o perfil global da conta da empresa recebem as três.
INSERT INTO "perfil_permissao" ("perfil_acesso_id", "permissao_id")
SELECT pa."id", p."id"
FROM "perfil_acesso" pa
CROSS JOIN "permissao" p
WHERE p."codigo" IN ('pagamento:registrar', 'produto:editar', 'pedido:gerenciar')
  AND (
    (pa."nome" = 'Proprietário' AND pa."escopo" = 'EMPRESA')
    OR (pa."nome" = 'Empresa' AND pa."escopo" = 'GLOBAL' AND pa."empresa_id" IS NULL)
  )
ON CONFLICT DO NOTHING;

-- A recepção recebe no local e atende os pedidos.
INSERT INTO "perfil_permissao" ("perfil_acesso_id", "permissao_id")
SELECT pa."id", p."id"
FROM "perfil_acesso" pa
CROSS JOIN "permissao" p
WHERE p."codigo" IN ('pagamento:registrar', 'pedido:gerenciar')
  AND pa."nome" = 'Atendente' AND pa."escopo" = 'EMPRESA'
ON CONFLICT DO NOTHING;

-- Perfil Administrador em cada empresa: tudo o que o Proprietário tem, menos pedir a exclusão da conta.
INSERT INTO "perfil_acesso" ("nome", "descricao", "escopo", "empresa_id")
SELECT 'Administrador', 'Acesso total à empresa, menos excluir a conta', 'EMPRESA', pa."empresa_id"
FROM "perfil_acesso" pa
WHERE pa."nome" = 'Proprietário' AND pa."escopo" = 'EMPRESA'
  AND NOT EXISTS (
    SELECT 1 FROM "perfil_acesso" outro
    WHERE outro."empresa_id" = pa."empresa_id" AND lower(outro."nome") = 'administrador'
  );

INSERT INTO "perfil_permissao" ("perfil_acesso_id", "permissao_id")
SELECT adm."id", pp."permissao_id"
FROM "perfil_acesso" adm
JOIN "perfil_acesso" dono ON dono."empresa_id" = adm."empresa_id" AND dono."nome" = 'Proprietário' AND dono."escopo" = 'EMPRESA'
JOIN "perfil_permissao" pp ON pp."perfil_acesso_id" = dono."id"
JOIN "permissao" p ON p."id" = pp."permissao_id"
WHERE adm."nome" = 'Administrador' AND adm."escopo" = 'EMPRESA'
  AND p."codigo" <> 'privacidade:solicitar'
ON CONFLICT DO NOTHING;

-- Funcionários que estavam com o perfil Proprietário passam para o Administrador.
UPDATE "usuario" u
SET "perfil_id" = adm."id"
FROM "funcionario_enterprise" f, "perfil_acesso" dono, "perfil_acesso" adm
WHERE f."id" = u."id"
  AND dono."id" = u."perfil_id" AND dono."nome" = 'Proprietário' AND dono."escopo" = 'EMPRESA'
  AND adm."empresa_id" = dono."empresa_id" AND adm."nome" = 'Administrador' AND adm."escopo" = 'EMPRESA';

-- Sem falecimento nem memorial de pet no produto: sai o que sobrou do UC-15 (fora da v1.0).
DROP TABLE item_memorial;
DROP TABLE memorial;
DROP TYPE tipo_item_memorial;
ALTER TABLE pet DROP COLUMN data_falecimento;
UPDATE pet SET status = 'ARQUIVADO' WHERE status = 'FALECIDO';
ALTER TYPE status_pet RENAME TO status_pet_antigo;
CREATE TYPE status_pet AS ENUM ('ATIVO', 'ARQUIVADO');
ALTER TABLE pet ALTER COLUMN status TYPE status_pet USING status::text::status_pet;
DROP TYPE status_pet_antigo;

-- Visitas com vários serviços, recursos extras ao mesmo tempo, planos mensais das empresas para os
-- clientes e renovação automática do PANTERA. A nota fiscal do pagamento nunca foi preenchida e sai.
-- CreateEnum
CREATE TYPE "status_assinatura_cliente" AS ENUM ('PENDENTE', 'ATIVA', 'ATRASADA', 'CANCELADA');

-- AlterTable
ALTER TABLE "agendamento" ADD COLUMN     "assinatura_cliente_id" UUID,
ADD COLUMN     "visita_id" UUID;

-- AlterTable
ALTER TABLE "assinatura" ADD COLUMN     "gateway_id" VARCHAR(255);

-- AlterTable
ALTER TABLE "pagamento" DROP COLUMN "nota_fiscal_url",
ADD COLUMN     "assinatura_cliente_id" UUID;

-- CreateTable
CREATE TABLE "servico_recurso" (
    "servico_id" UUID NOT NULL,
    "recurso_id" UUID NOT NULL,

    CONSTRAINT "pk_servico_recurso" PRIMARY KEY ("servico_id","recurso_id")
);

-- CreateTable
CREATE TABLE "agendamento_recurso" (
    "agendamento_id" UUID NOT NULL,
    "recurso_id" UUID NOT NULL,
    "data_hora_inicio" TIMESTAMPTZ(6) NOT NULL,
    "data_hora_fim" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "pk_agendamento_recurso" PRIMARY KEY ("agendamento_id","recurso_id")
);

-- CreateTable
CREATE TABLE "solicitacao_adicional" (
    "solicitacao_id" UUID NOT NULL,
    "ordem" INTEGER NOT NULL,
    "servico_id" UUID NOT NULL,

    CONSTRAINT "pk_solicitacao_adicional" PRIMARY KEY ("solicitacao_id","ordem")
);

-- CreateTable
CREATE TABLE "plano_cliente" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "nome" VARCHAR(120) NOT NULL,
    "descricao" VARCHAR(500),
    "valor_mensal" DECIMAL(12,2) NOT NULL,
    "ativo" BOOLEAN NOT NULL DEFAULT true,
    "empresa_id" UUID NOT NULL,
    "criado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "atualizado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "plano_cliente_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "item_plano_cliente" (
    "plano_id" UUID NOT NULL,
    "servico_id" UUID NOT NULL,
    "quantidade_mes" INTEGER NOT NULL,

    CONSTRAINT "pk_item_plano_cliente" PRIMARY KEY ("plano_id","servico_id")
);

-- CreateTable
CREATE TABLE "assinatura_cliente" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "status" "status_assinatura_cliente" NOT NULL DEFAULT 'PENDENTE',
    "gateway_id" VARCHAR(255),
    "url_autorizacao" VARCHAR(2048),
    "periodo_inicio" TIMESTAMPTZ(6),
    "periodo_ate" TIMESTAMPTZ(6),
    "cancelada_em" TIMESTAMPTZ(6),
    "plano_id" UUID NOT NULL,
    "pet_id" UUID NOT NULL,
    "tutor_id" UUID,
    "criado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "atualizado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "assinatura_cliente_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "assinatura_cliente_gateway_id_key" ON "assinatura_cliente"("gateway_id");

-- CreateIndex
CREATE INDEX "ix_assinatura_cliente_pet" ON "assinatura_cliente"("pet_id", "status");

-- CreateIndex
CREATE INDEX "ix_agendamento_visita" ON "agendamento"("visita_id");

-- CreateIndex
CREATE UNIQUE INDEX "assinatura_gateway_id_key" ON "assinatura"("gateway_id");

-- AddForeignKey
ALTER TABLE "agendamento" ADD CONSTRAINT "fk_agendamento_assinatura_cliente_id" FOREIGN KEY ("assinatura_cliente_id") REFERENCES "assinatura_cliente"("id") ON DELETE SET NULL ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "pagamento" ADD CONSTRAINT "fk_pagamento_assinatura_cliente_id" FOREIGN KEY ("assinatura_cliente_id") REFERENCES "assinatura_cliente"("id") ON DELETE RESTRICT ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "servico_recurso" ADD CONSTRAINT "fk_servico_recurso_servico_id" FOREIGN KEY ("servico_id") REFERENCES "servico"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "servico_recurso" ADD CONSTRAINT "fk_servico_recurso_recurso_id" FOREIGN KEY ("recurso_id") REFERENCES "recurso"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "agendamento_recurso" ADD CONSTRAINT "fk_agendamento_recurso_agendamento_id" FOREIGN KEY ("agendamento_id") REFERENCES "agendamento"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "agendamento_recurso" ADD CONSTRAINT "fk_agendamento_recurso_recurso_id" FOREIGN KEY ("recurso_id") REFERENCES "recurso"("id") ON DELETE RESTRICT ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "solicitacao_adicional" ADD CONSTRAINT "fk_solicitacao_adicional_solicitacao_id" FOREIGN KEY ("solicitacao_id") REFERENCES "solicitacao_servico"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "solicitacao_adicional" ADD CONSTRAINT "fk_solicitacao_adicional_servico_id" FOREIGN KEY ("servico_id") REFERENCES "servico"("id") ON DELETE RESTRICT ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "plano_cliente" ADD CONSTRAINT "fk_plano_cliente_empresa_id" FOREIGN KEY ("empresa_id") REFERENCES "empresa_enterprise"("id") ON DELETE RESTRICT ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "item_plano_cliente" ADD CONSTRAINT "fk_item_plano_cliente_plano_id" FOREIGN KEY ("plano_id") REFERENCES "plano_cliente"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "item_plano_cliente" ADD CONSTRAINT "fk_item_plano_cliente_servico_id" FOREIGN KEY ("servico_id") REFERENCES "servico"("id") ON DELETE RESTRICT ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "assinatura_cliente" ADD CONSTRAINT "fk_assinatura_cliente_plano_id" FOREIGN KEY ("plano_id") REFERENCES "plano_cliente"("id") ON DELETE RESTRICT ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "assinatura_cliente" ADD CONSTRAINT "fk_assinatura_cliente_pet_id" FOREIGN KEY ("pet_id") REFERENCES "pet"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "assinatura_cliente" ADD CONSTRAINT "fk_assinatura_cliente_tutor_id" FOREIGN KEY ("tutor_id") REFERENCES "tutor"("id") ON DELETE SET NULL ON UPDATE NO ACTION;

ALTER TABLE agendamento_recurso ADD CONSTRAINT ck_agendamento_recurso_intervalo CHECK (data_hora_fim > data_hora_inicio);
ALTER TABLE agendamento_recurso ADD CONSTRAINT ex_agendamento_recurso_extra EXCLUDE USING gist (recurso_id WITH =, tstzrange(data_hora_inicio, data_hora_fim) WITH &&);
ALTER TABLE item_plano_cliente ADD CONSTRAINT ck_item_plano_cliente_quantidade CHECK (quantidade_mes BETWEEN 1 AND 31);
ALTER TABLE plano_cliente ADD CONSTRAINT ck_plano_cliente_valor CHECK (valor_mensal >= 0);
ALTER TABLE solicitacao_adicional ADD CONSTRAINT ck_solicitacao_adicional_ordem CHECK (ordem BETWEEN 1 AND 5);
ALTER TABLE "pagamento" DROP CONSTRAINT "ck_pagamento_xor";
ALTER TABLE "pagamento" ADD CONSTRAINT "ck_pagamento_xor" CHECK (num_nonnulls("agendamento_id", "assinatura_id", "pedido_id", "pacote_id", "assinatura_cliente_id") = 1);

-- Receita do Jaguara na administração (PANTERA, planos Enterprise e taxa da plataforma).
INSERT INTO "permissao" ("codigo", "descricao", "modulo")
VALUES ('admin:financeiro', 'Ver a receita do Jaguara: PANTERA, planos Enterprise e taxa', 'administracao')
ON CONFLICT ("codigo") DO NOTHING;
INSERT INTO "perfil_permissao" ("perfil_acesso_id", "permissao_id")
SELECT pa."id", p."id"
FROM "perfil_acesso" pa
CROSS JOIN "permissao" p
WHERE p."codigo" = 'admin:financeiro'
  AND pa."nome" = 'Administrador' AND pa."escopo" = 'GLOBAL' AND pa."empresa_id" IS NULL
ON CONFLICT DO NOTHING;

-- Pagamento pela página do Mercado Pago (o tutor escolhe o meio lá) e a conta do Jaguara
-- configurada pela administração, com as credenciais cifradas (uma linha só).
-- AlterEnum
ALTER TYPE "metodo_pagamento" ADD VALUE 'MERCADO_PAGO';

-- CreateTable
CREATE TABLE "configuracao_pagamento" (
    "id" INTEGER NOT NULL DEFAULT 1,
    "access_token_cifrado" BYTEA,
    "webhook_segredo_cifrado" BYTEA,
    "client_id" VARCHAR(64),
    "client_secret_cifrado" BYTEA,
    "taxa_plataforma" DECIMAL(5,2) NOT NULL DEFAULT 0,
    "conta_nome" VARCHAR(255),
    "conta_id" VARCHAR(64),
    "configurada_por_id" UUID,
    "atualizado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "configuracao_pagamento_pkey" PRIMARY KEY ("id")
);

-- AddForeignKey
ALTER TABLE "configuracao_pagamento" ADD CONSTRAINT "fk_configuracao_pagamento_configurada_por_id" FOREIGN KEY ("configurada_por_id") REFERENCES "usuario"("id") ON DELETE SET NULL ON UPDATE NO ACTION;
ALTER TABLE configuracao_pagamento ADD CONSTRAINT ck_configuracao_pagamento_unica CHECK (id = 1);
ALTER TABLE configuracao_pagamento ADD CONSTRAINT ck_configuracao_pagamento_taxa CHECK (taxa_plataforma BETWEEN 0 AND 30);

-- Dinheiro e preços (conta do Mercado Pago, preços e planos): permissão própria, que nasce só com
-- o Proprietário e a conta da empresa; o perfil Administrador da equipe não recebe.
INSERT INTO "permissao" ("codigo", "descricao", "modulo")
VALUES ('financeiro:configurar', 'Configurar recebimentos (conta do Mercado Pago), preços e planos; só o Proprietário dá', 'financeiro')
ON CONFLICT ("codigo") DO NOTHING;
INSERT INTO "perfil_permissao" ("perfil_acesso_id", "permissao_id")
SELECT pa."id", p."id"
FROM "perfil_acesso" pa
CROSS JOIN "permissao" p
WHERE p."codigo" = 'financeiro:configurar'
  AND (
    (pa."nome" = 'Proprietário' AND pa."escopo" = 'EMPRESA')
    OR (pa."nome" = 'Empresa' AND pa."escopo" = 'GLOBAL' AND pa."empresa_id" IS NULL)
  )
ON CONFLICT DO NOTHING;

-- ===== 20261128190000_lembretes_e_tarefas_do_dia =====
-- Lembretes por mais de um canal e com mais de um horário de aviso (ex.: 1 dia antes e na hora).
ALTER TABLE "configuracao_notificacao"
  ADD COLUMN "canais" canal_notificacao[] NOT NULL DEFAULT ARRAY['PUSH']::canal_notificacao[],
  ADD COLUMN "antecedencias" INTEGER[] NOT NULL DEFAULT ARRAY[]::INTEGER[];
UPDATE "configuracao_notificacao" SET "canais" = ARRAY["canal"], "antecedencias" = ARRAY["antecedencia_minutos"];
ALTER TABLE "configuracao_notificacao" DROP COLUMN "canal", DROP COLUMN "antecedencia_minutos";

-- Quem da família faz cada tarefa do dia; sem ninguém escolhido, vale quem cuida do dia.
CREATE TABLE "tarefa_do_dia" (
    "pet_id" UUID NOT NULL,
    "data" DATE NOT NULL,
    "chave" VARCHAR(120) NOT NULL,
    "tutor_id" UUID NOT NULL,
    "definido_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "tarefa_do_dia_pkey" PRIMARY KEY ("pet_id","data","chave")
);

ALTER TABLE "tarefa_do_dia" ADD CONSTRAINT "fk_tarefa_do_dia_pet_id" FOREIGN KEY ("pet_id") REFERENCES "pet"("id") ON DELETE CASCADE ON UPDATE NO ACTION;
ALTER TABLE "tarefa_do_dia" ADD CONSTRAINT "fk_tarefa_do_dia_tutor_id" FOREIGN KEY ("tutor_id") REFERENCES "tutor"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- ===== 20261128191000_foto_do_usuario =====
-- Foto de perfil de quem usa o app, mostrada à família no "Quem cuida hoje" e nas tarefas do dia.
ALTER TABLE "usuario" ADD COLUMN "foto_url" VARCHAR(255);

-- ===== 20261128192000_registro_de_peso =====
-- Histórico de peso do pet (um registro por dia), para a curva de peso no app do tutor.
CREATE TABLE "registro_peso" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "pet_id" UUID NOT NULL,
    "data" DATE NOT NULL,
    "peso_kg" DECIMAL(10,2) NOT NULL,
    "observacao" VARCHAR(500),
    "tutor_id" UUID,
    "criado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "registro_peso_pkey" PRIMARY KEY ("id")
);

CREATE UNIQUE INDEX "uq_registro_peso" ON "registro_peso"("pet_id", "data");

ALTER TABLE "registro_peso" ADD CONSTRAINT "fk_registro_peso_pet_id" FOREIGN KEY ("pet_id") REFERENCES "pet"("id") ON DELETE CASCADE ON UPDATE NO ACTION;
ALTER TABLE "registro_peso" ADD CONSTRAINT "fk_registro_peso_tutor_id" FOREIGN KEY ("tutor_id") REFERENCES "tutor"("id") ON DELETE SET NULL ON UPDATE NO ACTION;

-- O peso que já estava no cadastro de cada pet vira o primeiro ponto da curva.
INSERT INTO "registro_peso" ("pet_id", "data", "peso_kg")
SELECT "id", ("atualizado_em" AT TIME ZONE 'America/Sao_Paulo')::date, "peso_kg" FROM "pet" WHERE "peso_kg" IS NOT NULL;

-- ===== 20261128193000_escopos_do_dia_a_dia =====
-- O tutor também decide se a empresa vê o peso, a alimentação e as rotinas do pet.
ALTER TYPE "escopo_acesso" ADD VALUE 'PESO' BEFORE 'EDICAO_CLINICA';
ALTER TYPE "escopo_acesso" ADD VALUE 'ALIMENTACAO' BEFORE 'EDICAO_CLINICA';
ALTER TYPE "escopo_acesso" ADD VALUE 'ROTINAS' BEFORE 'EDICAO_CLINICA';

-- ===== 20261128194000_rotina_de_pesagem =====
-- Rotina "Pesar o pet": no Início vira o botão Pesar, que abre o registro de peso.
ALTER TYPE "tipo_rotina" ADD VALUE 'PESAGEM' BEFORE 'OUTRO';

-- ===== 20261128195000_peso_pela_clinica =====
-- Peso registrado pela clínica no atendimento: entra na curva do tutor com outra cor.
ALTER TABLE "registro_peso" ADD COLUMN "empresa_id" UUID;
ALTER TABLE "registro_peso" ADD CONSTRAINT "fk_registro_peso_empresa_id" FOREIGN KEY ("empresa_id") REFERENCES "empresa_enterprise"("id") ON DELETE SET NULL ON UPDATE NO ACTION;

-- ===== 20261128196000_diario_de_sintomas =====
-- Diário de sintomas da família (vômito, coceira...), com intensidade e foto, para mostrar ao veterinário.
CREATE TYPE "tipo_sintoma" AS ENUM ('VOMITO', 'DIARREIA', 'COCEIRA', 'FALTA_DE_APETITE', 'TOSSE', 'ESPIRRO', 'APATIA', 'MANCANDO', 'OUTRO');
CREATE TYPE "intensidade_sintoma" AS ENUM ('LEVE', 'MODERADA', 'FORTE');

CREATE TABLE "registro_sintoma" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "pet_id" UUID NOT NULL,
    "data_hora" TIMESTAMPTZ(6) NOT NULL,
    "tipo" "tipo_sintoma" NOT NULL,
    "intensidade" "intensidade_sintoma" NOT NULL,
    "descricao" VARCHAR(500),
    "foto_chave" VARCHAR(255),
    "tutor_id" UUID,
    "criado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "registro_sintoma_pkey" PRIMARY KEY ("id")
);

CREATE INDEX "ix_registro_sintoma_pet" ON "registro_sintoma"("pet_id", "data_hora");

ALTER TABLE "registro_sintoma" ADD CONSTRAINT "fk_registro_sintoma_pet_id" FOREIGN KEY ("pet_id") REFERENCES "pet"("id") ON DELETE CASCADE ON UPDATE NO ACTION;
ALTER TABLE "registro_sintoma" ADD CONSTRAINT "fk_registro_sintoma_tutor_id" FOREIGN KEY ("tutor_id") REFERENCES "tutor"("id") ON DELETE SET NULL ON UPDATE NO ACTION;

-- O tutor decide se a empresa vê os sintomas.
ALTER TYPE "escopo_acesso" ADD VALUE 'SINTOMAS' BEFORE 'EDICAO_CLINICA';

-- ===== 20261128197000_registro_do_cio =====
-- Cio das fêmeas: início e fim de cada ciclo, para a família ver a média (sem orientação médica).
CREATE TABLE "registro_cio" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "pet_id" UUID NOT NULL,
    "inicio" DATE NOT NULL,
    "fim" DATE,
    "observacao" VARCHAR(500),
    "tutor_id" UUID,
    "criado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "registro_cio_pkey" PRIMARY KEY ("id")
);

CREATE UNIQUE INDEX "uq_registro_cio" ON "registro_cio"("pet_id", "inicio");

ALTER TABLE "registro_cio" ADD CONSTRAINT "fk_registro_cio_pet_id" FOREIGN KEY ("pet_id") REFERENCES "pet"("id") ON DELETE CASCADE ON UPDATE NO ACTION;
ALTER TABLE "registro_cio" ADD CONSTRAINT "fk_registro_cio_tutor_id" FOREIGN KEY ("tutor_id") REFERENCES "tutor"("id") ON DELETE SET NULL ON UPDATE NO ACTION;

-- O tutor decide se a empresa vê o cio.
ALTER TYPE "escopo_acesso" ADD VALUE 'CIO' BEFORE 'EDICAO_CLINICA';

-- ===== 20261128198000_recado_para_quem_cuida =====
-- Ficha para quem cuida: recado do tutor (contato de emergência, manias, horários) no link por e-mail.
ALTER TABLE "compartilhamento_pet" ADD COLUMN "recado" VARCHAR(1000);

-- ===== 20261128199000_pet_sitter_por_um_periodo =====
-- Pet sitter por um período: um tutor do Jaguara cuida do pet entre as datas, depois de aceitar.
CREATE TYPE "status_cuidado" AS ENUM ('PENDENTE', 'ACEITO', 'RECUSADO', 'ENCERRADO');

CREATE TABLE "cuidado_temporario" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "pet_id" UUID NOT NULL,
    "tutor_id" UUID NOT NULL,
    "convidado_por_id" UUID NOT NULL,
    "inicio" DATE NOT NULL,
    "fim" DATE NOT NULL,
    "escopos" TEXT[] DEFAULT ARRAY[]::TEXT[],
    "status" "status_cuidado" NOT NULL DEFAULT 'PENDENTE',
    "criado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "respondido_em" TIMESTAMPTZ(6),

    CONSTRAINT "cuidado_temporario_pkey" PRIMARY KEY ("id")
);

CREATE INDEX "ix_cuidado_temporario_tutor" ON "cuidado_temporario"("tutor_id", "status");

ALTER TABLE "cuidado_temporario" ADD CONSTRAINT "fk_cuidado_temporario_pet_id" FOREIGN KEY ("pet_id") REFERENCES "pet"("id") ON DELETE CASCADE ON UPDATE NO ACTION;
ALTER TABLE "cuidado_temporario" ADD CONSTRAINT "fk_cuidado_temporario_tutor_id" FOREIGN KEY ("tutor_id") REFERENCES "tutor"("id") ON DELETE CASCADE ON UPDATE NO ACTION;
ALTER TABLE "cuidado_temporario" ADD CONSTRAINT "fk_cuidado_temporario_convidado_por_id" FOREIGN KEY ("convidado_por_id") REFERENCES "tutor"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- ===== 20261128200000_passeios_com_trajeto =====
-- Passeio gravado pelo GPS: tempo, distância, trajeto e as marcas de xixi e cocô.
CREATE TABLE "passeio" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "pet_id" UUID NOT NULL,
    "tutor_id" UUID,
    "inicio" TIMESTAMPTZ(6) NOT NULL,
    "fim" TIMESTAMPTZ(6) NOT NULL,
    "duracao_segundos" INTEGER NOT NULL,
    "distancia_metros" INTEGER NOT NULL,
    "trajeto" JSONB NOT NULL DEFAULT '[]',
    "marcas" JSONB NOT NULL DEFAULT '[]',
    "observacao" VARCHAR(500),
    "criado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "passeio_pkey" PRIMARY KEY ("id")
);

CREATE INDEX "ix_passeio_pet" ON "passeio"("pet_id", "inicio");

ALTER TABLE "passeio" ADD CONSTRAINT "fk_passeio_pet_id" FOREIGN KEY ("pet_id") REFERENCES "pet"("id") ON DELETE CASCADE ON UPDATE NO ACTION;
ALTER TABLE "passeio" ADD CONSTRAINT "fk_passeio_tutor_id" FOREIGN KEY ("tutor_id") REFERENCES "tutor"("id") ON DELETE SET NULL ON UPDATE NO ACTION;

-- ===== 20261128201000_quando_a_racao_acaba =====
-- Ração do pacote aberto: o app calcula quando acaba e lembra de comprar (na loja padrão, se houver).
CREATE TABLE "estoque_racao" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "pet_id" UUID NOT NULL,
    "pacote_gramas" INTEGER NOT NULL,
    "aberto_em" DATE NOT NULL,
    "consumo_diario_gramas" INTEGER,
    "empresa_id" UUID,
    "criado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "atualizado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "estoque_racao_pkey" PRIMARY KEY ("id")
);

CREATE UNIQUE INDEX "estoque_racao_pet_id_key" ON "estoque_racao"("pet_id");

ALTER TABLE "estoque_racao" ADD CONSTRAINT "fk_estoque_racao_pet_id" FOREIGN KEY ("pet_id") REFERENCES "pet"("id") ON DELETE CASCADE ON UPDATE NO ACTION;
ALTER TABLE "estoque_racao" ADD CONSTRAINT "fk_estoque_racao_empresa_id" FOREIGN KEY ("empresa_id") REFERENCES "empresa_enterprise"("id") ON DELETE SET NULL ON UPDATE NO ACTION;

-- ===== 20261128202000_turmas_e_entrada_da_diaria =====
-- Creche e hotel (testes de 26/11): a turma vira um tipo de recurso, com os pets dela; a diária
-- tem entrada e saída (check-in e check-out) em vez de um horário; e o agendamento pode ter mais
-- de um profissional.

-- Turma da creche: um recurso com vagas, horário por dia da semana (horario_atuacao) e os pets dela.
ALTER TYPE "tipo_recurso" ADD VALUE IF NOT EXISTS 'TURMA';

-- Diária: entrada a partir de e saída até. Saída depois da entrada é no mesmo dia (creche);
-- saída antes (ou igual), no dia seguinte (hotel). Vazio: o tutor escolhe a hora de chegada.
ALTER TABLE "servico" ADD COLUMN "hora_entrada" TIME(6);
ALTER TABLE "servico" ADD COLUMN "hora_saida" TIME(6);
ALTER TABLE "servico" ADD CONSTRAINT ck_servico_entrada_saida CHECK ((hora_entrada IS NULL) = (hora_saida IS NULL));

-- Pets de cada turma: a diária da creche usa o horário e a vaga da turma do pet.
CREATE TABLE "pet_turma" (
    "recurso_id" UUID NOT NULL,
    "pet_id" UUID NOT NULL,
    "desde" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "pk_pet_turma" PRIMARY KEY ("recurso_id", "pet_id")
);

CREATE INDEX "ix_pet_turma_pet" ON "pet_turma"("pet_id");

ALTER TABLE "pet_turma" ADD CONSTRAINT "fk_pet_turma_recurso_id" FOREIGN KEY ("recurso_id") REFERENCES "recurso"("id") ON DELETE CASCADE ON UPDATE NO ACTION;
ALTER TABLE "pet_turma" ADD CONSTRAINT "fk_pet_turma_pet_id" FOREIGN KEY ("pet_id") REFERENCES "pet"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- Mais profissionais no mesmo agendamento (cirurgia com anestesista, banho e tosa a quatro mãos),
-- cada um ocupado no mesmo intervalo.
CREATE TABLE "agendamento_profissional" (
    "agendamento_id" UUID NOT NULL,
    "funcionario_id" UUID NOT NULL,
    "data_hora_inicio" TIMESTAMPTZ(6) NOT NULL,
    "data_hora_fim" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "pk_agendamento_profissional" PRIMARY KEY ("agendamento_id", "funcionario_id")
);

ALTER TABLE "agendamento_profissional" ADD CONSTRAINT "fk_agendamento_profissional_agendamento_id" FOREIGN KEY ("agendamento_id") REFERENCES "agendamento"("id") ON DELETE CASCADE ON UPDATE NO ACTION;
ALTER TABLE "agendamento_profissional" ADD CONSTRAINT "fk_agendamento_profissional_funcionario_id" FOREIGN KEY ("funcionario_id") REFERENCES "funcionario_enterprise"("id") ON DELETE RESTRICT ON UPDATE NO ACTION;
ALTER TABLE "agendamento_profissional" ADD CONSTRAINT ex_agendamento_profissional_extra EXCLUDE USING gist (funcionario_id WITH =, tstzrange(data_hora_inicio, data_hora_fim) WITH &&);
ALTER TABLE "agendamento_profissional" ADD CONSTRAINT ck_agendamento_profissional_intervalo CHECK (data_hora_fim > data_hora_inicio);

-- ===== 20261128203000_atendimento_durante_a_estadia =====
-- Testes de 26/11: o pet em diária na creche (ou hospedado) pode ter banho, consulta ou avaliação
-- na mesma empresa durante a estadia. No banco, o pet não fica em dois atendimentos nem em duas
-- estadias ao mesmo tempo; estadia e atendimento em empresas diferentes são conferidos pela API.
ALTER TABLE agendamento DROP CONSTRAINT ex_agendamento_pet;
ALTER TABLE agendamento ADD CONSTRAINT ex_agendamento_pet EXCLUDE USING gist (pet_id WITH =, tstzrange(data_hora_inicio, data_hora_fim) WITH &&) WHERE (status = 'AGENDADO' AND NOT estadia);
ALTER TABLE agendamento ADD CONSTRAINT ex_agendamento_pet_estadia EXCLUDE USING gist (pet_id WITH =, tstzrange(data_hora_inicio, data_hora_fim) WITH &&) WHERE (status = 'AGENDADO' AND estadia);

-- Migração 20261128204000_estoque_e_reembolso
-- Testes de 27/11: o estoque ganha histórico (entrada, saída e contagem à mão, e a baixa da venda,
-- da reserva e da devolução, com o saldo depois de cada uma) e o mínimo para avisar; o pedido de
-- reembolso ganha a resposta da empresa e quem analisou.

CREATE TYPE "tipo_movimento_estoque" AS ENUM ('ENTRADA', 'SAIDA', 'CONTAGEM', 'VENDA', 'RESERVA', 'DEVOLUCAO');

-- Abaixo (ou igual) a este número, o produto aparece como "estoque baixo".
ALTER TABLE "produto" ADD COLUMN "estoque_minimo" INTEGER;
ALTER TABLE "produto" ADD CONSTRAINT ck_produto_estoque_minimo CHECK ("estoque_minimo" IS NULL OR "estoque_minimo" >= 0);

-- Cada movimentação, com sinal (+ entra, - sai) e o saldo depois dela. A contagem acerta o saldo
-- para o que foi contado na prateleira.
CREATE TABLE "movimento_estoque" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "produto_id" UUID NOT NULL,
    "tipo" "tipo_movimento_estoque" NOT NULL,
    "quantidade" INTEGER NOT NULL,
    "saldo" INTEGER NOT NULL,
    "motivo" VARCHAR(200),
    "usuario_id" UUID,
    "pedido_id" UUID,
    "atendimento_id" UUID,
    "criado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "pk_movimento_estoque" PRIMARY KEY ("id")
);

CREATE INDEX "ix_movimento_estoque_produto" ON "movimento_estoque"("produto_id", "criado_em" DESC);
ALTER TABLE "movimento_estoque" ADD CONSTRAINT ck_movimento_estoque_saldo CHECK ("saldo" >= 0);
ALTER TABLE "movimento_estoque" ADD CONSTRAINT ck_movimento_estoque_quantidade CHECK ("quantidade" <> 0 OR "tipo" = 'CONTAGEM');

ALTER TABLE "movimento_estoque" ADD CONSTRAINT "fk_movimento_estoque_produto_id" FOREIGN KEY ("produto_id") REFERENCES "produto"("id") ON DELETE CASCADE ON UPDATE NO ACTION;
ALTER TABLE "movimento_estoque" ADD CONSTRAINT "fk_movimento_estoque_usuario_id" FOREIGN KEY ("usuario_id") REFERENCES "usuario"("id") ON DELETE SET NULL ON UPDATE NO ACTION;
ALTER TABLE "movimento_estoque" ADD CONSTRAINT "fk_movimento_estoque_pedido_id" FOREIGN KEY ("pedido_id") REFERENCES "pedido"("id") ON DELETE SET NULL ON UPDATE NO ACTION;
ALTER TABLE "movimento_estoque" ADD CONSTRAINT "fk_movimento_estoque_atendimento_id" FOREIGN KEY ("atendimento_id") REFERENCES "atendimento"("id") ON DELETE SET NULL ON UPDATE NO ACTION;

-- Quem já controlava o estoque começa o histórico com a contagem de hoje.
INSERT INTO "movimento_estoque" ("produto_id", "tipo", "quantidade", "saldo", "motivo", "criado_em")
SELECT "id", 'CONTAGEM', "estoque", "estoque", 'Saldo no início do histórico', CURRENT_TIMESTAMP
FROM "produto" WHERE "estoque" IS NOT NULL;

-- Resposta ao pedido de reembolso (vai para o tutor) e quem da empresa analisou.
ALTER TABLE "solicitacao_reembolso" ADD COLUMN "resposta" VARCHAR(500);
ALTER TABLE "solicitacao_reembolso" ADD COLUMN "analisado_por_id" UUID;
ALTER TABLE "solicitacao_reembolso" ADD CONSTRAINT "fk_solicitacao_reembolso_analisado_por_id" FOREIGN KEY ("analisado_por_id") REFERENCES "usuario"("id") ON DELETE SET NULL ON UPDATE NO ACTION;

-- 29/11/2026: aparelho lembrado por 30 dias na verificação em duas etapas.
CREATE TABLE "dispositivo_confiavel" (
    "id" UUID NOT NULL DEFAULT gen_random_uuid(),
    "token" VARCHAR(255) NOT NULL,
    "usuario_id" UUID NOT NULL,
    "dispositivo" VARCHAR(255),
    "expira_em" TIMESTAMPTZ(6) NOT NULL,
    "criado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "dispositivo_confiavel_pkey" PRIMARY KEY ("id")
);
CREATE UNIQUE INDEX "dispositivo_confiavel_token_key" ON "dispositivo_confiavel"("token");
CREATE INDEX "ix_dispositivo_confiavel_usuario" ON "dispositivo_confiavel"("usuario_id");
ALTER TABLE "dispositivo_confiavel" ADD CONSTRAINT "fk_dispositivo_confiavel_usuario_id" FOREIGN KEY ("usuario_id") REFERENCES "usuario"("id") ON DELETE CASCADE ON UPDATE NO ACTION;

-- 29/11/2026: aviso lido no sino do app.
ALTER TABLE "notificacao" ADD COLUMN "lida_em" TIMESTAMPTZ(6);
CREATE INDEX "ix_notificacao_nao_lida" ON "notificacao"("destinatario_id") WHERE "status" = 'ENVIADA' AND "lida_em" IS NULL;

-- 29/11/2026: preços das assinaturas do Jaguara mudados pela administração.
CREATE TABLE "preco_plataforma" (
    "chave" VARCHAR(20) NOT NULL,
    "valor_mensal" DECIMAL(10,2) NOT NULL,
    "atualizado_por_id" UUID,
    "atualizado_em" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "preco_plataforma_pkey" PRIMARY KEY ("chave"),
    CONSTRAINT "ck_preco_plataforma_chave" CHECK ("chave" IN ('PANTERA', 'ESSENCIAL', 'EQUIPE', 'CLINICA')),
    CONSTRAINT "ck_preco_plataforma_valor" CHECK ("valor_mensal" > 0)
);
