# Recibo em Dia

App para psicólogos autônomos controlarem **sessões, pagamentos e recibos** e
saberem o que falta lançar no **Receita Saúde**. Feito em Flutter para Android
e iPhone. Os dados ficam no aparelho, com backup em arquivo controlado pelo
usuário (sem servidor).

> Nome provisório. Escopo do MVP em [docs/MVP.md](docs/MVP.md).

## Como rodar

1. Instale o Flutter e o Android Studio: [docs/INSTALACAO_LINUX.md](docs/INSTALACAO_LINUX.md).
2. Na pasta do projeto:

   ```bash
   flutter pub get
   flutter run        # abre no celular conectado ou no emulador
   flutter test       # roda os testes
   ```

Requer Flutter 3.50 ou mais novo (canal stable).

## Estrutura

```
lib/
  main.dart            ponto de entrada
  app.dart             tema, idioma pt-BR e tela inicial
  models/              Paciente, Sessao e o resumo do mês
  screens/             telas (Início, Sessões, Pacientes, Recibos, Ajustes)
  utils/formatters.dart  moeda (R$) e data no padrão brasileiro
test/                  testes automáticos
```

Dinheiro é guardado em **centavos** (`int`) para não ter erro de arredondamento.
