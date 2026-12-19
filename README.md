# Grana Leve

App de controle financeiro (PWA) para iPhone. Abra no Safari e use Compartilhar > Adicionar à Tela de Início.

## Login na nuvem (opcional)

Sem configurar nada, cada pessoa cria a conta com e-mail e senha e os dados ficam no aparelho.
Para contas na nuvem (mesmos dados em qualquer aparelho):

1. Crie um projeto grátis em supabase.com.
2. Em SQL Editor, cole o conteúdo de `supabase.sql` e toque em Run.
3. Em Authentication > Sign In / Providers > Email, desligue "Confirm email" se não quiser confirmação por e-mail.
4. Em Project Settings > API Keys (e Data API para a URL), copie a Project URL e a chave publishable (ou a antiga `anon public`) para `config.js`.
