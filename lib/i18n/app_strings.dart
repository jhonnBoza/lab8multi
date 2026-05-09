import '../app/locale_controller.dart';

class AppStrings {
  AppStrings._();

  static String t(String key) {
    final lang = LocaleController.code.value;
    final entry = _table[key];
    if (entry == null) return key;
    return entry[lang] ?? entry['es'] ?? key;
  }

  static const Map<String, Map<String, String>> _table = {
    'login_welcome': {
      'es': 'Bienvenido',
      'en': 'Welcome',
      'pt': 'Bem-vindo',
    },
    'login_subtitle': {
      'es': 'Inicia sesión para continuar',
      'en': 'Sign in to continue',
      'pt': 'Faça login para continuar',
    },
    'login_title': {
      'es': 'INGRESAR',
      'en': 'SIGN IN',
      'pt': 'ENTRAR',
    },
    'login_card_subtitle': {
      'es': 'Ingresa tus credenciales',
      'en': 'Enter your credentials',
      'pt': 'Digite suas credenciais',
    },
    'login_email': {
      'es': 'Email',
      'en': 'Email',
      'pt': 'E-mail',
    },
    'login_password': {
      'es': 'Contraseña',
      'en': 'Password',
      'pt': 'Senha',
    },
    'login_forgot': {
      'es': '¿Olvidaste tu contraseña?',
      'en': 'Forgot your password?',
      'pt': 'Esqueceu sua senha?',
    },
    'login_button': {
      'es': 'INGRESAR',
      'en': 'LOGIN',
      'pt': 'ENTRAR',
    },
    'val_email_required': {
      'es': 'Ingresa tu email',
      'en': 'Enter your email',
      'pt': 'Digite seu e-mail',
    },
    'val_email_invalid': {
      'es': 'Email no válido',
      'en': 'Invalid email',
      'pt': 'E-mail inválido',
    },
    'val_password_required': {
      'es': 'Ingresa tu contraseña',
      'en': 'Enter your password',
      'pt': 'Digite sua senha',
    },
    'val_password_short': {
      'es': 'Mínimo 4 caracteres',
      'en': 'Minimum 4 characters',
      'pt': 'Mínimo 4 caracteres',
    },
    'menu_title': {
      'es': 'MENÚ',
      'en': 'MENU',
      'pt': 'MENU',
    },
    'menu_greeting': {
      'es': 'Hola de nuevo,',
      'en': 'Welcome back,',
      'pt': 'Olá de novo,',
    },
    'menu_user_name': {
      'es': 'Estudiante Lab 8',
      'en': 'Lab 8 Student',
      'pt': 'Estudante Lab 8',
    },
    'menu_home': {
      'es': 'Inicio',
      'en': 'Home',
      'pt': 'Início',
    },
    'menu_profile': {
      'es': 'Perfil',
      'en': 'Profile',
      'pt': 'Perfil',
    },
    'menu_settings': {
      'es': 'Ajustes',
      'en': 'Settings',
      'pt': 'Ajustes',
    },
    'menu_logout': {
      'es': 'Cerrar sesión',
      'en': 'Logout',
      'pt': 'Sair',
    },
    'menu_home_desc': {
      'es': 'Lista de productos registrados',
      'en': 'List of registered products',
      'pt': 'Lista de produtos registrados',
    },
    'menu_profile_desc': {
      'es': 'Información de tu cuenta',
      'en': 'Your account information',
      'pt': 'Informações da sua conta',
    },
    'menu_settings_desc': {
      'es': 'Apariencia, idioma y más',
      'en': 'Appearance, language and more',
      'pt': 'Aparência, idioma e mais',
    },
    'menu_logout_desc': {
      'es': 'Cerrar sesión y salir',
      'en': 'Sign out and exit',
      'pt': 'Sair e fechar sessão',
    },
    'items_title': {
      'es': 'Productos',
      'en': 'Products',
      'pt': 'Produtos',
    },
    'items_empty_title': {
      'es': 'Aún no hay productos',
      'en': 'No products yet',
      'pt': 'Ainda não há produtos',
    },
    'items_empty_subtitle': {
      'es': 'Toca el botón "Nuevo producto" para registrar tu primer artículo.',
      'en': 'Tap "New product" to register your first item.',
      'pt': 'Toque em "Novo produto" para registrar seu primeiro item.',
    },
    'items_new': {
      'es': 'Nuevo producto',
      'en': 'New product',
      'pt': 'Novo produto',
    },
    'items_delete_all_tooltip': {
      'es': 'Eliminar todos',
      'en': 'Delete all',
      'pt': 'Excluir todos',
    },
    'items_delete_all_title': {
      'es': 'Eliminar todos',
      'en': 'Delete all',
      'pt': 'Excluir todos',
    },
    'items_delete_all_msg': {
      'es': '¿Seguro que quieres eliminar todos los productos?',
      'en': 'Are you sure you want to delete all products?',
      'pt': 'Tem certeza de que deseja excluir todos os produtos?',
    },
    'items_total': {
      'es': 'Total',
      'en': 'Total',
      'pt': 'Total',
    },
    'items_count_one': {
      'es': '1 producto',
      'en': '1 product',
      'pt': '1 produto',
    },
    'items_count_many': {
      'es': '%d productos',
      'en': '%d products',
      'pt': '%d produtos',
    },
    'items_added': {
      'es': 'Producto "%s" agregado',
      'en': 'Product "%s" added',
      'pt': 'Produto "%s" adicionado',
    },
    'items_removed': {
      'es': '"%s" eliminado',
      'en': '"%s" deleted',
      'pt': '"%s" excluído',
    },
    'common_undo': {
      'es': 'Deshacer',
      'en': 'Undo',
      'pt': 'Desfazer',
    },
    'common_cancel': {
      'es': 'Cancelar',
      'en': 'Cancel',
      'pt': 'Cancelar',
    },
    'common_delete': {
      'es': 'Eliminar',
      'en': 'Delete',
      'pt': 'Excluir',
    },
    'common_save': {
      'es': 'GUARDAR',
      'en': 'SAVE',
      'pt': 'SALVAR',
    },
    'common_cancel_upper': {
      'es': 'CANCELAR',
      'en': 'CANCEL',
      'pt': 'CANCELAR',
    },
    'reg_title': {
      'es': 'Registro de productos',
      'en': 'Product registration',
      'pt': 'Registro de produtos',
    },
    'reg_subtitle': {
      'es': 'Completa la información para añadirlo a tu catálogo',
      'en': 'Complete the information to add it to your catalog',
      'pt': 'Preencha as informações para adicioná-lo ao seu catálogo',
    },
    'reg_section_basic': {
      'es': 'Información básica',
      'en': 'Basic information',
      'pt': 'Informações básicas',
    },
    'reg_section_price': {
      'es': 'Precio',
      'en': 'Price',
      'pt': 'Preço',
    },
    'reg_name': {
      'es': 'Nombre del producto',
      'en': 'Product name',
      'pt': 'Nome do produto',
    },
    'reg_name_hint': {
      'es': 'Ej: Laptop, Camisa, Café',
      'en': 'E.g. Laptop, Shirt, Coffee',
      'pt': 'Ex: Laptop, Camisa, Café',
    },
    'reg_description': {
      'es': 'Descripción (opcional)',
      'en': 'Description (optional)',
      'pt': 'Descrição (opcional)',
    },
    'reg_description_hint': {
      'es': 'Detalles, color, talla, etc.',
      'en': 'Details, color, size, etc.',
      'pt': 'Detalhes, cor, tamanho, etc.',
    },
    'reg_price': {
      'es': 'Precio',
      'en': 'Price',
      'pt': 'Preço',
    },
    'val_name_required': {
      'es': 'Ingresa el nombre del producto',
      'en': 'Enter the product name',
      'pt': 'Digite o nome do produto',
    },
    'val_price_required': {
      'es': 'Ingresa el precio',
      'en': 'Enter the price',
      'pt': 'Digite o preço',
    },
    'val_price_invalid': {
      'es': 'Precio no válido',
      'en': 'Invalid price',
      'pt': 'Preço inválido',
    },
    'profile_title': {
      'es': 'Perfil',
      'en': 'Profile',
      'pt': 'Perfil',
    },
    'profile_email': {
      'es': 'Email',
      'en': 'Email',
      'pt': 'E-mail',
    },
    'profile_phone': {
      'es': 'Teléfono',
      'en': 'Phone',
      'pt': 'Telefone',
    },
    'profile_location': {
      'es': 'Ubicación',
      'en': 'Location',
      'pt': 'Localização',
    },
    'profile_member_since': {
      'es': 'Miembro desde',
      'en': 'Member since',
      'pt': 'Membro desde',
    },
    'profile_member_since_value': {
      'es': 'Mayo 2026',
      'en': 'May 2026',
      'pt': 'Maio 2026',
    },
    'profile_edit': {
      'es': 'Editar perfil',
      'en': 'Edit profile',
      'pt': 'Editar perfil',
    },
    'settings_title': {
      'es': 'Ajustes',
      'en': 'Settings',
      'pt': 'Ajustes',
    },
    'settings_appearance': {
      'es': 'Apariencia',
      'en': 'Appearance',
      'pt': 'Aparência',
    },
    'settings_dark_mode': {
      'es': 'Modo oscuro',
      'en': 'Dark mode',
      'pt': 'Modo escuro',
    },
    'settings_dark_active': {
      'es': 'Tema oscuro activado',
      'en': 'Dark theme enabled',
      'pt': 'Tema escuro ativado',
    },
    'settings_light_active': {
      'es': 'Tema claro activado',
      'en': 'Light theme enabled',
      'pt': 'Tema claro ativado',
    },
    'settings_preferences': {
      'es': 'Preferencias',
      'en': 'Preferences',
      'pt': 'Preferências',
    },
    'settings_language': {
      'es': 'Idioma',
      'en': 'Language',
      'pt': 'Idioma',
    },
    'settings_currency': {
      'es': 'Moneda',
      'en': 'Currency',
      'pt': 'Moeda',
    },
    'settings_information': {
      'es': 'Información',
      'en': 'Information',
      'pt': 'Informações',
    },
    'settings_help': {
      'es': 'Ayuda y soporte',
      'en': 'Help & support',
      'pt': 'Ajuda e suporte',
    },
    'settings_privacy': {
      'es': 'Política de privacidad',
      'en': 'Privacy policy',
      'pt': 'Política de privacidade',
    },
    'settings_about': {
      'es': 'Acerca de',
      'en': 'About',
      'pt': 'Sobre',
    },
    'settings_select_language': {
      'es': 'Selecciona idioma',
      'en': 'Select language',
      'pt': 'Selecione o idioma',
    },
    'settings_select_currency': {
      'es': 'Selecciona moneda',
      'en': 'Select currency',
      'pt': 'Selecione a moeda',
    },
    'about_description': {
      'es': 'Aplicación Flutter con Navigator y rutas con nombre, '
          'ListView, formularios y dark mode funcional.',
      'en': 'Flutter application with named-route Navigator, '
          'ListView, forms and a functional dark mode.',
      'pt': 'Aplicativo Flutter com Navigator de rotas nomeadas, '
          'ListView, formulários e modo escuro funcional.',
    },
    'app_version': {
      'es': 'Versión',
      'en': 'Version',
      'pt': 'Versão',
    },
  };
}
