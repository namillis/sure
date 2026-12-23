// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Sure Finances';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonSave => 'Enregistrer';

  @override
  String get commonTryAgain => 'Réessayer';

  @override
  String get commonDelete => 'Supprimer';

  @override
  String get commonAll => 'Tout';

  @override
  String get commonClose => 'Fermer';

  @override
  String get commonUndo => 'Annuler';

  @override
  String get chatSuggestionNetWorth => 'Quel est mon patrimoine net actuel ?';

  @override
  String get chatSuggestionSpending =>
      'Comment mes dépenses ont-elles évolué ce mois-ci ?';

  @override
  String get chatSuggestionSavings => 'Comment améliorer mon taux d\'épargne ?';

  @override
  String get chatSuggestionExpenses =>
      'Quelles sont mes plus grosses dépenses ces derniers temps ?';

  @override
  String get loginEmailLabel => 'Adresse e-mail';

  @override
  String get loginEmailRequired => 'L\'adresse e-mail est obligatoire';

  @override
  String get loginEmailInvalid => 'Saisissez une adresse e-mail valide';

  @override
  String get loginPasswordLabel => 'Mot de passe';

  @override
  String get loginPasswordRequired => 'Le mot de passe est obligatoire';

  @override
  String get loginSignIn => 'Se connecter';

  @override
  String get loginSignInWithGoogle => 'Se connecter avec Google';

  @override
  String get loginMfaLabel => 'Code de vérification';

  @override
  String get loginApiKeyLabel => 'Clé d\'API';

  @override
  String get navHome => 'Accueil';

  @override
  String get navIntro => 'Découverte';

  @override
  String get navAssistant => 'Assistant';

  @override
  String get dashboardSyncError => 'Échec de la synchronisation';

  @override
  String get dashboardSyncFailed => 'La synchronisation a échoué. Réessayez.';

  @override
  String get dashboardRefreshing => 'Actualisation des comptes…';

  @override
  String get dashboardAccountsUpdated => 'Comptes mis à jour';

  @override
  String get dashboardSyncing => 'Synchronisation des données avec le serveur…';

  @override
  String get dashboardSynced => 'Synchronisé';

  @override
  String get dashboardErrorLoadingAccounts =>
      'Impossible de charger les comptes';

  @override
  String get dashboardNoAccounts => 'Aucun compte pour l\'instant';

  @override
  String get chatListTitle => 'Conversations';

  @override
  String get chatListNewChat => 'Nouvelle conversation';

  @override
  String get chatListEmpty => 'Aucune conversation pour l\'instant';

  @override
  String get chatListEmptySubtitle =>
      'Commencez une conversation avec votre assistant IA';

  @override
  String get chatListDeleteTitle => 'Supprimer la conversation';

  @override
  String get chatConversationNewTitle => 'Nouvelle conversation';

  @override
  String get chatConversationMessageHint =>
      'Posez une question sur vos finances…';

  @override
  String chatConversationGreetingWithName(String firstName) {
    return 'Bonjour $firstName, comment puis-je vous aider ?';
  }

  @override
  String get chatConversationGreetingNoName =>
      'Bonjour, comment puis-je vous aider ?';

  @override
  String get transactionFormNewTitle => 'Nouvelle transaction';

  @override
  String get transactionFormTypeLabel => 'Type';

  @override
  String get transactionFormTypeExpense => 'Dépense';

  @override
  String get transactionFormTypeIncome => 'Revenu';

  @override
  String get transactionFormAmountLabel => 'Montant';

  @override
  String get transactionFormDateLabel => 'Date';

  @override
  String get transactionFormNameLabel => 'Nom';

  @override
  String get transactionFormCategoryLabel => 'Catégorie';

  @override
  String get transactionEditNameLabel => 'Nom';

  @override
  String get transactionEditNameRequired => 'Le nom est obligatoire';

  @override
  String get transactionEditCategoryLabel => 'Catégorie';

  @override
  String get transactionEditMerchantLabel => 'Marchand';

  @override
  String get transactionEditTagsLabel => 'Étiquettes';

  @override
  String get transactionsListDeleteTitle => 'Supprimer la transaction';

  @override
  String transactionsListDeleteSingleContent(String name) {
    return 'Voulez-vous vraiment supprimer « $name » ?';
  }

  @override
  String get transactionsListDeleteMultiTitle => 'Supprimer les transactions';

  @override
  String get transactionsListDeleteMultiContent =>
      'Voulez-vous vraiment supprimer les transactions sélectionnées ?';

  @override
  String get transactionsListAuthFailed =>
      'Échec de la connexion : reconnectez-vous';

  @override
  String get transactionsListNoTransactionsYet =>
      'Aucune transaction pour l\'instant';

  @override
  String get transactionsListEmptyAddFirst =>
      'Touchez + pour ajouter votre première transaction';

  @override
  String get transactionsListNoCategoryMatch =>
      'Aucune transaction dans cette catégorie';

  @override
  String get transactionsListRetry => 'Réessayer';

  @override
  String get transactionsListDeletedSuccess => 'Transaction supprimée';

  @override
  String get transactionsListSingleDeleteFailed =>
      'Impossible de supprimer la transaction';

  @override
  String transactionsListDeletedMulti(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions supprimées',
      one: '$count transaction supprimée',
    );
    return '$_temp0';
  }

  @override
  String get transactionsListDeleteFailed =>
      'Impossible de supprimer les transactions';

  @override
  String get transactionsListDeleteNoToken =>
      'Suppression impossible : vous n\'êtes plus connecté';

  @override
  String get transactionsListUndoTitle => 'Annuler la modification';

  @override
  String get transactionsListUndoRemovePending =>
      'Retirer cette transaction en attente ?';

  @override
  String get transactionsListUndoRestoreConfirm =>
      'Rétablir cette transaction ?';

  @override
  String get transactionsListUndoPendingRemoved =>
      'Transaction en attente retirée';

  @override
  String get transactionsListUndoRestored => 'Transaction rétablie';

  @override
  String get transactionsListUndoFailed =>
      'Impossible d\'annuler la modification';

  @override
  String get settingsSectionDisplay => 'Affichage';

  @override
  String get settingsSectionSecurity => 'Sécurité';

  @override
  String get settingsThemeLabel => 'Thème';

  @override
  String get settingsThemeLight => 'Clair';

  @override
  String get settingsThemeDark => 'Sombre';

  @override
  String get settingsPrivacyHideAmountsLabel => 'Masquer les montants';

  @override
  String get settingsUpdateAvailableTitle => 'Mise à jour disponible';

  @override
  String settingsUpdateAvailableContent(String version) {
    return 'La version $version est disponible. Mettre à jour maintenant ?';
  }

  @override
  String get settingsUpdateNewerVersionFallback => 'une version plus récente';

  @override
  String get settingsUpdateNow => 'Mettre à jour';

  @override
  String get settingsNoUpdateAvailable => 'Vous avez la dernière version.';

  @override
  String get settingsUpdateError => 'Impossible de rechercher une mise à jour.';

  @override
  String get settingsClearDataTitle => 'Effacer toutes les données';

  @override
  String get settingsClearDataContent =>
      'Les données gardées sur cet appareil seront effacées. Vos données sur le serveur ne seront pas touchées.';

  @override
  String get settingsClearData => 'Effacer les données';

  @override
  String get settingsDeleteAccountTitle => 'Supprimer le compte';

  @override
  String get settingsDeleteAccount => 'Supprimer le compte';

  @override
  String get settingsSignOutTitle => 'Se déconnecter';

  @override
  String get settingsSignOutContent =>
      'Voulez-vous vraiment vous déconnecter ?';

  @override
  String get settingsSignOut => 'Se déconnecter';

  @override
  String get ssoOnboardingTitle => 'Associer votre compte';

  @override
  String get ssoOnboardingTabLink => 'Compte existant';

  @override
  String get ssoOnboardingTabCreate => 'Nouveau compte';

  @override
  String get ssoOnboardingFirstNameLabel => 'Prénom';

  @override
  String get ssoOnboardingLastNameLabel => 'Nom';

  @override
  String get ssoOnboardingLinkButton => 'Associer le compte';

  @override
  String get ssoOnboardingCreateButton => 'Créer le compte';

  @override
  String get ssoOnboardingAcceptInvitation => 'Accepter l\'invitation';

  @override
  String get calendarTitle => 'Calendrier du compte';

  @override
  String get calendarAccountTypeSection => 'Type de compte';

  @override
  String get calendarSegmentAssets => 'Actifs';

  @override
  String get calendarSegmentLiabilities => 'Dettes';

  @override
  String get calendarSelectAccount => 'Choisir un compte';

  @override
  String get calendarMonthlyChange => 'Variation du mois';

  @override
  String get calendarNoTransactions => 'Aucune transaction ce jour-là';

  @override
  String get moreCalendar => 'Calendrier du compte';

  @override
  String get moreCalendarSubtitle =>
      'Voir l\'évolution du solde de chaque compte, mois par mois';

  @override
  String get moreRecentTransactions => 'Transactions récentes';

  @override
  String get moreRecentTransactionsSubtitle =>
      'Voir les dernières transactions de tous les comptes';

  @override
  String get biometricTitle => 'Application verrouillée';

  @override
  String get biometricSubtitle => 'Déverrouillez pour continuer';

  @override
  String get biometricUnlock => 'Déverrouiller';

  @override
  String get biometricAuthenticating => 'Vérification…';

  @override
  String get biometricLogOut => 'Se déconnecter';

  @override
  String get backendConfigTitle => 'Configuration';

  @override
  String get backendConfigSubtitle =>
      'Modifiez l\'adresse de votre serveur Sure';

  @override
  String get backendConfigExampleUrlsLabel => 'Exemples d\'adresses';

  @override
  String get backendConfigUrlLabel => 'Adresse du serveur Sure';

  @override
  String get backendConfigUrlHint => 'https://app.sure.am';

  @override
  String get backendConfigProxyHeadersLabel =>
      'En-têtes de proxy personnalisés';

  @override
  String get backendConfigProxyHeadersSubtitle =>
      'En-têtes facultatifs pour un proxy inverse ou une passerelle de connexion';

  @override
  String backendConfigProxyHeadersCount(int count) {
    return '$count configurés';
  }

  @override
  String get backendConfigTesting => 'Test en cours…';

  @override
  String get backendConfigTestButton => 'Tester la connexion';

  @override
  String get backendConfigContinueButton => 'Continuer';

  @override
  String get backendConfigChangeHint =>
      'Vous pourrez modifier cela plus tard dans les réglages.';

  @override
  String get recentTransactionsTitle => 'Transactions récentes';

  @override
  String get recentTransactionsEmpty => 'Aucune transaction';

  @override
  String get recentTransactionsDisplayLimit => 'Nombre affiché';

  @override
  String recentTransactionsShowN(int count) {
    return 'Afficher $count';
  }

  @override
  String get recentTransactionsPullToRefresh =>
      'Tirez vers le bas pour actualiser';

  @override
  String get logViewerTitle => 'Journaux de diagnostic';

  @override
  String get logViewerFilterAll => 'Tout';

  @override
  String get logViewerFilterInfo => 'Info';

  @override
  String get logViewerFilterWarning => 'Avertissement';

  @override
  String get logViewerFilterError => 'Erreur';

  @override
  String get logViewerFilterDebug => 'Débogage';

  @override
  String get logViewerAutoScrollEnable => 'Activer le défilement automatique';

  @override
  String get logViewerAutoScrollDisable =>
      'Désactiver le défilement automatique';

  @override
  String get logViewerCopyLogs => 'Copier les journaux';

  @override
  String get logViewerClearLogs => 'Effacer les journaux';

  @override
  String get logViewerLogsCopied => 'Journaux copiés dans le presse-papiers';

  @override
  String get logViewerEmpty => 'Aucun journal pour l\'instant';

  @override
  String connectivityPendingSync(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions en attente de synchronisation',
      one: '$count transaction en attente de synchronisation',
    );
    return '$_temp0';
  }

  @override
  String get connectivitySyncNow => 'Synchroniser';

  @override
  String get proxyHeadersAddHeader => 'Ajouter un en-tête';

  @override
  String get proxyHeadersNameLabel => 'Nom de l\'en-tête';

  @override
  String get proxyHeadersNameHint => 'X-Auth-Token';

  @override
  String get proxyHeadersValueLabel => 'Valeur de l\'en-tête';

  @override
  String get proxyHeadersRemove => 'Retirer l\'en-tête';

  @override
  String get accountDetailHoldingFallback => 'Placement';

  @override
  String accountDetailCashChip(String amount) {
    return 'Liquidités $amount';
  }

  @override
  String get biometricLockFailedRetry =>
      'La vérification a échoué. Touchez Déverrouiller pour réessayer.';

  @override
  String get settingsBiometricVerifyReason =>
      'Confirmez avec votre empreinte ou votre visage pour activer le verrouillage';

  @override
  String get settingsBiometricFailed =>
      'La vérification par empreinte ou visage a échoué.';

  @override
  String get settingsUpdateOpenStoreError =>
      'Impossible d\'ouvrir la page de la boutique d\'applications';

  @override
  String get settingsClearDataFailed =>
      'Impossible d\'effacer les données de l\'appareil.';

  @override
  String get settingsClearDataSuccessDetailed =>
      'Données de l\'appareil effacées. Tirez vers le bas pour les récupérer depuis le serveur.';

  @override
  String get settingsContactOpenLinkError => 'Impossible d\'ouvrir le lien';

  @override
  String get settingsResetAccountContent =>
      'La réinitialisation supprime tous vos comptes, catégories, marchands, étiquettes et autres données, mais conserve votre compte utilisateur.\n\nCette action est irréversible. Voulez-vous continuer ?';

  @override
  String get settingsResetAccount => 'Réinitialiser le compte';

  @override
  String get settingsResetAccountInitiated =>
      'La réinitialisation du compte a commencé. Cela peut prendre un moment.';

  @override
  String get settingsResetAccountFailed =>
      'Impossible de réinitialiser le compte';

  @override
  String get settingsDeleteAccountConfirmContent =>
      'La suppression de votre compte efface définitivement toutes vos données. Elle est irréversible.\n\nVoulez-vous vraiment supprimer votre compte ?';

  @override
  String get settingsDeleteAccountFailed => 'Impossible de supprimer le compte';

  @override
  String get settingsProxyHeadersNote =>
      'L\'application envoie ces en-têtes avec ses requêtes vers le serveur. Les pages de connexion ouvertes dans un navigateur externe peuvent ne pas les recevoir.';

  @override
  String get settingsProxyHeadersSaved =>
      'En-têtes de proxy personnalisés enregistrés';

  @override
  String get settingsProxyHeadersSaveFailed =>
      'Impossible d\'enregistrer les en-têtes de proxy personnalisés.';

  @override
  String get settingsContactUs => 'Nous contacter';

  @override
  String get settingsProxyHeadersTileTitle => 'En-têtes de proxy personnalisés';

  @override
  String settingsProxyHeadersTileSubtitleCount(int count) {
    return '$count configurés';
  }

  @override
  String get settingsClearDataTileSubtitle =>
      'Effacer les transactions et les comptes gardés sur cet appareil';

  @override
  String get settingsResetAccountTileSubtitle =>
      'Supprimer tous les comptes, catégories, marchands et étiquettes, en conservant votre compte utilisateur';

  @override
  String get settingsDeleteAccountTileSubtitle =>
      'Effacer définitivement toutes vos données. Cette action est irréversible.';

  @override
  String get settingsUserFallback => 'Utilisateur';

  @override
  String chatListDeleteMultiContent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Supprimer $count conversations ? Cette action est irréversible.',
      one: 'Supprimer $count conversation ? Cette action est irréversible.',
    );
    return '$_temp0';
  }

  @override
  String get chatListDeletedSuccess => 'Conversations supprimées';

  @override
  String get chatListDeleteFailed =>
      'Impossible de supprimer les conversations';

  @override
  String get chatListIncomplete =>
      'Il peut manquer des conversations. Le chargement de la liste ne s\'est pas terminé.';

  @override
  String get chatListError => 'Impossible de charger les conversations';

  @override
  String get chatListJustNow => 'À l\'instant';

  @override
  String chatListDeleteSingleContent(String title) {
    return 'Voulez-vous vraiment supprimer « $title » ?';
  }

  @override
  String get loginSignUpOpenError =>
      'Impossible d\'ouvrir la page d\'inscription';

  @override
  String get loginApiKeyDialogTitle => 'Connexion par clé d\'API';

  @override
  String get loginApiKeyDialogBody =>
      'Saisissez votre clé d\'API pour vous connecter.';

  @override
  String get loginApiKeyInvalid => 'Clé d\'API non valide';

  @override
  String get loginApiKeySignIn => 'Se connecter';

  @override
  String get loginDemoOrSignUpPrefix => 'Compte de démonstration ou ';

  @override
  String get loginSignUpLink => 'inscription';

  @override
  String get loginSignUpSuffix => ' !';

  @override
  String get loginMfaInfo =>
      'La validation en deux étapes est activée. Saisissez votre code.';

  @override
  String get loginMfaCodeRequired => 'Saisissez votre code de vérification';

  @override
  String get loginOrDivider => 'ou';

  @override
  String get loginServerUrlHeading => 'Adresse du serveur Sure :';

  @override
  String get loginApiKeyLoginButton => 'Connexion par clé d\'API';

  @override
  String get loginBackendSettingsTooltip => 'Réglages du serveur';

  @override
  String get transactionEditSessionExpired =>
      'Session expirée. Reconnectez-vous.';

  @override
  String get transactionEditUpdated => 'Transaction mise à jour';

  @override
  String get transactionEditUpdateFailed =>
      'Impossible de mettre à jour la transaction';

  @override
  String transactionEditNameMaxLength(int max) {
    return 'Le nom ne doit pas dépasser $max caractères';
  }

  @override
  String get transactionEditNameInvalidChars =>
      'Le nom contient des caractères non acceptés';

  @override
  String transactionEditNotesMaxLength(int max) {
    return 'Les notes ne doivent pas dépasser $max caractères';
  }

  @override
  String get transactionEditNotesInvalidChars =>
      'Les notes contiennent des caractères non acceptés';

  @override
  String get transactionEditNoCategory => 'Aucune catégorie';

  @override
  String get transactionEditCurrentCategory => 'Catégorie actuelle';

  @override
  String get transactionEditNoMerchant => 'Aucun marchand';

  @override
  String get transactionEditCurrentMerchant => 'Marchand actuel';

  @override
  String get transactionEditUnknownTag => 'Étiquette inconnue';

  @override
  String get transactionEditSyncedOnly =>
      'Seules les transactions synchronisées peuvent être modifiées depuis le téléphone.';

  @override
  String get transactionFormSessionExpired =>
      'Session expirée. Reconnectez-vous.';

  @override
  String get transactionFormAmountRequiredPrompt => 'Saisissez un montant';

  @override
  String get transactionFormAmountInvalidNumber => 'Saisissez un nombre valide';

  @override
  String get transactionFormAmountTooSmall =>
      'Le montant doit être supérieur à 0';

  @override
  String get transactionFormCreateSuccessOnline => 'Transaction créée';

  @override
  String get transactionFormCreateSuccessOffline =>
      'Transaction enregistrée (elle sera synchronisée au retour de la connexion)';

  @override
  String get transactionFormCreateFailed =>
      'Impossible de créer la transaction';

  @override
  String transactionFormGenericError(String error) {
    return 'Erreur : $error';
  }

  @override
  String get transactionFormLess => 'Moins';

  @override
  String get transactionFormMore => 'Plus';

  @override
  String get transactionFormDateHelper =>
      'Facultatif (par défaut : aujourd\'hui)';

  @override
  String get transactionFormNameHelper => 'Facultatif (par défaut : SureApp)';

  @override
  String get transactionFormCategoryLoading => 'Chargement des catégories…';

  @override
  String get transactionFormCategoryHelper => 'Facultatif';

  @override
  String get transactionFormNoCategory => 'Aucune catégorie';

  @override
  String get transactionFormCreateButton => 'Créer la transaction';

  @override
  String get transactionFormAmountHelper => 'Obligatoire';

  @override
  String get logViewerClearConfirm =>
      'Voulez-vous vraiment effacer tous les journaux ?';

  @override
  String get logViewerClear => 'Effacer';

  @override
  String get chatConversationEditTitle => 'Modifier le titre';

  @override
  String get chatConversationTitleLabel => 'Titre de la conversation';

  @override
  String get chatConversationRefreshTooltip => 'Actualiser';

  @override
  String get chatConversationLoadError =>
      'Impossible de charger la conversation';

  @override
  String get navEnableAiChatTitle => 'Activer l\'assistant IA ?';

  @override
  String get navEnableAiChatContent =>
      'L\'assistant IA est désactivé dans les réglages de votre compte. Voulez-vous l\'activer maintenant ?';

  @override
  String get navEnableAiChatNotNow => 'Pas maintenant';

  @override
  String get navEnableAiChatConfirm => 'Activer l\'IA';

  @override
  String get navEnableAiChatFailed =>
      'Impossible d\'activer l\'IA pour le moment.';

  @override
  String get connectivitySignInToSync =>
      'Connectez-vous pour synchroniser les transactions';

  @override
  String get connectivitySyncSuccess => 'Transactions synchronisées';

  @override
  String get connectivitySyncFailed =>
      'Impossible de synchroniser les transactions. Réessayez.';

  @override
  String get connectivityAuthFailed => 'Connexion impossible. Réessayez.';

  @override
  String ssoOnboardingSignedInAs(String email) {
    return 'Connecté avec $email';
  }

  @override
  String get ssoOnboardingGoogleVerified => 'Compte Google vérifié';

  @override
  String get ssoOnboardingLinkCredentialsNote =>
      'Saisissez les identifiants de votre compte existant pour l\'associer à la connexion avec Google.';

  @override
  String get ssoOnboardingPendingInvitationNote =>
      'Une invitation vous attend. Acceptez-la pour rejoindre un foyer existant.';

  @override
  String get ssoOnboardingCreateIdentityNote =>
      'Créez un nouveau compte à partir de votre identité Google.';

  @override
  String get ssoOnboardingFirstNameRequired => 'Le prénom est obligatoire';

  @override
  String get ssoOnboardingLastNameRequired => 'Le nom est obligatoire';

  @override
  String get backendConfigTimeout =>
      'Le serveur ne répond pas. Vérifiez l\'adresse et réessayez.';

  @override
  String get backendConfigSuccess => 'Connexion réussie !';

  @override
  String backendConfigServerError(int code) {
    return 'Le serveur a répondu avec le code $code. Vérifiez qu\'il s\'agit bien d\'un serveur Sure.';
  }

  @override
  String backendConfigConnectionFailed(String error) {
    return 'Échec de la connexion : $error';
  }

  @override
  String backendConfigSaveFailed(String error) {
    return 'Impossible d\'enregistrer l\'adresse : $error';
  }

  @override
  String get backendConfigUrlRequired => 'Saisissez l\'adresse du serveur';

  @override
  String get backendConfigUrlScheme =>
      'L\'adresse doit commencer par http:// ou https://';

  @override
  String get backendConfigUrlInvalid => 'Saisissez une adresse valide';

  @override
  String get backendConfigHeadersHelp =>
      'L\'application envoie ces en-têtes avec ses requêtes vers le serveur. Les pages de connexion ouvertes dans un navigateur externe peuvent ne pas les recevoir.';

  @override
  String get recentTransactionsUnknownAccount => 'Compte inconnu';

  @override
  String get accountDetailUnavailable =>
      'Le détail du compte est momentanément indisponible';

  @override
  String chatListMinutesAgo(int minutes) {
    return 'il y a $minutes min';
  }

  @override
  String chatListHoursAgo(int hours) {
    return 'il y a $hours h';
  }

  @override
  String chatListDaysAgo(int days) {
    return 'il y a $days j';
  }

  @override
  String get chatConversationStartFailed =>
      'Impossible de démarrer la conversation. Réessayez.';

  @override
  String get budgetsTitle => 'Budgets';

  @override
  String get budgetsPreviousMonth => 'Mois précédent';

  @override
  String get budgetsNextMonth => 'Mois suivant';

  @override
  String get budgetsIncome => 'Revenus';

  @override
  String budgetsRolledOver(String amount) {
    return '+$amount reportés';
  }

  @override
  String get budgetsSharedBudget => 'Budget partagé';

  @override
  String get budgetsCategoriesTitle => 'Catégories';

  @override
  String budgetsFilterOverBudget(int count) {
    return 'Budget dépassé ($count)';
  }

  @override
  String budgetsBudgetNumber(int number) {
    return 'Budget $number';
  }

  @override
  String budgetsNoBudgetTitle(String month) {
    return 'Pas de budget pour $month';
  }

  @override
  String get budgetsNotSetUpMessage =>
      'Aucune limite de dépenses n\'est encore fixée pour ce mois. Fixez-les dans Sure, sur le site.';

  @override
  String get budgetsNoCategories =>
      'Aucune catégorie budgétée ni dépense ce mois-ci.';

  @override
  String get budgetsOfflineTitle => 'Vous êtes hors connexion';

  @override
  String get budgetsOfflineMessage =>
      'Connectez-vous à Internet pour charger le budget de ce mois.';

  @override
  String get budgetsOfflineCached =>
      'Hors connexion. Les chiffres affichés ont été chargés plus tôt.';

  @override
  String get budgetsRefreshFailed =>
      'Actualisation impossible. Les chiffres affichés ont été chargés plus tôt.';

  @override
  String get budgetsLoadFailed => 'Impossible de charger les budgets';

  @override
  String get budgetsSessionExpired =>
      'Votre session a expiré. Reconnectez-vous.';

  @override
  String budgetCategoryTransactionsEmpty(String month) {
    return 'Aucune transaction dans cette catégorie pour $month.';
  }

  @override
  String get budgetCategoryTransactionsLoadMore => 'Charger la suite';

  @override
  String get budgetCategoryTransactionsLoadFailed =>
      'Impossible de charger les transactions';

  @override
  String get cashFlowTitle => 'Entrées et sorties';

  @override
  String get cashFlowPeriodCurrentMonth => 'Ce mois-ci';

  @override
  String get cashFlowPeriodLastMonth => 'Le mois dernier';

  @override
  String get cashFlowPeriodLast30Days => '30 derniers jours';

  @override
  String get cashFlowPeriodLast90Days => '90 derniers jours';

  @override
  String get cashFlowPeriodCurrentYear => 'Depuis le début de l\'année';

  @override
  String get cashFlowPeriodLast365Days => '365 derniers jours';

  @override
  String get cashFlowIncome => 'Revenus';

  @override
  String get cashFlowExpenses => 'Dépenses';

  @override
  String get cashFlowNetSavings => 'Épargne nette';

  @override
  String cashFlowSavingsRate(String rate) {
    return 'Taux d\'épargne : $rate';
  }

  @override
  String get cashFlowExpensesByCategory => 'Dépenses par catégorie';

  @override
  String get cashFlowIncomeByCategory => 'Revenus par catégorie';

  @override
  String cashFlowShareOfExpenses(String percent) {
    return '$percent des dépenses';
  }

  @override
  String cashFlowShareOfIncome(String percent) {
    return '$percent des revenus';
  }

  @override
  String get cashFlowEmpty => 'Aucun revenu ni dépense sur cette période';

  @override
  String get cashFlowEmptySubtitle =>
      'Essayez une autre période ou tirez vers le bas pour actualiser.';

  @override
  String get cashFlowNoExpenses => 'Aucune dépense sur cette période';

  @override
  String get cashFlowNoIncome => 'Aucun revenu sur cette période';

  @override
  String get cashFlowLoadFailed =>
      'Impossible de charger les entrées et sorties';

  @override
  String get cashFlowOffline =>
      'Vous êtes hors connexion. Les entrées et sorties sont calculées par votre serveur Sure : il faut donc une connexion.';

  @override
  String get cashFlowOutdated => 'Pas à jour';

  @override
  String get cashFlowTransactionsEmpty =>
      'Aucune transaction sur cette période';

  @override
  String get cashFlowTransactionsLoadFailed =>
      'Impossible de charger les transactions';

  @override
  String get accountRangeWeek => '1W';

  @override
  String get accountRangeMonth => '1M';

  @override
  String get accountRangeQuarter => '3M';

  @override
  String get accountRangeYear => '1Y';

  @override
  String get accountRangeAll => 'All';

  @override
  String get accountChartNoHistory => 'No balance history for this period';

  @override
  String get accountTabHoldings => 'Holdings';

  @override
  String get accountTabActivity => 'Activity';

  @override
  String get accountTabTransactions => 'Transactions';

  @override
  String get holdingsEmpty => 'No holdings synced yet';

  @override
  String get holdingsLoadFailed => 'Couldn\'t load holdings';

  @override
  String get holdingNoCostBasis => 'No cost basis';

  @override
  String get tradesEmpty => 'No investment activity yet';

  @override
  String get tradesLoadFailed => 'Couldn\'t load activity';

  @override
  String get tradeBuy => 'Buy';

  @override
  String get tradeSell => 'Sell';

  @override
  String portfolioAccountCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count accounts',
      one: '1 account',
    );
    return '$_temp0';
  }

  @override
  String portfolioUnrealizedGain(String amount, String percent) {
    return 'Unrealized $amount ($percent)';
  }

  @override
  String get portfolioAllocation => 'Allocation';

  @override
  String get portfolioAllocationOther => 'Other';

  @override
  String get portfolioAllocationCash => 'Cash';

  @override
  String get portfolioLoadFailed => 'Couldn\'t load your investments';

  @override
  String tradeQuantityAtPrice(String quantity, String price) {
    return '$quantity @ $price';
  }

  @override
  String get shellNavActivity => 'Activity';

  @override
  String get shellNavPlan => 'Plan';

  @override
  String get shellNavInvest => 'Invest';

  @override
  String get shellSettingsTitle => 'Settings';

  @override
  String get shellSectionData => 'Data';

  @override
  String get shellSectionTools => 'Tools';

  @override
  String get shellSectionApp => 'App';

  @override
  String get shellConnections => 'Connections';

  @override
  String get shellImport => 'Import';

  @override
  String get shellCategories => 'Categories';

  @override
  String get shellTags => 'Tags';

  @override
  String get shellMerchants => 'Merchants';

  @override
  String get shellRules => 'Rules';

  @override
  String get shellExport => 'Export';

  @override
  String get shellProfile => 'Profile';

  @override
  String get shellPreferences => 'Preferences';

  @override
  String get shellServer => 'Server';

  @override
  String get shellOpensOnWeb => 'Opens on the web';

  @override
  String get shellPlanBudget => 'Budget';

  @override
  String get shellPlanRecurring => 'Recurring';

  @override
  String get shellPlanGoals => 'Goals';

  @override
  String get shellPlanBills => 'Bills';

  @override
  String get shellComingSoon => 'Coming soon';

  @override
  String get shellComingSoonBody => 'This part of the app is on its way.';

  @override
  String get shellGoalsOnWeb =>
      'Goals live on the web for now. Open them here to track your progress.';

  @override
  String get shellBillsOnWeb =>
      'Bills live on the web for now. Open them here to see what\'s coming up.';

  @override
  String get shellOpenOnWeb => 'Open on the web';

  @override
  String get shellInvestLoadFailed => 'Couldn\'t load your accounts';

  @override
  String get shellWebBack => 'Back';

  @override
  String get shellWebForward => 'Forward';

  @override
  String get shellWebOpenInSafari => 'Open in Safari';

  @override
  String get shellWebOpenInBrowser => 'Open in browser';

  @override
  String get shellWebLoadFailed => 'Couldn\'t load this page';

  @override
  String get shellWebOpenFailed => 'Couldn\'t open the link';

  @override
  String get activity => 'Activity';

  @override
  String get activitySearchHint => 'Search transactions';

  @override
  String get activityClearSearch => 'Clear search';

  @override
  String get activityFilterDate => 'Date';

  @override
  String get activityDateThisMonth => 'This month';

  @override
  String get activityDateLastMonth => 'Last month';

  @override
  String get activityDateLast90Days => 'Last 90 days';

  @override
  String get activityDateThisYear => 'This year';

  @override
  String get activityDateAll => 'All time';

  @override
  String get activityDateCustom => 'Custom range…';

  @override
  String get activityFilterCategory => 'Category';

  @override
  String get activityFilterAccount => 'Account';

  @override
  String get activityFilterTags => 'Tags';

  @override
  String get activityFilterType => 'Type';

  @override
  String get activityTypeAll => 'All types';

  @override
  String get activityTypeExpense => 'Expenses';

  @override
  String get activityTypeIncome => 'Income';

  @override
  String activityFilterCount(String label, int count) {
    return '$label · $count';
  }

  @override
  String get activityClearAll => 'Clear all';

  @override
  String get activityFilterClear => 'Clear';

  @override
  String get activityFilterSearchHint => 'Find';

  @override
  String get activityFilterNoOptions => 'Nothing to choose from yet';

  @override
  String get activityUnknownDate => 'No date';

  @override
  String get activityEmpty => 'No transactions this month';

  @override
  String get activityClearFilters => 'Clear filters';

  @override
  String get activityLoadFailed => 'Couldn\'t load transactions';

  @override
  String get activityAdd => 'Add transaction';

  @override
  String get activityPickAccount => 'Choose an account';

  @override
  String get activityNoAccounts => 'Add an account first.';

  @override
  String activitySelectedCount(int count) {
    return '$count selected';
  }

  @override
  String get activityCategorize => 'Categorize';

  @override
  String get activityPickCategory => 'Choose a category';

  @override
  String activityCategorizing(int done, int total) {
    return 'Categorizing $done of $total…';
  }

  @override
  String activityCategorized(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Categorized $count transactions',
      one: 'Categorized 1 transaction',
    );
    return '$_temp0';
  }

  @override
  String activityDeleting(int done, int total) {
    return 'Deleting $done of $total…';
  }

  @override
  String activityBulkPartial(int done, int total, int failed) {
    return '$done of $total done. $failed failed and are still selected.';
  }

  @override
  String get activitySessionExpired => 'Your session expired. Sign in again.';

  @override
  String get recurring => 'Recurring';

  @override
  String get recurringAdd => 'Add recurring';

  @override
  String get recurringGroupUpcoming => 'Upcoming this month';

  @override
  String get recurringGroupLater => 'Later';

  @override
  String get recurringGroupSuggested => 'Suggested';

  @override
  String get recurringGroupInactive => 'Inactive';

  @override
  String get recurringEmptyTitle => 'No recurring transactions yet';

  @override
  String get recurringEmptyBody =>
      'Add bills, subscriptions and income that repeat to see what\'s coming up.';

  @override
  String get recurringLoadFailed => 'Couldn\'t load recurring transactions';

  @override
  String get recurringRetry => 'Try again';

  @override
  String recurringEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count weeks',
      one: 'Weekly',
    );
    return '$_temp0';
  }

  @override
  String recurringEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count months',
      one: 'Monthly',
    );
    return '$_temp0';
  }

  @override
  String recurringEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count years',
      one: 'Yearly',
    );
    return '$_temp0';
  }

  @override
  String get recurringStatusActive => 'Active';

  @override
  String get recurringStatusPaused => 'Paused';

  @override
  String get recurringStatusInactive => 'Inactive';

  @override
  String get recurringStatusSuggested => 'Suggested';

  @override
  String get recurringStatusEnded => 'Ended';

  @override
  String get recurringIncome => 'Income';

  @override
  String get recurringExpense => 'Expense';

  @override
  String get recurringActionPause => 'Pause';

  @override
  String recurringDeleteTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get recurringDeleteBody =>
      'This removes the recurring item. Your past transactions stay as they are.';

  @override
  String get recurringDeleted => 'Recurring item deleted';

  @override
  String recurringPausedMessage(String name) {
    return '$name paused';
  }

  @override
  String recurringActivatedMessage(String name) {
    return '$name activated';
  }

  @override
  String get recurringActionFailed => 'Couldn\'t update. Please try again.';

  @override
  String get recurringNewTitle => 'New recurring';

  @override
  String get recurringEditTitle => 'Edit recurring';

  @override
  String get recurringFieldName => 'Name';

  @override
  String get recurringFieldAmount => 'Amount';

  @override
  String get recurringFieldCurrency => 'Currency';

  @override
  String get recurringFieldAccount => 'Account';

  @override
  String get recurringNoAccount => 'No account';

  @override
  String get recurringFieldNextDate => 'Next expected date';

  @override
  String get recurringFieldLastDate => 'Last occurrence';

  @override
  String get recurringFieldActive => 'Active';

  @override
  String get recurringFieldActiveHint =>
      'Inactive items aren\'t expected or counted in totals';

  @override
  String get recurringFieldAutopay => 'Autopay';

  @override
  String get recurringFieldPaymentUrl => 'Payment link';

  @override
  String get recurringFieldNotes => 'Notes';

  @override
  String get recurringCadenceNote =>
      'New items repeat monthly on the day of the next expected date. Change the schedule on the web.';

  @override
  String get recurringLockedNote =>
      'Name, amount, currency, account and schedule can only be changed on the web.';

  @override
  String get recurringErrorNameRequired => 'Enter a name';

  @override
  String get recurringErrorAmountInvalid => 'Enter an amount greater than zero';

  @override
  String get recurringErrorCurrencyInvalid => 'Use a 3-letter code, like USD';

  @override
  String get recurringErrorUrlInvalid =>
      'Enter a link starting with http:// or https://';

  @override
  String get recurringErrorLastAfterNext =>
      'Must be before the next expected date';

  @override
  String get recurringSaveFailed => 'Couldn\'t save. Please try again.';

  @override
  String get insightsTitle => 'Insights';

  @override
  String get insightsDismiss => 'Dismiss';

  @override
  String get insightsPriorityHigh => 'High priority';

  @override
  String get insightsDismissFailed => 'Couldn\'t dismiss the insight';

  @override
  String get spendingVsNormalTitle => 'Spending vs normal';

  @override
  String get accountActions => 'More actions';

  @override
  String get accountActionsUpdateBalance => 'Update balance';

  @override
  String get accountActionsAddTrade => 'Add trade';

  @override
  String get accountActionsEditTrade => 'Edit trade';

  @override
  String get accountActionsSyncNow => 'Sync now';

  @override
  String get accountActionsDate => 'Date';

  @override
  String get accountActionsNewBalance => 'New balance';

  @override
  String accountActionsCurrentBalance(String amount) {
    return 'Current balance: $amount';
  }

  @override
  String get accountActionsNote => 'Note (optional)';

  @override
  String get accountActionsSave => 'Save';

  @override
  String get accountActionsRequired => 'Required';

  @override
  String get accountActionsBalanceRequired => 'Enter the new balance';

  @override
  String get accountActionsInvalidNumber => 'Enter a valid number';

  @override
  String get accountActionsMustBePositive => 'Must be greater than zero';

  @override
  String get accountActionsFeeInvalid => 'Fees can\'t be negative';

  @override
  String get accountActionsBalanceUpdated => 'Balance updated';

  @override
  String get accountActionsBuy => 'Buy';

  @override
  String get accountActionsSell => 'Sell';

  @override
  String get accountActionsSecurity => 'Security';

  @override
  String get accountActionsSecurityHint => 'Ticker, e.g. AAPL';

  @override
  String get accountActionsSecurityRequired => 'Enter a ticker';

  @override
  String get accountActionsEditTradeNote =>
      'The security and fees can\'t be changed. Delete and re-add the trade instead.';

  @override
  String get accountActionsQuantity => 'Quantity';

  @override
  String get accountActionsPrice => 'Price per share';

  @override
  String get accountActionsFee => 'Fees (optional)';

  @override
  String get accountActionsTotalCost => 'Total cost';

  @override
  String get accountActionsTotalProceeds => 'Total proceeds';

  @override
  String get accountActionsTradeAdded => 'Trade added';

  @override
  String get accountActionsTradeUpdated => 'Trade updated';

  @override
  String get accountActionsTradeDeleted => 'Trade deleted';

  @override
  String get accountActionsDeleteTrade => 'Delete trade';

  @override
  String get accountActionsDeleteTradeConfirm =>
      'Delete this trade? This can\'t be undone.';

  @override
  String get accountActionsSyncStarting => 'Starting sync...';

  @override
  String get accountActionsSyncing => 'Syncing...';

  @override
  String accountActionsSyncElapsed(String elapsed) {
    return '$elapsed elapsed';
  }

  @override
  String get accountActionsSyncComplete => 'Sync complete';

  @override
  String get accountActionsSyncFailed => 'Sync failed';

  @override
  String accountActionsSyncFailedDetail(String message) {
    return 'Sync failed: $message';
  }

  @override
  String get accountActionsSyncTimeout =>
      'Still syncing after 2 minutes. It will keep running in the background.';

  @override
  String get accountActionsHide => 'Hide';

  @override
  String get accountActionsClose => 'Close';

  @override
  String get accountActionsNeverSynced => 'Not synced yet';

  @override
  String get accountActionsSyncedJustNow => 'Synced just now';

  @override
  String accountActionsSyncedMinutesAgo(int count) {
    return 'Synced ${count}m ago';
  }

  @override
  String accountActionsSyncedHoursAgo(int count) {
    return 'Synced ${count}h ago';
  }

  @override
  String accountActionsSyncedDaysAgo(int count) {
    return 'Synced ${count}d ago';
  }

  @override
  String get accountActionsSyncChipHint => 'Starts a sync of all accounts';

  @override
  String get txnDetail => 'Transaction';

  @override
  String get txnDetailOfflineNote =>
      'You\'re offline. Changes can be saved once you\'re back online.';

  @override
  String get txnDetailSplitLockedFields =>
      'Amount, date and type come from the split. Edit the split to change them.';

  @override
  String get txnDetailChooseMerchant => 'Choose merchant';

  @override
  String get txnDetailChooseTags => 'Choose tags';

  @override
  String get txnDetailSearchHint => 'Search';

  @override
  String txnDetailCreateOption(String name) {
    return 'Create “$name”';
  }

  @override
  String get txnDetailCreateFailed => 'Couldn\'t create it. Please try again.';

  @override
  String get txnDetailCreateOffline =>
      'Connect to the internet to create new items.';

  @override
  String get txnDetailPickerEmpty => 'No matches';

  @override
  String get txnDetailDone => 'Done';

  @override
  String get txnDetailSplitAction => 'Split transaction';

  @override
  String get txnDetailSplitOffline => 'Splits need an internet connection.';

  @override
  String get txnDetailSplitLoadFailed => 'Couldn\'t load the split details.';

  @override
  String get txnDetailSplitTitle => 'Split transaction';

  @override
  String txnDetailSplitTotal(String amount) {
    return 'Total $amount';
  }

  @override
  String txnDetailSplitRemaining(String amount) {
    return 'Remaining: $amount';
  }

  @override
  String txnDetailSplitOver(String amount) {
    return 'Over by $amount';
  }

  @override
  String get txnDetailSplitBalanced => 'The parts add up to the total.';

  @override
  String get txnDetailSplitSignHint =>
      'Positive amounts go the same way as the total; use a negative amount for a part that goes the other way.';

  @override
  String txnDetailSplitPartLabel(int number) {
    return 'Part $number';
  }

  @override
  String get txnDetailSplitRemoveRow => 'Remove part';

  @override
  String get txnDetailSplitRowName => 'Name (optional)';

  @override
  String get txnDetailSplitInvalidAmount =>
      'Enter a nonzero amount with at most 4 decimals.';

  @override
  String get txnDetailSplitUseRemaining => 'Use remaining amount';

  @override
  String get txnDetailSplitAddRow => 'Add part';

  @override
  String get txnDetailSplitNeedTwo => 'Add at least two parts.';

  @override
  String get txnDetailSplitSave => 'Save split';

  @override
  String get txnDetailSplitRemove => 'Remove split';

  @override
  String get txnDetailSplitRemoveConfirmTitle => 'Remove split?';

  @override
  String get txnDetailSplitRemoveConfirmBody =>
      'The parts are deleted and the original transaction counts again.';

  @override
  String get txnDetailSplitSaved => 'Split saved';

  @override
  String get txnDetailSplitRemoved => 'Split removed';

  @override
  String get dataInImportTitle => 'Import';

  @override
  String get dataInHistoryHeader => 'Import history';

  @override
  String get dataInHistoryEmpty => 'No imports yet.';

  @override
  String get dataInHistoryFailed => 'Couldn\'t load import history.';

  @override
  String get dataInRetry => 'Try again';

  @override
  String get dataInRefresh => 'Refresh';

  @override
  String dataInRowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rows',
      one: '1 row',
    );
    return '$_temp0';
  }

  @override
  String dataInInvalidRowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rows have errors',
      one: '1 row has errors',
    );
    return '$_temp0';
  }

  @override
  String get dataInStatusLabel => 'Status';

  @override
  String get dataInCreatedLabel => 'Created';

  @override
  String get dataInStatusLoadFailed => 'Couldn\'t refresh the status.';

  @override
  String get dataInStatusPending => 'Not started';

  @override
  String get dataInStatusImporting => 'Importing…';

  @override
  String get dataInStatusComplete => 'Complete';

  @override
  String get dataInStatusFailed => 'Failed';

  @override
  String get dataInStatusReverting => 'Reverting…';

  @override
  String get dataInStatusRevertFailed => 'Revert failed';

  @override
  String get dataInTypeTransactions => 'Transactions';

  @override
  String get dataInTypeTrades => 'Trades';

  @override
  String get dataInTypeAccounts => 'Accounts';

  @override
  String dataInStepOf(int step, int total, String title) {
    return 'Step $step of $total: $title';
  }

  @override
  String get dataInStepFile => 'Choose file';

  @override
  String get dataInStepMap => 'Map columns';

  @override
  String get dataInStepPreview => 'Preview';

  @override
  String get dataInStepPublish => 'Import';

  @override
  String dataInFileHelp(String size) {
    return 'Import transactions from a CSV file into one account. Files can be up to $size.';
  }

  @override
  String get dataInAccountLabel => 'Account';

  @override
  String get dataInNoAccounts => 'Add an account first.';

  @override
  String get dataInChooseCsv => 'Choose CSV file';

  @override
  String get dataInChooseFile => 'Choose file';

  @override
  String get dataInChooseAnother => 'Change file';

  @override
  String get dataInNotCsv => 'Choose a file that ends in .csv.';

  @override
  String get dataInFileEmpty => 'This file is empty.';

  @override
  String dataInFileTooLarge(String size) {
    return 'This file is too large. The limit is $size.';
  }

  @override
  String get dataInReadFailed => 'Couldn\'t read the file.';

  @override
  String get dataInContinue => 'Continue';

  @override
  String get dataInBack => 'Back';

  @override
  String dataInDetected(int columns, int rows) {
    String _temp0 = intl.Intl.pluralLogic(
      columns,
      locale: localeName,
      other: '$columns columns',
      one: '1 column',
    );
    String _temp1 = intl.Intl.pluralLogic(
      rows,
      locale: localeName,
      other: '$rows rows',
      one: '1 row',
    );
    return 'Found $_temp0 and $_temp1.';
  }

  @override
  String dataInRequiredLabel(String label) {
    return '$label (required)';
  }

  @override
  String get dataInColumnDate => 'Date column';

  @override
  String get dataInColumnAmount => 'Amount column';

  @override
  String get dataInColumnName => 'Name column';

  @override
  String get dataInColumnCategory => 'Category column';

  @override
  String get dataInColumnTags => 'Tags column';

  @override
  String get dataInColumnNotes => 'Notes column';

  @override
  String get dataInColumnNone => 'None';

  @override
  String get dataInDateFormat => 'Date format';

  @override
  String get dataInNumberFormat => 'Number format';

  @override
  String get dataInSignage => 'Amount signs';

  @override
  String get dataInSignagePositive => 'Income is positive';

  @override
  String get dataInSignageNegative => 'Income is negative';

  @override
  String get dataInSeparator => 'Column separator';

  @override
  String get dataInSeparatorComma => 'Comma (,)';

  @override
  String get dataInSeparatorSemicolon => 'Semicolon (;)';

  @override
  String get dataInNeedDateAndAmount =>
      'Choose the date and amount columns to continue.';

  @override
  String dataInPreviewSummary(int shown, int total) {
    return 'Showing $shown of $total rows.';
  }

  @override
  String dataInPreviewInvalid(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rows don\'t match the chosen formats.',
      one: '1 row doesn\'t match the chosen formats.',
    );
    return '$_temp0';
  }

  @override
  String get dataInCategoriesNote =>
      'Categories and tags from the file may not be applied when importing from the app. You can set them on the web.';

  @override
  String get dataInPreviewEmpty => 'No rows to import.';

  @override
  String get dataInRowUntitled => '(no name)';

  @override
  String dataInRowBadDate(String value) {
    return 'Date \"$value\" doesn\'t match the date format.';
  }

  @override
  String dataInRowBadAmount(String value) {
    return 'Amount \"$value\" isn\'t a number.';
  }

  @override
  String get dataInPublish => 'Import';

  @override
  String get dataInUploading => 'Uploading…';

  @override
  String get dataInComplete => 'Import complete';

  @override
  String get dataInStillRunning =>
      'The import is still running. Check its status in the import history.';

  @override
  String get dataInKeepInBackground => 'Keep running in background';

  @override
  String get dataInRunningInBackground =>
      'The import keeps running. Its status is in the import history.';

  @override
  String get dataInRejectedRows => 'Rows the server rejected';

  @override
  String get dataInStartOver => 'Start over';

  @override
  String get dataInImportAnother => 'Import another file';

  @override
  String get dataInMoreTypesOnWeb => 'More import types on the web';

  @override
  String get dataInStatementTitle => 'Upload statement';

  @override
  String dataInStatementHelp(String size) {
    return 'Add a PDF, CSV or XLSX statement to the Statement Vault. Files can be up to $size.';
  }

  @override
  String get dataInStatementWrongType => 'Choose a PDF, CSV or XLSX file.';

  @override
  String get dataInUpload => 'Upload';

  @override
  String dataInStatementUploaded(String name) {
    return 'Uploaded $name.';
  }

  @override
  String get dataInStatementViewOnWeb => 'View statements on the web';

  @override
  String dataInStatementDuplicate(String date) {
    return 'Already uploaded on $date.';
  }

  @override
  String get dataInStatementDuplicateHidden =>
      'This file is already in the Statement Vault.';

  @override
  String get dataInStatementFailed => 'The statement couldn\'t be uploaded.';

  @override
  String get dataInStatementPickAccount =>
      'Choose an account to see its statements.';

  @override
  String get dataInStatementListFailed => 'Couldn\'t load statements.';

  @override
  String get dataInStatementListEmpty => 'No statements for this account yet.';

  @override
  String get dataInStatementRecent => 'Recent statements';

  @override
  String dataInStatementPeriod(String start, String end) {
    return '$start – $end';
  }

  @override
  String dataInStatementAdded(String date) {
    return 'Added $date';
  }

  @override
  String get manageSearch => 'Search';

  @override
  String get manageClearSearch => 'Clear search';

  @override
  String manageNoMatches(String query) {
    return 'Nothing matches “$query”.';
  }

  @override
  String get manageNameLabel => 'Name';

  @override
  String get manageNameRequired => 'Enter a name.';

  @override
  String get manageColor => 'Color';

  @override
  String manageColorOption(int number) {
    return 'Color $number';
  }

  @override
  String get manageColorAutomatic => 'Automatic';

  @override
  String get manageEditOnWeb => 'Edit on the web';

  @override
  String get manageActionFailed => 'Something went wrong. Try again.';

  @override
  String get manageCategoriesTitle => 'Categories';

  @override
  String get manageCategoriesEmpty => 'No categories yet';

  @override
  String get manageCategoriesEmptyBody =>
      'Add one with +. Categories sort your spending and income.';

  @override
  String get manageCategoriesLoadFailed => 'Couldn\'t load categories.';

  @override
  String get manageCategoryAdd => 'Add category';

  @override
  String get manageCategoryNew => 'New category';

  @override
  String get manageCategoryParent => 'Parent category';

  @override
  String get manageCategoryNoParent => 'None (top level)';

  @override
  String get manageCategoryIconHint =>
      'Sure picks an icon that fits the name. You can change it on the web.';

  @override
  String manageCategoryCreated(String name) {
    return 'Category “$name” added';
  }

  @override
  String manageCategorySubcategories(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subcategories',
      one: '1 subcategory',
      zero: 'No subcategories',
    );
    return '$_temp0';
  }

  @override
  String manageCategoryInParent(String parent) {
    return 'Subcategory of $parent';
  }

  @override
  String get manageCategoryInfoBody =>
      'Rename, recolor, change the icon of, merge or delete categories on the web.';

  @override
  String get manageTagsTitle => 'Tags';

  @override
  String get manageTagsEmpty => 'No tags yet';

  @override
  String get manageTagsEmptyBody =>
      'Tags group transactions across categories, like a trip or a project.';

  @override
  String get manageTagsLoadFailed => 'Couldn\'t load tags.';

  @override
  String get manageTagAdd => 'Add tag';

  @override
  String get manageTagNew => 'New tag';

  @override
  String get manageTagEdit => 'Edit tag';

  @override
  String manageTagCreated(String name) {
    return 'Tag “$name” added';
  }

  @override
  String get manageTagSaved => 'Tag saved';

  @override
  String get manageTagDeleted => 'Tag deleted';

  @override
  String get manageTagDelete => 'Delete tag';

  @override
  String manageTagDeleteTitle(String name) {
    return 'Delete “$name”?';
  }

  @override
  String get manageTagDeleteBody =>
      'The tag is removed from every transaction that has it. This can\'t be undone.';

  @override
  String get manageMerchantsTitle => 'Merchants';

  @override
  String get manageMerchantsEmpty => 'No merchants yet';

  @override
  String get manageMerchantsEmptyBody =>
      'Merchants you add, and the ones your bank connections find, show up here.';

  @override
  String get manageMerchantsLoadFailed => 'Couldn\'t load merchants.';

  @override
  String get manageMerchantAdd => 'Add merchant';

  @override
  String get manageMerchantNew => 'New merchant';

  @override
  String get manageMerchantWebsite => 'Website (optional)';

  @override
  String get manageMerchantWebsiteInvalid =>
      'Enter a web address like example.com.';

  @override
  String manageMerchantCreated(String name) {
    return 'Merchant “$name” added';
  }

  @override
  String manageMerchantExists(String name) {
    return '“$name” already exists';
  }

  @override
  String get manageMerchantFamily => 'Added by you';

  @override
  String get manageMerchantProvider => 'From a bank connection';

  @override
  String get manageMerchantInfoBody =>
      'Rename, recolor, set the website or logo of, merge or delete merchants on the web.';

  @override
  String get manageExportTitle => 'Export data';

  @override
  String get manageExportIntro =>
      'An export is a ZIP file with your accounts, transactions, trades, categories, merchants and rules as CSV files, plus all of it in one all.ndjson file. Attachments are listed but their files aren\'t included.';

  @override
  String get manageExportCreate => 'Create export';

  @override
  String get manageExportStarted =>
      'Export started. It can take a few minutes.';

  @override
  String get manageExportHistory => 'Exports';

  @override
  String get manageExportEmpty =>
      'No exports yet. Create one to get a copy of your data.';

  @override
  String get manageExportLoadFailed => 'Couldn\'t load exports.';

  @override
  String get manageExportAdminOnly => 'Only a family admin can export data.';

  @override
  String get manageExportStatusPending => 'Queued';

  @override
  String get manageExportStatusProcessing => 'Preparing';

  @override
  String get manageExportStatusCompleted => 'Ready';

  @override
  String get manageExportStatusFailed => 'Failed';

  @override
  String get manageExportDownload => 'Download';

  @override
  String get manageExportDownloadFailed => 'Couldn\'t download the export.';

  @override
  String get manageExportStillPreparing =>
      'Still preparing. Pull down to check again.';

  @override
  String get p3roInsightsEmpty => 'No insights right now';

  @override
  String get p3roInsightsEmptyBody =>
      'New insights about your spending show up here.';

  @override
  String get p3roInsightsUnavailable => 'Insights aren\'t turned on';

  @override
  String get p3roInsightsUnavailableBody =>
      'Insights are a preview feature. Turn on preview features in your settings on the web to see them here.';

  @override
  String get p3roInsightsLoadFailed => 'Couldn\'t load insights.';

  @override
  String get p3roInsightsDismissHint => 'Swipe to dismiss';

  @override
  String get p3roConnectionsManageOnWeb => 'Manage connections on the web';

  @override
  String get p3roConnectionsEmpty => 'No connections yet';

  @override
  String get p3roConnectionsEmptyBody =>
      'Connect a bank or broker on the web to sync accounts automatically.';

  @override
  String get p3roConnectionsLoadFailed => 'Couldn\'t load connections.';

  @override
  String get p3roConnectionStatusConnected => 'Connected';

  @override
  String get p3roConnectionStatusSyncing => 'Syncing';

  @override
  String get p3roConnectionStatusNeedsAttention => 'Needs attention';

  @override
  String get p3roConnectionStatusDeleting => 'Being removed';

  @override
  String get p3roConnectionReconnect => 'The bank needs you to sign in again.';

  @override
  String p3roConnectionAccounts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count accounts',
      one: '$count account',
      zero: 'No accounts',
    );
    return '$_temp0';
  }

  @override
  String p3roConnectionAccountsNeedSetup(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count accounts need setup',
      one: '$count account needs setup',
    );
    return '$_temp0';
  }

  @override
  String get p3roConnectionPendingSetup => 'Accounts are waiting to be set up.';

  @override
  String get p3roConnectionFixOnWeb => 'Fix on the web';

  @override
  String get p3roRulesManageOnWeb => 'Create or reorder rules on the web';

  @override
  String get p3roRulesEmpty => 'No rules yet';

  @override
  String get p3roRulesEmptyBody =>
      'Rules categorize, tag and rename transactions automatically. Create them on the web.';

  @override
  String get p3roRulesLoadFailed => 'Couldn\'t load rules.';

  @override
  String get p3roRuleActive => 'Active';

  @override
  String get p3roRuleInactive => 'Inactive';

  @override
  String get p3roRuleResourceTransaction => 'Transactions';

  @override
  String get p3roRuleTitle => 'Rule';

  @override
  String get p3roRuleLoadFailed => 'Couldn\'t load this rule.';

  @override
  String get p3roRuleNotFound => 'This rule no longer exists.';

  @override
  String get p3roRuleConditions => 'Conditions';

  @override
  String get p3roRuleActions => 'Actions';

  @override
  String get p3roRuleRecentRuns => 'Recent runs';

  @override
  String get p3roRuleNoRuns => 'This rule hasn\'t run yet.';

  @override
  String get p3roRuleRunsLoadFailed => 'Couldn\'t load recent runs.';

  @override
  String p3roRuleEffectiveFrom(String date) {
    return 'Applies to transactions from $date';
  }

  @override
  String get p3roRuleAllTransactions => 'All transactions';

  @override
  String p3roRuleIf(String condition) {
    return 'If $condition';
  }

  @override
  String get p3roRuleMatchAll => 'All of these match';

  @override
  String get p3roRuleMatchAny => 'Any of these match';

  @override
  String p3roRuleQuoted(String value) {
    return '“$value”';
  }

  @override
  String get p3roRuleFieldName => 'Name';

  @override
  String get p3roRuleFieldAmount => 'Amount';

  @override
  String get p3roRuleFieldMerchant => 'Merchant';

  @override
  String get p3roRuleFieldCategory => 'Category';

  @override
  String get p3roRuleFieldTag => 'Tag';

  @override
  String get p3roRuleFieldAccount => 'Account';

  @override
  String get p3roRuleFieldType => 'Type';

  @override
  String get p3roRuleFieldDetails => 'Details';

  @override
  String get p3roRuleFieldNotes => 'Notes';

  @override
  String p3roRuleOpContains(String field, String value) {
    return '$field contains $value';
  }

  @override
  String p3roRuleOpNotContains(String field, String value) {
    return '$field doesn\'t contain $value';
  }

  @override
  String p3roRuleOpStartsWith(String field, String value) {
    return '$field starts with $value';
  }

  @override
  String p3roRuleOpEndsWith(String field, String value) {
    return '$field ends with $value';
  }

  @override
  String p3roRuleOpRegex(String field, String value) {
    return '$field matches the pattern $value';
  }

  @override
  String p3roRuleOpEquals(String field, String value) {
    return '$field is $value';
  }

  @override
  String p3roRuleOpNotEquals(String field, String value) {
    return '$field is not $value';
  }

  @override
  String p3roRuleOpEmpty(String field) {
    return '$field is empty';
  }

  @override
  String p3roRuleOpNotEmpty(String field) {
    return '$field is not empty';
  }

  @override
  String p3roRuleOpGreater(String field, String value) {
    return '$field is more than $value';
  }

  @override
  String p3roRuleOpAtLeast(String field, String value) {
    return '$field is at least $value';
  }

  @override
  String p3roRuleOpLess(String field, String value) {
    return '$field is less than $value';
  }

  @override
  String p3roRuleOpAtMost(String field, String value) {
    return '$field is at most $value';
  }

  @override
  String get p3roRuleTypeIncome => 'income';

  @override
  String get p3roRuleTypeExpense => 'expense';

  @override
  String get p3roRuleTypeTransfer => 'transfer';

  @override
  String get p3roRuleSomeCategory => 'a category';

  @override
  String get p3roRuleSomeTag => 'a tag';

  @override
  String get p3roRuleSomeMerchant => 'a merchant';

  @override
  String get p3roRuleSomeAccount => 'an account';

  @override
  String p3roRuleActionSetCategory(String value) {
    return 'Set category to $value';
  }

  @override
  String p3roRuleActionAddTag(String value) {
    return 'Add tag $value';
  }

  @override
  String p3roRuleActionSetMerchant(String value) {
    return 'Set merchant to $value';
  }

  @override
  String p3roRuleActionRename(String value) {
    return 'Rename to $value';
  }

  @override
  String p3roRuleActionTransfer(String value) {
    return 'Mark as a transfer or payment to $value';
  }

  @override
  String p3roRuleActionActivityLabel(String value) {
    return 'Set investment activity to $value';
  }

  @override
  String get p3roRuleActionExclude => 'Exclude from budgets and reports';

  @override
  String get p3roRuleActionAutoCategorize => 'Categorize with AI';

  @override
  String get p3roRuleActionAutoMerchants => 'Detect merchants with AI';

  @override
  String get p3roRuleActionClassifier =>
      'Categorize with the classifier (no AI)';

  @override
  String get p3roRuleActionFillMerchants =>
      'Fill missing merchants from similar transactions';

  @override
  String get p3roRuleActionEmail => 'Send an email notification';

  @override
  String get p3roRuleActionSplit => 'Split the transaction';

  @override
  String get p3roRuleRunSuccess => 'Succeeded';

  @override
  String get p3roRuleRunFailed => 'Failed';

  @override
  String get p3roRuleRunPending => 'Running';

  @override
  String get p3roRuleRunManual => 'Run by hand';

  @override
  String get p3roRuleRunScheduled => 'Automatic';

  @override
  String p3roRuleRunCounts(int modified, int processed) {
    return '$modified of $processed transactions changed';
  }

  @override
  String p3roRuleRunQueued(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions queued',
      one: '$count transaction queued',
    );
    return '$_temp0';
  }

  @override
  String p3apZeroHoldingsHidden(int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count holdings worth $amount hidden',
      one: '1 holding worth $amount hidden',
    );
    return '$_temp0';
  }

  @override
  String p3apZeroHoldingsShown(int count, String amount) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count holdings worth $amount shown',
      one: '1 holding worth $amount shown',
    );
    return '$_temp0';
  }

  @override
  String get p3apShow => 'Show';

  @override
  String get p3apHide => 'Hide';

  @override
  String p3apAllHoldingsZero(String amount) {
    return 'Every holding is worth $amount';
  }

  @override
  String get p3apSetPriceTitle => 'Set price';

  @override
  String get p3apSetPriceIntro =>
      'Saves a closing price for a security no price provider tracks. Values update after the account syncs.';

  @override
  String p3apCurrentPrice(String price) {
    return 'Current price: $price';
  }

  @override
  String get p3apPriceLabel => 'Price per share';

  @override
  String get p3apPriceRequired => 'Enter a price';

  @override
  String get p3apPriceInvalid => 'Enter a price greater than 0';

  @override
  String get p3apPriceSaved =>
      'Price saved. Values update after the account syncs.';

  @override
  String get p3apPriceSelfHostedOnly =>
      'Prices can only be set on a self-hosted server, because they are shared by everyone on the server.';

  @override
  String get p3apPriceNotAllowed =>
      'This security can\'t be priced from your accounts. You need a trade in it, or to hold it in a linked account you can edit.';

  @override
  String get p3ocUpdatedJustNow => 'Updated just now';

  @override
  String p3ocUpdatedMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Updated $count minutes ago',
      one: 'Updated $count minute ago',
    );
    return '$_temp0';
  }

  @override
  String p3ocUpdatedHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Updated $count hours ago',
      one: 'Updated $count hour ago',
    );
    return '$_temp0';
  }

  @override
  String p3ocUpdatedDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Updated $count days ago',
      one: 'Updated $count day ago',
    );
    return '$_temp0';
  }

  @override
  String get p3ocOfflineMayBeOutdated =>
      'You\'re offline. Data shown may be out of date.';

  @override
  String get p3rpTitle => 'Reports';

  @override
  String get p3rpPeriodMonth => 'Month';

  @override
  String get p3rpPeriodThreeMonths => '3M';

  @override
  String get p3rpPeriodYearToDate => 'YTD';

  @override
  String get p3rpPeriodYear => '1Y';

  @override
  String get p3rpNetWorth => 'Net worth';

  @override
  String get p3rpNetWorthChartLabel => 'Net worth over the selected period';

  @override
  String get p3rpNetWorthNoHistory => 'No balance history for this period.';

  @override
  String get p3rpNetWorthFailed => 'Couldn\'t load net worth history.';

  @override
  String get p3rpCashFlow => 'Cash flow';

  @override
  String get p3rpIn => 'In';

  @override
  String get p3rpOut => 'Out';

  @override
  String get p3rpSaved => 'Saved';

  @override
  String p3rpSavedShare(String percent) {
    return '$percent of In';
  }

  @override
  String get p3rpCashFlowFailed => 'Couldn\'t load cash flow.';

  @override
  String get p3rpSpending => 'Spending by category';

  @override
  String get p3rpNoSpending => 'No spending in this period.';

  @override
  String p3rpShowAll(int count) {
    return 'Show all ($count)';
  }

  @override
  String get p3rpShowLess => 'Show less';

  @override
  String p3rpAboveNormal(String percent) {
    return '$percent above normal';
  }

  @override
  String get dsToday => 'Today';

  @override
  String get dsYesterday => 'Yesterday';

  @override
  String get dsCancel => 'Cancel';

  @override
  String get dsSave => 'Save';

  @override
  String get dsDone => 'Done';

  @override
  String get dsSplit => 'Split';

  @override
  String get dsTransfer => 'Transfer';

  @override
  String get dsUncategorized => 'Uncategorized';

  @override
  String get dsCategorize => 'Categorize';

  @override
  String get dsDelete => 'Delete';

  @override
  String get dsPending => 'Pending';

  @override
  String get dsFailed => 'Failed';

  @override
  String get dsaSelect => 'Select';

  @override
  String dsaNoMatchesFor(String query) {
    return 'No matches for \"$query\"';
  }

  @override
  String get dsaNoMatches => 'No matches';

  @override
  String get dsaNoMatchesBody => 'Try fewer filters or a longer date range.';

  @override
  String get dsaEmptyTitle => 'No transactions yet';

  @override
  String get dsaEmptyBody => 'Add one with + or connect an account on the web.';

  @override
  String get dsaEmptyMonthBody =>
      'Transactions you add or sync this month show up here.';

  @override
  String dsaSummary(String range, String inflow, String outflow) {
    return '$range · In $inflow · Out $outflow';
  }

  @override
  String dsaSummaryPartial(int loaded, int total) {
    return 'Totals for the $loaded of $total loaded';
  }

  @override
  String get dsaCategorizeFailed => 'Couldn\'t categorize the transaction.';

  @override
  String get dspSyncedJustNow => 'synced just now';

  @override
  String dspSyncedMinutesAgo(int count) {
    return 'synced ${count}m ago';
  }

  @override
  String dspSyncedHoursAgo(int count) {
    return 'synced ${count}h ago';
  }

  @override
  String dspSyncedDaysAgo(int count) {
    return 'synced ${count}d ago';
  }

  @override
  String dspSharesAtPrice(String quantity, String price) {
    return '$quantity sh · $price';
  }

  @override
  String get dspClearFilter => 'Clear filter';

  @override
  String get dspSelect => 'Select transactions';

  @override
  String get dspDoneSelecting => 'Done selecting';

  @override
  String get dspDeleteSelected => 'Delete selected';

  @override
  String get dspNewTransaction => 'New transaction';

  @override
  String dstSplitValue(int count) {
    return 'Split ($count)';
  }

  @override
  String get dstAddNote => 'Add a note';

  @override
  String get dstAddTag => 'Add tag';

  @override
  String get dstRecurring => 'Recurring';

  @override
  String get dstRecurringSetUp => 'Set up';

  @override
  String get dstOpenOnWeb => 'Open on the web';

  @override
  String get dstDeleteTransaction => 'Delete transaction';

  @override
  String get dstEditAmount => 'Edit amount';

  @override
  String get dstSearchCategories => 'Search categories';

  @override
  String get dstNoCategoryMatches => 'No categories match';

  @override
  String get dstNoCategoryMatchesBody => 'Try a different search.';

  @override
  String get dstNoCategories => 'No categories yet';

  @override
  String get dshOutdated => 'Outdated';

  @override
  String get dshShowAmounts => 'Show amounts';

  @override
  String get dshHideAmounts => 'Hide amounts';

  @override
  String dshSpendingAbove(String percent) {
    return 'Spending $percent above normal';
  }

  @override
  String dshSpendingBelow(String percent) {
    return 'Spending $percent below normal';
  }

  @override
  String get dshSpendingAboutNormal => 'Spending about normal';

  @override
  String get dshRecent => 'Recent';

  @override
  String get dshSeeAll => 'See all';

  @override
  String get dshAccounts => 'Accounts';

  @override
  String get dshAddAccount => 'Add account';

  @override
  String dshGroupTitle(String type, int count) {
    return '$type · $count';
  }

  @override
  String dshEmptyAccounts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count empty accounts',
      one: '1 empty account',
    );
    return '$_temp0';
  }

  @override
  String get dshShow => 'Show';

  @override
  String get dshHide => 'Hide';

  @override
  String get dshGroupNoAccounts => 'No accounts of this type';

  @override
  String get dshTypeDepository => 'Cash';

  @override
  String get dshTypeCreditCard => 'Credit cards';

  @override
  String get dshTypeInvestment => 'Investments';

  @override
  String get dshTypeCrypto => 'Crypto';

  @override
  String get dshTypeProperty => 'Property';

  @override
  String get dshTypeVehicle => 'Vehicles';

  @override
  String get dshTypeOtherAsset => 'Other assets';

  @override
  String get dshTypeLoan => 'Loans';

  @override
  String get dshTypeOtherLiability => 'Other liabilities';

  @override
  String get dshEmptyBody =>
      'Connect a bank on the web, or add a manual account like a house or car.';

  @override
  String get dshConnectOnWeb => 'Connect on the web';

  @override
  String get dshAddManualAccount => 'Add a manual account';

  @override
  String dshOfflineShowing(String age) {
    return 'Offline · showing data from $age ago';
  }

  @override
  String get dshOfflineShowingJustNow => 'Offline · showing data from just now';

  @override
  String dshAgoMinutes(int count) {
    return '${count}m';
  }

  @override
  String dshAgoHours(int count) {
    return '${count}h';
  }

  @override
  String dshAgoDays(int count) {
    return '${count}d';
  }

  @override
  String get dshAgoNow => 'now';

  @override
  String get dshSyncShort => 'Sync';

  @override
  String get dshSyncFailedShort => 'Failed';

  @override
  String get dshAddTransaction => 'Add';

  @override
  String get ds2iEmptyTitle => 'No investments yet';

  @override
  String get ds2iEmptyBody =>
      'Connect a brokerage or add an investment account on the web.';

  @override
  String get ds2iCurrency => 'Currency';

  @override
  String get ds2pNoLimit => 'no limit';

  @override
  String ds2pOverBy(String amount) {
    return 'Over by $amount';
  }

  @override
  String get ds2pLeft => 'left';

  @override
  String get ds2pOver => 'over';

  @override
  String ds2pSpentOf(String spent, String budgeted) {
    return '$spent spent of $budgeted';
  }

  @override
  String ds2pDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days left',
      one: '1 day left',
    );
    return '$_temp0';
  }

  @override
  String get ds2pNoBudgetBody =>
      'Budgets are set up on the web. They show here once they exist.';

  @override
  String get ds2pSetUpOnWeb => 'Set up on the web';

  @override
  String get ds2pEditOnWeb => 'Edit on web';

  @override
  String ds2pMonthlySummary(String outflow, String inflow) {
    return 'Monthly out $outflow · in $inflow';
  }

  @override
  String get ds2pResume => 'Resume';

  @override
  String get ds2sProfileOnWeb => 'Profile on web';

  @override
  String get ds2sImportUpload => 'Import · Upload statement';

  @override
  String get ds2sImportCsv => 'Import CSV';

  @override
  String get ds2sMetadata => 'Categories, tags, merchants';

  @override
  String get ds2sThemeAuto => 'Auto';

  @override
  String get ds2sFaceIdLock => 'Face ID lock';

  @override
  String get ds2sTouchIdLock => 'Touch ID lock';

  @override
  String get ds2sBiometricLock => 'Biometric lock';

  @override
  String get ds2sPasswordPasskeys => 'Password and passkeys';

  @override
  String get ds2sVersion => 'Version';

  @override
  String get ds2sCheckForUpdates => 'Check for updates';

  @override
  String get ds2sDebugLogs => 'Debug logs';

  @override
  String get ds2sSignOut => 'Sign out';

  @override
  String get ds2sAccountActionsLink =>
      'Clear local data · Reset · Delete account';

  @override
  String get ds2sAccountActions => 'Account actions';

  @override
  String get ds2sClearLocalData => 'Clear local data';

  @override
  String get ds2sResetAccount => 'Reset account';

  @override
  String get ds2sDeleteAccount => 'Delete account';

  @override
  String ds3rSince(String date) {
    return 'since $date';
  }

  @override
  String ds3rOtherCurrency(String amount, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Also $amount in $count accounts',
      one: 'Also $amount in 1 account',
    );
    return '$_temp0';
  }

  @override
  String get ds3rEmptyBody => 'Try a longer range.';

  @override
  String get ds3fNewTransaction => 'New transaction';

  @override
  String get ds3fAdd => 'Add';

  @override
  String get ds3fClearCategory => 'Clear category';

  @override
  String get ds3fOptional => 'Optional';

  @override
  String ds3fWasBalance(String amount) {
    return 'Was $amount';
  }

  @override
  String get ds3fAsOf => 'As of';

  @override
  String get ds3fNote => 'Note';

  @override
  String get ds3fFee => 'Fees';

  @override
  String get ds3fPrice => 'Price';

  @override
  String get ds3aTitle => 'Assistant';

  @override
  String get ds3aNewChat => 'New chat';

  @override
  String get ds3aSearchHint => 'Search chats';

  @override
  String get ds3aClearSearch => 'Clear search';

  @override
  String get ds3aEmptyTitle => 'Ask about your money';

  @override
  String get ds3aEmptyBody => '“How much did I spend on groceries last month?”';

  @override
  String ds3aNoMatches(String query) {
    return 'No chats match “$query”';
  }

  @override
  String get ds3aNoMatchesBody => 'Try a different word.';

  @override
  String ds3aSelectedCount(int count) {
    return '$count selected';
  }

  @override
  String get ds3aSelectAll => 'Select all';

  @override
  String get ds3aDeleteSelected => 'Delete selected';

  @override
  String get ds3aDeleteFailed => 'Couldn\'t delete the chat.';

  @override
  String get ds3aNow => 'now';

  @override
  String ds3aMinutesShort(int minutes) {
    return '${minutes}m';
  }

  @override
  String ds3aHoursShort(int hours) {
    return '${hours}h';
  }

  @override
  String get ds3aBack => 'Chats';

  @override
  String get ds3aMenu => 'Chat actions';

  @override
  String get ds3aRename => 'Rename';

  @override
  String get ds3aRefresh => 'Refresh';

  @override
  String get ds3aComposerHint => 'Ask anything…';

  @override
  String get ds3aSend => 'Send';

  @override
  String get ds3aDisclaimer => 'AI responses are informational only.';

  @override
  String get ds3aThinking => 'Thinking';

  @override
  String get ds3aReplyFailed => 'Couldn\'t get a reply.';

  @override
  String get ds3aRetry => 'Retry';

  @override
  String get ds3aSendFailed => 'Couldn\'t send the message.';

  @override
  String get ds4aServerRow => 'Server';

  @override
  String get ds4aApiKeyLink => 'Sign in with an API key';

  @override
  String get ds4aShowPassword => 'Show password';

  @override
  String get ds4aHidePassword => 'Hide password';

  @override
  String get ds4aDismissError => 'Dismiss';

  @override
  String get ds4aCodeLabel => 'Code';

  @override
  String get ds4aCodeHint => '6-digit code';

  @override
  String get ds4aLockedTitle => 'Sure+ is locked';

  @override
  String get ds4aUnlockFaceId => 'Unlock with Face ID';

  @override
  String get ds4aUnlockTouchId => 'Unlock with Touch ID';

  @override
  String get ds4aIntroTitle => 'Intro experience coming soon';

  @override
  String get ds4aIntroBody =>
      'We\'re building a richer onboarding journey to learn about your goals, milestones, and day-to-day needs. For now, start a conversation with Sure in the Assistant tab and tell it where you are in your financial journey.';

  @override
  String get ds4tLogShare => 'Share logs';

  @override
  String get ds4tLogAutoScroll => 'Auto-scroll';

  @override
  String get ds4tCalendarMonthlyChange => 'Monthly change';

  @override
  String get ds4tCalendarNoAccounts => 'No accounts of this type';

  @override
  String get ds4dExportEmptyTitle => 'No exports yet';

  @override
  String get ds4dExportEmptyBody => 'Create one to get a copy of your data.';

  @override
  String get ds4dFormatsHeader => 'Formats';

  @override
  String get ds4dChoose => 'Choose';

  @override
  String txnParityTransferTo(String account) {
    return 'To $account';
  }

  @override
  String txnParityTransferFrom(String account) {
    return 'From $account';
  }

  @override
  String get txnParityTransferOtherAccount => 'another account';

  @override
  String get txnParityBudgetsTitle => 'Budgets and reports';

  @override
  String get txnParityBudgetsExcluded => 'Excluded';

  @override
  String get txnParityBudgetsOneTime => 'One-time';

  @override
  String get txnParityBudgetsFundsMovement => 'Transfer, not counted';

  @override
  String get txnParityBudgetsCcPayment => 'Card payment, not counted';

  @override
  String get txnParityBudgetsCountedExpense => 'Counted as expense';

  @override
  String get txnParityBudgetsIncluded => 'Included';

  @override
  String get txnParityChangeOnWeb => 'Change on the web';

  @override
  String get txnParityMarkRecurring => 'Mark as recurring';

  @override
  String get txnParityRecurringOffline =>
      'Recurring needs an internet connection.';

  @override
  String get txnParityOpenOnWebSubtitle =>
      'Attachments, transfer matching and more';

  @override
  String get billsSectionOverdue => 'Overdue';

  @override
  String get billsSectionDue => 'Due this month';

  @override
  String billsSectionPaid(int count) {
    return 'Paid this month · $count';
  }

  @override
  String get billsSectionLater => 'Later';

  @override
  String billsSectionPaused(int count) {
    return 'Paused · $count';
  }

  @override
  String get billsShow => 'Show';

  @override
  String get billsHide => 'Hide';

  @override
  String get billsLeftToPay => 'left to pay';

  @override
  String billsPaidOf(String paid, String total, int paidCount, int billCount) {
    String _temp0 = intl.Intl.pluralLogic(
      billCount,
      locale: localeName,
      other: '$billCount bills',
      one: '1 bill',
    );
    return '$paid paid of $total · $paidCount of $_temp0';
  }

  @override
  String billsOtherCurrencies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bills',
      one: '1 bill',
    );
    return 'Also $_temp0 in other currencies';
  }

  @override
  String billsDueOn(String date) {
    return 'Due $date';
  }

  @override
  String billsPaidOn(String date) {
    return 'Paid $date';
  }

  @override
  String get billsAutopay => 'Autopay';

  @override
  String get billsTypeSubscription => 'Subscription';

  @override
  String get billsTypeInstallment => 'Installment';

  @override
  String billsTrialEnds(String date) {
    return 'Trial ends $date';
  }

  @override
  String billsRenews(String date) {
    return 'Renews $date';
  }

  @override
  String get billsPay => 'Pay';

  @override
  String billsPaySemantics(String name) {
    return 'Open the payment page for $name';
  }

  @override
  String get billsEmptyTitle => 'No bills yet';

  @override
  String get billsEmptyBody =>
      'Mark a transaction as recurring, or find bills from your history on the web.';

  @override
  String get billsFindOnWeb => 'Find bills on the web';

  @override
  String get billsLoadFailed => 'Couldn\'t load bills';

  @override
  String get billsRefreshFailed => 'Couldn\'t refresh bills.';

  @override
  String get billsOfflineTitle => 'You\'re offline';

  @override
  String get billsOfflineBody => 'Bills need an internet connection.';

  @override
  String get spdConnectionSyncNow => 'Sync now';

  @override
  String get spdConnectionDisconnect => 'Disconnect';

  @override
  String spdConnectionDisconnectTitle(String name) {
    return 'Disconnect $name?';
  }

  @override
  String get spdConnectionDisconnectBody =>
      'Its accounts stop syncing. You can connect it again on the web.';

  @override
  String get spdConnectionStatusScheduled => 'Scheduled for deletion';

  @override
  String get spdConnectionErrorSyncNotSupported =>
      'This connection updates from your device, not from the server. Manage it on the web.';

  @override
  String get spdConnectionErrorDisconnectNotSupported =>
      'This connection can\'t be disconnected here. Disconnect it on the web.';

  @override
  String get spdConnectionErrorManualSync =>
      'This connection needs a security code to sync. Sync it on the web.';

  @override
  String get spdConnectionErrorNotConnected =>
      'This connection isn\'t authorized. Reconnect it on the web.';

  @override
  String get spdConnectionErrorReconnect =>
      'This connection needs a new login. Log in again on the web.';

  @override
  String get spdConnectionErrorUnlinkFailed =>
      'Some accounts couldn\'t be unlinked, so the connection is still connected. Try again on the web.';

  @override
  String get spdConnectionErrorForbidden =>
      'Only a family admin, or for Plaid the person who connected it, can manage this connection.';

  @override
  String get spdConnectionErrorScope =>
      'This sign-in can only read data. Manage the connection on the web.';

  @override
  String get spdConnectionActionFailed => 'Couldn\'t update the connection.';

  @override
  String get spmReadOnlyAccess =>
      'This sign-in can only view data. Sign in again with full access to make changes.';

  @override
  String get spmCategoryEdit => 'Edit category';

  @override
  String get spmCategoryIconHintEdit => 'Change the icon on the web.';

  @override
  String get spmCategorySaved => 'Category saved';

  @override
  String get spmCategoryDeleted => 'Category deleted';

  @override
  String get spmCategoryDelete => 'Delete category';

  @override
  String spmCategoryDeleteTitle(String name) {
    return 'Delete “$name”?';
  }

  @override
  String get spmCategoryDeleteBody =>
      'Its transactions move to the category you pick below, or stay uncategorized. This can\'t be undone.';

  @override
  String spmCategoryDeleteSubcategories(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Its $count subcategories become top-level categories.',
      one: 'Its subcategory becomes a top-level category.',
    );
    return '$_temp0';
  }

  @override
  String get spmCategoryDeleteMoveTo => 'Move transactions to';

  @override
  String get spmCategoryDeleteUncategorized => 'Leave uncategorized';

  @override
  String get spmMerchantEdit => 'Edit merchant';

  @override
  String get spmMerchantSaved => 'Merchant saved';

  @override
  String get spmMerchantDeleted => 'Merchant deleted';

  @override
  String get spmMerchantDelete => 'Delete merchant';

  @override
  String spmMerchantDeleteTitle(String name) {
    return 'Delete “$name”?';
  }

  @override
  String get spmMerchantDeleteBody =>
      'Its transactions keep their details but lose the merchant, and its recurring transactions are removed. This can\'t be undone.';

  @override
  String get spmProfileYou => 'You';

  @override
  String get spmProfileFirstName => 'First name';

  @override
  String get spmProfileLastName => 'Last name';

  @override
  String get spmProfileEmail => 'Email';

  @override
  String get spmProfileChangeOnWeb => 'Change on the web';

  @override
  String get spmProfileChangeOnWebSubtitle => 'Email, password and MFA';

  @override
  String get spmProfileLanguage => 'Language';

  @override
  String get spmProfileLanguageAuto => 'Automatic';

  @override
  String get spmProfileDefaultPeriod => 'Default period';

  @override
  String get spmProfileHousehold => 'Household';

  @override
  String get spmProfileHouseholdName => 'Name';

  @override
  String get spmProfileCurrency => 'Currency';

  @override
  String get spmProfileCountry => 'Country';

  @override
  String get spmProfileTimezone => 'Time zone';

  @override
  String get spmProfileDateFormat => 'Date format';

  @override
  String get spmProfileHouseholdFooter =>
      'Household settings apply to everyone in your household.';

  @override
  String get spmProfileNotSet => 'Not set';

  @override
  String get spmProfileSaved => 'Profile saved';

  @override
  String get spmProfileLoadFailed => 'Couldn\'t load your profile.';

  @override
  String get spmPeriodLastDay => 'Last day';

  @override
  String get spmPeriodCurrentWeek => 'Current week';

  @override
  String get spmPeriodLast7Days => 'Last 7 days';

  @override
  String get spmPeriodCurrentMonth => 'Current month';

  @override
  String get spmPeriodLastMonth => 'Last month';

  @override
  String get spmPeriodLast30Days => 'Last 30 days';

  @override
  String get spmPeriodLast90Days => 'Last 90 days';

  @override
  String get spmPeriodCurrentYear => 'Current year';

  @override
  String get spmPeriodLast365Days => 'Last 365 days';

  @override
  String get spmPeriodLast5Years => 'Last 5 years';

  @override
  String get spmPeriodLast10Years => 'Last 10 years';

  @override
  String get spmPeriodAllTime => 'All time';

  @override
  String spgSectionActive(int count) {
    return 'Active · $count';
  }

  @override
  String spgSectionPaused(int count) {
    return 'Paused · $count';
  }

  @override
  String spgSectionCompleted(int count) {
    return 'Completed · $count';
  }

  @override
  String spgSectionArchived(int count) {
    return 'Archived · $count';
  }

  @override
  String get spgNewGoal => 'New goal';

  @override
  String get spgEditGoal => 'Edit goal';

  @override
  String get spgCreate => 'Create';

  @override
  String get spgEmptyTitle => 'No goals yet';

  @override
  String get spgEmptyBody =>
      'Set a target, link the accounts you save into, and watch your progress add up.';

  @override
  String get spgCreateFirst => 'Create your first goal';

  @override
  String get spgPreviewTitle => 'Goals are a preview feature';

  @override
  String get spgPreviewBody =>
      'Goals need preview features, which are turned off for your account.';

  @override
  String get spgPreviewAction => 'Turn on preview features on the web';

  @override
  String get spgLoadFailed => 'Couldn\'t load your goals';

  @override
  String spgDue(String date) {
    return 'Due $date';
  }

  @override
  String get spgNoDate => 'No date';

  @override
  String get spgReserve => 'Reserve';

  @override
  String get spgPastDue => 'Past due';

  @override
  String spgDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days left',
      one: '1 day left',
    );
    return '$_temp0';
  }

  @override
  String spgMonthsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months left',
      one: '1 month left',
    );
    return '$_temp0';
  }

  @override
  String spgAmountOf(String current, String target) {
    return '$current of $target';
  }

  @override
  String spgCatchUp(String amount) {
    return 'Save $amount/mo to catch up';
  }

  @override
  String spgPendingPledges(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pending pledges',
      one: '1 pending pledge',
    );
    return '$_temp0';
  }

  @override
  String get spgStatusOnTrack => 'On track';

  @override
  String get spgStatusBehind => 'Behind';

  @override
  String get spgStatusReached => 'Reached';

  @override
  String get spgStatusOpen => 'Open';

  @override
  String get spgStatusPaceUnknown => 'Pace unknown';

  @override
  String get spgStatusFunded => 'Reserve intact';

  @override
  String get spgStatusDepleted => 'Needs topping up';

  @override
  String get spgStatusPaused => 'Paused';

  @override
  String get spgStatusCompleted => 'Completed';

  @override
  String get spgStatusArchived => 'Archived';

  @override
  String spgOfTarget(String target) {
    return 'of $target';
  }

  @override
  String spgOfTargetDue(String target, String date) {
    return 'of $target · due $date';
  }

  @override
  String get spgSavedToward => 'I saved toward this';

  @override
  String get spgPledgeRecord => 'Record';

  @override
  String get spgPledgeFrom => 'From';

  @override
  String get spgPledgeHint =>
      'Sure confirms it once the money shows up in that account.';

  @override
  String get spgPendingHeader => 'Pending pledges';

  @override
  String spgPledgeFromAccount(String amount, String account) {
    return '$amount from $account';
  }

  @override
  String spgPledgeAmount(String amount) {
    return '$amount pledged';
  }

  @override
  String get spgPledgeConfirmsTransfer => 'Confirms when it shows up';

  @override
  String get spgPledgeConfirmsManual => 'Confirms on your next balance update';

  @override
  String spgPledgeExpires(String confirm, String date) {
    return '$confirm · expires $date';
  }

  @override
  String get spgPledgeExtend => 'Extend';

  @override
  String get spgPledgeExtended => 'Pledge extended by 7 days';

  @override
  String get spgPledgeCancelTitle => 'Cancel this pledge?';

  @override
  String spgPledgeCancelBody(String amount) {
    return 'The $amount pledge will be removed. You can record a new one anytime.';
  }

  @override
  String get spgPledgeCancelConfirm => 'Cancel pledge';

  @override
  String get spgPledgeKeep => 'Keep';

  @override
  String get spgPledgeCancelled => 'Pledge cancelled';

  @override
  String get spgPledgeSaved => 'Pledge recorded';

  @override
  String get spgFundingHeader => 'Funding accounts';

  @override
  String get spgWholeBalance => 'Whole balance';

  @override
  String get spgPlanHeader => 'Plan';

  @override
  String get spgMonthlyTarget => 'Monthly target';

  @override
  String get spgPace => 'Pace';

  @override
  String spgPerMonth(String amount) {
    return '$amount/mo';
  }

  @override
  String get spgProjected => 'Projected completion';

  @override
  String get spgTimeLeft => 'Time left';

  @override
  String get spgNotes => 'Notes';

  @override
  String get spgEdit => 'Edit';

  @override
  String get spgLifecycleOnWeb => 'Pause or archive on the web';

  @override
  String get spgDelete => 'Delete goal';

  @override
  String get spgDeleteTitle => 'Delete goal?';

  @override
  String spgDeleteBody(String name) {
    return 'Delete \"$name\"? Its pledges are removed too. This can\'t be undone.';
  }

  @override
  String get spgDeleted => 'Goal deleted';

  @override
  String get spgSaved => 'Goal saved';

  @override
  String get spgCreated => 'Goal created';

  @override
  String get spgIconAndColor => 'Icon and color';

  @override
  String get spgIcon => 'Icon';

  @override
  String get spgKindOneOff => 'One-off goal';

  @override
  String get spgKindOneOffHint =>
      'Save toward something, then close it when you spend it.';

  @override
  String get spgKindReserve => 'Reserve';

  @override
  String get spgKindReserveHint =>
      'A balance to keep, like an emergency fund. It has no due date.';

  @override
  String get spgName => 'Name';

  @override
  String get spgNameHint => 'Emergency fund';

  @override
  String get spgNameRequired => 'Enter a name';

  @override
  String get spgTarget => 'Target';

  @override
  String get spgTargetInvalid => 'Enter an amount above zero';

  @override
  String get spgBy => 'By';

  @override
  String get spgFundFrom => 'Fund from';

  @override
  String get spgFundFromHint =>
      'Leave an amount blank to use the account\'s whole balance.';

  @override
  String get spgNoFundable =>
      'Add a cash, investment or crypto account to fund a goal.';

  @override
  String get spgAccountsRequired =>
      'Pick at least one account to fund this goal.';

  @override
  String get spbEditTotals => 'Edit totals';

  @override
  String get spbTotalBudget => 'Total budget';

  @override
  String get spbExpectedIncome => 'Expected income';

  @override
  String spbSpentThisMonth(String amount) {
    return 'Spent $amount this month';
  }

  @override
  String spbSpentInPeriod(String amount) {
    return 'Spent $amount';
  }

  @override
  String get spbRollover => 'Roll over unused amount';

  @override
  String get spbTransactions => 'Transactions';

  @override
  String get spbSharedReadOnly => 'This budget is shared with you read-only.';

  @override
  String get spbInvalidAmount => 'Enter an amount of 0 or more.';

  @override
  String get spbSaveFailed => 'Couldn\'t save the budget.';

  @override
  String get spbSaved => 'Budget saved';

  @override
  String get sprRulesReorderOnWeb => 'Reorder rules on the web';

  @override
  String get sprRulesEmptyBody =>
      'Rules categorize, tag and rename transactions automatically. Tap + to create one.';

  @override
  String get sprRuleNew => 'New rule';

  @override
  String get sprRuleEdit => 'Edit rule';

  @override
  String get sprRuleName => 'Name';

  @override
  String get sprRuleNameHint => 'Optional';

  @override
  String get sprRuleIfHeader => 'If a transaction';

  @override
  String get sprRuleThenHeader => 'Then';

  @override
  String get sprRuleAddCondition => 'Add condition';

  @override
  String get sprRuleAddGroup => 'Add condition group';

  @override
  String get sprRuleAddAction => 'Add action';

  @override
  String get sprRuleNoConditions =>
      'No conditions: the rule applies to every transaction.';

  @override
  String get sprRuleRemove => 'Remove';

  @override
  String get sprRulePickField => 'Field';

  @override
  String get sprRulePickOperator => 'Comparison';

  @override
  String get sprRulePickValue => 'Value';

  @override
  String get sprRulePickAction => 'Action';

  @override
  String get sprRulePickGroup => 'Match';

  @override
  String get sprRuleChooseValue => 'Choose…';

  @override
  String get sprRuleEnterValue => 'Enter a value';

  @override
  String sprRuleTagsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tags',
      one: '1 tag',
    );
    return '$_temp0';
  }

  @override
  String get sprOpLike => 'contains';

  @override
  String get sprOpNotLike => 'doesn\'t contain';

  @override
  String get sprOpStartsWith => 'starts with';

  @override
  String get sprOpEndsWith => 'ends with';

  @override
  String get sprOpRegex => 'matches the pattern';

  @override
  String get sprOpEquals => 'is';

  @override
  String get sprOpNotEquals => 'is not';

  @override
  String get sprOpEmpty => 'is empty';

  @override
  String get sprOpNotEmpty => 'is not empty';

  @override
  String get sprOpGreater => 'is more than';

  @override
  String get sprOpAtLeast => 'is at least';

  @override
  String get sprOpLess => 'is less than';

  @override
  String get sprOpAtMost => 'is at most';

  @override
  String get sprActSetCategory => 'Set category';

  @override
  String get sprActAddTags => 'Add tags';

  @override
  String get sprActSetMerchant => 'Set merchant';

  @override
  String get sprActRename => 'Rename to';

  @override
  String get sprActActivity => 'Set investment activity';

  @override
  String get sprActTransfer => 'Mark as transfer or payment to';

  @override
  String get sprRuleSplitOnWeb => 'Edit the split on the web';

  @override
  String get sprRuleNeedsAction => 'Add at least one action.';

  @override
  String get sprRuleMissingValue => 'Fill in every value, or remove the row.';

  @override
  String get sprRuleEmptyGroup =>
      'Add a condition to each group, or remove the group.';

  @override
  String get sprRuleAmountInvalid => 'Enter a number.';

  @override
  String get sprRuleSaved => 'Rule saved';

  @override
  String get sprRuleDeleted => 'Rule deleted';

  @override
  String get sprRuleApply => 'Apply to past transactions';

  @override
  String get sprRuleApplying => 'Applying… this can take a few seconds.';

  @override
  String get sprRuleApplyTitle => 'Apply this rule?';

  @override
  String sprRuleApplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'It will change $count transactions.',
      one: 'It will change 1 transaction.',
    );
    return '$_temp0';
  }

  @override
  String sprRuleApplyAbove(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count active rules run before it.',
      one: '1 active rule runs before it.',
    );
    return '$_temp0';
  }

  @override
  String sprRuleApplyAiCost(String cost) {
    return 'Uses AI categorization · about $cost';
  }

  @override
  String get sprRuleApplyAiNoCost => 'Uses AI categorization · cost unknown';

  @override
  String get sprRuleApplyConfirm => 'Apply';

  @override
  String sprRuleApplied(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Changed $count transactions',
      one: 'Changed 1 transaction',
    );
    return '$_temp0';
  }

  @override
  String get sprRuleApplyRunning =>
      'Another rule is running. Try again in a moment.';

  @override
  String get sprRuleEditLink => 'Edit';

  @override
  String get sprRuleDuplicate => 'Duplicate';

  @override
  String get sprRuleDelete => 'Delete';

  @override
  String get sprRuleDeleteTitle => 'Delete this rule?';

  @override
  String get sprRuleDeleteBody =>
      'Transactions it already changed stay as they are.';

  @override
  String sprRuleCopyName(String name) {
    return '$name (copy)';
  }

  @override
  String get spaAddAccount => 'Add account';

  @override
  String get spaEditAccount => 'Edit account';

  @override
  String get spaConnectBank => 'Connect a bank';

  @override
  String get spaConnectBankSub => 'Link accounts on the web';

  @override
  String get spaOrByHand => 'Or add one by hand';

  @override
  String get spaTypeDepository => 'Cash or bank';

  @override
  String get spaTypeInvestment => 'Investment';

  @override
  String get spaTypeCrypto => 'Crypto';

  @override
  String get spaTypeProperty => 'Property';

  @override
  String get spaTypeVehicle => 'Vehicle';

  @override
  String get spaTypeCreditCard => 'Credit card';

  @override
  String get spaTypeLoan => 'Loan';

  @override
  String get spaTypeOtherAsset => 'Other asset';

  @override
  String get spaTypeOtherLiability => 'Other liability';

  @override
  String get spaBackToType => '‹ Type';

  @override
  String get spaAdd => 'Add';

  @override
  String get spaCurrentBalance => 'Current balance';

  @override
  String get spaCurrentValue => 'Current value';

  @override
  String get spaAmountOwed => 'Amount owed';

  @override
  String get spaSyncedFromBank => 'Synced from your bank';

  @override
  String get spaName => 'Name';

  @override
  String get spaNameHint => 'Required';

  @override
  String get spaNameRequired => 'Enter a name';

  @override
  String get spaBalanceRequired => 'Enter an amount';

  @override
  String get spaInvalidNumber => 'Enter a number';

  @override
  String get spaInvalidWholeNumber => 'Enter a whole number';

  @override
  String get spaCurrency => 'Currency';

  @override
  String get spaSubtype => 'Subtype';

  @override
  String get spaPropertyType => 'Property type';

  @override
  String get spaPropertyTypeRequired => 'Choose a property type';

  @override
  String get spaNone => 'None';

  @override
  String get spaOptional => 'Optional';

  @override
  String get spaUnchanged => 'Unchanged';

  @override
  String get spaAvailableCredit => 'Available credit';

  @override
  String get spaApr => 'APR';

  @override
  String get spaMinimumPayment => 'Minimum payment';

  @override
  String get spaAnnualFee => 'Annual fee';

  @override
  String get spaExpirationDate => 'Expiration date';

  @override
  String get spaStatementCloseDay => 'Statement closes';

  @override
  String get spaDueDay => 'Payment due';

  @override
  String spaDayOfMonth(int day) {
    return 'Day $day';
  }

  @override
  String get spaInterestRate => 'Interest rate';

  @override
  String get spaRateType => 'Rate type';

  @override
  String get spaRateFixed => 'Fixed';

  @override
  String get spaRateVariable => 'Variable';

  @override
  String get spaRateAdjustable => 'Adjustable';

  @override
  String get spaTerm => 'Term';

  @override
  String get spaMonthsSuffix => 'months';

  @override
  String get spaStartDate => 'Start date';

  @override
  String get spaOriginalAmount => 'Original amount';

  @override
  String get spaDownPayment => 'Down payment';

  @override
  String get spaMake => 'Make';

  @override
  String get spaModel => 'Model';

  @override
  String get spaYear => 'Year';

  @override
  String get spaMileage => 'Mileage';

  @override
  String get spaMileageUnit => 'Mileage unit';

  @override
  String get spaMiles => 'Miles';

  @override
  String get spaKilometers => 'Kilometers';

  @override
  String get spaPurchasePrice => 'Purchase price';

  @override
  String get spaPurchaseDate => 'Purchase date';

  @override
  String get spaYearBuilt => 'Year built';

  @override
  String get spaArea => 'Area';

  @override
  String get spaAreaUnit => 'Area unit';

  @override
  String get spaSquareFeet => 'Square feet';

  @override
  String get spaSquareMeters => 'Square meters';

  @override
  String get spaAddress => 'Address';

  @override
  String get spaStreet => 'Street';

  @override
  String get spaStreet2 => 'Apt, suite';

  @override
  String get spaCity => 'City';

  @override
  String get spaRegion => 'State or region';

  @override
  String get spaPostalCode => 'Postal code';

  @override
  String get spaCountry => 'Country';

  @override
  String get spaTaxTreatment => 'Tax treatment';

  @override
  String get spaTaxable => 'Taxable';

  @override
  String get spaTaxDeferred => 'Tax-deferred';

  @override
  String get spaTaxExempt => 'Tax-exempt';

  @override
  String get spaMore => 'More';

  @override
  String get spaInstitution => 'Institution';

  @override
  String get spaNotes => 'Notes';

  @override
  String get spaOpeningDate => 'Opening balance date';

  @override
  String get spaExcludeFromReports => 'Exclude from reports';

  @override
  String get spaSubCash => 'Cash';

  @override
  String get spaSubChecking => 'Checking';

  @override
  String get spaSubSavings => 'Savings';

  @override
  String get spaSubHsa => 'Health Savings Account';

  @override
  String get spaSubCd => 'Certificate of Deposit';

  @override
  String get spaSubMoneyMarket => 'Money Market';

  @override
  String get spaSubMortgage => 'Mortgage';

  @override
  String get spaSubStudentLoan => 'Student Loan';

  @override
  String get spaSubAutoLoan => 'Auto Loan';

  @override
  String get spaSubHomeEquity => 'Home Equity Loan';

  @override
  String get spaSubLineOfCredit => 'Line of Credit';

  @override
  String get spaSubBusinessLoan => 'Business Loan';

  @override
  String get spaSubOtherLoan => 'Other Loan';

  @override
  String get spaSubWallet => 'Crypto Wallet';

  @override
  String get spaSubExchange => 'Crypto Exchange';

  @override
  String get spaSubSingleFamily => 'Single Family Home';

  @override
  String get spaSubMultiFamily => 'Multi-Family Home';

  @override
  String get spaSubCondo => 'Condominium';

  @override
  String get spaSubTownhouse => 'Townhouse';

  @override
  String get spaSubInvestmentProperty => 'Investment Property';

  @override
  String get spaSubSecondHome => 'Second Home';

  @override
  String get spaSubApartment => 'Apartment';

  @override
  String get spaSubPlot => 'Plot / Land';

  @override
  String get spaSubCommercial => 'Commercial Property';

  @override
  String get spaSubAgriLand => 'Agricultural Land';

  @override
  String get spaCreated => 'Account added';

  @override
  String get spaSaved => 'Account saved';

  @override
  String get spaSaveFailed => 'Couldn\'t save the account';

  @override
  String get spaDeleteAccount => 'Delete account';

  @override
  String spaDeleteConfirmTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get spaDeleteConfirmBody =>
      'Its transactions and history are removed. This can\'t be undone.';

  @override
  String get spaDeleted => 'Account deleted';

  @override
  String get spaReadOnlyAccess =>
      'This sign-in can only view data. Sign in again with full access to change accounts.';

  @override
  String get spaInvestEmptyBody =>
      'Add an investment or crypto account, or connect a brokerage.';

  @override
  String get sg2SummaryLast30 => 'Last 30 days';

  @override
  String sg2SummaryVsPrior(String amount) {
    return 'vs $amount';
  }

  @override
  String get sg2SummaryNeedsThisMonth => 'Needs this month';

  @override
  String sg2SummaryBehind(int count) {
    return '$count behind';
  }

  @override
  String sg2SummaryOnTrackValue(int count, int total) {
    return '$count of $total';
  }

  @override
  String sg2SummaryReached(int count) {
    return '$count reached';
  }

  @override
  String sg2SummaryPaceUnknown(int count) {
    return '$count with pace unknown';
  }

  @override
  String get sg2SummarySaved => 'Saved';

  @override
  String sg2SummarySavedValue(String saved, String target) {
    return '$saved / $target';
  }

  @override
  String get sg2ActionConsume => 'Spend from this goal';

  @override
  String get sg2ActionPause => 'Pause';

  @override
  String get sg2ActionResume => 'Resume';

  @override
  String get sg2ActionComplete => 'Mark complete';

  @override
  String get sg2ActionReopen => 'Reopen';

  @override
  String get sg2ActionArchive => 'Archive';

  @override
  String get sg2ActionUnarchive => 'Unarchive';

  @override
  String get sg2CompleteTitle => 'Mark this goal complete?';

  @override
  String get sg2CompleteBody =>
      'The money earmarked for it is released for your other goals on the same account. You can still archive or reopen it later.';

  @override
  String get sg2ArchiveTitle => 'Archive this goal?';

  @override
  String get sg2ArchiveBody =>
      'Archived goals leave the main list, and you can restore them later. Archiving doesn\'t record what you reached; mark the goal complete first if you want that kept.';

  @override
  String get sg2Paused => 'Goal paused';

  @override
  String get sg2Resumed => 'Goal resumed';

  @override
  String get sg2Completed => 'Goal marked complete';

  @override
  String get sg2Reopened => 'Goal reopened';

  @override
  String get sg2Archived => 'Goal archived';

  @override
  String get sg2Unarchived => 'Goal unarchived';

  @override
  String get sg2ConsumeFrom => 'From';

  @override
  String get sg2ConsumeRecord => 'Record';

  @override
  String get sg2ConsumeHint =>
      'The amount you record stops being reserved for this goal, so your other goals on that account get their share back.';

  @override
  String get sg2Consumed => 'Spend recorded';

  @override
  String get sb2Move => 'Move';

  @override
  String get sb2MoveTitle => 'Move budget';

  @override
  String get sb2From => 'From';

  @override
  String get sb2To => 'To';

  @override
  String get sb2Choose => 'Choose';

  @override
  String sb2AmountLeft(String amount) {
    return '$amount left';
  }

  @override
  String get sb2Moved => 'Budget moved';

  @override
  String get sb2MoveFailed => 'Couldn\'t move the budget. Try again.';

  @override
  String get sb2ErrInsufficientFunds =>
      'This category doesn\'t have that much budget to move.';

  @override
  String get sb2ErrDifferentBudgets =>
      'Both categories must be in the same budget.';

  @override
  String get sb2ErrNonPositive => 'Enter an amount greater than 0.';

  @override
  String get sb2ErrSameCategory => 'Pick a different category to move to.';

  @override
  String get sb2ErrParentChild =>
      'You can\'t move budget between a category and its own subcategory.';

  @override
  String get sb2ErrUncategorized => 'Uncategorized can\'t hold a budget.';

  @override
  String sb2AvgSuffix(String amount) {
    return ' · avg $amount';
  }

  @override
  String get sb2NoBudgetBody =>
      'Copy an earlier month\'s amounts or start with an empty budget.';

  @override
  String sb2CopyMonth(String month) {
    return 'Copy $month';
  }

  @override
  String get sb2StartFromScratch => 'Start from scratch';

  @override
  String get sb2NothingToCopy => 'There\'s no earlier budget to copy.';

  @override
  String get sb2SetupFailed => 'Couldn\'t set up the budget. Try again.';

  @override
  String get sr2Ungrouped => 'Ungrouped';

  @override
  String get sr2GroupUnnamed => 'Group';

  @override
  String get sr2ManageGroups => 'Manage groups';

  @override
  String get sr2GroupsTitle => 'Groups';

  @override
  String get sr2GroupsLoadFailed => 'Couldn\'t load groups';

  @override
  String get sr2GroupsEmpty => 'No groups yet';

  @override
  String get sr2GroupsEmptyBody =>
      'Groups keep related rules together. Tap + to add one.';

  @override
  String sr2GroupRuleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rules',
      one: '1 rule',
      zero: 'No rules',
    );
    return '$_temp0';
  }

  @override
  String get sr2GroupNew => 'New group';

  @override
  String get sr2GroupRename => 'Rename group';

  @override
  String get sr2GroupName => 'Name';

  @override
  String get sr2GroupNameHint => 'e.g. Subscriptions';

  @override
  String get sr2GroupNameRequired => 'Enter a name.';

  @override
  String sr2GroupDeleteTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get sr2GroupDeleteBody => 'Its rules stay, without a group.';

  @override
  String get sr2GroupDeleted => 'Group deleted';

  @override
  String get sr2RuleGroup => 'Group';

  @override
  String get sr2RuleGroupNone => 'None';

  @override
  String get sr2RuleGroupNew => 'New group…';

  @override
  String get sr2RulesEdit => 'Edit';

  @override
  String sr2MoveGroup(String name) {
    return 'Move $name';
  }

  @override
  String sr2MoveRule(String name) {
    return 'Move $name';
  }

  @override
  String get sr2ApplyAll => 'Apply all rules';

  @override
  String get sr2ApplyAllTitle => 'Apply all rules?';

  @override
  String sr2ApplyAllBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Runs all $count rules on existing transactions.',
      one: 'Runs your 1 rule on existing transactions.',
    );
    return '$_temp0';
  }

  @override
  String sr2ApplyAllQueued(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Queued $count rules',
      one: 'Queued 1 rule',
    );
    return '$_temp0';
  }

  @override
  String get sr2SplitFixed => 'Fixed';

  @override
  String get sr2SplitPercentage => 'Percentage';

  @override
  String get sr2SplitAdd => 'Add split';

  @override
  String get sr2SplitNew => 'New split';

  @override
  String get sr2SplitEdit => 'Edit split';

  @override
  String get sr2SplitName => 'Name';

  @override
  String get sr2SplitNameHint => 'e.g. Rent';

  @override
  String get sr2SplitNameRequired => 'Enter a name.';

  @override
  String get sr2SplitSharePercent => 'Percent';

  @override
  String get sr2SplitShareAmount => 'Amount';

  @override
  String get sr2SplitShareInvalid => 'Enter a number above zero.';

  @override
  String get sr2SplitUnnamed => 'Unnamed split';

  @override
  String get sr2SplitNoCategory => 'No category';

  @override
  String sr2SplitTotalPercent(String total) {
    return 'Total $total%';
  }

  @override
  String sr2SplitTotalAmount(String total) {
    return 'Total $total';
  }

  @override
  String sr2SplitTotalOf(String total, String amount) {
    return 'Total $total of $amount';
  }

  @override
  String get sr2SplitFixedHelp =>
      'Fixed splits need an \"Amount is\" condition (not inside an \"any\" group), and the splits must add up to that amount.';

  @override
  String get sr2SplitCount => 'Add 2 to 20 splits.';

  @override
  String get sr2SplitPercentTotal => 'The percentages must add up to 100%.';

  @override
  String get sr2SplitFixedNeedsAmount =>
      'Add an \"Amount is\" condition to save fixed splits.';

  @override
  String sr2SplitFixedMustMatch(String amount) {
    return 'The splits must add up to $amount.';
  }

  @override
  String get sr2SplitOnlyAction =>
      'A split must be the rule\'s only action, so the other actions were removed.';

  @override
  String get sa2RateChanges => 'Rate changes';

  @override
  String get sa2AddRateChange => 'Add rate change';

  @override
  String get sa2RateChange => 'Rate change';

  @override
  String get sa2EffectiveDate => 'Effective date';

  @override
  String get sa2Rate => 'Rate';

  @override
  String get sa2RateRequired => 'Enter a rate';

  @override
  String get sa2RateOutOfRange => 'Enter a rate from 0 to 100';

  @override
  String get sa2InsuranceRate => 'Insurance rate';

  @override
  String get sa2InsuranceType => 'Insurance type';

  @override
  String get sa2InsuranceLevelTerm => 'Level term';

  @override
  String get sa2InsuranceDecreasing => 'Decreasing';

  @override
  String get sa2DayCount => 'Day count convention';

  @override
  String get sa2DayCountThirty360 => '30/360';

  @override
  String get sa2DayCountActual365 => 'Actual/365';

  @override
  String get sa2DayCountActualActual => 'Actual/actual';

  @override
  String get sa2PrincipalOnly => 'Principal-only transfers';

  @override
  String get sa2PrincipalOnlySub => 'Interest is recorded separately';

  @override
  String get s4tDuplicateReview => 'Review';

  @override
  String get s4tDuplicatePossible => 'Possible duplicate';

  @override
  String get s4tDuplicateMerge => 'Merge';

  @override
  String get s4tDuplicateDismiss => 'Not a duplicate';

  @override
  String get s4tPendingMatch => 'Match to posted transaction';

  @override
  String get s4tPendingMatchTitle => 'Posted transaction';

  @override
  String get s4tPendingMatchEmpty => 'No posted transactions to match';

  @override
  String get s4tLoadMore => 'Load more';

  @override
  String get s4tLoadFailed => 'Couldn\'t load this list.';

  @override
  String get s4tMarkAsTransfer => 'Mark as transfer';

  @override
  String get s4tTransferMatching => 'Matching transactions';

  @override
  String get s4tTransferCreateIn => 'Or create the other side in';

  @override
  String get s4tTransferNoMatches => 'No matching transactions';

  @override
  String get s4tTransferNoAccounts => 'No other accounts';

  @override
  String get s4tTransferPending => 'Pending';

  @override
  String get s4tTransferConfirmed => 'Confirmed';

  @override
  String s4tTransferValue(String status, String account) {
    return '$status · $account';
  }

  @override
  String s4tTransferWith(String account) {
    return 'With $account';
  }

  @override
  String get s4tNotATransfer => 'Not a transfer';

  @override
  String get s4tNotATransferTitle => 'Not a transfer?';

  @override
  String get s4tNotATransferBody =>
      'The transfer link is removed and these transactions won\'t be matched again. Both transactions stay.';

  @override
  String get s4tNotATransferHintBody =>
      'The suggested matches for this transaction won\'t be offered again.';

  @override
  String get s4tReasonNotACandidate =>
      'That transaction can\'t be matched with this one.';

  @override
  String get s4tReasonAlreadyLinked =>
      'One of these transactions is already part of a transfer.';

  @override
  String get s4tReasonSameAccount =>
      'Both sides of a transfer can\'t be in the same account.';

  @override
  String get s4tReasonSplit =>
      'A split transaction can\'t be part of a transfer.';

  @override
  String get s4tReasonExcluded =>
      'An excluded transaction can\'t be part of a transfer.';

  @override
  String get s4tReasonInvalidTransfer =>
      'These transactions can\'t make a transfer.';

  @override
  String get s4tSyncLockedTitle => 'Protected from sync';

  @override
  String s4tSyncLockedFields(String fields) {
    return 'Locked: $fields';
  }

  @override
  String get s4tSyncLockedNoFields =>
      'Your edits won\'t be overwritten by sync.';

  @override
  String get s4tUnlock => 'Unlock';

  @override
  String get s4tUnlockTitle => 'Allow sync to update?';

  @override
  String get s4tUnlockBody =>
      'Your changes to this transaction may be overwritten on the next sync.';

  @override
  String get s4tFieldName => 'Name';

  @override
  String get s4tFieldDate => 'Date';

  @override
  String get s4tFieldAmount => 'Amount';

  @override
  String get s4tFieldNotes => 'Notes';

  @override
  String get s4tFieldCategory => 'Category';

  @override
  String get s4tFieldMerchant => 'Merchant';

  @override
  String get s4tFieldTags => 'Tags';

  @override
  String get s4tFieldKind => 'Type';

  @override
  String get s4tFieldCurrency => 'Currency';

  @override
  String get s4tStatus => 'Status';

  @override
  String get s4tStatusUnreconciled => 'Unreconciled';

  @override
  String get s4tStatusCleared => 'Cleared';

  @override
  String get s4tStatusReconciled => 'Reconciled';

  @override
  String get s4tAddedToRecurring => 'Added to recurring';

  @override
  String get s4tAlreadyRecurring => 'Already recurring';

  @override
  String get s4tOpen => 'Open';

  @override
  String get s4rReceipts => 'Receipts';

  @override
  String get s4rAddReceipt => 'Add receipt';

  @override
  String get s4rTakePhoto => 'Take photo';

  @override
  String get s4rChoosePhoto => 'Choose photo';

  @override
  String get s4rChooseFile => 'Choose file';

  @override
  String get s4rTooMany => 'A transaction can have at most 10 attachments.';

  @override
  String get s4rTooLarge => 'Files can be at most 10 MB.';

  @override
  String get s4rWrongType =>
      'Only JPEG, PNG, GIF, WebP and PDF files can be attached.';

  @override
  String get s4rUploading => 'Uploading…';

  @override
  String get s4rAttached => 'Receipt added';

  @override
  String get s4rPickFailed => 'Couldn\'t open the camera or photos.';

  @override
  String get s4rDeleteTitle => 'Delete attachment?';

  @override
  String s4rDeleteContent(String name) {
    return '“$name” will be removed from this transaction.';
  }

  @override
  String get s4rDeleted => 'Attachment deleted';

  @override
  String get s4rLoadFailed => 'Couldn\'t load the file.';

  @override
  String s4rOpenFile(String name) {
    return 'Open $name';
  }

  @override
  String get s4rConvertToTrade => 'Convert to trade';

  @override
  String get s4rConvert => 'Convert';

  @override
  String get s4rConverted => 'Converted';

  @override
  String get s4rSecurity => 'Security';

  @override
  String get s4rOtherTicker => 'Other ticker…';

  @override
  String get s4rTicker => 'Ticker';

  @override
  String get s4rTickerHint => 'e.g. AAPL';

  @override
  String get s4rExactTickerHint => 'Enter the exact ticker';

  @override
  String get s4rShares => 'Shares';

  @override
  String get s4rSharesOrPriceNote =>
      'Enter shares or price. The other is worked out from the amount.';

  @override
  String get s4rErrNotInvestment => 'Only investment accounts can have trades.';

  @override
  String get s4rErrAlreadyConverted =>
      'This transaction has already been converted.';

  @override
  String get s4rErrSelectSecurity => 'Choose a security.';

  @override
  String get s4rErrSecurityNotFound => 'That security wasn\'t found.';

  @override
  String get s4rErrEnterTicker => 'Enter a ticker.';

  @override
  String get s4rErrEnterQtyOrPrice => 'Enter shares or price.';

  @override
  String get s4rErrInvalidQtyOrPrice =>
      'Shares and price must be more than zero.';

  @override
  String get s4hHousehold => 'Household';

  @override
  String get s4hMembers => 'Members';

  @override
  String get s4hInvited => 'Invited';

  @override
  String s4hYou(String name) {
    return '$name (you)';
  }

  @override
  String get s4hRoleAdmin => 'Admin';

  @override
  String get s4hRoleMember => 'Member';

  @override
  String get s4hRoleGuest => 'Guest';

  @override
  String get s4hRoleSuperAdmin => 'Super admin';

  @override
  String s4hInvitedSubtitle(String role, String date) {
    return '$role · expires $date';
  }

  @override
  String get s4hRevoke => 'Revoke';

  @override
  String s4hRevokeTitle(String email) {
    return 'Revoke the invitation to $email?';
  }

  @override
  String get s4hRevokeBody => 'Their invite link will stop working.';

  @override
  String get s4hRevoked => 'Invitation revoked';

  @override
  String get s4hInvite => 'Invite';

  @override
  String get s4hInviteTitle => 'Invite someone';

  @override
  String get s4hEmail => 'Email';

  @override
  String get s4hEmailInvalid => 'Enter an email address';

  @override
  String get s4hRole => 'Role';

  @override
  String s4hInviteSent(String email) {
    return 'Invitation sent to $email';
  }

  @override
  String get s4hInviteCreated =>
      'Invitation created. Copy the accept link from your profile on the web.';

  @override
  String get s4hLinkOnlyNote =>
      'Invitations on this server aren\'t emailed. Copy the accept link from your profile on the web.';

  @override
  String get s4hOpenProfileOnWeb => 'Open profile on the web';

  @override
  String get s4hLoadFailed => 'Couldn\'t load your household';

  @override
  String get s4hSharing => 'Sharing';

  @override
  String get s4hSharingLoadFailed => 'Couldn\'t load sharing';

  @override
  String get s4hPermNone => 'None';

  @override
  String get s4hPermView => 'View';

  @override
  String get s4hPermEdit => 'Edit';

  @override
  String get s4hPermFull => 'Full';

  @override
  String s4hSharedBy(String owner, String permission) {
    return 'Shared by $owner · $permission';
  }

  @override
  String get s4hPermissionFullControl => 'Full control';

  @override
  String get s4hPermissionReadWrite => 'Can edit';

  @override
  String get s4hPermissionReadOnly => 'View only';

  @override
  String get s4hIncludeInFinances => 'Include in my finances';

  @override
  String get s4hNoOtherMembers => 'No one else is in your household yet.';

  @override
  String get s4hAccountSharingFooter =>
      'Choose what each person can do with this account.';

  @override
  String get s4hBudgetSharing => 'Budget sharing';

  @override
  String get s4hBudgetSharingFooter =>
      'Choose who can view or edit your personal budget.';

  @override
  String get s4sSettingsApiKeys => 'API keys';

  @override
  String get s4sSettingsAi => 'AI';

  @override
  String get s4sActionFailed => 'Something went wrong. Try again.';

  @override
  String get s4sApiKeysTitle => 'API keys';

  @override
  String get s4sApiKeysLoadFailed => 'Couldn\'t load API keys.';

  @override
  String get s4sApiKeysEmpty => 'No API keys';

  @override
  String get s4sApiKeysEmptyBody =>
      'Create a key to connect another app or script to your account.';

  @override
  String get s4sApiKeyNew => 'New API key';

  @override
  String get s4sApiKeyCreate => 'Create';

  @override
  String get s4sApiKeyName => 'Name';

  @override
  String get s4sApiKeyNameHint => 'e.g. Budget script';

  @override
  String get s4sApiKeyNameRequired => 'Enter a name';

  @override
  String get s4sApiKeyAccess => 'Access';

  @override
  String get s4sApiKeyScopeRead => 'Read';

  @override
  String get s4sApiKeyScopeReadWrite => 'Read & write';

  @override
  String get s4sApiKeyThisDevice => 'This device';

  @override
  String get s4sApiKeyNeverUsed => 'Never used';

  @override
  String get s4sApiKeyUsedJustNow => 'Used just now';

  @override
  String s4sApiKeyUsedMinutesAgo(int count) {
    return 'Used ${count}m ago';
  }

  @override
  String s4sApiKeyUsedHoursAgo(int count) {
    return 'Used ${count}h ago';
  }

  @override
  String s4sApiKeyUsedDaysAgo(int count) {
    return 'Used ${count}d ago';
  }

  @override
  String s4sApiKeyUsedOn(String date) {
    return 'Used $date';
  }

  @override
  String get s4sApiKeyRevoke => 'Revoke';

  @override
  String s4sApiKeyRevokeTitle(String name) {
    return 'Revoke “$name”?';
  }

  @override
  String get s4sApiKeyRevokeBody =>
      'Apps and scripts using this key stop working right away. This can\'t be undone.';

  @override
  String get s4sApiKeyRevoked => 'API key revoked';

  @override
  String s4sApiKeyCreated(String name) {
    return '“$name” created';
  }

  @override
  String get s4sApiKeyShownOnce => 'Shown once. Store it somewhere safe.';

  @override
  String get s4sApiKeyCopy => 'Copy';

  @override
  String get s4sApiKeyCopied => 'Key copied';

  @override
  String get s4sApiKeyDismiss => 'Done';

  @override
  String get s4sApiKeyTooMany => 'Too many keys created. Try again later.';

  @override
  String get s4sApiKeyNeedsWrite =>
      'Creating or revoking a key needs a sign-in with read & write access.';

  @override
  String get s4sSchedule => 'Schedule';

  @override
  String get s4sScheduleTitle => 'Sync schedule';

  @override
  String get s4sScheduleDefault => 'Default';

  @override
  String s4sScheduleEveryMinutes(int count) {
    return 'Every $count min';
  }

  @override
  String s4sScheduleEveryHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count hours',
      one: 'Every hour',
    );
    return '$_temp0';
  }

  @override
  String s4sScheduleNext(String time) {
    return 'Next sync $time';
  }

  @override
  String get s4sScheduleLoadFailed => 'Couldn\'t load the sync schedule.';

  @override
  String get s4sScheduleSaved => 'Sync schedule saved';

  @override
  String get s4sAiTitle => 'AI';

  @override
  String get s4sAiLoadFailed => 'Couldn\'t load AI settings.';

  @override
  String get s4sAiClassifierSection => 'Classifier';

  @override
  String get s4sAiClassifierSwitch => 'Categorize with the classifier';

  @override
  String get s4sAiClassifierSwitchSub =>
      'Categorizes uncategorized transactions after each sync, before any AI provider.';

  @override
  String get s4sAiRunNow => 'Run now';

  @override
  String get s4sAiRunNowTitle => 'Run the classifier now?';

  @override
  String get s4sAiRunNowBody =>
      'It categorizes your uncategorized transactions. This may take a few moments.';

  @override
  String get s4sAiRun => 'Run';

  @override
  String get s4sAiClearLocks => 'Clear category locks';

  @override
  String get s4sAiClearLocksTitle => 'Clear the classifier\'s locks?';

  @override
  String get s4sAiClearLocksBody =>
      'Unlocks the categories the classifier locked and the merchants the matcher locked, so rules and AI can change them again. The categories and merchants stay.';

  @override
  String get s4sAiClearLocksConfirm => 'Clear locks';

  @override
  String get s4sAiQueued => 'Queued';

  @override
  String get s4sAiClassifierSettings => 'Classifier settings';

  @override
  String get s4sAiRuleMissing =>
      'The Category classifier rule was deleted, so there\'s nothing to turn on.';

  @override
  String get s4sAiRuleAddAgain => 'Add the classifier rule again';

  @override
  String get s4sAiRuleAdded => 'Classifier rule added';

  @override
  String get s4sAiPromptsSection => 'Prompts';

  @override
  String get s4sAiPromptCustom => 'Custom';

  @override
  String get s4sAiPromptDefault => 'Default';

  @override
  String get s4sAiPromptChatSystem => 'Chat system prompt';

  @override
  String get s4sAiPromptCategorize => 'Categorizer';

  @override
  String get s4sAiPromptDetectMerchants => 'Merchant detector';

  @override
  String get s4sAiPromptInsightDigIn => 'Insight dig-in message';

  @override
  String s4sAiPromptCount(String count, String max) {
    return '$count / $max';
  }

  @override
  String get s4sAiPromptTooLong => 'This prompt is too long.';

  @override
  String get s4sAiPromptReset => 'Reset to default';

  @override
  String get s4sAiPromptResetTitle => 'Reset to the default prompt?';

  @override
  String get s4sAiPromptResetBody =>
      'This discards your custom prompt and restores the built-in instructions.';

  @override
  String get s4sAiPromptReset2 => 'Reset';

  @override
  String s4sAiPromptFormatRisk(String key) {
    return 'This prompt no longer includes the “$key” JSON example. Requests still ask for that shape, so it usually works, but a prompt that asks for another output format will break it.';
  }

  @override
  String get s4sAiPromptSaved => 'Prompt saved';

  @override
  String get s4sAiUsageSection => 'Usage · last 30 days';

  @override
  String get s4sAiUsageCost => 'Total cost';

  @override
  String get s4sAiUsageRequests => 'Requests';

  @override
  String get s4sAiUsageByModel => 'By model';

  @override
  String s4sAiUsageModelRequests(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count requests',
      one: '$count request',
    );
    return '$_temp0';
  }

  @override
  String get s4sAiUsageNone => 'No AI requests in the last 30 days.';

  @override
  String get s4sAiUsageLoadFailed => 'Couldn\'t load usage.';

  @override
  String get s4sClsTitle => 'Classifier settings';

  @override
  String get s4sClsTraining => 'Training';

  @override
  String get s4sClsWords => 'Words';

  @override
  String get s4sClsAmount => 'Amount';

  @override
  String get s4sClsAccountMerchant => 'Account and merchant';

  @override
  String get s4sClsMatcher => 'Merchant matcher';

  @override
  String get s4sClsScoring => 'Scoring';

  @override
  String get s4sClsClassifier => 'Classifier';

  @override
  String get s4sClsOther => 'Other';

  @override
  String get s4sClsSkipSelfLabels =>
      'Don\'t learn from its own unconfirmed guesses';

  @override
  String get s4sClsSelfLabelGraceDays =>
      'Count a guess as accepted after (days)';

  @override
  String get s4sClsExcludeTransfers => 'Exclude transfers';

  @override
  String get s4sClsMaxTraining => 'Training transactions';

  @override
  String get s4sClsIncludeNotes => 'Include notes';

  @override
  String get s4sClsWordSplit => 'Words are made of';

  @override
  String get s4sClsWordSplitAscii => 'a–z, 0–9';

  @override
  String get s4sClsWordSplitUnicode => 'Any script';

  @override
  String get s4sClsWordSplitSymbols => 'With symbols';

  @override
  String get s4sClsDropNumbers => 'Exclude numbers';

  @override
  String get s4sClsKeepSingleChars => 'Include one-character words';

  @override
  String get s4sClsDropCodes => 'Exclude reference codes';

  @override
  String get s4sClsSpreadFilter => 'Exclude words every category uses alike';

  @override
  String get s4sClsSpreadMargin => 'Spread margin';

  @override
  String get s4sClsBigrams => 'Include word pairs';

  @override
  String get s4sClsMerchantNameWords => 'Include the merchant\'s name as words';

  @override
  String get s4sClsAmountField => 'Include the amount';

  @override
  String get s4sClsAmountByDirection => 'Include money in or out';

  @override
  String get s4sClsAccountField => 'Include the account';

  @override
  String get s4sClsMerchantField => 'Include the merchant';

  @override
  String get s4sClsLockSimilarMerchants =>
      'Lock the merchants the matcher sets';

  @override
  String get s4sClsSimilarThreshold => 'Similarity';

  @override
  String get s4sClsSimilarMinNeighbours => 'Merchants agreeing';

  @override
  String get s4sClsSimilarCommonShare => 'Cutoff';

  @override
  String get s4sClsSimilarSkipSelf =>
      'Don\'t copy from its own unconfirmed merchants';

  @override
  String get s4sClsSimilarSelfGraceDays =>
      'Count a merchant as accepted after (days)';

  @override
  String get s4sClsComplement => 'Use complement naive Bayes';

  @override
  String get s4sClsSmoothing => 'Smoothing';

  @override
  String get s4sClsPrior => 'Include how often each category is used';

  @override
  String get s4sClsBinary => 'Exclude repeated words';

  @override
  String get s4sClsSeparateFields => 'Score the merchant and account apart';

  @override
  String get s4sClsThreshold => 'Threshold';

  @override
  String get s4sClsLockResults => 'Lock the categories the classifier sets';

  @override
  String s4sClsRange(String min, String max) {
    return '$min–$max';
  }

  @override
  String get s4sClsDecrease => 'Decrease';

  @override
  String get s4sClsIncrease => 'Increase';

  @override
  String get s4cAddConnection => 'Add connection';

  @override
  String get s4cPlaidUs => 'Most US banks';

  @override
  String get s4cPlaidEu => 'Most EU banks';

  @override
  String get s4cPasteSetupToken => 'Paste a setup token';

  @override
  String get s4cApiKeySubtitle => 'API key';

  @override
  String get s4cNoneAvailable => 'Ask an admin to add connections';

  @override
  String get s4cLoadAvailableFailed => 'Couldn\'t load the providers.';

  @override
  String get s4cConnectedSyncing => 'Connected · syncing';

  @override
  String get s4cConnectError =>
      'Couldn\'t finish connecting. Try again, or open Connections on the web.';

  @override
  String get s4cOpenOnWeb => 'Open on web';

  @override
  String get s4cTooManyAttempts => 'Too many attempts. Try again in a minute.';

  @override
  String s4cReconnectBanner(String name) {
    return '$name needs you to sign in again';
  }

  @override
  String get s4cReconnect => 'Reconnect';

  @override
  String get s4cConnect => 'Connect';

  @override
  String get s4cSetupToken => 'Setup token';

  @override
  String get s4cApiKey => 'API key';

  @override
  String get s4cApiSecret => 'API secret';

  @override
  String get s4cToken => 'Token';

  @override
  String get s4cQueryId => 'Query ID';

  @override
  String get s4cBaseUrl => 'Base URL';

  @override
  String get s4cName => 'Name';

  @override
  String get s4cOptional => 'Optional';

  @override
  String get s4cRequired => 'Required';

  @override
  String get s4cMore => 'More';

  @override
  String get s4cSyncFrom => 'Sync history from';

  @override
  String s4cSimplefinHelp(String site) {
    return 'Get a setup token at $site.';
  }

  @override
  String get s4cErrorBlankToken => 'Paste your setup token first.';

  @override
  String get s4cErrorInvalidToken =>
      'That setup token isn\'t valid. Copy it again from SimpleFIN.';

  @override
  String get s4cErrorTokenCompromised =>
      'That setup token was already used or has expired. Get a new one from SimpleFIN.';

  @override
  String get s4cErrorCreateFailed =>
      'SimpleFIN couldn\'t set up the connection. Try again.';

  @override
  String get s4cErrorUnexpected =>
      'Something went wrong while connecting. Try again.';

  @override
  String get s4cSetupTitle => 'Set up accounts';

  @override
  String s4cWaiting(String provider) {
    return 'Waiting for $provider… (first sync)';
  }

  @override
  String get s4cStillSyncing =>
      'Still syncing. You can finish setup later from Connections.';

  @override
  String get s4cImport => 'Import';

  @override
  String get s4cLater => 'Later';

  @override
  String s4cImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Imported $count accounts · syncing',
      one: 'Imported 1 account · syncing',
    );
    return '$_temp0';
  }

  @override
  String get s4cLinkExisting => 'Link to an existing account instead?';

  @override
  String get s4cChooseAccount => 'Choose an account';

  @override
  String get s4cAccountType => 'Account type';

  @override
  String s4cImportAccount(String name) {
    return 'Import $name';
  }

  @override
  String get s4cPendingLoadFailed => 'Couldn\'t load the accounts.';

  @override
  String get s4cFinishSetup => 'Finish setup';

  @override
  String get s4cErrorInvalidType =>
      'One of the account types isn\'t allowed. Pick another type.';

  @override
  String get s4cErrorInvalidSubtype =>
      'One of the subtypes isn\'t allowed. Pick another.';

  @override
  String get s4cErrorUnknownAccount =>
      'An account is no longer waiting for setup. Close and try again.';

  @override
  String get s4cErrorLinkNotSupported =>
      'Linking to an existing account happens on the web.';

  @override
  String get s4cErrorInvalidDate => 'Pick a start date no later than today.';

  @override
  String get s4cErrorSetupFailed =>
      'The accounts couldn\'t be created. Try again.';

  @override
  String get accountTypeDepository => 'Bank Account';

  @override
  String get accountTypeCreditCard => 'Credit Card';

  @override
  String get accountTypeInvestment => 'Investment';

  @override
  String get accountTypeLoan => 'Loan';

  @override
  String get accountTypeProperty => 'Property';

  @override
  String get accountTypeVehicle => 'Vehicle';

  @override
  String get accountTypeCrypto => 'Crypto';

  @override
  String get accountTypeOtherAsset => 'Other Asset';

  @override
  String get accountTypeOtherLiability => 'Other Liability';

  @override
  String get syncStatusPending => 'Pending';

  @override
  String get syncStatusPendingSemantics => 'Transaction pending sync';

  @override
  String get syncStatusDeleting => 'Deleting';

  @override
  String get syncStatusDeletingSemantics => 'Transaction pending deletion';

  @override
  String get syncStatusFailed => 'Failed';

  @override
  String get syncStatusFailedSemantics => 'Sync failed';
}
