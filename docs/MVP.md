# Escopo do MVP (versão 1.0)

Objetivo: uma psicóloga autônoma consegue, em menos de 1 minuto por sessão,
registrar o atendimento, marcar o pagamento, gerar o recibo e saber o que falta
lançar no Receita Saúde.

## Telas

| Tela | O que faz |
|------|-----------|
| **Início** | Resumo do mês: recebido, a receber, sessões realizadas e recibos a lançar no Receita Saúde. |
| **Sessões** | Lista por mês. Criar sessão (paciente, data, valor). Marcar realizada / falta / cancelada. Marcar paga (data e forma: Pix, dinheiro, cartão, transferência). |
| **Pacientes** | Cadastro: nome, CPF, telefone, valor padrão da sessão, e responsável pelo pagamento (nome e CPF) quando não é o próprio paciente. |
| **Recibos** | Gerar recibo em PDF e compartilhar (WhatsApp, e-mail). Lista "a lançar no Receita Saúde" com os dados prontos para copiar e botão "já lancei". |
| **Ajustes** | Meus dados (nome, CPF, CRP, endereço, assinatura do recibo), backup (exportar/importar arquivo), assinatura do app. |

## Fica fora da 1.0

- Agenda com lembretes, sincronização entre aparelhos, login/servidor.
- Prontuário e anotações clínicas (dado sensível, exige mais cuidado com LGPD).
- Envio automático para o Receita Saúde (não há integração pública; o app deixa os dados prontos para copiar).
- Relatórios avançados e carnê-leão.

## Ordem de construção (sugestão)

1. Esqueleto e navegação ✅ (este PR)
2. Banco local (SQLite) + cadastro de pacientes
3. Sessões e pagamentos + resumo do mês com dados reais
4. Meus dados + recibo em PDF e compartilhamento
5. Lista do Receita Saúde ("já lancei")
6. Backup em arquivo (exportar/importar)
7. Assinatura (RevenueCat) com período de teste
8. Ícone, nome final, política de privacidade e publicação na Play Store (teste fechado)
9. Build iOS no Codemagic e TestFlight
