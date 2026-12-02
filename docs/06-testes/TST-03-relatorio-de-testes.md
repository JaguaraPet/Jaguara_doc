# TST-03 · Relatório de execução de testes

| Campo | Valor |
|---|---|
| Projeto | Jaguara |
| Documento | TST-03 · Relatório de execução de testes da v1.0 |
| Versão | 1.4 |
| Status | Em revisão |
| Autores | Ricardo Guilhen, Micaela Dorneles |
| Data | 29/11/2026 |
| Tarefa Jira | JAG-74 |
| Padrão de referência | ISO/IEC/IEEE 29119-3, relatório de conclusão de testes |

## Histórico de revisões

| Versão | Data | Autor | Descrição |
|---|---|---|---|
| 0.1 | 01/11/2026 | Ricardo Guilhen | Estrutura do relatório. A execução depende da implementação da v1.0. |
| 1.0 | 29/11/2026 | Micaela Dorneles | Resultado dos testes automatizados da v1.0 (API, app e web), incluindo as funções da revisão de produto (JAG-219 a JAG-267), cobertura, rastreabilidade com o TST-02 e desvios. Os resultados dos testes manuais e não funcionais entram nos campos marcados "a registrar". Testes de 26/11: turmas da creche, entrada e saída da diária, profissionais e recursos a mais, atendimento durante a estadia, histórico completo do perfil e xixi e cocô sem GPS na API; seletores de data, hora e número, Marcar todos e passar o dia sem ninguém no app; aceite em janela, pets da turma e histórico dos cartões na web; testes de 27/11: estoque com histórico, resposta ao reembolso, serviços durante a estadia, Hospedagem e creche e valor na linha do tempo (521 de unidade, 315 de integração, 198 no app e 198 na web; cobertura de 72,03%). |
| 1.1 | 01/12/2026 | Nathan Rodrigues | Teste em produção (28 e 29/11) com o roteiro completo e os defeitos corrigidos; teste de carga com k6 (RNF03 atendido), auditoria automática de acessibilidade (WCAG), backup diário com restauração (RNF07) e monitor de disponibilidade (RNF02). Falta o SUS. |
| 1.2 | 01/12/2026 | Micaela Dorneles | Usabilidade (RNF06, JAG-209) pelo formulário de opinião da demonstração pública, no lugar do SUS presencial. |
| 1.3 | 01/12/2026 | Ricardo Guilhen | Contagem dos testes automatizados com a versão em produção em 29/11 (535 de unidade e 313 de integração na API, 207 no app, 214 na web e 10 de ponta a ponta: 1.279 no total) e a aceitação registrada pelo teste em produção. |
| 1.4 | 02/12/2026 | Ricardo Guilhen | Resultado do formulário de opinião dos tutores (seção 6.1: facilidade 4,5 de 5, NPS 75) e defeitos achados no ensaio do pitch (01/12). |

## 1. Objetivo

Registrar o resultado da execução dos testes planejados no [TST-01](TST-01-plano-de-testes.md) e a recomendação de liberação da versão 1.0.

## 2. Situação

Os testes automatizados rodam na CI de cada repositório a cada pull request e foram executados de novo sobre a versão candidata em 29/11/2026. Em 28 e 29/11 o time percorreu o roteiro completo na produção (JAG-121 e JAG-206): cadastro com verificação em duas etapas, pedido, aceite, atendimento e vacina, pagamento real por Pix com reembolso, conversa, notificações com o app fechado, lembrete do agendamento, exportação dos dados (LGPD), atividade da equipe e recuperação de senha, todos aprovados depois das correções da seção 7. Em 29/11 entraram o teste de carga (JAG-207), a auditoria automática de acessibilidade (JAG-208), o backup diário com teste de restauração (JAG-210) e o monitor de disponibilidade (JAG-211). A usabilidade (JAG-209) passou a ser avaliada pelo formulário de opinião da demonstração pública, no lugar do SUS presencial.

## 3. Resumo da execução

| Nível | Ferramenta | Planejados | Executados | Aprovados | Reprovados | Bloqueados |
|---|---|---|---|---|---|---|
| Unitário (API) | Jest | 535 (123 suítes) | 535 | 535 | 0 | 0 |
| Integração e API | Jest + Supertest, PostgreSQL e Redis descartáveis | 313 (71 suítes) | 313 | 313 | 0 | 0 |
| Componentes do app | Jest + Testing Library | 207 (57 suítes) | 207 | 207 | 0 | 0 |
| Componentes da web | Vitest + Testing Library | 214 (64 arquivos) | 214 | 214 | 0 | 0 |
| Ponta a ponta da web | Playwright (desktop e celular) | 10 | 10 | 10 | 0 | 0 |
| Ponta a ponta do app | Maestro | 5 fluxos | a registrar | — | — | — |
| Sistema (TST-02) | Casos automatizados nos níveis acima | 140 | 140 | 140 | 0 | 0 |
| Aceitação | Exploratório guiado pelas histórias (JAG-121, JAG-206) | 59 histórias (a US-15 ficou fora da v1.0) | Roteiro completo na produção, 28 e 29/11 | Aprovado depois das correções da seção 7 | 0 abertos | — |

No total, 1.279 testes automatizados passam na versão em produção (535 + 313 + 207 + 214 + 10), contados na CI de cada repositório em 29/11/2026; a queda de 315 para 313 na integração vem da retirada da importação do Google Agenda.

Os fluxos do Maestro (`app/.maestro`) precisam de emulador ou aparelho e são executados no teste exploratório do app (JAG-121), com o build da demonstração (JAG-212).

## 4. Rastreabilidade com o TST-02

| Prioridade | Casos | Automatizados e aprovados | Situação |
|---|---|---|---|
| Must | 47 | 47 | Critério de saída atendido (100%) |
| Should | 60 | 60 | Critério de saída atendido (≥ 90%) |
| Could | 24 | 24 | Atendido; o login com Google e Apple (RF46) entrou na JAG-218 |
| Won't | 2 | — | O memorial (CT-15-01 e CT-15-02, RF15) ficou fora da v1.0 |

Os casos dos UC-01 a UC-46 citam o identificador `CT-nn-nn` no nome do teste, então a busca pelo código no repositório leva ao teste que o executa. Os casos que entraram com a revisão de produto (JAG-219 a JAG-267) estão abaixo, com os testes que os executam; os que também citam o `CT-nn-nn` no nome estão marcados.

| Caso | Testes que o executam |
|---|---|
| CT-32-03, CT-32-04 | `cadastro-seguro.e2e-spec.ts` (sócio verificado na hora; CNPJ baixado ou de outro ramo recusado) |
| CT-44-03, CT-44-04 | `recebimentos.service.spec.ts` (cobrar em nome da empresa conectada; recusar empresa sem conta conectada, com "Combine o pagamento direto com ela") |
| CT-47-01 | `demonstracao.e2e-spec.ts` e `demonstracao-fotos.e2e-spec.ts` (criação da clínica de exemplo, com agenda, clientes e fotos). A entrada na Enterprise pela página foi conferida na prévia em 23/11/2026 |
| CT-47-02 | `demonstracao.e2e-spec.ts`, cita o caso |
| CT-48-01, CT-48-02 | `Hoje.test.tsx` (web), cita os casos; `resumo-do-dia.service.spec.ts` |
| CT-49-01, CT-49-02 | `lembretes-agendamento.service.spec.ts` (lembrete um dia e duas horas antes; nenhum lembrete de agendamento cancelado) |
| CT-50-01, CT-50-02 | `perfil-publico.service.spec.ts` (endereço livre e envio da logo; endereço de outra empresa recusado) |
| CT-51-01, CT-51-02 | `rotinas.e2e-spec.ts` (rotina do dia com quem fez; rotina negada a quem não é responsável) |
| CT-52-01 | `avaliacoes.e2e-spec.ts` (gravar a avaliação e mostrar o resumo à empresa) |
| CT-52-02 | `avaliacoes.e2e-spec.ts`, cita o caso |
| CT-53-01, CT-53-02 | `importacao-clientes.spec.ts` (linha sem nome recusada com o motivo) e `ImportarClientes.test.tsx` |
| CT-54-01, CT-54-02 | `planos-empresa.e2e-spec.ts` (teste grátis e assinatura do plano; convite acima do limite barrado) |
| CT-55-01, CT-55-02 | `dois-fatores.e2e-spec.ts` (código pedido no login e código errado recusado) |
| CT-56-01, CT-56-02 | `album.e2e-spec.ts` (foto no álbum e na linha do tempo) e `foto.test.tsx` do app (foto acima de 8 MB recusada) |
| CT-57-01, CT-57-02 | `pet-perdido.e2e-spec.ts`, `perdido.test.tsx` do app e `PetPerdido.test.tsx` da web (aviso quando o pet já foi encontrado) |
| CT-58-01, CT-58-02 | `configuracoes.test.tsx` do app e `Configuracoes.test.tsx` da web (modo escuro; reduzir as animações) |
| CT-59-01, CT-59-02 | `minha-conta.service.spec.ts` (nome e telefone salvos; telefone sem DDD recusado) e `meus-dados.test.tsx` |
| CT-60-01, CT-60-02 | `atividade.service.spec.ts` (atividade com autor e hora; negada a quem não vê a equipe) e `Atividade.test.tsx` |
| CT-38-03 | `catalogo.e2e-spec.ts` e `Catalogo.test.tsx` da web, citam o caso (exclusão recusada com agendamento futuro; depois, o serviço sai do catálogo e o agendamento antigo continua) |
| CT-10-03 | `eventos.e2e-spec.ts`, `eventos.service.spec.ts` e `agenda.test.tsx` do app, citam o caso (horário novo sem conflito com o próprio evento e lembrete trocado) |
| CT-19-03 | `funcionarios.e2e-spec.ts` e `Funcionarios.test.tsx`, citam o caso (nome e cargo corrigidos e a sessão continua valendo) |
| CT-21-07 | `clientes.e2e-spec.ts` e `Clientes.test.tsx`, citam o caso (dados corrigidos; observações recusadas no pré-cadastro) |
| CT-21-08 | `clientes.e2e-spec.ts` (termo em PDF com os dados do cliente e link de revogação no cadastro presencial) e `Clientes.test.tsx` (comprovante com o QR) |
| CT-24-03 | `agendamentos.e2e-spec.ts`, cita o caso (aviso ao tutor na remarcação e no cancelamento com motivo), e `Agenda.test.tsx` (abrir, remarcar e cancelar) |
| CT-24-04 | `horarios.e2e-spec.ts`, cita o caso, `horarios.service.spec.ts` (contagem no fuso de Brasília) e `Horarios.test.tsx` (alterar e remover com confirmação) |
| CT-30-03 | `integracoes.e2e-spec.ts` e `Integracoes.test.tsx`, citam o caso (URL do webhook trocada; integração em uso recusada; exclusão depois) |
| CT-36-03 | `exames.e2e-spec.ts`, `exames.test.tsx` do app e `PetsVinculados.test.tsx`, citam o caso (exame alterado sem perder o laudo; empresa sem escopo recusada; exclusão do histórico) |
| CT-37-03 | `PetsVinculados.test.tsx`, cita o caso (gravidade alterada e exclusão com confirmação) |

O TOTP da verificação em duas etapas é conferido com os vetores de teste da RFC 6238.

## 5. Cobertura

| Módulo | Linhas | Instruções | Funções | Desvios | Meta |
|---|---|---|---|---|---|
| API: domínio e aplicação (testes de unidade) | 72,03% | 71,33% | 72,52% | 58,82% | 70% de linhas (RNF09) |

A cobertura medida é a dos testes de unidade. Ela caiu dos 89,28% da versão candidata de 21/11 porque os serviços da revisão de produto, como a clínica de demonstração e a rotina do tutor, são exercitados sobretudo pelos testes de integração da API, que não entram nessa medida.

## 6. Requisitos não funcionais

| RNF | Meta | Resultado | Situação |
|---|---|---|---|
| RNF01 | Sem vulnerabilidade crítica ou alta | Auditoria das dependências de produção sem achados na API e na web. No app, um alerta alto sem versão corrigida (GHSA-fc5q-39xc-vjpf, `picomatch`) só atinge as ferramentas de build e ficou como exceção registrada, com motivo e revisão até 31/12/2026 (`app/.auditoria-permitida.json`). Varredura OWASP ZAP *baseline* a registrar após a publicação (JAG-122) | Parcial |
| RNF02 | Disponibilidade ≥ 99,0% | Monitor externo no GitHub Actions a cada 5 minutos (API, web, app web e demonstração, três tentativas), com a issue "Fora do ar" aberta e fechada sozinha; o histórico das execuções mede a disponibilidade ao longo do mês | Monitor ativo; medição em andamento |
| RNF03 | p95 ≤ 500 ms (leitura) e ≤ 1 s (escrita) | k6 em 29/11 contra a prévia (mesmo servidor e versão da produção): 100 usuários simultâneos por 3 minutos, uma ação a cada 20 a 30 s por usuário; leituras com p95 de 41 ms, escritas com p95 de 47 ms, 0 erros em 625 requisições | Atendido (API) |
| RNF04 | Responsivo de 360 a 1920 px | Ponta a ponta da web em tela de computador e de celular (Pixel 7) aprovados | Atendido na web |
| RNF06 | SUS ≥ 70 e WCAG 2.2 AA | Auditoria automática com o axe-core (regras WCAG 2.0, 2.1 e 2.2 A e AA) em 10 telas, nos temas claro e escuro: site, entrar, Hoje, Agenda, Pedidos, Clientes, Catálogo, Pagamentos e boas-vindas do app. Um único problema, o contraste do título das boas-vindas no tema claro (2,1:1), corrigido (5,9:1). Usabilidade avaliada pelo formulário de opinião ao fim da demonstração pública (JAG-209), no lugar do SUS presencial | WCAG atendido na auditoria automática; usabilidade pelo formulário da demonstração |
| RNF07 | Backup diário e restauração testada | Backup diário às 3h30 no worker (pg_dump completo, cifrado com AES-256-GCM, um arquivo por dia do mês: 30 dias de cópias), seguido de restauração num banco descartável e conferência das tabelas, todo dia; resultado na auditoria (Logs da administração). Restauração conferida com o banco local de 88 tabelas | Atendido (RPO de 24 h) |
| RNF08 | Atualização em ≤ 2 s | Testes de integração do Socket.IO (chat e pagamento) entregam o evento ao outro cliente conectado | Atendido em ambiente de teste |
| RNF09 | Cobertura ≥ 70%, lint e build sem erros | 72,03% de linhas nos testes de unidade; lint, tipos e build verdes nos três repositórios | Atendido |

### 6.1 Usabilidade: formulário de opinião dos tutores

Quatro tutores responderam o formulário "Jaguara: sua opinião sobre o app do tutor" depois de usar o app, em 30/11/2026: dois no iPhone (app web pelo Safari), um no Android (APK) e um na demonstração. Todos autorizaram citar o comentário com o nome.

| Pergunta | Resultado |
|---|---|
| Facilidade de cadastrar o pet e usar o app (1 a 5) | Média 4,5 (dois 5 e dois 4) |
| Vacinas, remédios e lembretes num lugar só fariam diferença na rotina? | 4 de 4: "Sim, muita" |
| Recomendaria o Jaguara a outro tutor (0 a 10) | Dois 10, um 9 e um 7: NPS 75 (3 promotores, 1 neutro, nenhum detrator) |
| Assinaria a Pantera por R$ 14,90 por mês? | 2 sim, 1 não, 1 ainda não usou |

O que mais gostaram: a rotina e as informações do pet num lugar só, com fotos ("que o veterinário sempre pergunta e a gente não lembra mais", Aisla Munakata, tutora de 12 pets); a hospedagem e a creche, difíceis de achar em viagem; a Pantera para tirar dúvidas; e a aparência do app.

O que faltou: três disseram que nada. Um sugeriu uma parte social, para adicionar amigos também tutores e conversar; a sugestão fica para depois da v1.0.

A amostra é pequena (4 pessoas) e não é o SUS. Ela confirma o problema e a facilidade de uso, mas não substitui um teste de usabilidade com mais pessoas.

## 7. Defeitos

| ID Jira | Caso de teste | Severidade | Situação |
|---|---|---|---|
| — | Teste do banco esperava 57 tabelas; a migração dos aparelhos de push criou a 58ª | Baixa (teste desatualizado) | Corrigido antes da entrega da JAG-157 |
| — | Retorno do OAuth do Google Agenda ficava sem domínio quando `URL_API_PUBLICA` estava vazia no `.env` | Média | Corrigido antes da entrega da JAG-168 |

| — | Testes de ponta a ponta da web esperavam o antigo "Painel" como tela inicial; a tela Hoje (JAG-221) mudou a entrada | Baixa (teste desatualizado) | Corrigido antes da entrega da JAG-205 |
| — | Teste de unidade da busca de empresas sem o filtro de empresa verificada (JAG-239) | Baixa (teste desatualizado) | Corrigido antes da entrega da JAG-239 |

| — | Linha do tempo do pet mostrava vacinas, exames, remédios e fotos um dia antes (data sem hora lida à meia-noite UTC) e repetia "Vacina" no título | Média | Corrigido na revisão do app do tutor (JAG-249), achado no pente fino da prévia |
| — | Compartilhamentos do pet mostravam "Empresa" em vez do nome da empresa | Baixa | Corrigido na JAG-249, achado no pente fino da prévia |
| — | "Atender" aparecia em horários que ainda não tinham começado e o registro falhava no fim | Média | Corrigido na JAG-252, achado no pente fino da prévia |
| — | Endereço desconhecido e erro de rota mostravam a mensagem em inglês do roteador; o link do termo do cliente (`/termo/<código>`) não tinha página | Média | Corrigido na JAG-252, achado no pente fino da prévia |
| — | APK ficava carregando para sempre ao criar a conta (a resposta do fetch do Android não é da classe Response global) | Crítica | Corrigido no teste em produção (28/11) |
| — | Envio de fotos dava erro 500 (o armazenamento sem volumes livres) | Alta | Corrigido no teste em produção (28/11) |
| — | Salvar a conta do Mercado Pago na administração ficava carregando (CORS sem o cabeçalho do código 2FA) | Alta | Corrigido no teste em produção (29/11) |
| — | Produção sem a conta do Mercado Pago aprovava pagamentos simulados e somava no faturamento | Alta | Corrigido no teste em produção (29/11) |
| — | Salvar depois do login de 15 minutos vencer ficava carregando na web (o pedido repetido sem o corpo) | Alta | Corrigido no teste em produção (29/11) |
| — | Recusar, aceitar, remarcar e cancelar só mandavam e-mail: sem aviso no sino nem push | Média | Corrigido no teste em produção (29/11), com lido e não lido |
| — | "Lembrar de novo" tocado várias vezes criava lembretes repetidos | Média | Corrigido no teste em produção (29/11) |
| — | Teclado cobria o campo em uso e o campo do chat no Android; a dock cobria o fim das telas | Média | Corrigido no teste em produção (28 e 29/11) |
| — | Pet novo na turma só aparecia depois de recarregar a página | Baixa | Corrigido no teste em produção (29/11) |
| — | Demonstração do tutor marcava um banho do Bento enquanto ele estava no hotel (só aos domingos) | Baixa | Corrigido no teste em produção (29/11) |
| — | Aviso novo não aparecia na lista de notificações (os lembretes futuros ocupavam a lista) e não dava para apagar avisos | Média | Corrigido no ensaio do pitch (01/12) |
| — | Pedidos, agendamentos e pagamentos só apareciam com F5 ou saindo da tela, no app e na web | Média | Corrigido no ensaio do pitch (01/12), com atualização a cada 20 s (ADR-019) |
| — | "Ver a página do link" depois de compartilhar com empresa abria "Este link não vale mais" | Baixa | Corrigido no ensaio do pitch (01/12) |
| — | Vender um produto no registro do atendimento dava "Dados inválidos" (a entrada só aceitava serviço) | Alta | Corrigido no ensaio do pitch (01/12) |
| — | Teste do catálogo usava a data fixa 01/12/2026 como futura e falhou ao chegar o dia | Baixa (teste) | Corrigido no ensaio do pitch (01/12), com data relativa |

Defeitos achados nos testes exploratórios entram aqui com o ID do Jira.

## 8. Desvios em relação ao plano

| Desvio | Motivo | Tratamento |
|---|---|---|
| Exceção na auditoria do app | Alerta alto novo no `picomatch` sem versão corrigida, só nas ferramentas de build | Exceção com motivo e prazo; o CI continua reprovando qualquer outro alerta alto ou crítico |
| Ponta a ponta do app fora da CI | O Maestro precisa de emulador, que a CI gratuita não oferece | Execução manual com o build da demonstração (JAG-121) |
| Integrações do Mercado Pago (Orders, marketplace e assinaturas) só com gateway simulado na CI | As credenciais de teste do marketplace ainda não existiam | Testes de unidade dos adaptadores com respostas do provedor; validação na produção em 29/11 com a conta da clínica conectada, pagamento real por Pix e reembolso |
| Ponta a ponta da web com API simulada | Evita depender de banco e de serviços externos na CI | A integração real é coberta pelos testes de API (seção 3) |
| Monitor de disponibilidade a cada 5 minutos, não a cada 1 | O agendamento do GitHub Actions tem intervalo mínimo de 5 minutos e não exige serviço pago | Três tentativas por verificação; a disponibilidade mensal continua mensurável pelo histórico |
| Teste de carga na prévia, com uma ação a cada 20 a 30 s por usuário | A API limita 300 requisições por minuto por IP, e o teste sai de uma máquina só; a prévia roda a mesma versão no mesmo servidor da produção | Ritmo de uso real de app com 100 usuários simultâneos; capacidade acima disso (RNF05) não foi medida |
| Acessibilidade só com auditoria automática | O axe-core cobre cerca de metade dos critérios WCAG; o resto pede avaliação manual | Telas principais sem violações; os testes de componentes acham botões e campos pelo papel e pelo nome acessível, como um leitor de tela; navegação por teclado e leitor de tela a conferir à mão |
| Usabilidade pelo formulário de opinião da demonstração, sem o SUS com 5 usuários | Decisão do time em 29/11: quem testa a demonstração pública já responde o formulário ao final, com mais pessoas e no uso real | As respostas do formulário substituem a medição do SUS ≥ 70 do RNF06 |

## 9. Recomendação

**Liberar com restrições**, condicionado a:

1. ampliar a avaliação de usabilidade (RNF06): o formulário de opinião teve 4 respostas, com facilidade média de 4,5 de 5 e NPS 75 (seção 6.1); o teste de carga (RNF03) e a auditoria WCAG ficaram dentro das metas;
2. nenhum defeito crítico ou alto aberto nos testes exploratórios (os achados no teste em produção estão corrigidos, seção 7);
3. publicar as limitações da seção 8 nas notas de versão (ENT-04).

Os critérios de saída automatizáveis do [TST-01](TST-01-plano-de-testes.md), seção 5.2, estão atendidos: 100% dos 140 casos *Must*, *Should* e *Could* e cobertura acima de 70%.
