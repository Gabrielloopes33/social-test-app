# 🍳 SOCIAL TEST - Rede Social Culinária

> Aplicativo Flutter de rede social focado em culinária, permitindo que usuários compartilhem receitas, dicas, reviews e conquistas culinárias.

## ✨ Funcionalidades

### 🎨 **Interface & Design**
- 📱 Design System personalizado Material 3
- 🎨 Paleta de cores azul/branco/cinza elegante
- 🌓 Suporte a tema claro e escuro
- 📐 Layout responsivo para web e mobile

### 🍳 **Sistema de Posts Culinários**
- 📝 **8 Tipos de Posts:**
  - � Receitas completas
  - 💡 Dicas culinárias
  - ⭐ Reviews de restaurantes
  - 🏆 Conquistas pessoais
  - ❓ Perguntas da comunidade
  - ✨ Inspirações culinárias
  - 🔪 Técnicas de cozinha
  - 🥕 Ingredientes especiais

- 🏷️ Sistema de tags dinâmico
- � Suporte para múltiplas imagens
- ⚡ Interações (curtir, comentar, compartilhar, salvar)
- � Metadados (dificuldade, tempo de preparo, porções)

### 🚀 **Recursos Avançados**
- 🎯 Página de onboarding animada
- � Feed principal com posts interativos
- ➕ Criação de posts com formulário completo
- 🔥 5 posts de exemplo em português brasileiro
- 🏗️ Arquitetura limpa com padrão BLoC
- 🔐 Integração Firebase preparada

## 🎯 Posts de Exemplo

O app inclui 5 posts populados para demonstração:

1. 🦐 **Risotto de Camarão** - Receita sofisticada
2. 🥐 **Dicas de Massa Folhada** - Técnicas profissionais
3. 🍞 **Pão de Fermentação Natural** - Conquista pessoal
4. 🍣 **Review Restaurante Sushi** - Avaliação detalhada
5. 🥥 **Leite de Coco Caseiro** - Ingrediente especial

## 🚀 Início Rápido

### 1. **Clone e Instale**
```bash
git clone https://github.com/Gabrielloopes33/social-test-app.git
cd social-test-app
flutter pub get
```

### 2. **Execute o Projeto**

**Para Web (Desenvolvimento rápido):**
```bash
flutter run -d chrome
```

**Para Android:**
```bash
flutter run
```

**Para Windows:**
```bash
flutter run -d windows
```

### 3. **Configuração Firebase (Opcional)**
O app funciona com dados mock, mas para produção:
- Crie um projeto no [Firebase Console](https://console.firebase.google.com)
- Configure Authentication e Firestore
- Substitua os arquivos de configuração

## 🛠️ Tecnologias Utilizadas

- **Framework:** Flutter 3.x
- **Linguagem:** Dart
- **Design System:** Material 3
- **Gerenciamento de Estado:** BLoC/Cubit
- **Banco de Dados:** Firebase Firestore (preparado)
- **Autenticação:** Firebase Auth (preparado)
- **Fontes:** Google Fonts (Inter)
- **Ícones:** Material Icons

## 📱 Plataformas Suportadas

- ✅ **Android** (API 21+)
- ✅ **iOS** (iOS 12+) 
- ✅ **Web** (Chrome, Firefox, Safari)
- ✅ **Windows** (Windows 10+)
- ✅ **macOS** (macOS 10.14+)
- ✅ **Linux** (Ubuntu 18.04+)

## 🏗️ Estrutura do Projeto

```
lib/
├── components/          # Widgets reutilizáveis
├── features/           # Funcionalidades por módulo
│   ├── auth/          # Autenticação
│   ├── posts/         # Sistema de posts
│   ├── onboarding/    # Tela de boas-vindas
│   └── specialists/   # Tela principal
├── themes/            # Sistema de temas
└── main.dart          # Ponto de entrada
```

## 🎨 Capturas de Tela

*Em breve - Screenshots do app funcionando*

## 🤝 Contribuindo

1. Fork o projeto
2. Crie uma branch para sua feature (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abra um Pull Request

## 📋 Roadmap

- [ ] Sistema de comentários em posts
- [ ] Notificações push
- [ ] Sistema de seguir usuários
- [ ] Busca avançada por ingredientes
- [ ] Modo offline
- [ ] Compartilhamento para redes sociais
- [ ] Sistema de favoritos
- [ ] Chat entre usuários

## 📄 Licença

Este projeto está licenciado sob a Licença MIT - veja o arquivo [LICENSE](LICENSE) para detalhes.

## 👨‍💻 Autor

**Gabriel Lopes**
- GitHub: [@Gabrielloopes33](https://github.com/Gabrielloopes33)

---

⭐ **Se este projeto foi útil, considere dar uma estrela!** ⭐

🍳 **Bom apetite e happy coding!** 🍳
