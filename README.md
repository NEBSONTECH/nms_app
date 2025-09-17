# NMS Multi-Service 🇧🇫

Application mobile de services financiers pour le Burkina Faso.

## 🚀 Fonctionnalités

### Modules implémentés
- **🔐 Authentification** : Connexion sécurisée avec numéro et PIN
- **💰 Portefeuille** : Gestion du solde et rechargement
- **🧾 Paiement de factures** : SONABEL, ONEA, Canal+, Orange
- **📱 Recharge téléphone** : Orange, Telecel, Coris
- **🚗 Location de véhicules** : 5 véhicules disponibles à Ouagadougou
- **🏠 Page d'accueil** : Dashboard avec accès rapide aux services

## 📱 Comptes de test

| Numéro | PIN | Nom |
|--------|-----|-----|
| 70123456 | 1234 | OUEDRAOGO Jean |
| 75987654 | 5678 | KABORE Marie |
| 76111222 | 9999 | SAWADOGO Paul |
| 77444555 | 0000 | COMPAORE Alice |

## 🏗️ Architecture

- **Clean Architecture** avec séparation Domain/Data/Presentation
- **BLoC Pattern** pour la gestion d'état
- **GetIt** pour l'injection de dépendances
- **GoRouter** pour la navigation
- **Material Design 3** pour l'interface

## 🚀 Installation

```bash
# Cloner le projet
git clone [url-du-repo]

# Installer les dépendances
flutter pub get

# Lancer l'application
flutter run
```

## 🧪 Tests de validation

1. **Connexion** : Utiliser 70123456 + PIN 1234
2. **Portefeuille** : Vérifier le solde de 75,000 FCFA
3. **Factures** : Rechercher SONABEL avec le numéro 12345678
4. **Recharge** : Tester avec Orange et le numéro 70123456
5. **Location** : Sélectionner des dates et réserver un véhicule

## 📦 Dépendances principales

- flutter_bloc: ^8.1.3
- equatable: ^2.0.5
- go_router: ^12.1.1
- get_it: ^7.6.4
- shared_preferences: ^2.2.2
- intl: ^0.18.1

## 🎨 Thème de couleurs

- **Primary**: Bleu (#2196F3)
- **Secondary**: Turquoise (#03DAC6)
- **Accent**: Orange (#FF9800)
- **Success**: Vert (#4CAF50)
- **Error**: Rouge (#F44336)

## 📝 Licence

Ce projet est développé pour NMS Multi-Service Burkina Faso.

## 👥 Support

Pour toute question, contactez l'équipe de développement NMS.
