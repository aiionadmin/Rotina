# Rotina Quest

App gamificado de rotina diária (estilo Duolingo): tarefas por período, XP, níveis, ofensiva de dias, metas da semana, calendário "corrente de X" e conquistas. Dá para adicionar, editar e excluir tarefas e hábitos.

Site estático. O progresso fica salvo no navegador e, se você configurar o `config.js` com um projeto gratuito do Supabase (SQL em `supabase.sql`), sincroniza entre aparelhos por um código secreto. Para usar no celular, abra a URL e adicione à tela inicial.

## Rodar local

Abra `index.html` no navegador, ou:

```
npx serve .
```

## Deploy

Qualquer host estático. No Vercel: importar o repositório, framework "Other", sem build, diretório de saída `.`.
