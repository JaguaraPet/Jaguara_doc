# ADR-015 · Distribuição do app do tutor sem lojas

| Campo | Valor |
|---|---|
| Status | Aceita |
| Data | 22/11/2026 |
| Autores | Nathan Rodrigues |
| Tarefa Jira | JAG-212, JAG-230 |

## Contexto

A [ADR-006](ADR-006-hospedagem-e-implantacao.md) previa distribuir o app pelo Expo EAS, com builds de teste e publicação nas lojas. Na hora de publicar, apareceram três barreiras:

- a Apple cobra US$ 99 por ano no programa de desenvolvedor, e a publicação na App Store passa por revisão;
- a Google Play cobra US$ 25 de cadastro e, para conta pessoal nova, exige um teste fechado com testadores por duas semanas antes de liberar a publicação;
- o orçamento é baixo (risco R07), e a banca e os veterinários parceiros precisavam instalar o app antes de 01/12/2026.

O app já roda no navegador pelo React Native Web ([ADR-007](ADR-007-stack-frontend.md)), com o mesmo código do Android.

## Decisão

1. **Android:** APK gerado pelo EAS no perfil `producao` (`eas build --local --profile producao`), só para a arquitetura `arm64-v8a`, e publicado como arquivo da release `v1.0.0` do repositório do app no GitHub. O botão "Baixar o app" do site aponta para esse arquivo (`VITE_URL_APK`).
2. **iPhone e computador:** o app web em `tutor.jaguarapet.com.br`, gerado pelo `expo export` e servido por um contêiner nginx no CapRover. No iPhone, o site mostra o passo a passo para pôr o app na tela de início pelo Safari.
3. **Push:** o APK leva o `google-services.json` do projeto Firebase, e o Expo entrega o push pelo FCM ([ADR-017](ADR-017-notificacoes-push-email-e-lembretes.md)). O app web não recebe push; os avisos ficam na lista do sino.
4. **Atualização:** cada mudança no app gera um APK novo na mesma release e um deploy novo do app web. A prévia recebe a mesma versão ([ADR-023](ADR-023-ambientes-previa-e-producao.md)).

## Alternativas consideradas

- **Google Play e App Store:** instalação mais simples e atualização automática, mas com custo anual, revisão e teste fechado que não cabiam no prazo da v1.0.
- **Expo Go:** instala rápido para teste, mas não serve como produto (exige o app do Expo e não tem o push do próprio app).
- **Só o app web (PWA) também no Android:** um caminho só, mas o push e os recursos do aparelho (localização no passeio, câmera e arquivos) funcionam melhor no APK.

## Consequências

- Positiva: custo zero de distribuição, e a banca instala o app pelo site no mesmo dia.
- Positiva: o mesmo código atende o Android (APK) e o iPhone (app web).
- Negativa: no Android, a pessoa precisa permitir a instalação de "fontes desconhecidas", e o app não se atualiza sozinho: é preciso baixar o APK de novo.
- Negativa: no iPhone, sem push e sem os recursos nativos que o navegador não oferece.
- Revisão: publicar nas lojas quando houver receita (planos pagos) que cubra as taxas.

## Notas

Altera em parte a ADR-006, no trecho que previa as lojas. Decidido pelo time entre 18/11/2026 (sem App Store) e 22/11/2026 (sem Google Play nesta versão). Registrada em 01/12/2026.
