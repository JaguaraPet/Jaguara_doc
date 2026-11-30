# TST-02 · Casos de teste

| Campo | Valor |
|---|---|
| Projeto | Jaguara |
| Documento | TST-02 · Casos de teste |
| Versão | 3.6 |
| Status | Em revisão |
| Autores | Micaela Dorneles, Miguel Drozino, Nathan Rodrigues, Ricardo Guilhen |
| Data | 14/11/2026 |
| Tarefa Jira | JAG-73, JAG-216, JAG-217 |
| Padrão de referência | ISO/IEC/IEEE 29119-3, especificação de casos de teste |

## Histórico de revisões

| Versão | Data | Autor | Descrição |
|---|---|---|---|
| 1.0 | 01/11/2026 | Ricardo Guilhen | Casos de teste derivados dos cenários Gherkin do REQ-05. |
| 1.1 | 14/11/2026 | Ricardo Guilhen | Casos de UC-21 ajustados ao cliente sem conta e CT-21-03 (ADR-010, item 3). |
| 1.2 | 14/11/2026 | Ricardo Guilhen | CT-21 refeitos para o consentimento do cliente (RN41) e CT-01-03 e CT-46-03 para o aceite dos termos (RN42). |
| 1.3 | 14/11/2026 | Ricardo Guilhen | CT-02-03 e CT-02-04 para o login social (RF46). |
| 3.3 | 01/12/2026 | Ricardo Guilhen | Casos de teste da v1.0 que entraram depois de 14/11 (CT-32-03 a CT-60-02, 32 casos); CT-15 fora da v1.0 com o memorial. |
| 3.4 | 01/12/2026 | Ricardo Guilhen | CT-61 a CT-63: estadias por diária, produtos sem marketplace e recebimento no local (7 casos). |
| 3.5 | 01/12/2026 | Ricardo Guilhen | CT-39-03, CT-39-04, CT-40-03, CT-64-01, CT-64-02, CT-65-01 e CT-65-02 (visitas, recursos ao mesmo tempo, planos mensais, receita e conta do Jaguara); CT-44 pela página do Mercado Pago. |
| 3.6 | 01/12/2026 | Nathan Rodrigues | CT-09-01 e CT-09-02 do UC-09 novo (Pôr compromisso no Google Agenda); importar a agenda pessoal saiu, porque traria compromissos que não são do pet. |

## 1. Objetivo

Especificar os casos de teste de sistema e de aceitação do Jaguara. Cada caso deriva de um cenário Gherkin do [REQ-05](../02-requisitos/REQ-05-historias-de-usuario.md); a estratégia e os critérios de entrada e saída estão no [TST-01](TST-01-plano-de-testes.md).

## 2. Convenções

- `CT-nn-01` é o cenário de sucesso da história `US-nn`; `CT-nn-02` é o cenário de exceção.
- **Prioridade** herda a prioridade MoSCoW do requisito: casos *Must* entram na regressão de toda sprint.
- **Nível:** sistema (API e interface integradas); os mesmos cenários são automatizados em testes de API (Jest + Supertest) e, nos fluxos críticos, em testes de ponta a ponta.
- O resultado de cada execução é registrado no [TST-03](TST-03-relatorio-de-testes.md).

## 3. Casos de teste

| ID | História | Regra | Prioridade | Tipo | Pré-condição | Ação | Resultado esperado |
|---|---|---|---|---|---|---|---|
| CT-01-01 | US-01 | RN01 | Must | Positivo | Não existe conta com o cpf informado | O visitante informa os dados obrigatórios e confirma o e-mail recebido | A conta do tutor fica com status ativa |
| CT-01-02 | US-01 | RN01 | Must | Negativo | Já existe um tutor com o cpf informado | O visitante tenta concluir o cadastro | O sistema recusa o cadastro e informa que o cpf já está em uso |
| CT-01-03 | US-01 | RN42 | Must | Negativo | O visitante preencheu os dados obrigatórios | Tenta concluir o cadastro sem marcar o aceite dos termos de uso e da política de privacidade | O sistema não conclui o cadastro |
| CT-02-01 | US-02 | RN03 | Must | Positivo | O usuário possui conta ativa | Informa e-mail e senha corretos | O sistema cria a sessão e exibe a tela inicial do perfil do usuário |
| CT-02-02 | US-02 | RN03 | Must | Negativo | O usuário errou a senha quatro vezes seguidas | Informa a senha errada pela quinta vez | A conta fica bloqueada por 5 minutos |
| CT-02-03 | US-02 | RN42 | Could | Positivo | O tutor já ligou a conta Google à conta do Jaguara | Escolhe "Continuar com Google" e se autentica no provedor | O sistema cria a sessão e exibe a tela inicial do tutor |
| CT-02-04 | US-02 | RN01 | Could | Negativo | Existe conta do Jaguara com o e-mail da conta Google e sem identidade ligada | O tutor entra com Google pela primeira vez | O sistema pede a senha da conta do Jaguara antes de ligar a identidade |
| CT-03-01 | US-03 | RN05 | Must | Positivo | O usuário recebeu o link de recuperação há menos de 2 horas | Define uma senha diferente das três últimas | A nova senha passa a valer e o link deixa de funcionar |
| CT-03-02 | US-03 | RN05 | Must | Negativo | O link de recuperação foi emitido há mais de 2 horas | O usuário tenta redefinir a senha | O sistema recusa e orienta a solicitar um novo link |
| CT-04-01 | US-04 | RN07 | Must | Positivo | O tutor está autenticado | Cadastra um pet escolhendo espécie e raça da lista | O pet é criado com o tutor como responsável principal |
| CT-04-02 | US-04 | RN08 | Must | Negativo | O pet possui vacinação registrada | O tutor solicita a exclusão definitiva | O sistema impede a exclusão e oferece o arquivamento |
| CT-05-01 | US-05 | RN09 | Should | Positivo | O pet tem um responsável principal | O tutor adiciona outro tutor cadastrado como responsável adicional | O novo vínculo fica ativo e o convidado passa a ver o pet |
| CT-05-02 | US-05 | RN09 | Should | Negativo | O pet tem um único responsável principal | Esse responsável tenta remover o próprio vínculo | O sistema impede a remoção |
| CT-06-01 | US-06 | RN10 | Should | Positivo | O tutor tem um pet cadastrado | Registra valor, data e categoria da despesa | A despesa aparece no histórico financeiro do pet |
| CT-06-02 | US-06 | RN10 | Should | Negativo | O tutor está no cadastro de despesa | Tenta salvar sem informar a categoria | O sistema não salva e pede a categoria |
| CT-07-01 | US-07 | RN11 | Should | Positivo | O pet tem despesas no período escolhido | O tutor gera o relatório e escolhe exportar em pdf | O sistema gera um pdf com as despesas e o total por categoria |
| CT-07-02 | US-07 | RN11 | Should | Negativo | O pet não tem despesas no período escolhido | O tutor gera o relatório | O sistema informa que não há dados para o período |
| CT-08-01 | US-08 | RN12 | Should | Positivo | O pet tem plano com limite diário de 300 g e nenhum consumo no dia | O tutor registra uma refeição de 200 g | A refeição é registrada e o consumo do dia passa a ser 200 g |
| CT-08-02 | US-08 | RN12 | Should | Negativo | O pet já consumiu 250 g de um limite diário de 300 g | O tutor registra uma refeição de 100 g | A refeição é registrada e o sistema alerta que o limite foi excedido |
| CT-09-01 | US-09 | RN13 | Could | Positivo | O pet tem um banho marcado para amanhã às 10h no Pet Shop Patas | O tutor toca em Pôr no Google Agenda | O Google Agenda abre com "Banho", amanhã das 10h às 11h, no Pet Shop Patas |
| CT-09-02 | US-09 | RN13 | Could | Negativo | O tutor tem outros compromissos no Google Agenda | Abre a aba Agenda do Jaguara | Só aparecem os compromissos dos pets; nada é lido do Google |
| CT-10-01 | US-10 | RN14 | Must | Positivo | O pet não tem compromisso às 10h de sábado | O tutor cria uma consulta para esse horário | O evento é criado e o lembrete é agendado |
| CT-10-02 | US-10 | RN14 | Must | Negativo | O pet já tem um compromisso às 10h de sábado | O tutor cria outro evento no mesmo horário | O sistema impede o cadastro por conflito de agenda |
| CT-10-03 | US-10 | RN14 | Should | Positivo | O tutor tem uma consulta às 10h de sábado | Muda a consulta para as 9h | O evento muda de horário sem acusar conflito com ele mesmo e o lembrete passa para o horário novo |
| CT-11-01 | US-11 | RN15 | Should | Positivo | O tutor está no perfil do pet | Compartilha apenas vacinas e alergias com um e-mail | O destinatário recebe acesso somente a vacinas e alergias |
| CT-11-02 | US-11 | RN15 | Should | Negativo | Um compartilhamento libera apenas vacinas | O destinatário tenta abrir os exames do pet | O sistema nega o acesso |
| CT-12-01 | US-12 | RN16 | Must | Positivo | O pet tem três vacinações válidas | O tutor abre o histórico de vacinação | O sistema lista as três vacinações em ordem de aplicação |
| CT-12-02 | US-12 | RN16 | Must | Negativo | Uma das vacinações foi marcada como inválida | O tutor abre o histórico de vacinação | A vacinação inválida não é exibida |
| CT-13-01 | US-13 | RN17 | Must | Positivo | O tutor está no cadastro de vacinação | Informa vacina, data de aplicação, responsável e próxima dose | A vacinação é registrada e o lembrete da próxima dose é agendado |
| CT-13-02 | US-13 | RN17 | Must | Negativo | O tutor está no cadastro de vacinação | Tenta salvar sem informar o responsável pela aplicação | O sistema rejeita o cadastro |
| CT-14-01 | US-14 | RN18 | Must | Positivo | O tutor cadastra um medicamento de 8 em 8 horas | Salva o tratamento | O sistema agenda os lembretes para os responsáveis do pet |
| CT-14-02 | US-14 | RN18 | Must | Negativo | O tratamento tem lembretes futuros | O tutor finaliza o tratamento | Os lembretes pendentes são cancelados |
| CT-15-01 | US-15 | RN19 | Won't (fora da v1.0) | Positivo | O pet tem status falecido | O tutor cria o memorial com uma foto e um texto | O memorial é salvo e exibido no perfil do pet |
| CT-15-02 | US-15 | RN19 | Won't (fora da v1.0) | Negativo | O pet tem status ativo | O tutor tenta criar o memorial | O sistema bloqueia o memorial |
| CT-16-01 | US-16 | RN20 | Must | Positivo | A empresa tem o perfil atendente definido | Atribui esse perfil a um funcionário | As permissões do perfil passam a valer para o funcionário |
| CT-16-02 | US-16 | RN20 | Must | Negativo | A empresa não definiu o perfil gerente | Tenta atribuir esse perfil | O sistema recusa a alteração |
| CT-17-01 | US-17 | RN21 | Could | Positivo | A empresa tem atendimentos no mês | Seleciona os indicadores de atendimento e faturamento | O sistema exibe os dashboards só com os dados da empresa |
| CT-17-02 | US-17 | RN21 | Could | Negativo | A empresa está no módulo de bi | Tenta consultar indicadores de outra empresa | O sistema bloqueia o acesso |
| CT-18-01 | US-18 | RN22 | Should | Positivo | O usuário tem permissão de relatórios | Gera o relatório de atendimentos do mês | O relatório é exibido |
| CT-18-02 | US-18 | RN22 | Should | Negativo | O funcionário não tem permissão de relatórios | Tenta gerar um relatório | O sistema bloqueia a ação |
| CT-19-01 | US-19 | RN23 | Must | Positivo | A empresa tem perfis de acesso definidos | Cadastra um funcionário com perfil válido e ele confirma o e-mail | O funcionário fica ativo com o perfil escolhido |
| CT-19-02 | US-19 | RN23 | Must | Negativo | O funcionário está com sessão ativa | A empresa remove o funcionário | Todas as sessões dele são revogadas imediatamente |
| CT-19-03 | US-19 | RN20 | Should | Positivo | O funcionário está com sessão ativa | A empresa corrige o nome e o cargo dele | Os dados mudam e a sessão dele continua valendo |
| CT-20-01 | US-20 | RN24 | Should | Positivo | A empresa tem pets com agendamento ou compartilhamento ativo | O funcionário abre a lista de pets vinculados | O sistema lista somente esses pets |
| CT-20-02 | US-20 | RN24 | Should | Negativo | O pet não tem atendimento nem compartilhamento com a empresa | O funcionário tenta abrir os dados do pet | O sistema nega o acesso |
| CT-21-01 | US-21 | RN41 | Should | Positivo | O cliente assinou o termo de consentimento da empresa | O funcionário anexa a cópia digitalizada e completa o cadastro com nome, CPF e contato | O cliente é salvo com o consentimento registrado com a versão do termo, o meio de coleta e a prova |
| CT-21-02 | US-21 | RN25 | Should | Negativo | O cliente ainda não consentiu | A empresa tenta cadastrar um pet ou um agendamento para ele | O sistema bloqueia a gravação e mantém só nome e contato no pré-cadastro |
| CT-21-03 | US-21 | RN09 | Should | Positivo | A empresa cadastrou um cliente sem conta e um pet dele | O cliente cria a conta de tutor com o e-mail do cadastro | O cadastro fica ligado ao tutor, que passa a ser o responsável principal do pet |
| CT-21-04 | US-21 | RN41 | Should | Positivo | A empresa enviou o link do termo ao cliente | O cliente marca "Concordo" na página do link | O consentimento é registrado com data, hora, IP e versão e o cadastro é liberado |
| CT-21-05 | US-21 | RN41 | Should | Negativo | Um pré-cadastro está pendente há mais de 7 dias | A rotina diária de limpeza é executada | O pré-cadastro é excluído e a empresa é avisada |
| CT-21-06 | US-21 | RN41 | Should | Positivo | O cliente tem consentimento vigente | Usa o link de revogação do comprovante | O consentimento fica revogado com data, o cliente é inativado e a empresa é avisada |
| CT-21-07 | US-21 | RN41 | Should | Positivo | A empresa tem um cliente com consentimento vigente e outro em pré-cadastro | Corrige nome e contato do primeiro e tenta pôr observações no segundo | O primeiro é alterado; o segundo recusa as observações até o aceite |
| CT-21-08 | US-21 | RN41 | Should | Positivo | A empresa vai colher o consentimento no balcão | Imprime o termo e cadastra o cliente com a cópia assinada | O termo sai em PDF com os dados da empresa e do cliente, e o cadastro mostra o comprovante com o QR de revogação |
| CT-22-01 | US-22 | RN26 | Should | Positivo | A empresa tem compartilhamento ativo com o pet | O funcionário abre o perfil do pet | O sistema exibe as seções liberadas pelo tutor |
| CT-22-02 | US-22 | RN26 | Should | Negativo | A empresa não tem autorização sobre o pet | O funcionário tenta abrir o perfil completo | O sistema nega o acesso |
| CT-23-01 | US-23 | RN27 | Must | Positivo | O agendamento de banho foi contratado por r$ 60,00 e o preço atual é r$ 70,00 | O funcionário registra o atendimento | O item é cobrado por r$ 60,00 |
| CT-23-02 | US-23 | RN28 | Must | Negativo | O atendimento está finalizado | O funcionário tenta alterar as observações sem justificativa | O sistema bloqueia e exige alteração com auditoria |
| CT-24-01 | US-24 | RN29 | Must | Positivo | O profissional não tem horário às segundas pela manhã | A empresa cadastra o horário das 8h às 12h | O horário de atuação é registrado |
| CT-24-02 | US-24 | RN29 | Must | Negativo | O profissional já tem atendimento às 14h | A empresa remarca outro agendamento para 14h com o mesmo profissional | O sistema bloqueia a alteração por conflito |
| CT-24-03 | US-24 | RN38 | Should | Positivo | Há um agendamento futuro feito pela empresa | A empresa remarca e depois cancela com motivo | O tutor recebe um aviso em cada mudança, com o horário novo e o motivo; o horário fica livre |
| CT-24-04 | US-24 | RN29 | Should | Positivo | O profissional atende às segundas das 8h às 12h e tem agendamentos futuros nesse horário | A empresa muda o horário para 7h às 12h e depois pede para remover | O horário muda; ao remover, o sistema informa quantos agendamentos caem nele e só remove com a confirmação |
| CT-25-01 | US-25 | RN31 | Could | Positivo | Existem logs críticos na última semana | O administrador filtra os logs por nível critico | O sistema lista os registros do período |
| CT-25-02 | US-25 | RN31 | Could | Negativo | Não há logs para o filtro | O administrador consulta | O sistema informa que não há registros |
| CT-26-01 | US-26 | RN32 | Could | Positivo | Há um chamado aberto com informações suficientes | O administrador executa a correção | A intervenção é registrada no chamado e na auditoria |
| CT-26-02 | US-26 | RN32 | Could | Negativo | O chamado não tem informações suficientes | O administrador analisa o chamado | O status passa a aguardando_informacao e o solicitante é notificado |
| CT-27-01 | US-27 | RN33 | Could | Positivo | O administrador tem permissão de integrações | Cadastra uma integração com parâmetros válidos | A integração é salva e testada |
| CT-27-02 | US-27 | RN33 | Could | Negativo | O administrador não tem permissão de integrações | Tenta criar uma integração | O sistema bloqueia a operação |
| CT-28-01 | US-28 | RN34 | Should | Positivo | A conta do usuário está ativa | O administrador suspende a conta informando o motivo | A conta fica suspensa e a ação é auditada |
| CT-28-02 | US-28 | RN34 | Should | Negativo | O registro de auditoria está indisponível | O administrador tenta bloquear uma conta | A operação é cancelada sem alterar o status |
| CT-29-01 | US-29 | RN35 | Should | Positivo | O perfil tutor não tem a permissão de exportar dados | O administrador concede a permissão | A permissão vale a partir da próxima requisição dos tutores |
| CT-29-02 | US-29 | RN35 | Should | Negativo | O administrador edita um perfil global | Tenta salvar o perfil sem nenhuma permissão | O sistema rejeita a alteração |
| CT-30-01 | US-30 | RN36 | Could | Positivo | O administrador está em gerenciar webhooks | Cadastra uma url https com segredo de assinatura | O webhook é salvo |
| CT-30-02 | US-30 | RN36 | Could | Negativo | O administrador está em gerenciar webhooks | Cadastra uma url http sem autenticação | O sistema bloqueia o cadastro e informa o motivo |
| CT-30-03 | US-30 | RN36 | Could | Positivo | Há uma integração com um webhook ligado | O administrador muda a URL do webhook, tenta excluir a integração, exclui o webhook e depois a integração | A URL muda, a integração em uso é recusada e, sem o webhook, a exclusão acontece |
| CT-31-01 | US-31 | RN37 | Must | Positivo | O tutor configurou antecedência de 30 minutos para medicamentos | Chega a dose das 20h | O tutor recebe a notificação às 19h30 |
| CT-31-02 | US-31 | RN37 | Must | Negativo | O serviço de push está indisponível | O sistema tenta enviar uma notificação | A falha é registrada e uma nova tentativa é agendada |
| CT-32-01 | US-32 | RN01 | Must | Positivo | Não existe empresa com o cnpj informado | A empresa informa cnpj, e-mail e senha e confirma o e-mail | A conta da empresa fica ativa |
| CT-32-02 | US-32 | RN01 | Must | Negativo | Já existe empresa com o cnpj informado | Outra conta tenta se cadastrar com esse cnpj | O sistema recusa e informa que o cnpj já está em uso |
| CT-33-01 | US-33 | RN14 | Must | Positivo | A empresa tem serviços ativos | O tutor abre o catálogo da empresa | O sistema lista nome, descrição, valor e duração de cada serviço |
| CT-33-02 | US-33 | RN27 | Must | Negativo | A empresa não tem serviços ativos | O tutor abre o catálogo | O sistema informa que não há serviços disponíveis no momento |
| CT-34-01 | US-34 | RN15 | Should | Positivo | O tutor está nos documentos do pet | Envia o pdf de um laudo com título e tipo | O documento fica disponível no perfil do pet |
| CT-34-02 | US-34 | RN15 | Should | Negativo | O documento não está em nenhum escopo compartilhado | Um destinatário de compartilhamento tenta abri-lo | O sistema nega o acesso |
| CT-35-01 | US-35 | RN15 | Should | Positivo | O pet tem vacinas, exames e atendimentos | O tutor abre a linha do tempo | Os eventos aparecem em ordem cronológica |
| CT-35-02 | US-35 | RN26 | Should | Negativo | A empresa não tem o escopo linha_do_tempo | O funcionário tenta abrir a linha do tempo | O sistema nega o acesso |
| CT-36-01 | US-36 | RN15 | Should | Positivo | O tutor está nos exames do pet | Registra um hemograma com o laudo anexado | O exame aparece no histórico clínico |
| CT-36-02 | US-36 | RN30 | Should | Negativo | O compartilhamento da empresa não inclui exames | O funcionário tenta registrar um exame | O sistema nega a operação |
| CT-36-03 | US-36 | RN30 | Should | Positivo | O pet tem um hemograma registrado | O tutor corrige a data e o resultado e depois exclui o exame; a empresa sem escopo tenta excluir | O exame muda, a empresa é recusada e, depois da exclusão, o exame sai do histórico |
| CT-37-01 | US-37 | RN15 | Should | Positivo | O tutor está nas alergias do pet | Registra alergia grave a dipirona | A alergia aparece em destaque no perfil do pet |
| CT-37-02 | US-37 | RN30 | Should | Negativo | O perfil do funcionário não permite alterar dados clínicos | Ele tenta excluir uma alergia | O sistema nega a operação |
| CT-37-03 | US-37 | RN30 | Should | Positivo | O tutor liberou a edição clínica à clínica e o pet tem alergia leve a frango | O profissional muda a gravidade para grave e depois exclui a alergia | A alergia passa a aparecer em destaque e, depois da confirmação, sai do perfil |
| CT-38-01 | US-38 | RN20 | Must | Positivo | A empresa está no catálogo | Cadastra banho com preço e duração de 60 minutos | O serviço fica ativo no catálogo |
| CT-38-02 | US-38 | RN27 | Must | Negativo | Existe agendamento de banho contratado por r$ 60,00 | A empresa altera o preço para r$ 70,00 | O agendamento existente mantém r$ 60,00 |
| CT-38-03 | US-38 | - | Must | Negativo | O banho tem um agendamento futuro | A empresa tenta excluir o banho e, depois de cancelar o agendamento, exclui de novo | A primeira exclusão é recusada; a segunda tira o banho do catálogo e o agendamento antigo continua com ele |
| CT-39-01 | US-39 | RN14 | Must | Positivo | O profissional e o pet estão livres às 9h | A empresa agenda um serviço para as 9h | O agendamento é criado e o tutor é notificado |
| CT-39-02 | US-39 | RN29 | Must | Negativo | A sala de banho está ocupada às 9h | A empresa agenda outro serviço na mesma sala às 9h | O sistema recusa por conflito de recurso |
| CT-39-03 | US-39 | RN14, RN29 | Should | Positivo | Banho de 60 minutos e tosa de 30 | A empresa marca banho às 10h e tosa em seguida, na mesma visita | São criados dois agendamentos, a tosa às 11h, e o detalhe mostra a visita |
| CT-39-04 | US-39 | RN29 | Should | Negativo | A castração exige o aparelho de anestesia, ocupado das 13h às 14h30 | A empresa marca outra castração às 13h30 | O sistema recusa dizendo que o aparelho está ocupado; cancelar a primeira libera o aparelho |
| CT-40-01 | US-40 | RN14 | Must | Positivo | O serviço tem horário disponível às 15h | O tutor solicita o agendamento para o seu pet às 15h | A solicitação fica pendente com a primeira entrada no histórico |
| CT-40-02 | US-40 | RN14 | Must | Negativo | O horário das 15h foi ocupado enquanto o tutor preenchia | O tutor envia a solicitação | O sistema informa o conflito e atualiza os horários disponíveis |
| CT-40-03 | US-40 | RN14 | Should | Positivo | Profissional livre o dia todo | O tutor pede banho com tosa e a empresa aceita | Os horários consideram a visita inteira e o aceite cria os dois agendamentos |
| CT-41-01 | US-41 | RN20 | Must | Positivo | Há uma solicitação pendente | A empresa aceita a solicitação | A solicitação fica aceita, o agendamento é criado e o tutor é notificado |
| CT-41-02 | US-41 | RN40 | Must | Negativo | Há uma solicitação pendente | A empresa tenta recusar sem informar o motivo | O sistema exige o motivo da recusa |
| CT-42-01 | US-42 | RN22 | Must | Positivo | O tutor tem uma solicitação aceita | Abre os detalhes da solicitação | O sistema exibe o status atual e o histórico de alterações |
| CT-42-02 | US-42 | RN38 | Must | Negativo | O horário da solicitação já passou | O tutor tenta cancelar | O sistema bloqueia o cancelamento e informa o motivo |
| CT-43-01 | US-43 | RN25 | Could | Positivo | O tutor tem agendamento com a empresa | Envia uma mensagem no chat da empresa | A mensagem é entregue à empresa |
| CT-43-02 | US-43 | RN25 | Could | Negativo | O tutor não tem assinatura pantera ativa | Abre o chat com o assistente virtual | O sistema bloqueia o acesso e oferece a assinatura |
| CT-44-01 | US-44 | RN25, RN39 | Should | Positivo | O tutor tem um serviço aceito para pagar | Toca em Pagar, paga na página do Mercado Pago e o aviso assinado chega | O pagamento fica aceito com o meio usado e a data de confirmação; aviso repetido não muda nada |
| CT-44-02 | US-44 | RN39 | Should | Negativo | O tutor tentou pagar com cartão na página do Mercado Pago | O Mercado Pago recusa | O pagamento fica recusado e o tutor tenta de novo com outro meio |
| CT-45-01 | US-45 | RN22 | Should | Positivo | O tutor tem pagamentos no mês | Filtra os pagamentos do mês | O sistema lista os pagamentos com valor, data e status |
| CT-45-02 | US-45 | RN39 | Should | Negativo | O pagamento está pendente | O tutor solicita reembolso | O sistema não permite o reembolso |
| CT-46-01 | US-46 | RN15 | Must | Positivo | O tutor consentiu o compartilhamento opcional de dados | Revoga esse consentimento | O consentimento fica revogado com data e a ação é auditada |
| CT-46-02 | US-46 | RN25 | Must | Negativo | O termo de uso é obrigatório | O tutor tenta revogá-lo | O sistema alerta que o serviço não pode ser prestado e oferece a exclusão da conta |
| CT-46-03 | US-46 | RN42 | Must | Positivo | Entrou em vigor uma nova versão obrigatória dos termos de uso | O tutor acessa o app | O sistema pede o aceite da nova versão antes de liberar as demais telas |
| CT-46-04 | US-46 | RN25 | Should | Positivo | A empresa quer encerrar a conta | Digita o nome da empresa e a senha e depois desiste | A exclusão fica marcada para 30 dias, com e-mail, e depois é desfeita |
| CT-46-05 | US-46 | RN25 | Should | Positivo | A exclusão da empresa foi marcada há mais de 30 dias | A rotina diária roda | A conta fica inativa e anonimizada, a equipe perde o acesso e o histórico continua guardado |
| CT-47-01 | US-47 | RN43 | Should | Positivo | A demonstração está habilitada no ambiente | O visitante começa a demonstração | A clínica de exemplo é criada com agenda e clientes, e a sessão entra na Enterprise |
| CT-47-02 | US-47 | RN43 | Should | Negativo | A demonstração já passou de 48 horas | O visitante tenta entrar de novo | As contas da demonstração ficam inativas, os dados ficam sem acesso e a sessão não abre ("Esta demonstração expirou") |
| CT-48-01 | US-48 | RN20 | Should | Positivo | A clínica tem agendamentos e pedidos no dia | O usuário abre a tela Hoje | A agenda, os pedidos e as vacinas do dia aparecem |
| CT-48-02 | US-48 | RN20 | Should | Negativo | Não há agendamentos no dia | O usuário abre a tela Hoje | A agenda mostra "Nenhum atendimento marcado para hoje" com o atalho para agendar |
| CT-49-01 | US-49 | RN37 | Should | Positivo | Há um agendamento para amanhã | Chega a hora do lembrete | O tutor recebe o lembrete e pode confirmar a presença |
| CT-49-02 | US-49 | RN37 | Should | Negativo | O agendamento foi cancelado | Chega a hora do lembrete | Nenhum lembrete é enviado |
| CT-50-01 | US-50 | RN44 | Should | Positivo | A empresa está verificada | A empresa salva o perfil com um endereço livre e a logo | A página pública mostra os dados novos e a logo |
| CT-50-02 | US-50 | RN44 | Should | Negativo | Outra empresa já usa o endereço | A empresa tenta salvar o mesmo endereço | O sistema recusa com "Este endereço já é de outra empresa" |
| CT-51-01 | US-51 | RN45 | Should | Positivo | O pet tem uma rotina diária | O tutor marca a rotina como feita | A rotina aparece como feita, com o nome de quem fez |
| CT-51-02 | US-51 | RN45 | Should | Negativo | O tutor não é responsável pelo pet | Ele tenta marcar a rotina | O sistema nega o acesso |
| CT-52-01 | US-52 | RN46 | Should | Positivo | O atendimento foi registrado | O tutor envia nota 5 com comentário | A avaliação aparece para a empresa e conta na média |
| CT-52-02 | US-52 | RN46 | Should | Negativo | Um responsável já avaliou o atendimento | Outro responsável do pet tenta avaliar | O sistema recusa com "Outro responsável já avaliou este atendimento"; quem avaliou pode mudar a própria nota |
| CT-53-01 | US-53 | RN25, RN41 | Could | Positivo | O CSV tem nomes válidos | A empresa importa a planilha | Os clientes entram e o resumo mostra quantos |
| CT-53-02 | US-53 | RN25, RN41 | Could | Negativo | Uma linha não tem nome | A empresa importa a planilha | A linha fica de fora com o motivo |
| CT-54-01 | US-54 | RN47 | Should | Positivo | A empresa está no teste grátis | Ela assina o plano Equipe | O plano fica ativo com até 10 usuários |
| CT-54-02 | US-54 | RN47 | Should | Negativo | A empresa está no limite do plano | Ela convida mais um funcionário | O sistema recusa pelo limite |
| CT-32-03 | US-32 | RN44 | Must | Positivo | O CNPJ é ativo, do ramo pet, e o responsável é sócio | A empresa se cadastra | A empresa fica verificada na hora |
| CT-32-04 | US-32 | RN44 | Must | Negativo | O CNPJ está inativo | A empresa tenta se cadastrar | O sistema recusa o cadastro |
| CT-55-01 | US-55 | RN48 | Should | Positivo | A verificação está ativa | O usuário entra com a senha e o código certo | A sessão é aberta |
| CT-55-02 | US-55 | RN48 | Should | Negativo | A verificação está ativa | O usuário digita um código errado | O login é recusado |
| CT-44-03 | US-44 | RN39 | Should | Positivo | A empresa conectou a conta do Mercado Pago | O tutor paga um agendamento pelo app | O pagamento cai na conta da empresa com a taxa descontada |
| CT-44-04 | US-44 | RN39 | Should | Negativo | A empresa não conectou a conta | O tutor tenta pagar pelo app | O app avisa que o pagamento é combinado com a empresa |
| CT-56-01 | US-56 | RN09 | Could | Positivo | O tutor é responsável pelo pet | Ele adiciona uma foto ao álbum | A foto aparece no álbum e na linha do tempo |
| CT-56-02 | US-56 | RN09 | Could | Negativo | A foto passa de 8 MB | O tutor tenta enviá-la | O sistema recusa a foto |
| CT-57-01 | US-57 | RN09 | Could | Positivo | O pet está ativo | O tutor cria o aviso | A página pública e o cartaz ficam disponíveis |
| CT-57-02 | US-57 | RN09 | Could | Negativo | O aviso foi encerrado | Alguém abre o link antigo | A página informa que o pet já voltou |
| CT-58-01 | US-58 | — | Could | Positivo | O sistema do aparelho está no modo claro | O usuário escolhe o modo escuro | As telas passam para o modo escuro e a escolha fica guardada |
| CT-58-02 | US-58 | — | Could | Positivo | O usuário está nas Configurações da web | Ele marca reduzir as animações | As transições deixam de animar |
| CT-59-01 | US-59 | — | Should | Positivo | O tutor está logado | Ele muda o nome e o telefone | Os dados novos ficam salvos |
| CT-59-02 | US-59 | — | Should | Negativo | O tutor está logado | Ele informa um telefone sem DDD | O sistema recusa o telefone |
| CT-60-01 | US-60 | RN31, RN49 | Should | Positivo | Um funcionário registrou um atendimento | A empresa abre a atividade | Aparece "Registrou um atendimento" com o nome dele e a hora |
| CT-60-02 | US-60 | RN31, RN49 | Should | Negativo | Um atendente sem permissão de ver a equipe | Ele tenta abrir a atividade | O sistema nega o acesso |
| CT-61-01 | US-61 | RN50 | Should | Positivo | Um hotel com uma vaga livre de 25 a 28/11 | O tutor pede a hospedagem com entrada em 25/11 e 3 noites | O pedido é enviado com 3 diárias e o total estimado |
| CT-61-02 | US-61 | RN50 | Should | Negativo | Todas as baias ocupadas no período | O tutor escolhe o dia | O dia não oferece horários e o pedido direto é recusado com "não há vaga para todo o período" |
| CT-61-03 | US-61 | RN51 | Should | Positivo | Um pet com pacote de 10 diárias e 4 usadas | A empresa marca uma diária da creche para ele | O preço sai zero e o pacote fica com 5 diárias; cancelar devolve a diária |
| CT-62-01 | US-62 | RN52 | Should | Positivo | Um pet shop com ração em estoque | O tutor reserva 2 rações para retirar | A loja recebe o pedido e o estoque cai 2 |
| CT-62-02 | US-62 | RN52 | Should | Negativo | Uma reserva começada no pet shop A | O tutor tenta pôr um produto do pet shop B | O app avisa que cada reserva é de uma loja |
| CT-63-01 | US-63 | RN53 | Must | Positivo | Uma consulta realizada de R$ 180,00 sem pagamento | A recepção registra R$ 180,00 no cartão com a foto do comprovante | A conta fica paga e aparece em "Recebidos no local" com quem marcou |
| CT-63-02 | US-63 | RN53 | Must | Negativo | Uma conta a receber | A recepção tenta registrar sem comprovante e sem justificativa | O sistema pede a justificativa |
| CT-64-01 | US-64 | RN54 | Should | Positivo | O Thor tem o plano de 1 banho por mês, pago no local | A recepção marca dois banhos no mês | O primeiro sai com preço zero pelo plano e o segundo pelo preço normal; o app mostra 1 de 1 usado |
| CT-64-02 | US-64 | RN55 | Should | Positivo | A empresa recebe pelo Mercado Pago | O tutor assina o plano com cobrança automática | O plano fica ativo depois da autorização; assinar de novo o mesmo plano para o mesmo pet é recusado |
| CT-65-01 | US-65 | RN55 | Must | Positivo | Assinantes do PANTERA com renovação automática | O administrador abre a Receita do Jaguara | Vê os assinantes, a receita do mês e o aviso de modo simulado |
| CT-65-02 | US-65 | RN56 | Must | Negativo | Administrador sem a verificação em duas etapas | Tenta salvar a conta do Jaguara | O sistema recusa com DOIS_FATORES_NECESSARIO |

## 4. Cobertura das regras de negócio

| Regra | Casos de teste |
|---|---|
| RN01 | CT-01-02, CT-32-02 |
| RN02 | Coberta indiretamente; ver REQ-06 |
| RN03 | CT-02-02 |
| RN04 | Coberta indiretamente; ver REQ-06 |
| RN05 | CT-03-02 |
| RN06 | Coberta indiretamente; ver REQ-06 |
| RN07 | Coberta indiretamente; ver REQ-06 |
| RN08 | CT-04-02 |
| RN09 | CT-05-02 |
| RN10 | CT-06-02 |
| RN11 | CT-07-02 |
| RN12 | CT-08-02 |
| RN13 | CT-09-02 |
| RN14 | CT-10-02, CT-10-03, CT-40-02, CT-40-03 |
| RN15 | CT-11-02, CT-34-02 |
| RN16 | CT-12-02 |
| RN17 | CT-13-02 |
| RN18 | CT-14-02 |
| RN19 | CT-15-02 |
| RN20 | CT-16-02, CT-19-03 |
| RN21 | CT-17-02 |
| RN22 | CT-18-02 |
| RN23 | CT-19-02 |
| RN24 | CT-20-02 |
| RN25 | CT-21-02, CT-43-02, CT-46-02, CT-46-04, CT-46-05 |
| RN26 | CT-22-02, CT-35-02 |
| RN27 | CT-33-02, CT-38-02 |
| RN28 | CT-23-02 |
| RN29 | CT-24-02, CT-24-04, CT-39-02, CT-39-03, CT-39-04 |
| RN30 | CT-36-02, CT-36-03, CT-37-02, CT-37-03 |
| RN31 | CT-25-02 |
| RN32 | CT-26-02 |
| RN33 | CT-27-02 |
| RN34 | CT-28-02 |
| RN35 | CT-29-02 |
| RN36 | CT-30-02, CT-30-03 |
| RN37 | CT-31-02 |
| RN38 | CT-24-03, CT-42-02 |
| RN39 | CT-44-02, CT-45-02 |
| RN40 | CT-41-02 |
| RN41 | CT-21-02, CT-21-05, CT-21-07, CT-21-08 |
| RN42 | CT-01-03, CT-46-03 |
| RN43 | CT-47-01, CT-47-02 |
| RN44 | CT-32-03, CT-32-04, CT-50-01, CT-50-02 |
| RN45 | CT-51-01, CT-51-02 |
| RN46 | CT-52-01, CT-52-02 |
| RN47 | CT-54-01, CT-54-02 |
| RN48 | CT-55-01, CT-55-02 |
| RN49 | CT-60-01, CT-60-02 |
| RN50 | CT-61-01, CT-61-02 |
| RN51 | CT-61-03 |
| RN52 | CT-62-01, CT-62-02 |
| RN53 | CT-63-01, CT-63-02 |
| RN54 | CT-64-01 |
| RN55 | CT-64-02, CT-65-01 |
| RN56 | CT-65-02 |
