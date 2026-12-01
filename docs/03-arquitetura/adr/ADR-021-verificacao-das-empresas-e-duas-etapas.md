# ADR-021 · Verificação das empresas e verificação em duas etapas

| Campo | Valor |
|---|---|
| Status | Aceita |
| Data | 18/11/2026 |
| Autores | Ricardo Guilhen |
| Tarefa Jira | JAG-239, JAG-240 |

## Contexto

Na revisão do produto de 18/11/2026, o time viu que qualquer pessoa podia criar uma "clínica" e aparecer na busca dos tutores. Com o pagamento pelo app ([ADR-014](ADR-014-gateway-de-pagamento.md)) e o acesso à carteira de saúde do pet ([ADR-009](ADR-009-autenticacao-e-autorizacao.md)), uma empresa falsa pode receber dinheiro e ver dados de saúde. A conta da empresa também é alvo maior que a do tutor: quem entra nela vê os clientes e pode mudar para onde vai o dinheiro.

Restrições:

- sem custo por consulta (R07);
- cadastro em minutos para a empresa pequena, sem esperar a equipe quando der para conferir sozinho;
- nada de SMS (custo e troca de chip).

## Decisão

1. **CNPJ conferido na Receita:** no cadastro, a API consulta o CNPJ na base pública da Receita ([ADR-022](ADR-022-servicos-publicos-gratuitos.md)). CNPJ inexistente, inativo ou fora do ramo pet é recusado na hora.
2. **Verificação automática pelo sócio:** se o nome de quem cadastra está no quadro de sócios do CNPJ, a empresa fica verificada na hora. Se não está, ou se a Receita não responde, fica "em verificação" até a equipe do Jaguara analisar o documento na administração.
3. **Só empresa verificada aparece:** a busca do app mostra só empresas verificadas, e só com os dados públicos (sem CNPJ, e-mail ou endereço completo).
4. **CNPJ já usado:** quem tem direito ao CNPJ abre uma contestação, e a equipe analisa.
5. **Duas etapas obrigatória na empresa:** a conta da empresa ativa a verificação em duas etapas por aplicativo autenticador (TOTP da RFC 6238, 6 dígitos a cada 30 s), com códigos de recuperação. Mexer em para onde vai o dinheiro (conta do Mercado Pago da empresa ou do Jaguara, taxa da plataforma) pede o código na hora, mesmo com a sessão aberta. Para o tutor, a verificação em duas etapas é opcional.

## Alternativas consideradas

- **Só análise manual de documentos:** mais segura caso a caso, mas trava toda empresa nova até alguém da equipe olhar.
- **Serviço pago de verificação (KYC):** confere documento e rosto, mas cobra por consulta.
- **Código por SMS ou e-mail na segunda etapa:** mais conhecido, mas SMS tem custo e é vulnerável à troca de chip, e o e-mail é justamente o que um invasor costuma ter.

## Consequências

- Positiva: o tutor só encontra empresas com CNPJ ativo do ramo pet, e a maioria entra sem esperar.
- Positiva: roubar a senha da empresa não basta para entrar nem para desviar pagamentos.
- Negativa: depende da base pública da Receita; fora do ar, a empresa espera a análise.
- Negativa: o nome do responsável precisa bater com o quadro de sócios; diferenças de grafia mandam para a análise manual.
- Negativa: perder o celular sem os códigos de recuperação exige atendimento da equipe.

## Notas

Complementa a ADR-009 e a ADR-012. Aprovada na revisão do produto de 18/11/2026. Registrada em 01/12/2026.
