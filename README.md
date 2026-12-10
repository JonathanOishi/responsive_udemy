# responsive_udemy

Exercícios do curso de responsividade no Flutter (Udemy): uma página inicial que muda de layout entre celular e telas maiores (web e desktop).

## O que pratiquei

- Breakpoint único: abaixo de 700 px de largura o layout é de celular (`lib/breakpoints.dart`)
- `LayoutBuilder` para decidir o layout pela largura disponível
- AppBar diferente para web e para celular
- Seções da página e campo de busca que se ajustam à largura

## Estrutura

```
lib/
  breakpoints.dart
  pages/home/
    home_page.dart
    widgets/app_bar/    AppBar web e mobile
    widgets/sections/   seções do topo e campo de busca
```

## Rodar

```bash
flutter pub get
flutter run -d chrome
```

Curso feito na Udemy; este repositório tem só o código que escrevi acompanhando as aulas.
