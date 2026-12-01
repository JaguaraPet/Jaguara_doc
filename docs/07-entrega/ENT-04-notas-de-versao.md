# ENT-04 · Notas de versão

| Campo | Valor |
|---|---|
| Projeto | Jaguara |
| Documento | ENT-04 · Notas de versão |
| Versão | 1.4 |
| Status | Em revisão |
| Autores | Ricardo Guilhen |
| Data | 01/12/2026 |
| Tarefa Jira | JAG-80 |
| Padrão de referência | Keep a Changelog 1.1 e Versionamento Semântico 2.0 |

## Histórico de revisões

| Versão | Data | Autor | Descrição |
|---|---|---|---|
| 0.1 | 01/11/2026 | Ricardo Guilhen | Estrutura e escopo planejado da v1.0. |
| 1.0 | 01/12/2026 | Ricardo Guilhen | Notas da versão 1.0.0: funcionalidades por público, qualidade, compatibilidade, limitações conhecidas e o que vem depois; testes de 26/11 (seletores no app, barra do topo em todas as telas, pedido em janela com mais profissionais e recursos, turmas da creche, entrada e saída da diária, histórico completo dos cartões); testes de 27/11 (pedido pelo cartão com valor, serviços durante a estadia, Hospedagem e creche, estoque com histórico, resposta ao reembolso, valor na linha do tempo, stories do aniversário). |
| 1.1 | 01/12/2026 | Nathan Rodrigues | Rotina: Pôr no Google Agenda no lugar da sincronização; importar a agenda pessoal saiu, porque traria compromissos que não são do pet. |
| 1.2 | 01/12/2026 | Ricardo Guilhen | Mudanças do teste em produção (28 e 29/11): site em página única com Baixar o app, instalação no iPhone pelo Safari, menu da conta no topo; contagem de testes atualizada; pagamento real pelo Mercado Pago validado (sai da lista de limitações). |
| 1.3 | 01/12/2026 | Ricardo Guilhen | Data de entrada em produção (28/11) e de fechamento da versão (01/12) explicadas no topo da 1.0.0. |
| 1.4 | 01/12/2026 | Ricardo Guilhen | Ajustes do ensaio do pitch: notificações em Recentes e Antigas com apagar e limpeza de 30 dias, pagamentos pendentes no Início, telas que se atualizam sozinhas no app e na web e link de compartilhamento só por e-mail. |

Todas as mudanças relevantes do Jaguara são registradas aqui. As versões seguem o Versionamento Semântico (`MAIOR.MENOR.CORREÇÃO`).

## [1.0.0] · 01/12/2026

Em produção desde 28/11/2026 (marco M7 do [GES-03](../01-gestao/GES-03-cronograma.md)); a versão fecha em 01/12/2026, último dia da Sprint 9, com as correções do teste em produção.

Primeira versão do Jaguara: o app do tutor (Android e na web), a web Enterprise para empresas e funcionários, o site com a página de cada empresa, a área de administração da plataforma e a API que atende todos. Contrato da API: versão 1.84.0 do [`openapi.yaml`](../03-arquitetura/api/openapi.yaml).

### Adicionado: app do tutor

- Tela Hoje: o dia de cada pet em abas (Rotina, Agenda e Vacinas), com remédios e rotinas marcados em um toque ("Dei" e "Feito"), quem da família já fez, vacinas que vencem e os próximos agendamentos com confirmação de presença; o botão de + fixo abre as ações principais.
- Identidade visual Selvagem, com modo claro e escuro (igual ao celular, claro ou escuro), ícones vetoriais e animações simples.
- Perfil do pet em abas (Resumo, Saúde, Dia a dia e Família), cadastro de medicamento em etapas e o voltar no topo de cada tela.
- Configurações num lugar só e Meus dados, para mudar o nome e o telefone.
- Criador de rotinas com modelos editáveis (passeio, banho, antipulgas, vermífugo e outros), sem recomendação veterinária, e lembretes de cada rotina.
- Avaliação de 1 a 5 depois do atendimento, com o resumo do que a empresa fez e o atalho "Agendar de novo".
- Busca por perto, com distância, nota dos tutores e preço "a partir de"; só empresas com CNPJ verificado aparecem.
- Foto do pet, catálogo com 20 espécies e mais de 500 raças (140 de cachorro, 60 de gato, aves, répteis, anfíbios como o axolote, animais de fazenda e silvestres como a onça-pintada, para clínicas de silvestres), busca de raça e raça escrita pelo tutor; a espécie fica travada depois do cadastro.
- Vacinas registradas pela clínica entram na carteira com o selo "verificada pela clínica".
- Álbum de fotos do pet, que aparece na linha do tempo, e cartão de aniversário para compartilhar.
- "Quem cuida hoje" para a família dividir o dia do pet (passar o dia avisa a outra pessoa), quem faz cada tarefa do dia, foto de perfil de cada pessoa da família e lembrete do tempo desde o último banho ou consulta.
- Aviso de pet perdido com página pública, cartaz para imprimir e QR Code.
- Assistente virtual que considera vacinas, remédios, rotinas e próximos agendamentos do pet.
- Versão do app no navegador (`tutor.<domínio>`), que atende também o iPhone.
- Conta: cadastro com aceite dos termos, confirmação por e-mail, login com bloqueio depois de 5 erros, login com Google e Apple, recuperação de senha (também com a conta aberta, sempre pelo link do e-mail) e aceite obrigatório quando os termos mudam (UC-01, UC-02, UC-03, RF46).
- Pets: lista com filtro por situação, cadastro com foto, espécie e raça, edição, arquivamento e desarquivamento, exclusão do pet sem histórico, e responsáveis que dividem os cuidados (UC-04, UC-05).
- Saúde: vacinas com próxima dose, medicamentos com lembrete por dose, exames com laudo, alergias e restrições com destaque das graves, documentos de até 10 MB e linha do tempo (UC-12 a UC-14, UC-34 a UC-37).
- Rotina: agenda de eventos por pet, cada compromisso futuro levado ao Google Agenda com um toque, notificações push e por e-mail com preferências por tipo (os dois canais e até 5 horários de aviso, com tempo próprio) e "lembrar daqui a 15 min", e plano alimentar com registro das refeições (UC-08, UC-09, UC-10, UC-31).
- Gastos: despesas por categoria e relatório mensal em PDF (UC-06, UC-07).
- Serviços: busca de empresas por nome e categoria, catálogo, solicitação com horários livres, acompanhamento com histórico e cancelamento, e pagamento com PIX, cartão ou boleto (UC-33, UC-40, UC-42, UC-44).
- Compartilhamento do perfil do pet por escopo e validade, com revogação (UC-11).
- Chat com as empresas e assistente virtual do plano PANTERA (UC-43).
- Privacidade: consentimentos, exportação dos dados e exclusão da conta (UC-46).

- Datas, horas, peso e quantidades também se escolhem tocando: calendário (com Hoje e Ontem), grade de horas e minutos e − e + em todos os formulários.
- A barra do topo do Início (foto, +, Pantera e notificações) em todas as telas; nas telas de um pet, o + já vem com ele.
- Passar o dia também quando ninguém pegou; Marcar todos ao compartilhar; ver a página do link logo depois de compartilhar por e-mail; xixi e cocô no passeio mesmo sem GPS.
- Diária só pelo dia quando a empresa define a entrada e a saída (ou pela turma do pet, na creche).

- Banho, tosa ou consulta durante a estadia, com o horário marcado pela empresa; o total estimado já soma.
- Linha do tempo com o valor e a situação de cada atendimento; tocar abre o que foi feito e o que falta pagar.
- Resposta do reembolso no pagamento; aniversário em imagem vertical para os stories.

- Notificações em Recentes (até 7 dias), Antigas (até 30 dias, depois apagadas sozinhas) e Próximos; apagar um aviso ou todos os lidos; a lista se atualiza quando chega um aviso.
- Pagamentos pendentes no Início, com o total e o atalho para pagar.
- Pedidos, agendamentos, avisos e pagamentos se atualizam sozinhos com a tela aberta, sem sair e voltar.

### Adicionado: web Enterprise

- Menu da conta pelo nome no topo (Meus dados, Perfil da empresa, Plano, Configurações e Ajuda e suporte); no celular esses itens ficam no Menu.
- Tela Hoje com a agenda do dia, os pedidos para responder ali mesmo, cobranças em aberto, vacinas vencendo e o faturamento da semana; menu por área (Operação, Clientes, Gestão e Conta).
- Identidade visual Selvagem, com modo claro e escuro; topo e menu parados e listas que rolam por dentro, com busca, filtros e páginas; abas nas telas cheias e formulários longos em etapas (registro do atendimento, perfil da empresa); voltar no topo.
- Agenda semanal com colunas iguais e o dia de hoje marcado.
- Cadastro de pet pela tela de Pets, para tutor já cadastrado ou novo (com o termo assinado no balcão ou o link), e página pública do termo do cliente (`/termo/<código>`).
- Logo da empresa na página pública e no topo; quem está logado no topo; atividade da equipe (quem fez o quê e quando); Configurações com meus dados, aparência, segurança e privacidade.
- Cadastro seguro: CNPJ conferido na Receita (ativo e do ramo pet), verificação automática do sócio ou análise da equipe, e contestação de CNPJ já cadastrado.
- Verificação em duas etapas por aplicativo autenticador, obrigatória na conta da empresa, com códigos de recuperação.
- Planos Essencial, Equipe e Clínica com 14 dias de teste grátis, cobrança mensal no Mercado Pago e limite de usuários.
- Recebimento direto: a empresa conecta a conta do Mercado Pago e os pagamentos do app caem nela, com a taxa da plataforma (API de Orders).
- Atendimento estruturado que leva vacina, exame e receita à carteira do pet; lembretes de 24 h e 2 h para o tutor.
- Avaliações dos tutores com resposta da empresa; perfil público editável e página `/e/<endereço>` para divulgar.
- Pedidos, vendas, agenda, Hoje e pagamentos se atualizam sozinhos a cada 20 segundos e ao voltar para a aba, sem F5.
- Importação de clientes e pets por planilha e termo de consentimento assinado anexado como arquivo.
- Demonstração pública: uma clínica de exemplo por visitante, por 48 horas, com "Ver como tutor"; a tutora da demonstração tem o PANTERA para testar o assistente virtual, com o mesmo limite diário de mensagens.
- Cadastro da empresa, login, primeiro acesso dos funcionários e recuperação de senha (UC-19, UC-32, UC-03).
- Menu e telas por permissão do perfil; perfis de acesso com permissões por módulo (UC-16, RN20).
- Catálogo de serviços e recursos em telas próprias, com exclusão confirmada e os horários de cada sala ou equipamento, horários de atuação, agenda semanal e novo agendamento sem sobreposição (UC-24, UC-38, UC-39).
- Agenda com o detalhe de cada agendamento, remarcação e cancelamento com motivo, com aviso ao tutor, e o selo de presença confirmada (UC-24, UC-49).
- Correção dos dados de clientes e funcionários, horários de atuação alteráveis com aviso dos agendamentos do período, exames e alergias alteráveis e excluíveis, e integrações e webhooks com alterar e excluir (UC-19, UC-21, UC-24, UC-27, UC-30, UC-36, UC-37).
- Termo de consentimento presencial em PDF para imprimir e comprovante com código QR de revogação (UC-21).
- Padrão de telas: cadastros em tela própria com Voltar e ações curtas em janela de confirmação.
- Solicitações dos tutores com aceite, recusa com motivo e proposta de outro horário com os horários livres, que o tutor aceita no app (UC-41).
- Registro de atendimento com itens cobrados e alteração auditada (UC-23).
- Clientes com consentimento digital, presencial (com o termo anexado) ou por importação, pets de clientes sem conta e pets vinculados com o que o tutor liberou (UC-20 a UC-22).
- Chat em tempo real, pagamentos recebidos, indicadores e relatórios em PDF (UC-17, UC-18, UC-43, UC-45).
- Privacidade da conta da empresa (UC-46), com exclusão da conta marcada para 30 dias e prazo para desistir.
- Venda no balcão com cadastro do cliente na hora e comprovante do Recebi no local pela câmera do celular ou do computador.
- Curva de peso do pet no app: a família registra o peso (um por dia, também pelo botão +) e vê a curva de 3 meses, 6 meses, 1 ano ou tudo, com o peso atual e a diferença para a pesagem anterior; o peso mais recente vai para o cadastro do pet.
- Rotina Pesar o pet (o Início mostra Pesar e salvar o peso marca a rotina) e peso registrado pela clínica no atendimento, com outra cor na curva.
- Diário de sintomas com intensidade e foto, cio das fêmeas com a média dos ciclos e resumo para a consulta (texto para mandar ao veterinário); sintomas e cio só vão para empresas com o escopo próprio.
- Passeios com trajeto no mapa (OpenStreetMap), tempo, distância, marcas de xixi e cocô e a rotina de Passeio marcada sozinha; pet sitter por um período, com aceite, que cuida do dia a dia sem mexer nos dados da família; quando a ração acaba, com o lembrete 5 dias antes e a loja padrão.
- Ficha para quem cuida por e-mail: rotinas, alimentação, peso e um recado do tutor no link.
- Compartilhamento do dia a dia com a empresa: o tutor decide se a clínica vê o peso, a alimentação e as rotinas do pet (escopos novos, só para empresas); a Enterprise mostra a aba Dia a dia no perfil do pet, só para ler.
- Menu da Gestão mais curto: Equipe junta Pessoas, Perfis de acesso e Atividade, e Indicadores junta o Painel e os Relatórios, em abas; na agenda semanal, a coluna só abre com o mouse parado nela.
- Catálogo com as quatro abas em linhas, com busca e filtros por categoria, tipo ou serviço e situação; agenda semanal que mantém o dia aberto enquanto o mouse anda pela semana; troca de abas animada, com a pílula deslizando até a aba escolhida.

- Pedido aceito numa janela: mais de um profissional no mesmo horário, a sala e os recursos separados por tipo; na estadia, só a vaga.
- Turmas da creche: vagas, horário por dia da semana e os pets de cada turma; a diária usa o horário e a vaga da turma do pet.
- Entrada e saída (check-in e check-out) na diária; banho, consulta ou avaliação durante a estadia na mesma empresa.
- Cartão do pet com sexo, raça inteira e o que o tutor liberou; histórico completo de cada cartão das abas Saúde e Dia a dia, com filtros.

- Pedido aberto pelo cartão, com o valor estimado; na janela, aceitar, propor outra data e recusar.
- Hospedagem e creche numa tela própria (diárias, turmas e baias), separada do Catálogo e do Expediente.
- Estoque com entrada, saída, contagem, mínimo e histórico (vendas, reservas e devoluções com o saldo depois).
- Resposta ao reembolso: aprovar devolve pelo Mercado Pago (ou no local); negar exige explicação.

### Adicionado: site e instalação

- Site em uma página só para tutores e empresas (`jaguarapet.com.br`): telas reais do app e do Enterprise, os pets, como funciona, os planos com os preços definidos na administração e as perguntas frequentes; o antigo `/empresas` leva à parte das empresas.
- Baixar o app: Android pelo APK (fora da Play Store, com a explicação de como permitir a instalação) e iPhone pelo Safari, com um guia na tela que mostra os toques de Compartilhar e Adicionar à Tela de Início; no computador, QR Code para abrir no celular.
- App instalado no iPhone com a barra de status na cor do tema e a tela abaixo do recorte da câmera.

### Adicionado: administração da plataforma

- Verificação de empresas e contestações de CNPJ.
- Monitoramento e logs de auditoria, chamados de suporte com intervenções auditadas, integrações, webhooks, gestão de contas e permissões globais (UC-25 a UC-30).

### Segurança e privacidade

- Senhas com Argon2id, tokens de acesso curtos com renovação, revogação de sessões e encerramento das sessões quando o perfil muda.
- CPF, credenciais de integração, tokens do Mercado Pago das empresas e segredos da verificação em duas etapas cifrados no banco (AES-256-GCM), arquivos por URL assinada e webhooks de pagamento com assinatura conferida.
- Verificação em duas etapas (TOTP, RFC 6238) e cadastro seguro de empresas.
- Auditoria das ações sensíveis na mesma transação da mudança.

### Qualidade

- 535 testes unitários e 313 de integração na API, com 72% de cobertura de linhas nos testes de unidade.
- 207 testes de componentes no app e 214 na web; 10 testes de ponta a ponta com Playwright na web (computador e celular) e 5 fluxos do Maestro para o app, que rodam em aparelho ou emulador.
- Os 140 casos de teste do TST-02 da v1.0 automatizados e aprovados ([TST-03](../06-testes/TST-03-relatorio-de-testes.md)).

### Compatibilidade

- App: Android 10 ou superior, pelo APK do site; no iPhone, instalado pelo Safari na tela de início (iOS 16.4 ou superior), ou no navegador.
- Web: as duas últimas versões de Chrome, Edge, Firefox e Safari, de 360 a 1920 px.

### Limitações conhecidas

| Limitação | Contorno |
|---|---|
| O login com Google e Apple depende dos IDs de cliente no build e na API (ENT-01) | Sem eles, entrar com e-mail e senha |
| O app não está na App Store nem na Play Store na v1.0 | Android pelo APK do site; iPhone instalado pelo Safari, com o guia de instalação na tela |
| O memorial e o falecimento do pet saíram do produto e do banco | — |
| O Jaguara registra o pagamento, mas não emite nota fiscal: a NFS-e do serviço é da empresa, pelo sistema da prefeitura ou pelo emissor dela | Emitir a nota fora do Jaguara; a emissão por um emissor com API fica para depois |

### Próximos passos

- Execução dos fluxos do Maestro na CI com emulador.
- Leitura por IA da carteira de vacinação em papel, peso e sintomas no acompanhamento do pet.
- Agenda por profissional para o tutor escolher, retorno e recorrência de serviços e orçamento.
- Primeiros passos guiados para a empresa nova.
- Emissão da nota fiscal de serviço (NFS-e) por um emissor com API, com o certificado digital de cada empresa.

## Documentação

### 2026-12-01

- Manuais do tutor ([ENT-02](ENT-02-manual-tutor.md)) e da empresa ([ENT-03](ENT-03-manual-enterprise.md)), guia de implantação ([ENT-01](ENT-01-implantacao.md)) e relatório de testes ([TST-03](../06-testes/TST-03-relatorio-de-testes.md)) da v1.0.

### 2026-11-01

- Documentação do projeto padronizada e publicada no repositório `Jaguara_doc` ([ADR-003](../03-arquitetura/adr/ADR-003-padrao-de-documentacao.md)).
