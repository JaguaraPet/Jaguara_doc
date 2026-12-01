# ADR-023 · Ambientes: produção e prévia com o mesmo código

| Campo | Valor |
|---|---|
| Status | Aceita |
| Data | 28/11/2026 |
| Autores | Miguel Drozino, Ricardo Guilhen |
| Tarefa Jira | JAG-32, JAG-220, JAG-230 |

## Contexto

A [ADR-006](ADR-006-hospedagem-e-implantacao.md) previa dois ambientes: homologação, com deploy automático a cada merge na `main`, e produção, com deploy por *tag* de versão. Na reta final, apareceram necessidades novas:

- a banca e os veterinários parceiros precisavam testar o produto sem cadastrar uma empresa real nem pagar de verdade;
- a demonstração ao vivo não podia depender de dados digitados na hora;
- a VPS não comporta com folga três ambientes completos (API, *worker*, web e app web em cada um);
- em 28/11/2026 o time decidiu ajustar direto em produção durante o teste real, sem esperar uma *tag* a cada correção.

## Decisão

1. **Produção** (`jaguarapet.com.br`, `app.`, `tutor.` e `api.`): pagamento real pelo Mercado Pago, sem demonstração (`DEMONSTRACAO_HABILITADA=false`).
2. **Prévia** (`*.previa.jaguarapet.com.br`): o mesmo código da produção, com banco, bucket e Redis próprios e a demonstração ligada. Cada visitante cria uma empresa temporária, do tipo que escolher (clínica, pet shop, hotel, creche ou casa de cuidado), já com agenda, clientes, pets, pedidos e contas fictícios. Ela não aparece na busca, não envia e-mail e expira sozinha. O pagamento é simulado.
3. **Mesma versão nos dois:** a esteira constrói a imagem da API a cada merge na `main` (`ghcr.io/jaguarapet/jaguara-backend:<sha>`), e a produção e a prévia usam a mesma imagem, trocada no CapRover depois de testada. Web e app web são construídos da `main` pelo Dockerfile de cada um. Todo deploy na produção se repete na prévia, com um APK novo ([ADR-015](ADR-015-distribuicao-do-app-sem-lojas.md)).
4. **Homologação desligada:** desde 29/11/2026 fica com zero instâncias, com o banco e os arquivos guardados, para liberar memória para a prévia.
5. **Correção urgente:** sai de um branch do repositório oficial direto para a produção e a prévia, e o pull request entra na `main` em seguida. Nunca há commit direto na `main` ([ADR-008](ADR-008-processo-de-desenvolvimento.md)).

## Alternativas consideradas

- **Manter a homologação e mostrar a banca nela:** um ambiente a mais na VPS, e a homologação ficava atrás da produção, sem as correções do teste real.
- **Demonstração dentro da produção:** um ambiente a menos, mas misturaria empresas de teste com reais e exigiria desligar pagamento e e-mail por empresa.
- **Deploy só por *tag*:** mais controle de versão, mas lento para o ritmo de correções do teste em produção.

## Consequências

- Positiva: a banca vê a última versão da produção, com dados prontos, sem tocar em dados reais.
- Positiva: a mesma imagem nos dois ambientes evita "funciona na prévia e não na produção".
- Negativa: sem homologação, a prévia é o único lugar de teste antes da produção, e ela é pública.
- Negativa: o deploy na produção é manual no CapRover (escolher a imagem), e depende de alguém do time.
- Revisão: religar a homologação, ou automatizar o deploy por *tag*, quando a VPS crescer.

## Notas

Altera em parte a ADR-006, nos ambientes e no deploy. A demonstração por visitante nasceu em 21/11/2026 (JAG-220); prévia e produção com o mesmo código desde 28/11/2026. Registrada em 01/12/2026.
