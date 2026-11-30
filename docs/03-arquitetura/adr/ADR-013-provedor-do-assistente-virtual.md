# ADR-013 · Provedor de IA do assistente virtual

| Campo | Valor |
|---|---|
| Status | Aceita |
| Data | 30/11/2026 |
| Autores | Ricardo Guilhen |
| Tarefa Jira | JAG-117 |

## Contexto

A [ADR-010](ADR-010-decisoes-de-dominio.md) colocou na v1.0 o assistente virtual do plano PANTERA (RF42, UC-43) e registrou que ele depende de um provedor de IA externo, sem dizer qual. O [ARQ-03](../ARQ-03-integracoes.md) (seção 3.5) define o acesso, as salvaguardas e os limites do assistente.

Restrições:

- respostas em português, curtas, sobre o dia a dia do pet da conversa (espécie, idade e alergias);
- nunca diagnóstico nem prescrição (risco R08);
- orçamento baixo (R07): custo pago por uso, não mensalidade fixa;
- o mínimo de dados saindo da plataforma, com a transferência internacional coberta pelo [ARQ-02](../ARQ-02-seguranca-e-lgpd.md);
- o time não treina nem hospeda modelos, e a VPS da [ADR-006](ADR-006-hospedagem-e-implantacao.md) não tem GPU.

## Decisão

1. **Provedor:** API da Anthropic (modelos Claude), chamada pelo SDK oficial `@anthropic-ai/sdk` no módulo de comunicação da API, atrás da porta `ProvedorAssistente` (implementação `AssistenteAnthropic`). A chave fica em `ANTHROPIC_API_KEY` e o modelo em `IA_MODELO`: trocar de modelo é mudar uma variável, sem mudar código.
2. **Sem chave, simulado:** sem `ANTHROPIC_API_KEY` ou `IA_MODELO`, a API usa o `AssistenteSimulado`, com respostas prontas. Desenvolvimento, testes automatizados e ambientes sem chave funcionam sem custo e sem rede.
3. **O que sai da plataforma:** só os dados do pet escolhido na conversa (nome, espécie, raça, idade, sexo, castração, peso, alergias, vacinas, medicamentos em uso, rotinas e próximos agendamentos) e o texto da conversa. Nada do tutor (nome, CPF, e-mail, endereço) nem de outros usuários (ARQ-02, seção 8).
4. **Salvaguardas:** as instruções fixas proíbem diagnóstico, prescrição, doses e leitura de exames, mandam procurar o veterinário diante de sinais de urgência e pedem para não repetir dados pessoais. A conversa abre com o aviso de que a Pantera não substitui o veterinário (R08).
5. **Custo:** limite de mensagens por dia por assinante (`IA_LIMITE_DIARIO`, padrão 30), esforço baixo nas respostas, até 4.000 tokens de saída e cache das instruções fixas e do histórico da conversa.
6. **Falhas:** tempo máximo de 60 segundos e até 2 novas tentativas pelo SDK. Se o provedor continuar fora, a conversa mostra que a Pantera está indisponível, sem cobrança adicional.

## Alternativas consideradas

- **Outro provedor de modelo pela API (OpenAI, Google Gemini):** atenderia o mesmo caso, com preço por uso parecido. Ficou a Anthropic pelo SDK oficial em TypeScript, a mesma linguagem da API ([ADR-004](ADR-004-stack-backend.md)), pelo cache de instruções e histórico, que barateia conversas longas, e pelo controle de esforço da resposta. A porta `ProvedorAssistente` permite trocar de provedor sem mexer no resto do sistema.
- **Modelo aberto hospedado pelo time (Llama ou Mistral com Ollama):** sem custo por mensagem e sem transferência internacional, mas exigiria GPU, que a VPS não tem, e o time passaria a operar e atualizar o modelo.
- **Respostas prontas, sem IA:** sem custo e sem risco de resposta errada, mas não considera o pet nem responde perguntas abertas, que é o que o plano PANTERA oferece.

## Consequências

- Positiva: o assistente responde considerando o pet, sem o time manter modelo nem servidor de IA.
- Positiva: o custo acompanha o uso e tem teto por assinante; sem chave, tudo funciona simulado.
- Negativa: dados do pet saem do país; mitigado pelo contexto mínimo, sem dados do tutor, e pelas cláusulas do ARQ-02.
- Negativa: dependência de um fornecedor externo; mitigada pela porta `ProvedorAssistente` e pela mensagem de indisponibilidade.
- Negativa: o modelo pode errar; mitigado pelas instruções fixas, pelo aviso inicial e pelo limite de assuntos a pets (R08).

## Notas

Complementa a ADR-010, que continua valendo para o assistente e o plano PANTERA. Registra a decisão tomada ao integrar o provedor em 21/11/2026 (JAG-117). Proposta e aceita em 30/11/2026.
