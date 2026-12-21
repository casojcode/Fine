# Fine

Família de apps **Fine**: duas versões do controle financeiro, desenvolvidas em paralelo, e o **Fine Week** (agenda semanal).

| Pasta | App | Endereço | Onde ficam os dados | Login | Versão atual |
|---|---|---|---|---|---|
| `pessoal/` | Fine Finance, uso pessoal do Carlos | https://fine-pessoal.pages.dev | Firebase (projeto `casoj-financas`), sincroniza entre aparelhos | Google ou e-mail | pessoal-v1.5 |
| `comercial/` | Fine Finance, modelo de negócio (teste) | https://fine-8qy.pages.dev | No aparelho de quem usa (navegador), sem servidor | Não tem | comercial-v0.2 |
| `week/` | Fine Week, agenda semanal (uso pessoal) | https://fine-week.pages.dev | Firebase (mesmo projeto `casoj-financas`, em `users/{uid}/semanas` e `users/{uid}/treino`, com o peso em `treino/peso`), sincroniza entre aparelhos | O mesmo do Fine pessoal | week-v1.6 |

Repositório privado. Todos os direitos reservados: veja o arquivo `LICENSE`.

## Estrutura
```
pessoal/              Fine Finance pessoal (index.html, sw.js, manifest e ícones)
comercial/            Fine Finance comercial (mesma estrutura)
week/                 Fine Week (mesma estrutura)
ferramentas/          servidor.ps1: servidor local para testar no navegador
                      criar-tags.bat: cria/corrige as tags de versão no GitHub
testar-pessoal.bat    abre o pessoal em http://localhost:8080
testar-comercial.bat  abre o comercial em http://localhost:8081
testar-week.bat       abre o Week em http://localhost:8082
CHANGELOG.md          o que mudou em cada versão
```
Cada app é um único `index.html`, mais o `sw.js` (funciona sem internet), o `manifest.webmanifest` (instalável) e os ícones.

No teste local (localhost), o pessoal e o Week gravam numa área separada do Firebase (`users/{uid}/dev/teste/...`), sem mexer nos dados reais.

## Publicação
- Cada pasta é publicada por um projeto próprio no Cloudflare Pages, ligado a este repositório: `fine-pessoal` (Root directory `pessoal`), `fine` (`comercial`) e `fine-week` (`week`).
- Cada envio para a branch `main` atualiza o site da pasta alterada em 1–2 minutos. Depois disso, basta fechar e abrir o app.
- As mudanças do Fine Week vão direto para a `main`, sem pull request.
- Um endereço novo precisa estar em Firebase › Authentication › Configurações › Domínios autorizados para o login funcionar.

## Versões
- O que mudou em cada versão está no [CHANGELOG.md](CHANGELOG.md).
- Cada versão publicada tem uma tag e uma página em **Releases**: `pessoal-vX.Y`, `comercial-vX.Y` e `week-vX.Y`.
- Para ver ou baixar uma versão antiga: aba **Releases** (ou **Tags**) do repositório › escolha a versão › **Source code (zip)**.
- Para voltar um arquivo a uma versão anterior: abra o arquivo › **History** › escolha a versão.
- Numeração `MAIOR.MENOR`: muda o MENOR em melhorias e correções; muda o MAIOR quando algo deixa de ser compatível (por exemplo, o formato dos dados).

## Regras
- Nunca enviar dados pessoais (backups `.json`/`.xlsx`) para este repositório. O `.gitignore` bloqueia esses arquivos quando o envio é feito pelo git.
- Mudanças testadas na versão comercial só passam para a pessoal (ou o contrário) de forma deliberada.
- Firestore: a regra `match /users/{uid}/{document=**}` (só o próprio usuário lê e grava) cobre o pessoal e o Week.
