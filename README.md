# iOS App with RevenueCat Integration

Это iOS приложение демонстрирует интеграцию Google AdMob и RevenueCat для покупок в приложении.

## 🚀 Возможности

- **Google AdMob**: Межстраничная реклама для бесплатных пользователей
- **RevenueCat**: Система подписок и покупок в приложении
- **SwiftUI**: Современный UI фреймворк
- **MVVM**: Архитектурный паттерн с ObservableObject

## 📱 Функциональность

### Для бесплатных пользователей:
- Просмотр рекламы
- Ограниченный доступ к функциям
- Возможность обновления до Premium

### Для Premium пользователей:
- Отсутствие рекламы
- Полный доступ ко всем функциям
- Эксклюзивный контент
- Приоритетная поддержка

## 🛠 Настройка RevenueCat

### 1. Создание аккаунта RevenueCat

1. Зарегистрируйтесь на [RevenueCat Dashboard](https://app.revenuecat.com/)
2. Создайте новый проект
3. Получите API ключ

### 2. Настройка продуктов в App Store Connect

Создайте следующие продукты в App Store Connect:

#### Подписки:
- **premium_monthly**: Месячная подписка Premium
- **premium_yearly**: Годовая подписка Premium

#### Разовые покупки:
- **remove_ads**: Удаление рекламы
- **premium_lifetime**: Пожизненный Premium

### 3. Настройка RevenueCat Dashboard

1. **Products**: Добавьте все продукты из App Store Connect
2. **Entitlements**: Создайте entitlements:
   - `premium`: Полный доступ к Premium функциям
   - `remove_ads`: Удаление рекламы
3. **Offerings**: Создайте offering "main" с пакетами подписок

### 4. Обновление конфигурации

В файле `RevenueCatConfig.swift` замените:

```swift
static let apiKey = "your_revenuecat_api_key_here"
```

На ваш реальный API ключ из RevenueCat Dashboard.

## 📦 Установка зависимостей

### RevenueCat SDK

Добавьте RevenueCat SDK в ваш проект через Swift Package Manager:

1. В Xcode: File → Add Package Dependencies
2. URL: `https://github.com/RevenueCat/purchases-ios`
3. Выберите версию (рекомендуется последняя стабильная)

### Google Mobile Ads SDK

Уже интегрирован в проект.

## 🔧 Конфигурация проекта

### Info.plist

Убедитесь, что в `Info.plist` есть:

```xml
<key>GADApplicationIdentifier</key>
<string>ca-app-pub-5532562310996620~7373858792</string>
```

### Capabilities

Включите в проекте:
- In-App Purchase
- StoreKit

## 🎯 Использование

### Основные компоненты:

1. **RevenueCatManager**: Управляет покупками и подписками
2. **PurchaseView**: Экран покупок с красивым UI
3. **ContentView**: Главный экран с условной логикой
4. **InterstitialAdsManager**: Управление рекламой

### Логика приложения:

- Если пользователь Premium → показываем Premium контент, скрываем рекламу
- Если пользователь бесплатный → показываем рекламу, предлагаем обновление

## 🧪 Тестирование

### Sandbox тестирование:

1. Создайте тестовый аккаунт в App Store Connect
2. Войдите в этот аккаунт на устройстве
3. Используйте тестовые продукты для покупок

### RevenueCat тестирование:

1. В Dashboard включите Sandbox режим
2. Используйте тестовые данные для проверки

## 📊 Аналитика

RevenueCat предоставляет:
- Конверсии покупок
- Churn rate
- Revenue metrics
- User behavior

## 🔒 Безопасность

- Все покупки проверяются через RevenueCat сервер
- Entitlements управляются централизованно
- Поддержка восстановления покупок

## 🚀 Развертывание

1. Настройте все продукты в App Store Connect
2. Обновите API ключи в коде
3. Протестируйте в Sandbox
4. Отправьте на App Store Review

## 📝 Примечания

- Приложение использует тестовые ID рекламы Google AdMob
- Для продакшена замените на реальные ID
- Настройте правильные цены в App Store Connect
- Добавьте Terms of Service и Privacy Policy

## 🤝 Поддержка

При возникновении проблем:
1. Проверьте консоль Xcode на ошибки
2. Убедитесь в правильности API ключей
3. Проверьте настройки в RevenueCat Dashboard
4. Убедитесь в корректности продуктов в App Store Connect
