# Instalar Flutter + Android Studio no Linux (Ubuntu)

Leva cerca de 1 hora, quase tudo é download. Precisa de ~15 GB livres.

## 1. Pacotes básicos

```bash
sudo apt update
sudo apt install -y curl git unzip xz-utils zip libglu1-mesa
```

## 2. Android Studio

```bash
sudo snap install android-studio --classic
android-studio
```

Na primeira abertura, escolha **Standard** e deixe baixar o Android SDK.
Depois, em **More Actions → SDK Manager → SDK Tools**, marque
**Android SDK Command-line Tools** e clique em **Apply**.

Instale também o plugin: **Plugins → Marketplace → Flutter** (instala o Dart junto).

## 3. Flutter

```bash
sudo snap install flutter --classic
flutter --version
```

O projeto precisa de Flutter **3.50 ou mais novo**. Se a versão for menor:
`flutter upgrade`.

## 4. Conferir e aceitar licenças

```bash
flutter doctor --android-licenses   # responda "y" para tudo
flutter doctor
```

Os itens **Flutter** e **Android toolchain** precisam ficar com ✓.
Avisos de Chrome, Linux desktop ou Xcode podem ser ignorados.

## 5. Onde rodar o app

**Opção A, recomendada: seu celular Android**
1. Celular → Configurações → Sobre o telefone → toque 7 vezes em "Número da versão".
2. Em Opções do desenvolvedor, ative **Depuração USB**.
3. Conecte no cabo USB e aceite o aviso no celular.
4. `flutter devices` deve listar o aparelho.

**Opção B: emulador**
1. Ative a virtualização: `sudo apt install -y qemu-kvm && sudo adduser $USER kvm`, depois saia e entre de novo na sessão.
2. Android Studio → **Device Manager → Create device** → Pixel → imagem recente → Finish.

## 6. Rodar o projeto

```bash
git clone https://github.com/Rodzza/IOS_project.git
cd IOS_project
flutter pub get
flutter run
```

Com o app aberto, salve um arquivo e aperte `r` no terminal para ver a
mudança na hora (hot reload). `q` fecha.

## Editor

Pode usar o próprio Android Studio (abrir a pasta do projeto) ou o
VS Code com a extensão **Flutter**.

## Problemas comuns

- `cmdline-tools component is missing`: faltou o passo do SDK Tools (item 2).
- Celular não aparece: troque o cabo/porta e aceite de novo a depuração USB.
- Emulador muito lento: confira o KVM (opção B, passo 1).
