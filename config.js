/* ============================================================
   ZZ Bolsas — configuração

   Preencha os dois valores abaixo com os dados do SEU projeto
   no Supabase. Eles ficam em:

       painel do projeto  >  Project Settings  >  API Keys

   SOBRE A CHAVE: a "anon public" é feita para ficar à vista no
   site, é assim que o Supabase funciona. Quem protege os dados
   são as políticas do arquivo banco.sql, não o sigilo da chave.
   NUNCA ponha aqui a chave "service_role" — essa sim dá acesso
   total e jamais deve sair do servidor.
   ============================================================ */

window.ZZ = {
  // Exemplo: "https://abcdefghijklm.supabase.co"
  SUPABASE_URL: "COLE_AQUI_A_URL_DO_PROJETO",

  // A chave longa que começa com "eyJ..." (anon public)
  SUPABASE_ANON_KEY: "COLE_AQUI_A_CHAVE_ANON_PUBLIC"
};
