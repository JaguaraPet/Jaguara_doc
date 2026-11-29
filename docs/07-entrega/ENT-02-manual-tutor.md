# ENT-02 · Manual do usuário: tutor

| Campo | Valor |
|---|---|
| Projeto | Jaguara |
| Documento | ENT-02 · Manual do usuário do aplicativo (tutor) |
| Versão | 1.3 |
| Status | Em revisão |
| Autores | Ricardo Guilhen, Micaela Dorneles |
| Data | 29/11/2026 |
| Tarefa Jira | JAG-78 |
| Padrão de referência | ISO/IEC/IEEE 26514 (informação para usuários), orientado a tarefas |

## Histórico de revisões

| Versão | Data | Autor | Descrição |
|---|---|---|---|
| 0.3 | 01/11/2026 | Ricardo Guilhen | Estrutura e passo a passo das tarefas a partir dos casos de uso. Capturas de tela entram quando o app estiver pronto. |
| 1.0 | 29/11/2026 | Micaela Dorneles | Caminhos e nomes conferidos com o app da v1.0: tela Hoje com a rotina do dia, criador de rotinas, foto do pet e raças, confirmação de presença, avaliação depois do atendimento, busca por perto, login com Google e Apple, arquivamento de pet, Google Agenda, meios de pagamento, termos pendentes, alergias, o plano PANTERA, o app na web, a tela inicial em abas com o botão de +, o perfil do pet em abas, o modo escuro, as Configurações e Meus dados. Capturas de tela entram depois do build da demonstração (JAG-212). |
| 1.1 | 01/12/2026 | Micaela Dorneles | Estadias com noites ou diárias e o diário com fotos, produtos com reserva de uma loja para retirar ou entrega da própria loja, pagamentos em A pagar (antes, no dia ou depois, inclusive adicionais), Pagos e Pedidos e pacotes, e Pago ou Pagar em cada compromisso; página do link compartilhado, encerrar conversa, nova conversa com a Pantera, cancelar o PANTERA e Ajuda e suporte; pagamento pela página do Mercado Pago, PANTERA com renovação automática, vários serviços na mesma visita e planos mensais das empresas; quem está com o dia em destaque, passar o dia só para outra pessoa e quem faz cada tarefa, lembretes por mais de um canal e com vários horários, lembrar daqui a 15 minutos, escolher o pet no botão + e foto de perfil em Meus dados; curva de peso do pet (com a pesagem da clínica em outra cor e a rotina Pesar o pet), diário de sintomas, cio, resumo para a consulta, escolha de compartilhar ou não o peso, a alimentação, as rotinas, os sintomas e o cio com a empresa e ficha por e-mail para quem cuida; passeios com trajeto no mapa, pet sitter por um período com aceite e quando a ração acaba, com a loja padrão; testes de 26/11: datas, horas, peso e quantidades também se escolhem tocando (calendário, grade de horas e − e +), a barra do topo do Início (foto, +, Pantera e notificações) em todas as telas, passar o dia também quando ninguém pegou, xixi e cocô sem GPS, Marcar todos ao compartilhar e ver a página do link, e diária só pelo dia quando a empresa define entrada e saída; testes de 27/11: banho ou tosa durante a estadia, valor e pagamento na linha do tempo, resposta do reembolso e o aniversário para os stories. |
| 1.2 | 01/12/2026 | Nathan Rodrigues | Agenda: Pôr no Google Agenda em cada compromisso, no lugar de conectar e sincronizar. |
| 1.3 | 01/12/2026 | Ricardo Guilhen | Como instalar: Android pelo APK do site e iPhone pelo Safari, com o guia de instalação na tela. |

## Antes de começar

O Jaguara ajuda você a cuidar da rotina, da saúde e dos gastos dos seus pets. Ele **não substitui o veterinário**: lembretes e o assistente virtual são apoio, não diagnóstico.

O app tem cinco abas: **Início**, **Pets**, **Agenda**, **Serviços** e **Perfil**. Os nomes em negrito abaixo são os botões e títulos que aparecem na tela. Nas telas abertas a partir de outra, a seta no topo volta para a anterior. A pílula do topo (o **+**, a **Pantera** e o sino das notificações) fica em todas as telas; nas telas de um pet, o **+** já vem com aquele pet escolhido.

Campos de data, hora, peso e quantidades também se escolhem tocando: o calendário ao lado da data (com **Hoje** e **Ontem**), a grade de horas e minutos ao lado da hora e **−** e **+** ao lado do peso e das gramas. Dá para continuar digitando, se preferir.

Para instalar, abra `jaguarapet.com.br` no celular e toque em **Baixar o app grátis**:

- **Android:** toque em **Baixar para Android**. O app ainda não está na Play Store, então ele vem num arquivo APK direto do site; ao abrir o arquivo, o Android pergunta se pode instalar apps dessa origem. Permita uma vez e conclua a instalação.
- **iPhone:** toque em **Instalar no iPhone**. O app abre no Safari com um guia na tela: toque em **Compartilhar** (no iOS 26, antes em **⋯**), depois em **Adicionar à Tela de Início** e em **Adicionar**. O Jaguara fica na tela de início, com ícone próprio e em tela cheia. Pelo Chrome do iPhone o botão **Compartilhar** fica ao lado do endereço; dentro do Instagram ou do Facebook, abra o link no Safari primeiro.

O Jaguara também funciona direto no navegador do celular ou do computador, pelo endereço `tutor.jaguarapet.com.br`, com a mesma conta.

## O dia do seu pet (aba Início)

A aba **Início** mostra o dia de cada pet em três abas: **Rotina** (remédios e rotinas com horário), **Agenda** (próximos agendamentos, lembretes de serviço e avaliações) e **Vacinas** (as que vencem ou estão atrasadas). O número em cada aba é o que falta fazer.

- O botão **+** no topo abre as ações principais: registrar rotina, refeição, remédio, vacina ou despesa, agendar um serviço e cadastrar outro pet. Com mais de um pet, escolha o pet no alto da própria gaveta, em **Registrar para**.

- Toque em **Dei** no remédio ou em **Feito** na rotina. Quem divide os cuidados vê na hora quem já fez, e dá para desfazer.
- Com mais de um pet, escolha o pet nos botões do topo (eles passam de lado) ou veja **Todos**.
- Nos próximos agendamentos, toque em **Confirmar presença** quando chegar o lembrete (um dia e duas horas antes). A clínica vê a confirmação.
- Se a empresa remarcar, o compromisso mostra o horário antigo e o novo: toque em **Aceitar novo horário** ou, se não puder, em **Não posso** (o agendamento é cancelado e você pode pedir outro horário em **Serviços**). A empresa fica sabendo da resposta. O mesmo vale quando a empresa não tem o horário que você pediu e propõe outro: o pedido chega aceito no horário novo, esperando a sua resposta.
- No dia do aniversário do pet (com a data de nascimento no cadastro) e a cada ano dele no Jaguara, aparece um cartão de parabéns com **Compartilhar nos stories** (uma imagem vertical com a foto do pet, para os stories do Instagram ou o status do WhatsApp) e **Ver o álbum**; com mais de uma festa no dia, os cartões passam de lado.
- Quando a família divide o pet, o cartão de cada pet mostra em destaque **Hoje com** e quem está com o dia. Quem não está com o dia toca em **Fico com o dia**; quem está toca em **Passar o dia** e escolhe outra pessoa (você não aparece na lista), que recebe um aviso. Quando ninguém pegou o dia ainda, os dois botões aparecem.
- Para uma tarefa só (o passeio das 19h, por exemplo), toque em **Quem faz?** ao lado dela e escolha quem faz; a pessoa escolhida recebe um aviso e o nome dela aparece na tarefa. **Quem cuida do dia** devolve a tarefa para quem está com o dia.
- **Vale lembrar** avisa quando faz tempo do último banho ou da última consulta feitos pelo app, com **Agendar de novo**.
- Depois de um atendimento, aparece **Como foi o atendimento?** com o resumo do que a empresa fez. Dê a nota de 1 a 5, escreva um comentário se quiser e toque em **Enviar avaliação**, ou em **Agendar de novo** para marcar o mesmo serviço.

## 1. Criar conta e entrar

1. Na tela de boas-vindas, toque em **Ainda não tenho conta**, informe nome, CPF, e-mail, telefone e senha e aceite os termos de uso e a política de privacidade.
2. Abra o e-mail recebido e toque no link de confirmação. Sem a confirmação a conta não é ativada.
3. Toque em **Entrar** e informe e-mail e senha. Depois de 5 senhas erradas seguidas, aguarde 5 minutos.
4. Também dá para entrar com **Continuar com Google** ou, no iPhone, **Continuar com Apple**. No primeiro acesso, o app pede CPF e o aceite dos termos e a conta já nasce confirmada. Se o e-mail já tiver conta no Jaguara, informe a senha dela uma vez para ligar o login.
5. Esqueceu a senha? Toque em **Esqueci minha senha**. O link vale por 2 horas, só pode ser usado uma vez, e a nova senha não pode repetir as três últimas. Ao trocar a senha, as sessões abertas em outros aparelhos são encerradas. Com a conta aberta, **Configurações** → **Trocar senha** envia o mesmo link para o e-mail da conta.
6. Quando sair uma versão nova dos termos obrigatórios, o app mostra **Termos atualizados** antes das outras telas: leia e toque em **Li e aceito**, ou saia da conta.

## 2. Pets

| Tarefa | Caminho |
|---|---|
| Ver os pets | Aba **Pets**: filtre por **Ativos** ou **Arquivados** e toque no pet para abrir o perfil |
| Cadastrar pet | Aba **Pets** → **Cadastrar pet**. Escolha a espécie e busque a raça pelo nome; se não estiver na lista, escolha **Outra (digitar)** e escreva |
| Colocar a foto | No perfil do pet, toque no círculo da foto e escolha a imagem (até 8 MB) |
| Guardar fotos no álbum | Perfil do pet → **Álbum** → escreva a legenda, se quiser, e toque em **Adicionar foto**. As fotos aparecem também na linha do tempo |
| Pet perdido | Perfil do pet → **Meu pet se perdeu**: informe onde ele foi visto pela última vez e um telefone e toque em **Criar o aviso**. Compartilhe a página no WhatsApp, abra o cartaz para imprimir (com QR Code) e toque em **Encontrei!** quando ele voltar |
| Atualizar os dados | Perfil do pet → **Editar dados** (a espécie não muda depois do cadastro; a raça pode ser corrigida) |
| Dividir os cuidados | Perfil do pet → **Responsáveis** → **Adicionar responsável** (a pessoa precisa ter conta no Jaguara) |
| Pet sitter por um período | Perfil do pet → **Responsáveis** → **Chamar um pet sitter**: o e-mail da conta Jaguara da pessoa, as datas (até 60 dias) e o que ela vê além de rotinas e remédios (alimentação, peso, saúde, documentos). Ela aceita ou recusa no Início; no período, o pet aparece para ela com "Cuidando até", ela marca rotinas e dá os remédios, e você vê quem fez. Ela não edita o pet nem mexe nos responsáveis. No fim, o acesso acaba sozinho; **Encerrar agora** corta antes. Para quem não usa o Jaguara, mande a ficha por e-mail em **Compartilhar perfil** |
| Arquivar ou excluir | Perfil do pet → **Editar dados** → **Arquivar pet** (sai da lista de ativos e o histórico continua guardado) ou **Excluir pet** (só para pet sem nenhum registro; com histórico, o app oferece o arquivamento) |
| Desarquivar | Aba **Pets** → filtro **Arquivados** → toque no pet → **Desarquivar** (o pet volta para os ativos; só o responsável principal) |

O perfil do pet tem quatro abas: **Resumo** (dados, alergias e vacinas, com **Editar dados**), **Saúde** (resumo para a consulta, vacinas, medicamentos, exames, alergias, sintomas, cio, linha do tempo e documentos), **Dia a dia** (rotinas, passeios, alimentação, peso, álbum e despesas) e **Família** (responsáveis, compartilhar perfil e pet perdido). Uma alergia grave aparece em destaque, logo abaixo da foto.

## 3. Saúde

| Tarefa | Caminho |
|---|---|
| Registrar vacina | Perfil do pet → **Vacinas** → **Registrar vacina** (vacina, data e quem aplicou são obrigatórios; a próxima dose vira lembrete) |
| Cadastrar medicamento com lembretes | Perfil do pet → **Medicamentos** → **Novo medicamento**, em duas etapas: o remédio (nome, dose e como é dado) e quando dar (intervalo, início, fim e primeira dose). Os responsáveis recebem um lembrete em cada dose |
| Registrar exame com laudo | Perfil do pet → **Exames** → **Registrar exame** (o laudo é escolhido entre os documentos do pet) |
| Corrigir ou excluir exame | Perfil do pet → **Exames** → **Alterar** ou **Excluir** no exame (o laudo continua em Documentos) |
| Registrar alergia ou restrição | Perfil do pet → **Alergias e restrições** → **Registrar alergia ou restrição** (as graves ficam em destaque no perfil) |
| Guardar documentos | Perfil do pet → **Documentos** → **Enviar documento** (PDF ou foto, até 10 MB) |
| Ver tudo em ordem | Perfil do pet → **Linha do tempo**. Cada atendimento mostra o valor e se está pago; toque nele para ver o que foi feito, o que falta e **Pagar** |

## 4. Rotina

1. Em Perfil do pet → **Rotinas**, toque em **Nova rotina** e escolha um modelo (passeio, banho, antipulgas, vermífugo, escovação, areia, alimentação) ou crie a sua, com a frequência (todo dia, dias da semana, todo mês ou a cada tantos dias) e os horários. As rotinas aparecem na aba **Início** e geram lembretes. O Jaguara não recomenda tratamentos: os modelos são só atalhos e você ajusta tudo.
2. Na aba **Agenda**, veja os próximos 30 dias de cada pet e toque em **Novo evento** para consultas, banhos e outros compromissos. Você recebe um lembrete uma hora antes. Toque num evento seu para mudar data, hora e detalhes ou para **Excluir evento**; o lembrete muda junto.
3. Em **Perfil → Configurações → Notificações**, veja os lembretes programados e os recebidos. Num aviso recebido, **Em 15 min** ou **Em 1 h** lembra de novo mais tarde; no celular, o próprio aviso traz o botão **Lembrar em 15 min**. Em **Preferências**, escolha para cada tipo de compromisso **Avisar** ou **Não avisar**, **Como receber** (no celular, por e-mail ou os dois) e **Quando avisar**: marque até 5 horários (na hora, 15 min, 30 min, 1 h, 2 h, 1 ou 2 dias antes) ou toque em **Outro tempo** para escolher o seu, até 7 dias antes.
4. Para ver um compromisso também no Google Agenda, toque em **Pôr no Google Agenda** nele, na aba **Agenda**. O Google Agenda abre com o título, o horário e o local preenchidos; é só salvar. O Jaguara não lê a sua agenda do Google.
5. Em Perfil do pet → **Alimentação**, toque em **Criar plano** para definir refeições por dia, meta e limite diário, e use **Registrar refeição** ao longo do dia.
5a. Em **Alimentação**, **Acompanhar a ração** pede o tamanho do pacote e quando abriu: com o consumo do dia (o que você informar, a meta do plano ou a média das refeições), o app mostra quando a ração acaba e lembra de comprar 5 dias antes. Escolha a **loja padrão** (uma loja do Jaguara onde você é cliente; vem marcada a do último pedido) para o lembrete levar aos produtos dela, ou **Nenhuma, só avisar**. Ao abrir outro pacote, toque **Abri um pacote novo**.
5b. Em Perfil do pet → **Passeios** (ou **+** → **Passeio**), toque **Começar passeio**: com o app aberto nesta tela, ele grava o trajeto no mapa, o tempo e a distância; marque **Xixi** e **Cocô** no caminho (sem GPS, como no computador, eles contam mas não aparecem no mapa), pause se precisar e toque **Terminar**. O passeio salvo marca a rotina de Passeio do dia; a tela mostra a semana e o histórico com o mapa de cada passeio. O trajeto fica só com a família.
6. Em Perfil do pet → **Peso** (ou no botão **+** do Início), toque em **Registrar peso**, informe o peso em kg e o dia (hoje, por padrão). O app desenha a curva do peso ao longo do tempo (3 meses, 6 meses, 1 ano ou tudo), mostra o peso atual, quem pesou e a diferença para a pesagem anterior. Pesar de novo no mesmo dia troca o peso daquele dia, e o peso mais recente vira o peso do cadastro do pet. O app não diz se o pet está acima ou abaixo do peso: isso é com o veterinário. Quando a clínica pesa o pet no atendimento, o ponto aparece em outra cor (âmbar), com o nome da clínica, e a legenda embaixo do gráfico separa as duas. Para lembrar de pesar, crie a rotina **Pesar o pet**: no dia, o Início mostra **Pesar** no lugar de **Feito**, e salvar o peso já marca a rotina.
7. Em Perfil do pet → **Sintomas** (ou **+** → **Sintoma**), anote o que o pet teve (vômito, diarreia, coceira, falta de apetite, tosse, espirro, apatia, mancando ou outro), a intensidade, quando foi e, se ajudar, uma foto. O sintoma entra na linha do tempo. O app não diagnostica; com sintoma forte, lembra de procurar o veterinário.
8. Para fêmeas não castradas, Perfil do pet → **Cio**: marque quando começou e, depois, **Terminou hoje**. Com dois ciclos, o app mostra a duração e o intervalo médios e a data a que a média leva (é só a conta dos registros, não orientação médica).
9. Perfil do pet → **Resumo para a consulta** junta numa tela o peso e a mudança no último mês, alergias, remédios em uso, vacinas (com a próxima e as atrasadas), exames recentes, sintomas dos últimos 30 dias, alimentação e cio. Mostre ao veterinário ou toque **Compartilhar o resumo** para mandar o texto pelo WhatsApp.

## 5. Gastos

1. Em Perfil do pet → **Despesas**, toque em **Registrar despesa** e informe valor, data e categoria.
2. Escolha o mês e toque em **Baixar relatório em PDF** para salvar ou compartilhar o resumo.

## 6. Serviços de empresas

1. Na aba **Serviços**, busque pelo nome da empresa ou do serviço ou filtre pela categoria e toque na empresa para ver o catálogo. Toque em **Perto de mim** para ver as mais próximas primeiro (o app pede a localização só nessa hora; sem ela, usa o CEP do seu cadastro). Cada empresa mostra a nota dos tutores, a distância e o preço "a partir de"; só aparecem empresas com CNPJ verificado.
2. Em **Solicitar agendamento**, escolha o pet, o dia e um dos horários livres e toque em **Enviar solicitação**. Em hospedagem, creche e cuidado diurno (cobrados por diária), escolha também **Quantas noites** ou **Quantas diárias**: o dia da entrada só mostra horários com vaga para todas, e aparece o total estimado (zero se o pet tiver pacote de diárias na empresa). Quando a empresa define a entrada e a saída (o hotel que recebe a partir das 14:00 e entrega até as 12:00, ou a creche no horário da turma do pet), você escolhe só o dia: a tela mostra a entrada e a saída, sem hora marcada.
3. Acompanhe em **Início → Minhas solicitações**. O horário só está confirmado quando a empresa aceitar; se ela recusar, o motivo aparece na solicitação e chega por e-mail.
4. Para cancelar, abra a solicitação antes do horário e toque em **Cancelar solicitação**.
5. Para pagar, toque em **Pagar** (na solicitação aceita, no compromisso ou em **Perfil → Pagamentos → A pagar**). Abre a página do **Mercado Pago**: escolha **PIX**, **cartão de crédito ou débito**, **boleto** ou o **saldo** do Mercado Pago e pague lá. Volte para o app: ele confere sozinho e mostra **Pagamento confirmado** (o boleto confirma em até 3 dias úteis). O app não vê os dados do cartão, e o dinheiro cai direto na conta da empresa. Se a empresa ainda não recebe pelo app, aparece **Pague no local**.
6. Para fazer mais de um serviço na mesma ida (ex.: banho e depois tosa), escolha os outros em **Também nesta visita** ao pedir; os horários já consideram todos. Na hospedagem e na creche, a mesma lista se chama **Durante a estadia**: marque o banho ou a tosa e a empresa escolhe o melhor horário enquanto o pet está lá (o total estimado já soma).
7. Planos mensais: na página da empresa, aba **Planos**, toque em **Assinar**, escolha o pet e a **cobrança automática no cartão** (autorizada uma vez no Mercado Pago) ou **mês a mês**. Os serviços do plano saem sem custo até acabar o saldo do mês; acompanhe e cancele em **Pagamentos → Planos**.
8. Em **Perfil → Pagamentos**:
   - **A pagar**: cada atendimento, pedido e pacote com o que falta, para pagar **antes, no dia ou depois**; adicionais lançados no atendimento (um produto, um serviço a mais) aparecem como "Falta parte". Se a empresa pede pagamento antecipado, o compromisso mostra o aviso e o botão **Pagar**;
   - **Pagos**: o histórico (o que foi pago no local aparece como "Pago no local") e o pedido de reembolso de um pagamento confirmado há até 30 dias (a empresa aprova ou nega; a resposta aparece no pagamento e chega como aviso);
   - **Pedidos e pacotes**: os pedidos de produtos (com **Desistir** enquanto a loja não separou) e os pacotes de diárias com as que sobram.
   - **Planos**: os planos mensais dos seus pets, com o que foi usado no mês, **Autorizar no Mercado Pago** (se a cobrança automática ainda espera a sua autorização) e **Cancelar plano** (o mês pago continua valendo).
9. Na **Agenda** e no **Início**, cada compromisso mostra **Pago** ou o botão de pagar. Na estadia, **Diário da estadia** mostra o que a equipe contou do pet, com fotos (cada registro novo chega como aviso).
10. **Produtos**: na aba **Serviços**, toque em **Produtos** (ou, na página da empresa, na aba **Produtos**). Aparecem os produtos das lojas em que você é cliente, com busca, tipo e foto. Monte a reserva com **+** e **−** (cada reserva é de uma loja só) e toque em **Reservar**: escolha **Retirar na loja** ou, se a loja entrega, **Entrega da loja** com o endereço (a entrega é da própria loja, não do Jaguara). Pague em seguida pelo app ou na retirada.

## 7. Compartilhar o perfil do pet

Em Perfil do pet → **Compartilhar perfil**, escolha com quem (e-mail de outro tutor ou uma empresa) e o que mostrar (vacinas, exames, alergias, documentos etc.), com validade opcional. Com uma empresa, você também decide se ela vê o **Peso**, a **Alimentação**, as **Rotinas**, os **Sintomas** e o **Cio** do pet: marcado, ela só vê (não muda nada); desmarcado, não vê. Por e-mail (um pet sitter ou parente sem o Jaguara), dá para mandar a **ficha para quem cuida**: marque Rotinas, Alimentação e Peso e escreva o **Recado para quem cuida** (seu telefone, a clínica de confiança, manias e horários); o recado vai no e-mail e aparece no topo da página do link. **Marcar todos** liga tudo de uma vez (a permissão de registrar na saúde fica à parte). Logo depois de compartilhar por e-mail, **Ver a página do link** mostra o que quem recebe vai ver. Para liberar mais coisas depois, faça outro compartilhamento com a mesma empresa; para tirar, revogue e compartilhe de novo. Toque em **Revogar** para encerrar um compartilhamento a qualquer momento. Quem recebe o link por e-mail abre uma página só de leitura, sem conta, com o que você liberou, até a validade.

## 8. Conversas e assistente

1. Na página da empresa, toque em **Conversar com a empresa**. As respostas aparecem na hora. O botão no topo **encerra a conversa**; a próxima mensagem começa uma nova.
2. O **Assistente virtual** (Início ou Perfil → **Plano PANTERA**) responde dúvidas do dia a dia para quem assina o plano **PANTERA**. Para assinar, escolha **Renovar sozinho no cartão** (autoriza uma vez no Mercado Pago e a cobrança é feita todo mês) ou **Pagar só este mês** (PIX, cartão, boleto ou saldo, na página do Mercado Pago). Escolha no topo sobre qual pet é a conversa: o assistente responde considerando a espécie, a idade e as alergias dele. Ao abrir, ele sugere três perguntas curtas para começar; toque numa delas ou escreva a sua. Há um limite de mensagens por dia. O botão no topo começa uma **nova conversa**. O assistente orienta, mas não substitui o veterinário. Para cancelar o plano, toque em **Cancelar assinatura** em **Plano PANTERA**: nada mais é cobrado e o acesso vale até o fim do mês pago.
3. **Ajuda e suporte** (Perfil → **Ajuda e suporte**): abra um chamado para a equipe do Jaguara com o assunto e o que aconteceu. A situação aparece na lista; quando o suporte pede mais informação, toque em **Responder ao suporte**. A resposta também chega por e-mail.

## 9. Configurações, meus dados e privacidade

Em **Perfil → Configurações**:

- **Aparência**: igual ao celular, claro ou escuro (o escuro usa o verde da mata e cansa menos a vista à noite);
- **Meus dados** (também em **Perfil → Meus dados**): toque no círculo para colocar a sua foto de perfil (ela aparece para a família no **Hoje com** e nas tarefas do dia; **Remover a foto** tira) e mude o seu nome e telefone; o e-mail é o login e não muda aqui;
- **Notificações**, **Privacidade e dados** e **Pagamentos**;
- **Sair da conta** e a versão do app.

Em **Privacidade e dados**:

- veja os termos aceitos, com versão e data;
- desligue os consentimentos opcionais, como comunicação de marketing (o termo obrigatório só deixa de valer com a exclusão da conta);
- toque em **Exportar meus dados** para receber um arquivo com conta, pets, saúde, despesas e agenda;
- toque em **Quero excluir minha conta** e confirme com a senha. A conta é anonimizada na hora, e os pets divididos ficam com o outro responsável.

## 10. O que ainda não está no app da v1.0

Todos os recursos descritos neste manual estão no app da v1.0. O que fica para depois aparece nas notas de versão (ENT-04, "Próximos passos").

## 11. Problemas comuns

| Situação | O que fazer |
|---|---|
| "E-mail ou senha incorretos" | Confira o e-mail; depois de 5 tentativas, espere 5 minutos ou use **Esqueci minha senha** |
| O link do e-mail diz "inválido ou expirado" | Peça outro link; cada link vale uma vez só |
| Não chegam lembretes no celular | Permita as notificações do Jaguara nas configurações do aparelho e confira **Perfil → Configurações → Notificações → Preferências** |
| O pagamento continua "Esperando a confirmação" | PIX e cartão confirmam em instantes; boleto, em até 3 dias úteis. Toque em **Já paguei, conferir** ou acompanhe em **Perfil → Pagamentos** |
| Aparece "Pague no local" | A empresa ainda não conectou a conta do Mercado Pago; combine o pagamento direto com ela |
| "Perto de mim" não mostra a distância | Permita a localização para o Jaguara ou cadastre o CEP em **Perfil**; empresas sem endereço localizado aparecem no fim da lista |
