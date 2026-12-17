# ZZ Bolsas — site e painel

Site de vitrine com painel para sua mãe publicar as bolsas sozinha.
Custo: **R$ 0 por mês**. Só o domínio, se você quiser um (uns R$ 40 por ano).

## O que tem nesta pasta

| Arquivo | Para que serve |
|---|---|
| `index.html` | O site que as clientes veem |
| `admin.html` | O painel dela (precisa de login) |
| `estilo.css` | A aparência das duas páginas |
| `config.js` | Onde entram os dados do seu projeto Supabase |
| `banco.sql` | Script que cria as tabelas — roda uma vez só |
| `LEIA-ME.md` | Este guia |

---

## Passo 1 — Criar o projeto no Supabase

O Supabase é quem guarda as bolsas e as fotos. O plano gratuito é mais que
suficiente aqui.

1. Entre em <https://supabase.com> e crie a conta (dá para entrar com o GitHub).
2. **New project**. Dê o nome `zzbolsas`.
3. Escolha uma senha forte para o banco e **guarde num lugar seguro** — ela não
   aparece de novo. Você não vai usá-la no dia a dia, mas vai precisar dela se
   um dia quiser acessar o banco direto.
4. Em região, escolha **South America (São Paulo)**. Fica mais rápido para quem
   acessa do Brasil.
5. Espere uns dois minutos enquanto ele é criado.

> **Atenção:** no plano gratuito, projeto sem nenhum acesso por volta de uma
> semana entra em pausa. Basta abrir o painel do Supabase e reativar. Enquanto
> o site estiver recebendo visitas, isso não acontece.

## Passo 2 — Criar as tabelas

1. No menu lateral, **SQL Editor** → **New query**.
2. Abra o arquivo `banco.sql`, copie tudo e cole ali.
3. Clique em **Run**.

Deve aparecer "Success". Se rodar de novo por engano, não tem problema: o
script foi escrito para não quebrar nada.

## Passo 3 — Criar o acesso dela

1. Menu lateral → **Authentication** → **Users** → **Add user** →
   **Create new user**.
2. Ponha o e-mail dela e uma senha.
3. Marque **Auto Confirm User** (assim ela não precisa confirmar por e-mail).

Esse é o login do painel. Para criar um acesso para você também, repita com o
seu e-mail.

> Não existe tela de cadastro no site, de propósito: só entra quem você criar
> aqui. É mais seguro assim.

## Passo 4 — Ligar o site ao banco

1. No Supabase: **Project Settings** → **API Keys**.
2. Copie a **Project URL** e a chave **anon public**.
3. Abra o `config.js` e cole as duas no lugar dos textos em maiúsculas.

```js
window.ZZ = {
  SUPABASE_URL: "https://seuprojeto.supabase.co",
  SUPABASE_ANON_KEY: "eyJhbGciOi..."
};
```

**Sobre a chave ficar à mostra:** é assim mesmo que o Supabase funciona. A chave
`anon public` é feita para ficar no site. Quem protege os dados são as regras
do `banco.sql`: qualquer um pode *ler* as bolsas (é o objetivo de uma vitrine),
mas só quem está logado pode *escrever*.

**Nunca** ponha no `config.js` a chave `service_role`. Essa ignora todas as
regras e jamais deve sair de um servidor.

## Passo 5 — Testar antes de publicar

Abra a pasta no terminal e rode:

```bash
python3 -m http.server 8000
```

Acesse `http://localhost:8000` (o site) e `http://localhost:8000/admin.html`
(o painel). Entre com o login do passo 3 e cadastre uma bolsa de teste.

Abrir o arquivo com duplo clique não funciona — o navegador bloqueia. Precisa
ser por esse servidor local.

## Passo 6 — Publicar no ar

Usando **GitHub Pages**, que é gratuito:

1. Crie um repositório novo, por exemplo `zzbolsas`.
2. Suba os arquivos `index.html`, `admin.html`, `estilo.css` e `config.js`.
   (O `banco.sql` e este guia podem ir junto, não atrapalham.)
3. No repositório: **Settings** → **Pages**.
4. Em *Source*, escolha **Deploy from a branch**, branch `main`, pasta `/ (root)`.
5. Salve e espere um ou dois minutos.

O endereço fica `https://seuusuario.github.io/zzbolsas/`, e o painel dela em
`https://seuusuario.github.io/zzbolsas/admin.html`.

> Alternativa: **Cloudflare Pages** faz o mesmo, é igualmente gratuito e costuma
> carregar mais rápido no Brasil. Conecta no mesmo repositório do GitHub.

## Passo 7 — Domínio próprio (opcional)

1. Registre em <https://registro.br> — um `.com.br` custa cerca de R$ 40 por ano.
2. No GitHub: **Settings** → **Pages** → **Custom domain**, digite o domínio.
3. No registro.br, aponte o DNS para o GitHub Pages (eles mostram os endereços
   na própria tela de configuração).
4. Marque **Enforce HTTPS**. O certificado é automático e gratuito.

A propagação leva de alguns minutos a algumas horas.

---

## No dia a dia

Ela abre o endereço do painel pelo celular, faz login uma vez (o navegador
guarda) e publica as bolsas. A foto pode ser tirada na hora: o próprio painel
reduz a imagem antes de enviar, então foto pesada de celular não trava nada.

Você não precisa mexer em nada para cada bolsa nova.

## Custos

| Item | Quanto |
|---|---|
| Supabase (plano gratuito) | R$ 0 |
| GitHub Pages | R$ 0 |
| Domínio `.com.br` | ~R$ 40 por ano (opcional) |
| Taxa por venda | R$ 0 — o Pix cai direto na conta dela |

O plano gratuito do Supabase dá 500 MB de banco e 1 GB para as fotos. Como cada
foto sai com menos de 300 KB depois da redução, cabem mais de três mil bolsas.

## Antes de vender valendo

Três coisas que a lei pede de quem vende ao consumidor, valendo tanto para site
próprio quanto para WhatsApp:

- **Identificação**: nome ou razão social, CPF ou CNPJ, endereço e contato
  visíveis no site. Deixei um espaço pronto no rodapé — para preenchê-lo, basta
  acrescentar as colunas `responsavel`, `documento` e `endereco` na tabela
  `config`, ou me chamar que eu faço.
- **Direito de arrependimento**: a cliente pode desistir em até 7 dias corridos
  após receber, sem justificar, com devolução integral do valor, frete incluído.
  Vale escrever isso numa página de trocas.
- **Confirmação do pagamento**: só despache a peça depois de ver o valor no
  aplicativo do banco. Print de comprovante recebido por WhatsApp não é prova —
  é o golpe mais comum hoje.

## Se algo der errado

**O site diz que não foi conectado ao banco** — o `config.js` está sem a URL ou
a chave, ou elas foram coladas com aspas sobrando.

**As bolsas não aparecem** — confira no Supabase, em **Table Editor**, se a
tabela `produtos` tem linhas. Se tiver, o problema é nas políticas: rode o
`banco.sql` de novo.

**A foto não envia** — veja se o bucket `fotos` existe em **Storage** e se está
marcado como público.

**Ela não consegue entrar** — refaça o passo 3 com **Auto Confirm User** marcado.
