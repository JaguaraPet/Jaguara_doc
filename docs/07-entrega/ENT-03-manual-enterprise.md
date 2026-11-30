# ENT-03 · Manual do usuário: Enterprise

| Campo | Valor |
|---|---|
| Projeto | Jaguara |
| Documento | ENT-03 · Manual do usuário da plataforma web (empresas e funcionários) |
| Versão | 1.2 |
| Status | Em revisão |
| Autores | Ricardo Guilhen, Miguel Drozino |
| Data | 01/12/2026 |
| Tarefa Jira | JAG-79, JAG-216 |
| Padrão de referência | ISO/IEC/IEEE 26514 (informação para usuários), orientado a tarefas |

## Histórico de revisões

| Versão | Data | Autor | Descrição |
|---|---|---|---|
| 0.3 | 01/11/2026 | Ricardo Guilhen | Estrutura e passo a passo das tarefas a partir dos casos de uso. Capturas de tela entram quando a web estiver pronta. |
| 0.4 | 14/11/2026 | Ricardo Guilhen | Cadastro de clientes sem conta e dos pets deles (ADR-010, item 3). |
| 0.5 | 14/11/2026 | Ricardo Guilhen | Cadastro de cliente com consentimento presencial ou por link, clientes pendentes e revogação (RN41). |
| 1.0 | 01/12/2026 | Miguel Drozino | Caminhos e nomes conferidos com a web da v1.0: tela Hoje, menu por área, cadastro seguro com CNPJ, verificação em duas etapas, plano e teste grátis, perfil público com logo, atendimento em etapas que alimenta a carteira, avaliações, importação de clientes, termo anexado, cadastro de pet pela tela de Pets, recebimento direto pelo Mercado Pago, perfis de acesso, horários, pedidos, conversas, atividade da equipe, configurações (meus dados, aparência, segurança e privacidade) e a área de administração. |
| 1.1 | 01/12/2026 | Miguel Drozino | Tipos de estabelecimento: produtos e vendas (7A), hospedagem, creche e pacotes (7B), contas a receber e Recebi no local com comprovante ou justificativa, pagamento antecipado, Excel e CSV, indicadores em PDF, demonstração por tipo, menu recolhível com favoritos fixos, tela no meio, tamanho 100% por padrão, legenda da agenda, Proprietário só da conta da empresa (Administrador para a equipe), Ajuda e suporte com chamados e data de confirmação nos pagamentos; planos mensais, visitas com vários serviços, recursos ao mesmo tempo, trocar a conta do Mercado Pago com o código da verificação em duas etapas e a permissão de recebimentos, preços e planos; Catálogo (antes Serviços) com o novo plano no topo, Expediente em abas, propor outro horário num pedido, cadastrar cliente na venda do balcão, comprovante pela câmera, seção do menu que fecha deixando só a tela aberta, busca e filtros em todas as abas do Catálogo (todas em linhas) e animação na troca de abas; Equipe (Pessoas, Perfis de acesso e Atividade) e Indicadores (Painel e Relatórios) em abas; aba Dia a dia no perfil do pet com o peso, a alimentação, as rotinas, os sintomas e o cio que o tutor liberou; peso do pet no registro do atendimento; testes de 26/11: pedido aceito numa janela com mais de um profissional e recursos por tipo, turma da creche (horário por dia da semana e pets), entrada e saída da diária, banho ou consulta durante a estadia, cartão do pet com sexo e o que o tutor liberou, histórico completo de cada cartão com filtros e a turma no perfil do pet; testes de 27/11: pedido aberto pelo cartão com o valor, serviços durante a estadia com o horário escolhido pela empresa, Hospedagem e creche numa tela própria, estoque com entrada, saída, contagem e histórico, resposta ao reembolso e o valor na linha do tempo. |
| 1.2 | 01/12/2026 | Ricardo Guilhen | Menu da conta pelo nome no topo; demonstração pela página inicial do site. |

## Antes de começar

A web Enterprise (`app.jaguarapet.com.br`) é usada pela conta da empresa e pelos funcionários convidados. O menu lateral é dividido em **Operação**, **Clientes** e **Gestão** e mostra só o que o perfil de cada pessoa permite: um atendente, por exemplo, não vê Equipe nem Relatórios. Os itens da conta (**Perfil da empresa**, **Plano**, **Configurações** e **Ajuda e suporte**) ficam no menu que abre pelo nome de quem está logado, no topo. No celular, o menu abre pelo botão **Menu** e traz também os itens da conta. Os nomes em negrito são os itens do menu, botões e títulos da tela.

No computador, o topo e o menu ficam parados e cada lista rola por dentro, com a tela no meio do espaço ao lado do menu. Cada seção do menu fecha no título; com a tela aberta dentro dela, fica à vista só essa tela. **Recolher menu**, no pé do menu, deixa só os ícones (o nome aparece ao passar o mouse) e volta pelo mesmo botão; os **Favoritos** ficam no topo do menu. Passar o mouse num botão de ícone mostra o que ele faz. O primeiro Tab da página oferece **Pular para o conteúdo**. O topo mostra a seta de **voltar** para a página anterior, a logo e o nome da empresa, o nome e o perfil de quem está logado (um clique abre o menu da conta, com **Meus dados** e os itens da conta), a engrenagem das **Configurações** e **Sair**. Listas grandes têm busca, filtros e páginas.

Para conhecer antes de cadastrar, use **Experimentar a demonstração** em `jaguarapet.com.br`, na parte para clínicas, pet shops, hotéis e creches: escolha o tipo (clínica, pet shop, hotel, creche ou casa de cuidado) e o sistema cria um estabelecimento de exemplo desse tipo, com agenda, estadias, clientes, produtos, pedidos e contas, que fica disponível por 48 horas. Os textos da Enterprise acompanham o tipo da empresa. **Ver como tutor** abre o app do tutor da mesma demonstração.

## 1. Primeiro acesso

1. Na tela de login, toque em **Cadastrar minha empresa** e digite o CNPJ. O sistema busca a razão social e o endereço na Receita Federal e preenche o formulário. Só CNPJ ativo e do ramo pet (veterinária, banho e tosa, hospedagem, comércio para animais) pode se cadastrar.
2. Informe o seu nome completo, o tipo de negócio, o e-mail e a senha, e aceite os termos da Enterprise e a política de privacidade. Se o seu nome estiver no quadro de sócios do CNPJ, a empresa é verificada na hora; senão, ela fica **em verificação** até a equipe Jaguara conferir o CNPJ (em até 1 dia útil). Enquanto isso, você já monta serviços, horários e equipe, mas a empresa ainda não aparece para os tutores.
3. Se o CNPJ já tiver cadastro, aparece **Este CNPJ já está cadastrado. É seu?**: conte como você se liga à empresa e a equipe Jaguara analisa.
4. Confirme o e-mail recebido para ativar a conta.
5. Em **Configurações** → **Segurança**, ative a **verificação em duas etapas**: leia o QR Code no Google Authenticator (ou outro aplicativo autenticador), digite o código e guarde os dez códigos de recuperação. Na conta da empresa ela é obrigatória; a partir daí, o login pede a senha e o código do aplicativo.
6. Esqueceu a senha? Use **Esqueci minha senha** no login. O link chega por e-mail, vale por 2 horas e só pode ser usado uma vez. Para trocar a senha com a conta aberta, vá em **Configurações** → **Segurança** → **Enviar link para trocar a senha**: o mesmo link vai para o e-mail da conta.

## 1A. O dia da clínica (Hoje)

A tela inicial, **Hoje**, reúne os números do dia e o faturamento dos últimos 7 dias; à esquerda, a agenda do dia com tutor, alergias, confirmação de presença, situação do atendimento e do pagamento e o botão **Atender**; à direita, em abas, os **Pedidos** para responder ali mesmo, as **Vacinas** dos pets de clientes que vencem nos próximos 30 dias (com **Avisar** pelo WhatsApp) e as **Cobranças** em aberto. Os avisos da conta (empresa em verificação, fim do teste grátis, pagamento do plano atrasado) também aparecem aqui.

## 1B. Plano

Toda empresa começa com 14 dias de teste grátis. Em **Plano**, veja os dias que faltam, quantos usuários estão em uso e os planos: **Essencial** (até 3 usuários, R$ 59/mês), **Equipe** (até 10, R$ 119/mês) e **Clínica** (até 30, R$ 229/mês). **Assinar** leva ao Mercado Pago para autorizar a cobrança mensal no cartão. Sem plano em dia, a empresa continua usando o sistema, mas não convida mais ninguém para a equipe.

## 2. Equipe e acessos

| Tarefa | Caminho |
|---|---|
| Convidar funcionário | **Equipe** → **Convidar funcionário** (abre uma tela própria) → preencha nome, CPF, e-mail, cargo e perfil → **Enviar convite** (o funcionário cria a senha pelo link do e-mail; o plano precisa comportar mais um usuário) |
| Corrigir nome ou cargo | **Equipe** → **Alterar** na linha da pessoa → **Salvar** (e-mail e CPF não mudam) |
| Trocar o perfil de alguém | **Equipe** → escolha o novo perfil na linha da pessoa; vale na próxima ação dela |
| Desligar funcionário | **Equipe** → **Desligar** → **Confirmar desligamento** na janela (os acessos terminam na hora) |
| Criar ou alterar perfil | **Equipe** → aba **Perfis de acesso** → escolha o perfil ou **+ Novo perfil**, marque as permissões por módulo e salve. O perfil Proprietário não muda, e um perfil em uso não pode ser excluído |
| Proprietário e Administrador | O **Proprietário** é só da conta que criou a empresa e assina o plano: tem tudo, inclusive excluir a conta, e não é dado à equipe. Para dar acesso total a alguém, use o perfil **Administrador** (tudo, menos excluir a conta). Ninguém da equipe consegue dar a outra pessoa um perfil com mais acesso do que o próprio |

## 3. Catálogo, horários e agenda

1. Em **Catálogo**, na aba **Serviços**, toque em **+ Novo serviço**: abre uma tela para cadastrar o serviço com categoria, preço, duração e descrição. **Alterar** abre a mesma tela para mudar os dados, desativar ou **Excluir serviço** (com confirmação). Na aba **Salas e equipamentos**, **+ Nova sala ou equipamento** cadastra o recurso e já abre os horários de disponibilidade dele. Mudar o preço não altera agendamentos já feitos. Serviço ou recurso com agendamento futuro não pode ser excluído; o que já foi usado sai da lista e continua nos agendamentos antigos. As quatro abas do Catálogo (Serviços, Salas e equipamentos, Produtos e Planos mensais) têm o mesmo jeito: uma lista em linhas e, no alto, a busca, o filtro por categoria, tipo ou serviço coberto e a **Situação** (ativos, inativos e, nos produtos, esgotados). Cada aba guarda o próprio filtro; **Limpar filtros** volta a mostrar tudo.
2. Em **Expediente** (os horários de funcionamento), escolha a aba **Profissionais** ou **Salas e equipamentos** (o horário das turmas da creche fica em Hospedagem e creche), a pessoa ou o recurso, e informe os dias e as faixas. Para um plantão que vira a noite, coloque o fim antes do início: a faixa termina no dia seguinte. Faixas sobrepostas voltam como aviso. **Alterar** muda o dia e as horas de uma faixa; **Remover** pede confirmação e mostra quantos agendamentos futuros caem nela (eles continuam marcados). Enquanto não houver nenhum horário, a **Agenda** avisa e leva ao cadastro.
3. A **Agenda** tem duas visões. **Semana** mostra sete colunas iguais, com o dia de hoje marcado e um cartão baixo por compromisso (hora, serviço, pet e tutor, profissional e sala). Passar o mouse num dia alarga a coluna dele; ela continua aberta enquanto o mouse anda pela semana. **Dia** mostra uma linha por compromisso, para quem tem muitos atendimentos no dia; tocar no nome de um dia na semana também abre a visão Dia. As setas trocam de semana ou de dia; há o filtro por profissional ou recurso e o aviso dos pedidos que esperam resposta. Cada compromisso traz a situação e o botão **Registrar** (ou **Ver**, se já foi atendido). Toque no compromisso para ver o detalhe (tutor, alergias, preço contratado, confirmação de presença) e, se ele ainda vai acontecer, **Remarcar** (dia, horário, profissional e recurso, sem conflito) ou **Cancelar agendamento** com um motivo opcional. Ao remarcar o pet de um tutor que usa o app, o novo horário fica **esperando o tutor** aceitar no app; se ele não puder, o agendamento é cancelado e a empresa recebe o aviso. Cliente sem app recebe o aviso por e-mail.
4. Para agendar direto, use **+ Novo agendamento**: pet vinculado, serviço, data, profissional e recurso opcionais e um dos horários livres. Com o profissional ou a sala escolhidos, os horários em que eles (ou o pet) já estão ocupados aparecem riscados como **Ocupado** e não dão para escolher. Listas com muitos itens (como os pets) têm busca no topo. Se o pet não está na lista, **Cadastrar pet** abre o cadastro e volta ao agendamento com o que já foi escolhido; sem serviço ativo, a tela avisa e leva ao catálogo. Na Agenda, o selo **Confirmado** mostra quem já confirmou a presença pelo lembrete.

## 4. Pedidos dos tutores

1. Em **Pedidos**, veja os pedidos pendentes com serviço, pet, tutor, data, observações, os serviços pedidos junto e o **valor estimado**. Clique no cartão para responder: a janela tem **Aceitar**, **Propor outro horário** (ou **Propor outra data**, na diária) e **Recusar**.
2. Em **Aceitar**, no atendimento, escolha o profissional (**Adicionar profissional** para mais gente no mesmo horário, como cirurgia com anestesista), a sala e **Adicionar recurso** para equipamentos e veículos, separados por tipo. Na hospedagem e na creche, escolha só a vaga (baia, quarto ou turma), ou deixe **Automático** (a turma do pet ou a primeira com vaga). Se o tutor pediu banho, tosa ou consulta junto com a diária, eles aparecem em **Durante a estadia**: escolha o dia, quem faz e um dos horários livres entre a entrada e a saída do pet; cada um entra na Agenda nesse horário, ligado à estadia (a estadia não leva recurso a mais, que ficaria ocupado o dia todo). **Aceitar pedido** cria o agendamento com todos ocupados e avisa o tutor. Se o horário já estiver ocupado (o pet, o profissional ou a sala), use **Propor outro horário**. Escolha o dia e um dos horários livres: o agendamento entra na agenda reservado e o tutor aceita ou recusa o novo horário no app, como numa remarcação, e recebe o aviso por e-mail.
3. **Recusar** só é confirmado com o motivo, que o tutor recebe por e-mail.
4. As abas **Aceitas**, **Recusadas**, **Canceladas** e **Concluídas** guardam o histórico.

## 5. Atendimentos

1. Na **Agenda** ou na tela **Hoje**, toque em **Atender**. O botão aparece desde o começo do dia agendado, mesmo antes do horário, e em **Quando foi atendido** você corrige o horário real, se o pet chegou antes ou depois.
2. O registro vai em etapas. **O que foi feito**: os procedimentos e as observações clínicas.
3. **Carteira de saúde** (só quando o tutor liberou o acesso à saúde): a **vacina** (com a próxima dose), o **exame** e a **receita**. Tudo vai para a carteira do pet no app, com o selo "verificada pela clínica", e os lembretes chegam ao tutor.
Com a edição clínica liberada pelo tutor, o campo **Peso do pet hoje (kg, opcional)** leva o peso pesado na clínica para a curva de peso do app do tutor, marcado com o nome da clínica.
4. **Cobrança**: o serviço agendado já vem incluído pelo preço contratado; use **Incluir** para somar extras e **Registrar atendimento** para terminar.
5. Depois de finalizado, o atendimento só muda com **Alterar registro** e uma justificativa, que fica na auditoria.
6. Duas horas depois, o tutor recebe o pedido de avaliação. Em **Avaliações**, veja a nota média, as notas por estrela e os comentários (com busca e filtro por nota), e toque em **Responder** para publicar uma resposta. A nota e os últimos comentários aparecem no app e na página da empresa.

## 6. Clientes e pets

| Tarefa | Caminho |
|---|---|
| Cadastrar cliente | **Clientes** → **Novo cliente** (abre uma tela própria): nome e contato e o consentimento, por link digital (o cliente aceita no celular) ou por termo assinado no balcão (**Imprimir o termo** gera o PDF com os dados da empresa e do cliente; depois anexe o PDF ou a foto do termo assinado, até 10 MB). No balcão, o cadastro termina com o comprovante e o código QR de revogação para o cliente fotografar ou levar impresso. Se o cliente já usa o app, o cadastro fica ligado à conta dele |
| Ver ou anexar o termo assinado | **Clientes** → **Ver termo** abre a cópia; **Anexar termo** envia a cópia de um cadastro presencial que ainda não tem |
| Importar clientes de uma planilha | **Clientes** → **Importar planilha** → baixe o modelo ou use a sua planilha salva em CSV (só a coluna Nome é obrigatória; nome do pet, espécie, raça, sexo e nascimento são opcionais). Confira a prévia, confirme a declaração de que os clientes autorizaram o uso dos dados e toque em **Importar**. Até 500 clientes por vez; quem já é cliente e as linhas com erro ficam de fora, com o motivo |
| Encontrar um cliente | **Clientes** → busca por nome, código, e-mail ou telefone |
| Corrigir os dados de um cliente | **Clientes** → **Alterar** no cliente: nome, e-mail, telefone e, depois do consentimento, observações. O CPF não muda. Se o cliente usa o app, muda só o cadastro da empresa |
| Ver clientes pendentes | **Clientes** mostra quem ainda não aceitou o termo, com o link; o pré-cadastro some depois de 7 dias sem aceite |
| Registrar revogação | **Clientes** → cliente → **Confirmar revogação** (o cliente também pode revogar sozinho pelo comprovante) |
| Cadastrar pet de cliente | **Pets** → **+ Cadastrar pet**. **Tutor já cadastrado**: escolha o tutor e preencha o pet; se o tutor usa o app, o pet entra na conta dele, que recebe um aviso para conferir os dados. **Novo tutor**: em etapas, os dados do tutor, o consentimento e o pet. Com o termo assinado no balcão, tudo entra na hora; com o link, o tutor recebe o termo e o pet é cadastrado depois do aceite. Também dá pela linha do cliente em **Clientes** → **Cadastrar pet**. O pet passa para o tutor quando ele cria a conta |
| Ver pets atendidos | **Pets**, em cartões com foto, nome e sexo, espécie, raça e idade, tutor, o que o tutor liberou e por que o pet aparece (compartilhado, agendamento, cliente), 48 por página, com busca por pet, raça ou tutor e filtro pelo vínculo (compartilhados, com agendamento, clientes) |
| Ver perfil, exames e alergias | **Pets** → pet (só o que o tutor liberou; alergia grave em destaque e vacina atrasada em vermelho), com as abas **Saúde**, **Dia a dia** e **Linha do tempo** (tabela com busca, período e tipo). **Dia a dia** aparece quando o tutor libera o peso, a alimentação, as rotinas, os sintomas ou o cio: a curva de peso (os pontos pesados na clínica em âmbar, os da família em verde-azulado), o plano alimentar com as refeições dos últimos 7 dias, as rotinas ativas com o resumo dos passeios da semana (quantos, km e minutos, sem o trajeto), os sintomas dos últimos 90 dias (com foto e intensidade) e os ciclos do cio com a média, só para ver (quem registra é a família, no app). Clique num cartão (ou em **Ver tudo**) das abas **Saúde** e **Dia a dia** para abrir o histórico completo dele, com filtros de período, de tipo e busca: todas as pesagens com a diferença e quem pesou, as refeições do ano com a média por dia, cada passeio, todos os sintomas, os ciclos do cio, as vacinas com a situação, exames, medicamentos e alergias. Na creche, **Turma** no topo do perfil mostra e troca a turma do pet. Com a edição clínica liberada, registre exames e alergias e use **Alterar** ou **Excluir** num exame ou numa alergia já registrados |

## 7. Comunicação e pagamentos

| Tarefa | Caminho |
|---|---|
| Conversar com tutores | **Conversas**: as conversas mostram tutor, pet, a última mensagem e as não lidas; as mensagens novas chegam na hora |
| O que falta receber | **Pagamentos** → aba **A receber**: cada atendimento realizado, pedido de produtos e pacote de diárias sem pagamento (ou com parte paga, como adicionais lançados no atendimento), com o que falta. A tela **Hoje** mostra o total |
| Recebi no local | Em **A receber**, no detalhe do compromisso na **Agenda**, em **Vendas** ou no pacote do pet: **Recebi no local** → valor, forma (dinheiro, Pix, crédito ou débito) e o **comprovante**: **Usar a câmera** tira a foto na hora (a câmera do celular ou a webcam do computador) e **Escolher arquivo** pega uma foto ou um PDF já salvos. Sem comprovante, a **justificativa** é obrigatória. Fica gravado quem marcou e quando, e vai para a auditoria. Só aparece para quem tem a permissão de registrar pagamento |
| Recebidos no local | **Pagamentos** → aba **Recebidos no local**: quem marcou, a justificativa e **Ver comprovante**. Baixe em **Excel** ou **CSV** |
| Pagamento antecipado | **Perfil da empresa** → **Pagamento e cancelamento**: escolha **Antecipado** para o app pedir o pagamento antes do horário; a agenda marca com o ícone de dinheiro quem ainda não pagou. Em **Quando quiser**, o tutor paga antes, no dia ou depois |
| Receber pelo app | **Pagamentos** → **Conectar o Mercado Pago**: confirme com o código do aplicativo autenticador, entre na conta da empresa no Mercado Pago e autorize o Jaguara. Os pagamentos dos tutores (PIX, cartão, boleto ou saldo, na página do Mercado Pago) caem direto nela, com a taxa do Jaguara descontada na hora. Sem a conta conectada, o tutor vê **Pague no local** |
| Trocar ou desconectar a conta | **Pagamentos** → **Trocar de conta** (ou **Desconectar**), sempre com o código do aplicativo autenticador. Planos com cobrança automática na conta antiga passam a ser pagos mês a mês (o mês já pago continua valendo) e cobranças abertas expiram |
| Quem mexe em dinheiro e preço | Conectar, trocar ou desconectar a conta, definir ou mudar preços de serviços e produtos e criar planos pedem a permissão **Configurar recebimentos, preços e planos**. Só o Proprietário nasce com ela (o perfil Administrador da equipe não); dê em **Perfis de acesso** a quem precisar |
| Quem vê valores | O que cada cliente deve (na agenda e no detalhe), as contas a receber e o faturamento dos Indicadores só aparecem para quem tem **Ver recebimentos e cobranças** ou **Registrar pagamento** (a recepção que recebe no balcão). Ajuste em **Perfis de acesso** |
| Pagamentos recebidos | **Pagamentos** → **Recebidos**, com filtros que aplicam na hora (situação, período, meio e busca por tutor, serviço ou pet), o total confirmado, os pedidos de reembolso e **Baixar Excel** ou **CSV** |
| Responder a um reembolso | **Pagamentos** → **Recebidos** → **Responder** no pagamento com o pedido: veja o motivo do tutor e escolha **Aprovar** (pago pelo app, o Mercado Pago devolve o valor inteiro na conta da empresa; pago no local, a equipe devolve lá) ou **Negar** (com a explicação). O tutor recebe a resposta no app e por e-mail. Precisa da permissão de registrar pagamentos |

## 7A. Produtos e vendas

| Tarefa | Caminho |
|---|---|
| Cadastrar produtos | **Catálogo** → aba **Produtos** → **+ Novo produto**: foto, nome, tipo, preço e, se quiser, **Controlar o estoque** com as unidades de agora e **Avisar com (estoque mínimo)**. **Ativo** decide se aparece para os tutores |
| Estoque | **Catálogo** → aba **Produtos** → clique no estoque do produto (ou **Entrada, saída ou contagem** no cadastro): **Entrada** (compra do fornecedor), **Saída** (perda, vencido, uso interno, com motivo) ou **Contagem** (quantas há na prateleira). O estoque cai sozinho na venda do atendimento, na venda no balcão e na reserva pelo app, e volta no cancelamento. O **histórico** mostra cada movimento com o saldo depois, quem fez e o pedido ou o atendimento. Com o mínimo, aparece **baixo**; o filtro **Estoque baixo ou esgotado** lista o que repor. Zerado, aparece esgotado no app |
| Reservas do app | **Vendas** → **Novos**: o tutor cliente reservou para retirar ou, se a loja entrega, para a entrega da própria loja (a loja recebe o aviso). Marque **Separado** (o tutor é avisado que está pronto), **Retirado** ou **Entregue**, ou **Cancelar pedido** com motivo (o estoque volta). O Jaguara não faz entregas nem junta lojas num pedido |
| Venda no balcão | **Vendas** → **Venda no balcão**: escolha o cliente ou **Sem cliente (só de passagem)** e as quantidades; quem ainda não é cliente pode ser cadastrado ali mesmo em **Cadastrar cliente agora** (nome e e-mail; o termo de consentimento vai por e-mail). A venda já sai entregue e abre o **Recebi no local** |
| Entrega da loja | **Perfil da empresa** → **Produtos e entrega**: marque **A loja entrega os produtos** e escreva as regras (bairros, taxa, prazo) que o tutor vê |
| Planos mensais | **Catálogo** → aba **Planos mensais** → **Novo plano mensal**: nome, valor por mês e quantas vezes cada serviço (ex.: 4 banhos). O tutor assina pelo app (cobrança automática no cartão) ou a empresa assina no pet (**Pets** → pet → **Pacotes e planos** → **Assinar plano**), com a mensalidade paga no app ou no **Recebi no local**. O serviço coberto sai sem custo na agenda até acabar o saldo do mês |
| Vários serviços na mesma visita | **+ Novo agendamento** → **Adicionar serviço em seguida**: cada serviço começa quando o anterior termina, com quem faz cada um. O pedido do tutor com serviços adicionais mostra os nomes; ao aceitar, escolha quem faz cada um. O detalhe do compromisso mostra a visita inteira |
| Serviço que ocupa vários recursos | **Catálogo** → serviço → **Também ocupa ao mesmo tempo**: marque as salas e equipamentos (ex.: aparelho de anestesia). A agenda só oferece horário com todos livres |
| Produto vendido no atendimento | No registro do atendimento, etapa da cobrança: **Produto vendido** → **Incluir produto**; ele entra na conta junto com os serviços |

## 7B. Hospedagem, creche e cuidado diurno

| Tarefa | Caminho |
|---|---|
| Onde fica | Tudo de hotel e creche está em **Hospedagem e creche** (menu Gestão), em três abas, com o passo a passo no topo: **Diárias**, **Turmas da creche** e **Baias e quartos**. Clique no cartão para alterar; **+ Nova** cadastra. Banho e os outros serviços continuam no **Catálogo** |
| Serviço por diária | **Hospedagem e creche** → **Diárias** → **+ Nova diária**: preço e **Horário da diária**. Em **Entrada e saída fixas** (hotel, creche), informe a entrada (a partir de) e a saída (até): o tutor escolhe só o dia. Saída antes da entrada é no dia seguinte (hotel: 14:00 e 12:00); depois, no mesmo dia (creche: 07:00 e 19:00). Em **O tutor escolhe a hora de chegada** (meia diária), vale quanto dura cada diária |
| Turmas da creche | **Hospedagem e creche** → **Turmas da creche** → **+ Nova turma**: as vagas por dia, o **Horário da turma** em cada dia da semana e os **Pets da turma** (pôr e tirar; cada pet fica numa turma). A diária do pet usa o horário da turma no dia e uma vaga dela; no dia em que a turma não funciona, não há vaga. A turma também se troca no perfil do pet |
| Vagas | **Hospedagem e creche** → **Baias e quartos**: cada baia ou quarto, com quantos pets cabem (as turmas têm as vagas por dia). Estadias ocupam vagas, não a agenda da equipe: não têm profissional. O pet em estadia pode ter banho, consulta ou avaliação na mesma empresa no mesmo período |
| Marcar uma estadia | **+ Novo agendamento** → serviço por diária → **Dia da entrada** e **Diárias**; os horários de entrada só aparecem com vaga para todas as diárias. Sem escolher a baia, vai a primeira com vaga. Pet com pacote do mesmo serviço sai pelo pacote |
| Entrada, diário e saída | Na **Agenda**, a estadia aparece em todos os dias, com "diária 2 de 3". O botão **Entrada** (ou **Saída**) abre o detalhe: **Registrar entrada** (o tutor é avisado), **Escrever no diário** (texto e foto, que o tutor vê no app) e **Registrar saída** (fecha a estadia e lança a conta) |
| Pacotes de diárias | **Pets** → pet → aba **Pacotes de diárias** → **Vender pacote**: serviço, diárias, valor e validade. A barra mostra as diárias usadas; cancelar uma estadia devolve a diária. **Recebi no local** ou o tutor paga pelo app |

## 8. Gestão

| Tarefa | Caminho |
|---|---|
| Indicadores | **Indicadores** (aba **Painel**): escolha o período e os indicadores (atendimentos realizados, faturamento, taxa de aceite, serviços mais pedidos, atendimentos por dia); só dados da sua empresa |
| Relatórios | **Indicadores** → aba **Relatórios** → período → **Gerar**; baixe em **PDF**, **Excel** ou **CSV**. O financeiro aparece para quem tem a permissão |
| Indicadores em PDF | **Indicadores** → **Baixar PDF**: abre a impressão do navegador com só os números e gráficos; escolha **Salvar como PDF** |
| Atividade da equipe | **Equipe** → aba **Atividade**: quem fez o quê e quando (agendamentos, atendimentos, pedidos, clientes, serviços, equipe e o resto), com filtro por pessoa e período e busca. Aparece para a conta da empresa e para quem pode ver a equipe |

## 8A. Perfil da empresa e página pública

Em **Perfil da empresa**, nas abas **Sua página**, **Contato e horário**, **Pagamento e cancelamento** e **Produtos e entrega**, envie a logo (ou tire, e a página mostra a inicial do nome), escreva a descrição, o telefone, o WhatsApp, o Instagram, o horário, as formas de pagamento e a política de cancelamento, e escolha o endereço da página. É o que o tutor vê no app ao escolher onde agendar e na página `jaguarapet.com.br/e/<endereço>`, para divulgar na bio do Instagram e no WhatsApp (**Ver minha página**).

## 9. Configurações e privacidade da conta

Em **Configurações** (no menu, em **Conta**, ou pela engrenagem no topo):

- **Meus dados**: o seu nome e telefone (na conta da empresa, o nome é o do perfil da empresa); o e-mail é o login;
- **Aparência**: igual ao sistema, claro ou escuro, o **tamanho da tela** (100% é o padrão; 80% a 150% ou automático) e a opção de reduzir as animações (valem neste navegador);
- **Segurança**: a verificação em duas etapas;
- **Privacidade**: os termos aceitos e os consentimentos opcionais (os obrigatórios só deixam de valer com a exclusão da conta), a cópia dos dados da empresa em JSON, o pedido de correção e, na **Zona de risco**, **Excluir a conta…**: digite o nome da empresa e a senha. A exclusão fica marcada para 30 dias depois, com aviso por e-mail, e até lá tudo continua funcionando; **Desistir da exclusão** desfaz o pedido. No fim do prazo a empresa sai do app e da busca, os agendamentos futuros são cancelados e a equipe perde o acesso; atendimentos e pagamentos ficam guardados pelo prazo da lei.

## 10. Administração da plataforma

A equipe do Jaguara entra em `/admin/entrar`, com contas de administrador:

| Tela | Para quê |
|---|---|
| **Monitoramento e logs** | Situação da API e registros de auditoria por nível e período |
| **Verificação de empresas** | Empresas em verificação (aprovar, ou recusar com o motivo, que a empresa recebe por e-mail) e contestações de CNPJ já cadastrado |
| **Chamados de suporte** | Chamados por situação; registrar a intervenção ou pedir informação ao solicitante (tudo vai para a auditoria) |
| **Integrações** e **Webhooks** | Provedores externos e eventos enviados a parceiros. **Nova integração** e **Novo webhook** abrem uma tela própria; **Alterar** abre a mesma tela para mudar os dados (credenciais em branco continuam as mesmas) ou **Excluir**, com confirmação. Integração com webhook ligado só é excluída depois do webhook |
| **Contas de usuários** | Suspender, bloquear ou reativar contas com motivo |
| **Permissões globais** | Matriz de acesso de cada perfil da plataforma |

## 11. Problemas comuns

| Situação | O que fazer |
|---|---|
| Um item do menu não aparece | O perfil da pessoa não tem a permissão; ajuste em **Equipe** → **Perfis de acesso** |
| "Conflito" ao aceitar uma solicitação | O profissional ou o recurso já tem atendimento no horário; escolha outro ou recuse com uma sugestão de horário |
| O funcionário não recebeu o convite | Confira o e-mail na lista de **Equipe** e peça para olhar a caixa de spam |
| A sessão caiu | Depois de 4 horas sem uso, entre de novo |
| Perdi o celular com o aplicativo autenticador | No login, use um dos códigos de recuperação no lugar do código; depois, em **Configurações** → **Segurança**, configure o aplicativo no celular novo |
| "O plano permite até N usuários" | Mude de plano em **Plano** ou desligue alguém da equipe |
| A empresa não aparece para os tutores | Ela ainda está em verificação; o aviso fica na tela **Hoje** |
| Preciso de ajuda com o sistema | Menu **Conta** → **Ajuda e suporte** → **Abrir chamado**. A situação aparece na lista; quando o suporte pede mais informação, use **Responder ao suporte**. A resposta também chega por e-mail |
