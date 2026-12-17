/* ============================================================
   ZZ Bolsas — configuração

   Estes dois valores vêm do painel do Supabase, em
   Project Settings > API Keys.

   SOBRE A CHAVE: a "Publishable key" (sb_publishable_...) é
   feita para ficar à vista no site — ela substituiu a antiga
   "anon public". Quem protege os dados são as políticas do
   arquivo banco.sql, não o sigilo da chave.

   NUNCA ponha aqui a "Secret key" (sb_secret_...). Essa ignora
   todas as regras e jamais deve sair de um servidor.
   ============================================================ */

window.ZZ = {
  SUPABASE_URL: "https://qsmqjuvperzxzbbotilt.supabase.co",
  SUPABASE_ANON_KEY: "sb_publishable_GzrqtRzemS5n5R50eUnJyQ_gg0w2JEW"
};
