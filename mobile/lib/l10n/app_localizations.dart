import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_sv.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr'),
    Locale('sv')
  ];

  /// Application title shown in the OS task switcher.
  ///
  /// In en, this message translates to:
  /// **'Sure Finances'**
  String get appTitle;

  /// Generic cancel action label.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// Generic save/confirm action label.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get commonSave;

  /// Generic retry action label.
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get commonTryAgain;

  /// Generic delete action label.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get commonDelete;

  /// Label for the 'All' filter chip (currency filter, category filter, etc.).
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get commonAll;

  /// Generic close/dismiss action label.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// Generic undo action label.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get commonUndo;

  /// Suggested chat prompt on the empty assistant screen.
  ///
  /// In en, this message translates to:
  /// **'What is my current net worth?'**
  String get chatSuggestionNetWorth;

  /// Suggested chat prompt on the empty assistant screen.
  ///
  /// In en, this message translates to:
  /// **'How has my spending changed this month?'**
  String get chatSuggestionSpending;

  /// Suggested chat prompt on the empty assistant screen.
  ///
  /// In en, this message translates to:
  /// **'How can I improve my savings rate?'**
  String get chatSuggestionSavings;

  /// Suggested chat prompt on the empty assistant screen.
  ///
  /// In en, this message translates to:
  /// **'What are my biggest expenses lately?'**
  String get chatSuggestionExpenses;

  /// Label for the email text field on the login screen.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get loginEmailLabel;

  /// Validation error when email field is empty.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get loginEmailRequired;

  /// Validation error when email format is invalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email'**
  String get loginEmailInvalid;

  /// Label for the password field on the login screen.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get loginPasswordLabel;

  /// Validation error when password field is empty.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get loginPasswordRequired;

  /// Primary sign-in button label.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get loginSignIn;

  /// Google SSO button label.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google'**
  String get loginSignInWithGoogle;

  /// Label for the MFA code input field.
  ///
  /// In en, this message translates to:
  /// **'Authentication Code'**
  String get loginMfaLabel;

  /// Label for the API key input field.
  ///
  /// In en, this message translates to:
  /// **'API Key'**
  String get loginApiKeyLabel;

  /// Bottom navigation label for the Home (dashboard) tab.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// Bottom navigation label for the Intro tab.
  ///
  /// In en, this message translates to:
  /// **'Intro'**
  String get navIntro;

  /// Bottom navigation label for the AI assistant tab.
  ///
  /// In en, this message translates to:
  /// **'Assistant'**
  String get navAssistant;

  /// Snackbar message when a sync attempt fails.
  ///
  /// In en, this message translates to:
  /// **'Sync failed'**
  String get dashboardSyncError;

  /// Snackbar message when a sync attempt fails with retry instruction.
  ///
  /// In en, this message translates to:
  /// **'Sync failed. Please try again.'**
  String get dashboardSyncFailed;

  /// Snackbar message while accounts are being refreshed after a transaction.
  ///
  /// In en, this message translates to:
  /// **'Refreshing accounts…'**
  String get dashboardRefreshing;

  /// Snackbar message shown after accounts refresh completes.
  ///
  /// In en, this message translates to:
  /// **'Accounts updated'**
  String get dashboardAccountsUpdated;

  /// Snackbar message while sync is in progress.
  ///
  /// In en, this message translates to:
  /// **'Syncing data from server…'**
  String get dashboardSyncing;

  /// Label shown in the sync status indicator after a successful sync.
  ///
  /// In en, this message translates to:
  /// **'Synced'**
  String get dashboardSynced;

  /// Error state message when accounts fail to load.
  ///
  /// In en, this message translates to:
  /// **'Failed to load accounts'**
  String get dashboardErrorLoadingAccounts;

  /// Empty state message when no accounts exist.
  ///
  /// In en, this message translates to:
  /// **'No accounts yet'**
  String get dashboardNoAccounts;

  /// Title for the chat list screen / app bar.
  ///
  /// In en, this message translates to:
  /// **'Chats'**
  String get chatListTitle;

  /// FAB tooltip for creating a new chat.
  ///
  /// In en, this message translates to:
  /// **'New chat'**
  String get chatListNewChat;

  /// Empty-state heading on the chat list screen.
  ///
  /// In en, this message translates to:
  /// **'No chats yet'**
  String get chatListEmpty;

  /// Empty-state subtitle on the chat list screen.
  ///
  /// In en, this message translates to:
  /// **'Start a conversation with your AI assistant'**
  String get chatListEmptySubtitle;

  /// Title for the delete-chat confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Delete Chat'**
  String get chatListDeleteTitle;

  /// Placeholder title for a new conversation before it is saved.
  ///
  /// In en, this message translates to:
  /// **'New Conversation'**
  String get chatConversationNewTitle;

  /// Hint text inside the chat message input field.
  ///
  /// In en, this message translates to:
  /// **'Ask anything about your finances…'**
  String get chatConversationMessageHint;

  /// Greeting shown in a new conversation when the user's first name is known.
  ///
  /// In en, this message translates to:
  /// **'Hi {firstName}, how can I help?'**
  String chatConversationGreetingWithName(String firstName);

  /// Greeting shown in a new conversation when the user's first name is not available.
  ///
  /// In en, this message translates to:
  /// **'Hi there, how can I help?'**
  String get chatConversationGreetingNoName;

  /// App bar title for the new-transaction form.
  ///
  /// In en, this message translates to:
  /// **'New Transaction'**
  String get transactionFormNewTitle;

  /// Label for the transaction type segmented control.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get transactionFormTypeLabel;

  /// Segment label for an expense transaction.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get transactionFormTypeExpense;

  /// Segment label for an income transaction.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get transactionFormTypeIncome;

  /// Label for the amount input field.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get transactionFormAmountLabel;

  /// Label for the date picker field.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get transactionFormDateLabel;

  /// Label for the transaction name/payee field.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get transactionFormNameLabel;

  /// Label for the category picker field.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get transactionFormCategoryLabel;

  /// Label for the name field in the edit form.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get transactionEditNameLabel;

  /// Validation error when name is empty in edit form.
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get transactionEditNameRequired;

  /// Label for the category field in the edit form.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get transactionEditCategoryLabel;

  /// Label for the merchant field in the edit form.
  ///
  /// In en, this message translates to:
  /// **'Merchant'**
  String get transactionEditMerchantLabel;

  /// Label for the tags field in the edit form.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get transactionEditTagsLabel;

  /// Title for the single-transaction delete confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Delete Transaction'**
  String get transactionsListDeleteTitle;

  /// Body of the delete confirmation dialog for a named transaction.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{name}\"?'**
  String transactionsListDeleteSingleContent(String name);

  /// Title for the multi-transaction delete confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Delete Transactions'**
  String get transactionsListDeleteMultiTitle;

  /// Body of the multi-transaction delete confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete the selected transactions?'**
  String get transactionsListDeleteMultiContent;

  /// Snackbar message when the API returns an auth failure.
  ///
  /// In en, this message translates to:
  /// **'Authentication failed: Please log in again'**
  String get transactionsListAuthFailed;

  /// Empty-state heading when an account has no transactions.
  ///
  /// In en, this message translates to:
  /// **'No transactions yet'**
  String get transactionsListNoTransactionsYet;

  /// Empty-state subtitle prompting the user to add their first transaction.
  ///
  /// In en, this message translates to:
  /// **'Tap + to add your first transaction'**
  String get transactionsListEmptyAddFirst;

  /// Empty state shown when category filter returns no transactions.
  ///
  /// In en, this message translates to:
  /// **'No transactions match this category'**
  String get transactionsListNoCategoryMatch;

  /// Button label on the transactions error state.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get transactionsListRetry;

  /// Snackbar after a single transaction is deleted.
  ///
  /// In en, this message translates to:
  /// **'Transaction deleted'**
  String get transactionsListDeletedSuccess;

  /// Snackbar when deleting a single transaction fails.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete transaction'**
  String get transactionsListSingleDeleteFailed;

  /// Snackbar message after multiple transactions are deleted.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Deleted {count} transaction} other{Deleted {count} transactions}}'**
  String transactionsListDeletedMulti(int count);

  /// Snackbar when multi-delete fails.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete transactions'**
  String get transactionsListDeleteFailed;

  /// Snackbar when delete fails due to missing token.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete: No access token'**
  String get transactionsListDeleteNoToken;

  /// Title for the undo-transaction dialog.
  ///
  /// In en, this message translates to:
  /// **'Undo Transaction'**
  String get transactionsListUndoTitle;

  /// Confirmation question for removing a pending transaction.
  ///
  /// In en, this message translates to:
  /// **'Remove this pending transaction?'**
  String get transactionsListUndoRemovePending;

  /// Confirmation question for restoring a transaction.
  ///
  /// In en, this message translates to:
  /// **'Restore this transaction?'**
  String get transactionsListUndoRestoreConfirm;

  /// Snackbar after a pending transaction is removed.
  ///
  /// In en, this message translates to:
  /// **'Pending transaction removed'**
  String get transactionsListUndoPendingRemoved;

  /// Snackbar after a transaction is restored.
  ///
  /// In en, this message translates to:
  /// **'Transaction restored'**
  String get transactionsListUndoRestored;

  /// Snackbar when undoing a transaction fails.
  ///
  /// In en, this message translates to:
  /// **'Failed to undo transaction'**
  String get transactionsListUndoFailed;

  /// Settings section header for display/appearance options.
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get settingsSectionDisplay;

  /// Settings section header for security options.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get settingsSectionSecurity;

  /// Label for the theme picker setting.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsThemeLabel;

  /// Theme option: light mode.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get settingsThemeLight;

  /// Theme option: dark mode.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get settingsThemeDark;

  /// Label for the toggle that masks monetary amounts across the app.
  ///
  /// In en, this message translates to:
  /// **'Hide amounts'**
  String get settingsPrivacyHideAmountsLabel;

  /// Title for the update-available dialog.
  ///
  /// In en, this message translates to:
  /// **'Update Available'**
  String get settingsUpdateAvailableTitle;

  /// Body text for the update-available dialog.
  ///
  /// In en, this message translates to:
  /// **'Version {version} is available. Update now?'**
  String settingsUpdateAvailableContent(String version);

  /// Fallback used in the update-available dialog when the store version number is unknown (e.g. 'Version a newer version is available').
  ///
  /// In en, this message translates to:
  /// **'a newer version'**
  String get settingsUpdateNewerVersionFallback;

  /// Confirm button in the update-available dialog.
  ///
  /// In en, this message translates to:
  /// **'Update Now'**
  String get settingsUpdateNow;

  /// Snackbar when no update is available.
  ///
  /// In en, this message translates to:
  /// **'You\'re on the latest version.'**
  String get settingsNoUpdateAvailable;

  /// Snackbar when the update check fails.
  ///
  /// In en, this message translates to:
  /// **'Could not check for updates.'**
  String get settingsUpdateError;

  /// Title for the clear-all-data confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Clear All Data'**
  String get settingsClearDataTitle;

  /// Body text for the clear-all-data dialog.
  ///
  /// In en, this message translates to:
  /// **'This will remove all locally cached data. Your data on the server will not be affected.'**
  String get settingsClearDataContent;

  /// Confirm button in the clear-data dialog.
  ///
  /// In en, this message translates to:
  /// **'Clear Data'**
  String get settingsClearData;

  /// Title for the delete-account confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get settingsDeleteAccountTitle;

  /// Confirm button in the delete-account dialog.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get settingsDeleteAccount;

  /// Title for the sign-out confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get settingsSignOutTitle;

  /// Body text for the sign-out dialog.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to sign out?'**
  String get settingsSignOutContent;

  /// Confirm button in the sign-out dialog and settings list tile label.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get settingsSignOut;

  /// App bar title for the SSO onboarding screen.
  ///
  /// In en, this message translates to:
  /// **'Link Your Account'**
  String get ssoOnboardingTitle;

  /// Tab label for linking an existing Sure account via SSO.
  ///
  /// In en, this message translates to:
  /// **'Link existing'**
  String get ssoOnboardingTabLink;

  /// Tab label for creating a new Sure account via SSO.
  ///
  /// In en, this message translates to:
  /// **'Create new'**
  String get ssoOnboardingTabCreate;

  /// Label for the first-name field on the SSO onboarding screen.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get ssoOnboardingFirstNameLabel;

  /// Label for the last-name field on the SSO onboarding screen.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get ssoOnboardingLastNameLabel;

  /// Button label to link an existing account.
  ///
  /// In en, this message translates to:
  /// **'Link Account'**
  String get ssoOnboardingLinkButton;

  /// Button label to create a new account.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get ssoOnboardingCreateButton;

  /// Tab and submit button label when the user has a pending household invitation to accept.
  ///
  /// In en, this message translates to:
  /// **'Accept Invitation'**
  String get ssoOnboardingAcceptInvitation;

  /// App bar title for the account calendar screen.
  ///
  /// In en, this message translates to:
  /// **'Account Calendar'**
  String get calendarTitle;

  /// Section header for the account-type selector on the calendar screen.
  ///
  /// In en, this message translates to:
  /// **'Account Type'**
  String get calendarAccountTypeSection;

  /// Segment label for asset-type accounts on the calendar.
  ///
  /// In en, this message translates to:
  /// **'Assets'**
  String get calendarSegmentAssets;

  /// Segment label for liability-type accounts on the calendar.
  ///
  /// In en, this message translates to:
  /// **'Liabilities'**
  String get calendarSegmentLiabilities;

  /// Placeholder shown in the account dropdown when none is selected.
  ///
  /// In en, this message translates to:
  /// **'Select Account'**
  String get calendarSelectAccount;

  /// Label for the monthly-change metric on the calendar screen.
  ///
  /// In en, this message translates to:
  /// **'Monthly Change'**
  String get calendarMonthlyChange;

  /// Empty-state message when no transactions exist for the selected day.
  ///
  /// In en, this message translates to:
  /// **'No transactions on this day'**
  String get calendarNoTransactions;

  /// Menu item title for Account Calendar in the More screen.
  ///
  /// In en, this message translates to:
  /// **'Account Calendar'**
  String get moreCalendar;

  /// Subtitle for the Account Calendar menu item in the More screen.
  ///
  /// In en, this message translates to:
  /// **'View monthly balance changes by account'**
  String get moreCalendarSubtitle;

  /// Menu item title for Recent Transactions in the More screen.
  ///
  /// In en, this message translates to:
  /// **'Recent Transactions'**
  String get moreRecentTransactions;

  /// Subtitle for the Recent Transactions menu item.
  ///
  /// In en, this message translates to:
  /// **'View recent transactions across all accounts'**
  String get moreRecentTransactionsSubtitle;

  /// Heading shown on the biometric lock screen.
  ///
  /// In en, this message translates to:
  /// **'App Locked'**
  String get biometricTitle;

  /// Subtitle shown on the biometric lock screen.
  ///
  /// In en, this message translates to:
  /// **'Authenticate to continue'**
  String get biometricSubtitle;

  /// Button label when biometric prompt is ready.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get biometricUnlock;

  /// Button label while the biometric prompt is in progress.
  ///
  /// In en, this message translates to:
  /// **'Authenticating…'**
  String get biometricAuthenticating;

  /// Button to log out from the biometric lock screen.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get biometricLogOut;

  /// Headline on the backend configuration screen.
  ///
  /// In en, this message translates to:
  /// **'Configuration'**
  String get backendConfigTitle;

  /// Subtitle below the headline on the backend configuration screen.
  ///
  /// In en, this message translates to:
  /// **'Update your Sure server URL'**
  String get backendConfigSubtitle;

  /// Label for the example URLs info box on the config screen.
  ///
  /// In en, this message translates to:
  /// **'Example URLs'**
  String get backendConfigExampleUrlsLabel;

  /// Label for the server URL field on the config screen.
  ///
  /// In en, this message translates to:
  /// **'Sure server URL'**
  String get backendConfigUrlLabel;

  /// Hint text for the server URL field.
  ///
  /// In en, this message translates to:
  /// **'https://app.sure.am'**
  String get backendConfigUrlHint;

  /// Label for the custom proxy headers section on the config screen.
  ///
  /// In en, this message translates to:
  /// **'Custom proxy headers'**
  String get backendConfigProxyHeadersLabel;

  /// Subtitle for the proxy headers expansion tile when no headers are configured.
  ///
  /// In en, this message translates to:
  /// **'Optional headers for a reverse proxy or auth gateway'**
  String get backendConfigProxyHeadersSubtitle;

  /// Subtitle for the proxy headers expansion tile when headers are configured.
  ///
  /// In en, this message translates to:
  /// **'{count} configured'**
  String backendConfigProxyHeadersCount(int count);

  /// Label on the test-connection button while the test is in progress.
  ///
  /// In en, this message translates to:
  /// **'Testing…'**
  String get backendConfigTesting;

  /// Button label to test the server connection.
  ///
  /// In en, this message translates to:
  /// **'Test Connection'**
  String get backendConfigTestButton;

  /// Button label to proceed after saving configuration.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get backendConfigContinueButton;

  /// Helper text below the config form.
  ///
  /// In en, this message translates to:
  /// **'You can change this later in the settings.'**
  String get backendConfigChangeHint;

  /// App bar title for the recent transactions screen.
  ///
  /// In en, this message translates to:
  /// **'Recent Transactions'**
  String get recentTransactionsTitle;

  /// Empty-state message on the recent transactions screen.
  ///
  /// In en, this message translates to:
  /// **'No Transactions'**
  String get recentTransactionsEmpty;

  /// Tooltip for the display-limit popup menu on the recent transactions screen.
  ///
  /// In en, this message translates to:
  /// **'Display Limit'**
  String get recentTransactionsDisplayLimit;

  /// Menu item label to show N recent transactions.
  ///
  /// In en, this message translates to:
  /// **'Show {count}'**
  String recentTransactionsShowN(int count);

  /// Empty-state subtitle prompting the user to pull to refresh.
  ///
  /// In en, this message translates to:
  /// **'Pull to refresh'**
  String get recentTransactionsPullToRefresh;

  /// App bar title for the log viewer screen.
  ///
  /// In en, this message translates to:
  /// **'Debug Logs'**
  String get logViewerTitle;

  /// Log level filter chip: show all log entries.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get logViewerFilterAll;

  /// Log level filter chip: show info entries only.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get logViewerFilterInfo;

  /// Log level filter chip: show warning entries only.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get logViewerFilterWarning;

  /// Log level filter chip: show error entries only.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get logViewerFilterError;

  /// Log level filter chip: show debug entries only.
  ///
  /// In en, this message translates to:
  /// **'Debug'**
  String get logViewerFilterDebug;

  /// Tooltip for the auto-scroll toggle button when auto-scroll is off.
  ///
  /// In en, this message translates to:
  /// **'Enable auto-scroll'**
  String get logViewerAutoScrollEnable;

  /// Tooltip for the auto-scroll toggle button when auto-scroll is on.
  ///
  /// In en, this message translates to:
  /// **'Disable auto-scroll'**
  String get logViewerAutoScrollDisable;

  /// Tooltip for the copy-logs action button.
  ///
  /// In en, this message translates to:
  /// **'Copy logs'**
  String get logViewerCopyLogs;

  /// Tooltip for the clear-logs action button.
  ///
  /// In en, this message translates to:
  /// **'Clear logs'**
  String get logViewerClearLogs;

  /// Snackbar message after logs are copied to the clipboard.
  ///
  /// In en, this message translates to:
  /// **'Logs copied to clipboard'**
  String get logViewerLogsCopied;

  /// Empty-state message shown when there are no log entries to display.
  ///
  /// In en, this message translates to:
  /// **'No logs yet'**
  String get logViewerEmpty;

  /// Connectivity banner message showing how many transactions are queued for sync.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} transaction pending sync} other{{count} transactions pending sync}}'**
  String connectivityPendingSync(int count);

  /// Button label in the connectivity banner to trigger an immediate sync.
  ///
  /// In en, this message translates to:
  /// **'Sync Now'**
  String get connectivitySyncNow;

  /// Button label to add a new custom proxy header.
  ///
  /// In en, this message translates to:
  /// **'Add header'**
  String get proxyHeadersAddHeader;

  /// Label for the header-name input field.
  ///
  /// In en, this message translates to:
  /// **'Header name'**
  String get proxyHeadersNameLabel;

  /// Hint text for the header-name input (example header name).
  ///
  /// In en, this message translates to:
  /// **'X-Auth-Token'**
  String get proxyHeadersNameHint;

  /// Label for the header-value input field.
  ///
  /// In en, this message translates to:
  /// **'Header value'**
  String get proxyHeadersValueLabel;

  /// Tooltip for the remove-header icon button.
  ///
  /// In en, this message translates to:
  /// **'Remove header'**
  String get proxyHeadersRemove;

  /// Fallback label when a holding has no name.
  ///
  /// In en, this message translates to:
  /// **'Holding'**
  String get accountDetailHoldingFallback;

  /// Label for the cash position chip in the account detail header.
  ///
  /// In en, this message translates to:
  /// **'Cash {amount}'**
  String accountDetailCashChip(String amount);

  /// Snackbar shown on the biometric lock screen when authentication fails.
  ///
  /// In en, this message translates to:
  /// **'Authentication failed. Tap Unlock to try again.'**
  String get biometricLockFailedRetry;

  /// Reason shown in the system biometric prompt when enabling app lock from settings.
  ///
  /// In en, this message translates to:
  /// **'Verify biometric to enable app lock'**
  String get settingsBiometricVerifyReason;

  /// Snackbar shown when biometric verification fails while enabling app lock.
  ///
  /// In en, this message translates to:
  /// **'Biometric authentication failed.'**
  String get settingsBiometricFailed;

  /// Snackbar shown when the app store update link cannot be opened.
  ///
  /// In en, this message translates to:
  /// **'Unable to open store link'**
  String get settingsUpdateOpenStoreError;

  /// Snackbar shown when clearing local data fails.
  ///
  /// In en, this message translates to:
  /// **'Failed to clear local data.'**
  String get settingsClearDataFailed;

  /// Snackbar shown after local data is cleared, prompting the user to pull to refresh.
  ///
  /// In en, this message translates to:
  /// **'Local data cleared successfully. Pull to refresh to sync from server.'**
  String get settingsClearDataSuccessDetailed;

  /// Snackbar shown when the contact/Discord link cannot be opened.
  ///
  /// In en, this message translates to:
  /// **'Unable to open link'**
  String get settingsContactOpenLinkError;

  /// Body text for the reset-account confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Resetting your account will delete all your accounts, categories, merchants, tags, and other data, but keep your user account intact.\n\nThis action cannot be undone. Are you sure?'**
  String get settingsResetAccountContent;

  /// Title and confirm button label for the reset-account action.
  ///
  /// In en, this message translates to:
  /// **'Reset Account'**
  String get settingsResetAccount;

  /// Snackbar shown after an account reset is initiated.
  ///
  /// In en, this message translates to:
  /// **'Account reset has been initiated. This may take a moment.'**
  String get settingsResetAccountInitiated;

  /// Snackbar shown when resetting the account fails.
  ///
  /// In en, this message translates to:
  /// **'Failed to reset account'**
  String get settingsResetAccountFailed;

  /// Body text for the delete-account confirmation dialog on the settings screen.
  ///
  /// In en, this message translates to:
  /// **'Deleting your account will permanently remove all your data and cannot be undone.\n\nAre you sure you want to delete your account?'**
  String get settingsDeleteAccountConfirmContent;

  /// Snackbar shown when deleting the account fails.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete account'**
  String get settingsDeleteAccountFailed;

  /// Explanatory note shown in the custom proxy headers dialog.
  ///
  /// In en, this message translates to:
  /// **'Headers are sent by the app with API requests. External browser SSO pages may not receive them.'**
  String get settingsProxyHeadersNote;

  /// Snackbar shown after custom proxy headers are saved.
  ///
  /// In en, this message translates to:
  /// **'Custom proxy headers saved'**
  String get settingsProxyHeadersSaved;

  /// Snackbar shown when saving custom proxy headers fails.
  ///
  /// In en, this message translates to:
  /// **'Failed to save custom proxy headers.'**
  String get settingsProxyHeadersSaveFailed;

  /// Title for the contact-us list tile on the settings screen.
  ///
  /// In en, this message translates to:
  /// **'Contact us'**
  String get settingsContactUs;

  /// Title for the custom proxy headers list tile on the settings screen.
  ///
  /// In en, this message translates to:
  /// **'Custom proxy headers'**
  String get settingsProxyHeadersTileTitle;

  /// Subtitle for the custom proxy headers list tile when headers are configured.
  ///
  /// In en, this message translates to:
  /// **'{count} configured'**
  String settingsProxyHeadersTileSubtitleCount(int count);

  /// Subtitle for the clear-local-data list tile.
  ///
  /// In en, this message translates to:
  /// **'Remove all cached transactions and accounts'**
  String get settingsClearDataTileSubtitle;

  /// Subtitle for the reset-account list tile in the danger zone.
  ///
  /// In en, this message translates to:
  /// **'Delete all accounts, categories, merchants, and tags but keep your user account'**
  String get settingsResetAccountTileSubtitle;

  /// Subtitle for the delete-account list tile in the danger zone.
  ///
  /// In en, this message translates to:
  /// **'Permanently remove all your data. This cannot be undone.'**
  String get settingsDeleteAccountTileSubtitle;

  /// Fallback display name when the user has no name set.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get settingsUserFallback;

  /// Body text for the multi-chat delete confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Delete {count} chat? This cannot be undone.} other{Delete {count} chats? This cannot be undone.}}'**
  String chatListDeleteMultiContent(int count);

  /// Snackbar shown after multiple chats are deleted.
  ///
  /// In en, this message translates to:
  /// **'Chats deleted'**
  String get chatListDeletedSuccess;

  /// Snackbar shown when deleting multiple chats fails.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete chats'**
  String get chatListDeleteFailed;

  /// Banner on the chat list screen when some pages of chats failed to load.
  ///
  /// In en, this message translates to:
  /// **'Some chats may be missing. The list didn\'t finish loading.'**
  String get chatListIncomplete;

  /// Error-state heading on the chat list screen.
  ///
  /// In en, this message translates to:
  /// **'Failed to load chats'**
  String get chatListError;

  /// Relative time label for very recent chats.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get chatListJustNow;

  /// Body text for the single-chat delete confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{title}\"?'**
  String chatListDeleteSingleContent(String title);

  /// Snackbar shown when the sign-up page cannot be opened.
  ///
  /// In en, this message translates to:
  /// **'Unable to open sign up page'**
  String get loginSignUpOpenError;

  /// Title for the API key login dialog on the login screen.
  ///
  /// In en, this message translates to:
  /// **'API Key Login'**
  String get loginApiKeyDialogTitle;

  /// Body text for the API key login dialog.
  ///
  /// In en, this message translates to:
  /// **'Enter your API key to sign in.'**
  String get loginApiKeyDialogBody;

  /// Fallback error shown when an API key login fails.
  ///
  /// In en, this message translates to:
  /// **'Invalid API key'**
  String get loginApiKeyInvalid;

  /// Sign-in button label in the API key login dialog.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get loginApiKeySignIn;

  /// Leading text before the Sign Up link on the login screen.
  ///
  /// In en, this message translates to:
  /// **'Demo account or '**
  String get loginDemoOrSignUpPrefix;

  /// Tappable Sign Up link text on the login screen.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get loginSignUpLink;

  /// Trailing punctuation after the Sign Up link on the login screen.
  ///
  /// In en, this message translates to:
  /// **'!'**
  String get loginSignUpSuffix;

  /// Info banner shown when MFA is required during login.
  ///
  /// In en, this message translates to:
  /// **'Two-factor authentication is enabled. Enter your code.'**
  String get loginMfaInfo;

  /// Validation error when the MFA code field is empty.
  ///
  /// In en, this message translates to:
  /// **'Please enter your authentication code'**
  String get loginMfaCodeRequired;

  /// Divider label between primary and alternate sign-in options.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get loginOrDivider;

  /// Heading above the displayed server URL on the login screen.
  ///
  /// In en, this message translates to:
  /// **'Sure server URL:'**
  String get loginServerUrlHeading;

  /// Button label to open the API key login dialog.
  ///
  /// In en, this message translates to:
  /// **'API-Key Login'**
  String get loginApiKeyLoginButton;

  /// Tooltip for the backend settings button on the login screen.
  ///
  /// In en, this message translates to:
  /// **'Backend Settings'**
  String get loginBackendSettingsTooltip;

  /// Snackbar shown when the session expires while editing a transaction.
  ///
  /// In en, this message translates to:
  /// **'Session expired. Please login again.'**
  String get transactionEditSessionExpired;

  /// Snackbar shown after a transaction is updated successfully.
  ///
  /// In en, this message translates to:
  /// **'Transaction updated'**
  String get transactionEditUpdated;

  /// Fallback snackbar shown when updating a transaction fails.
  ///
  /// In en, this message translates to:
  /// **'Failed to update transaction'**
  String get transactionEditUpdateFailed;

  /// Validation error when the transaction name exceeds the maximum length.
  ///
  /// In en, this message translates to:
  /// **'Name must be {max} characters or fewer'**
  String transactionEditNameMaxLength(int max);

  /// Validation error when the transaction name contains control characters.
  ///
  /// In en, this message translates to:
  /// **'Name contains unsupported characters'**
  String get transactionEditNameInvalidChars;

  /// Validation error when the notes exceed the maximum length.
  ///
  /// In en, this message translates to:
  /// **'Notes must be {max} characters or fewer'**
  String transactionEditNotesMaxLength(int max);

  /// Validation error when the notes contain control characters.
  ///
  /// In en, this message translates to:
  /// **'Notes contain unsupported characters'**
  String get transactionEditNotesInvalidChars;

  /// Dropdown option representing no selected category in the edit form.
  ///
  /// In en, this message translates to:
  /// **'No category'**
  String get transactionEditNoCategory;

  /// Fallback dropdown label for the currently selected category when its name is unknown.
  ///
  /// In en, this message translates to:
  /// **'Current category'**
  String get transactionEditCurrentCategory;

  /// Dropdown option representing no selected merchant in the edit form.
  ///
  /// In en, this message translates to:
  /// **'No merchant'**
  String get transactionEditNoMerchant;

  /// Fallback dropdown label for the currently selected merchant when its name is unknown.
  ///
  /// In en, this message translates to:
  /// **'Current merchant'**
  String get transactionEditCurrentMerchant;

  /// Fallback label for a selected tag whose name is unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown tag'**
  String get transactionEditUnknownTag;

  /// Notice shown when a transaction cannot be edited because it is not yet synced.
  ///
  /// In en, this message translates to:
  /// **'Only synced transactions can be edited from mobile.'**
  String get transactionEditSyncedOnly;

  /// Snackbar shown when the session expires while creating a transaction.
  ///
  /// In en, this message translates to:
  /// **'Session expired. Please login again.'**
  String get transactionFormSessionExpired;

  /// Validation error when the amount field is empty in the create form.
  ///
  /// In en, this message translates to:
  /// **'Please enter an amount'**
  String get transactionFormAmountRequiredPrompt;

  /// Validation error when the amount is not a valid number.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid number'**
  String get transactionFormAmountInvalidNumber;

  /// Validation error when the amount is zero or negative.
  ///
  /// In en, this message translates to:
  /// **'Amount must be greater than 0'**
  String get transactionFormAmountTooSmall;

  /// Snackbar shown after a transaction is created while online.
  ///
  /// In en, this message translates to:
  /// **'Transaction created successfully'**
  String get transactionFormCreateSuccessOnline;

  /// Snackbar shown after a transaction is saved while offline.
  ///
  /// In en, this message translates to:
  /// **'Transaction saved (will sync when online)'**
  String get transactionFormCreateSuccessOffline;

  /// Snackbar shown when creating a transaction fails.
  ///
  /// In en, this message translates to:
  /// **'Failed to create transaction'**
  String get transactionFormCreateFailed;

  /// Snackbar shown when an unexpected error occurs while creating a transaction.
  ///
  /// In en, this message translates to:
  /// **'Error: {error}'**
  String transactionFormGenericError(String error);

  /// Toggle label to hide the optional transaction fields.
  ///
  /// In en, this message translates to:
  /// **'Less'**
  String get transactionFormLess;

  /// Toggle label to show the optional transaction fields.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get transactionFormMore;

  /// Helper text for the date field in the create form.
  ///
  /// In en, this message translates to:
  /// **'Optional (default: today)'**
  String get transactionFormDateHelper;

  /// Helper text for the name field in the create form.
  ///
  /// In en, this message translates to:
  /// **'Optional (default: SureApp)'**
  String get transactionFormNameHelper;

  /// Placeholder shown while categories are loading in the create form.
  ///
  /// In en, this message translates to:
  /// **'Loading categories…'**
  String get transactionFormCategoryLoading;

  /// Helper text for the category dropdown in the create form.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get transactionFormCategoryHelper;

  /// Dropdown option representing no selected category in the create form.
  ///
  /// In en, this message translates to:
  /// **'No category'**
  String get transactionFormNoCategory;

  /// Submit button label on the create-transaction form.
  ///
  /// In en, this message translates to:
  /// **'Create Transaction'**
  String get transactionFormCreateButton;

  /// Helper text under the amount field indicating it is required.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get transactionFormAmountHelper;

  /// Body text for the clear-logs confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to clear all logs?'**
  String get logViewerClearConfirm;

  /// Confirm button label in the clear-logs dialog.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get logViewerClear;

  /// Title for the edit-chat-title dialog.
  ///
  /// In en, this message translates to:
  /// **'Edit Title'**
  String get chatConversationEditTitle;

  /// Label for the chat title input field in the edit dialog.
  ///
  /// In en, this message translates to:
  /// **'Chat Title'**
  String get chatConversationTitleLabel;

  /// Tooltip for the refresh button in the chat conversation screen.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get chatConversationRefreshTooltip;

  /// Error-state heading when a chat fails to load.
  ///
  /// In en, this message translates to:
  /// **'Failed to load chat'**
  String get chatConversationLoadError;

  /// Title for the dialog prompting the user to enable AI chat.
  ///
  /// In en, this message translates to:
  /// **'Turn on AI Chat?'**
  String get navEnableAiChatTitle;

  /// Body text for the enable-AI-chat dialog.
  ///
  /// In en, this message translates to:
  /// **'AI Chat is currently disabled in your account settings. Would you like to turn it on now?'**
  String get navEnableAiChatContent;

  /// Dismiss button in the enable-AI-chat dialog.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get navEnableAiChatNotNow;

  /// Confirm button in the enable-AI-chat dialog.
  ///
  /// In en, this message translates to:
  /// **'Turn on AI'**
  String get navEnableAiChatConfirm;

  /// Snackbar shown when enabling AI chat fails.
  ///
  /// In en, this message translates to:
  /// **'Unable to enable AI right now.'**
  String get navEnableAiChatFailed;

  /// Snackbar shown when trying to sync without being signed in.
  ///
  /// In en, this message translates to:
  /// **'Please sign in to sync transactions'**
  String get connectivitySignInToSync;

  /// Snackbar shown after transactions sync successfully.
  ///
  /// In en, this message translates to:
  /// **'Transactions synced successfully'**
  String get connectivitySyncSuccess;

  /// Snackbar shown when a manual sync fails.
  ///
  /// In en, this message translates to:
  /// **'Failed to sync transactions. Please try again.'**
  String get connectivitySyncFailed;

  /// Snackbar shown when authentication fails during a manual sync.
  ///
  /// In en, this message translates to:
  /// **'Unable to authenticate. Please try again.'**
  String get connectivityAuthFailed;

  /// Header text on the SSO onboarding screen showing the signed-in Google email.
  ///
  /// In en, this message translates to:
  /// **'Signed in as {email}'**
  String ssoOnboardingSignedInAs(String email);

  /// Header text on the SSO onboarding screen when the Google email is unknown.
  ///
  /// In en, this message translates to:
  /// **'Google account verified'**
  String get ssoOnboardingGoogleVerified;

  /// Explanatory note on the link-existing form prompting the user to enter their credentials.
  ///
  /// In en, this message translates to:
  /// **'Enter your existing account credentials to link with Google Sign-In.'**
  String get ssoOnboardingLinkCredentialsNote;

  /// Explanatory note on the create form when the user has a pending household invitation.
  ///
  /// In en, this message translates to:
  /// **'You have a pending invitation. Accept it to join an existing household.'**
  String get ssoOnboardingPendingInvitationNote;

  /// Explanatory note on the create form when creating a brand-new account via Google.
  ///
  /// In en, this message translates to:
  /// **'Create a new account using your Google identity.'**
  String get ssoOnboardingCreateIdentityNote;

  /// Validation error when the first-name field is empty on the SSO onboarding screen.
  ///
  /// In en, this message translates to:
  /// **'First name is required'**
  String get ssoOnboardingFirstNameRequired;

  /// Validation error when the last-name field is empty on the SSO onboarding screen.
  ///
  /// In en, this message translates to:
  /// **'Last name is required'**
  String get ssoOnboardingLastNameRequired;

  /// Error shown when the connection test times out.
  ///
  /// In en, this message translates to:
  /// **'Connection timeout. Please check the URL and try again.'**
  String get backendConfigTimeout;

  /// Message shown when the connection test succeeds.
  ///
  /// In en, this message translates to:
  /// **'Connection successful!'**
  String get backendConfigSuccess;

  /// Error shown when the server returns a non-success status during the connection test.
  ///
  /// In en, this message translates to:
  /// **'Server responded with status {code}. Please check if this is a Sure backend server.'**
  String backendConfigServerError(int code);

  /// Error shown when the connection test fails with an exception.
  ///
  /// In en, this message translates to:
  /// **'Connection failed: {error}'**
  String backendConfigConnectionFailed(String error);

  /// Error shown when saving the backend URL fails.
  ///
  /// In en, this message translates to:
  /// **'Failed to save URL: {error}'**
  String backendConfigSaveFailed(String error);

  /// Validation error when the backend URL field is empty.
  ///
  /// In en, this message translates to:
  /// **'Please enter a backend URL'**
  String get backendConfigUrlRequired;

  /// Validation error when the backend URL is missing an http(s) scheme.
  ///
  /// In en, this message translates to:
  /// **'URL must start with http:// or https://'**
  String get backendConfigUrlScheme;

  /// Validation error when the backend URL is malformed.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid URL'**
  String get backendConfigUrlInvalid;

  /// Helper text below the custom proxy headers section on the backend config screen.
  ///
  /// In en, this message translates to:
  /// **'Headers are sent by the app with API requests. External browser SSO pages may not receive them.'**
  String get backendConfigHeadersHelp;

  /// Fallback label when a transaction's account cannot be resolved.
  ///
  /// In en, this message translates to:
  /// **'Unknown Account'**
  String get recentTransactionsUnknownAccount;

  /// Error message shown when account detail and balances both fail to load.
  ///
  /// In en, this message translates to:
  /// **'Account details are temporarily unavailable'**
  String get accountDetailUnavailable;

  /// Relative time label for a chat updated some minutes ago.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m ago'**
  String chatListMinutesAgo(int minutes);

  /// Relative time label for a chat updated some hours ago.
  ///
  /// In en, this message translates to:
  /// **'{hours}h ago'**
  String chatListHoursAgo(int hours);

  /// Relative time label for a chat updated some days ago.
  ///
  /// In en, this message translates to:
  /// **'{days}d ago'**
  String chatListDaysAgo(int days);

  /// Fallback snackbar shown when creating a new conversation from the first message fails.
  ///
  /// In en, this message translates to:
  /// **'Failed to start conversation. Please try again.'**
  String get chatConversationStartFailed;

  /// App bar title of the Budgets screen.
  ///
  /// In en, this message translates to:
  /// **'Budgets'**
  String get budgetsTitle;

  /// Tooltip for the button that shows the previous month's budget.
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get budgetsPreviousMonth;

  /// Tooltip for the button that shows the next month's budget.
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get budgetsNextMonth;

  /// Label for the month's actual income in the budget summary.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get budgetsIncome;

  /// Unspent amount carried over from the previous month into this category.
  ///
  /// In en, this message translates to:
  /// **'+{amount} rolled over'**
  String budgetsRolledOver(String amount);

  /// Shown for a subcategory without its own limit that draws from its parent category's budget.
  ///
  /// In en, this message translates to:
  /// **'Shared budget'**
  String get budgetsSharedBudget;

  /// Heading of the per-category budget list.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get budgetsCategoriesTitle;

  /// Filter showing only categories that are over budget, with how many there are.
  ///
  /// In en, this message translates to:
  /// **'Over budget ({count})'**
  String budgetsFilterOverBudget(int count);

  /// Label for one of several budgets that exist for the same month (household, personal or shared).
  ///
  /// In en, this message translates to:
  /// **'Budget {number}'**
  String budgetsBudgetNumber(int number);

  /// Title shown when the server has no budget for the selected month.
  ///
  /// In en, this message translates to:
  /// **'No budget for {month}'**
  String budgetsNoBudgetTitle(String month);

  /// Shown when a budget exists for the month but has no amounts set.
  ///
  /// In en, this message translates to:
  /// **'No spending limits are set for this month yet. Set them up in Sure on the web.'**
  String get budgetsNotSetUpMessage;

  /// Shown when no category line has a budget or spending.
  ///
  /// In en, this message translates to:
  /// **'No budgeted categories or spending this month.'**
  String get budgetsNoCategories;

  /// Title shown when the budget cannot be loaded without a connection.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline'**
  String get budgetsOfflineTitle;

  /// Shown when offline and the selected month has not been loaded yet.
  ///
  /// In en, this message translates to:
  /// **'Connect to the internet to load this month\'s budget.'**
  String get budgetsOfflineMessage;

  /// Banner shown when offline and the budget shown was loaded earlier in the session.
  ///
  /// In en, this message translates to:
  /// **'Offline. Showing the figures loaded earlier.'**
  String get budgetsOfflineCached;

  /// Banner shown when refreshing a budget fails but the month loaded earlier is still on screen.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t refresh. Showing the figures loaded earlier.'**
  String get budgetsRefreshFailed;

  /// Title shown when loading budgets fails.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load budgets'**
  String get budgetsLoadFailed;

  /// Shown when the budgets request is rejected as unauthorized.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired. Please sign in again.'**
  String get budgetsSessionExpired;

  /// Empty state of a budget category's transaction list.
  ///
  /// In en, this message translates to:
  /// **'No transactions in this category for {month}.'**
  String budgetCategoryTransactionsEmpty(String month);

  /// Button that loads the next page of a budget category's transactions.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get budgetCategoryTransactionsLoadMore;

  /// Shown when a budget category's transactions fail to load.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load transactions'**
  String get budgetCategoryTransactionsLoadFailed;

  /// App bar title of the Cash Flow report screen.
  ///
  /// In en, this message translates to:
  /// **'Cash Flow'**
  String get cashFlowTitle;

  /// Period chip: the current month (web MTD), or the whole current custom month when the family has a custom month start day.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get cashFlowPeriodCurrentMonth;

  /// Period chip: the previous month (web LM), following the family's custom month start day when set.
  ///
  /// In en, this message translates to:
  /// **'Last month'**
  String get cashFlowPeriodLastMonth;

  /// Period chip: last 30 days (web 30D).
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get cashFlowPeriodLast30Days;

  /// Period chip: last 90 days (web 90D).
  ///
  /// In en, this message translates to:
  /// **'Last 90 days'**
  String get cashFlowPeriodLast90Days;

  /// Period chip: current year to date (web YTD).
  ///
  /// In en, this message translates to:
  /// **'Year to date'**
  String get cashFlowPeriodCurrentYear;

  /// Period chip: last 365 days (web 365D).
  ///
  /// In en, this message translates to:
  /// **'Last 365 days'**
  String get cashFlowPeriodLast365Days;

  /// Summary label and segment label for income.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get cashFlowIncome;

  /// Summary label and segment label for expenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get cashFlowExpenses;

  /// Summary label for income minus expenses.
  ///
  /// In en, this message translates to:
  /// **'Net savings'**
  String get cashFlowNetSavings;

  /// Savings rate shown under net savings, e.g. '18.2% savings rate'.
  ///
  /// In en, this message translates to:
  /// **'{rate} savings rate'**
  String cashFlowSavingsRate(String rate);

  /// Section header for the expense category chart and list.
  ///
  /// In en, this message translates to:
  /// **'Expenses by category'**
  String get cashFlowExpensesByCategory;

  /// Section header for the income category chart and list.
  ///
  /// In en, this message translates to:
  /// **'Income by category'**
  String get cashFlowIncomeByCategory;

  /// Category row subtitle with its share of total expenses.
  ///
  /// In en, this message translates to:
  /// **'{percent} of expenses'**
  String cashFlowShareOfExpenses(String percent);

  /// Category row subtitle with its share of total income.
  ///
  /// In en, this message translates to:
  /// **'{percent} of income'**
  String cashFlowShareOfIncome(String percent);

  /// Empty state title when the period has no categorized cash flow.
  ///
  /// In en, this message translates to:
  /// **'No income or expenses in this period'**
  String get cashFlowEmpty;

  /// Empty state subtitle on the Cash Flow screen.
  ///
  /// In en, this message translates to:
  /// **'Try another period or pull to refresh.'**
  String get cashFlowEmptySubtitle;

  /// Shown in the category section when the expense side is empty.
  ///
  /// In en, this message translates to:
  /// **'No expenses in this period'**
  String get cashFlowNoExpenses;

  /// Shown in the category section when the income side is empty.
  ///
  /// In en, this message translates to:
  /// **'No income in this period'**
  String get cashFlowNoIncome;

  /// Error state title when the cash flow request fails.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load cash flow'**
  String get cashFlowLoadFailed;

  /// Error state message when the device is offline and no report is loaded.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline. Cash flow is calculated by your Sure server, so it needs a connection.'**
  String get cashFlowOffline;

  /// Badge shown when the displayed report could not be refreshed.
  ///
  /// In en, this message translates to:
  /// **'Outdated'**
  String get cashFlowOutdated;

  /// Empty state of the category transactions screen.
  ///
  /// In en, this message translates to:
  /// **'No transactions in this period'**
  String get cashFlowTransactionsEmpty;

  /// Error state of the category transactions screen.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load transactions'**
  String get cashFlowTransactionsLoadFailed;

  /// Balance chart range chip: last 7 days.
  ///
  /// In en, this message translates to:
  /// **'1W'**
  String get accountRangeWeek;

  /// Balance chart range chip: last 30 days.
  ///
  /// In en, this message translates to:
  /// **'1M'**
  String get accountRangeMonth;

  /// Balance chart range chip: last 90 days.
  ///
  /// In en, this message translates to:
  /// **'3M'**
  String get accountRangeQuarter;

  /// Balance chart range chip: last 365 days.
  ///
  /// In en, this message translates to:
  /// **'1Y'**
  String get accountRangeYear;

  /// Balance chart range chip: full history.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get accountRangeAll;

  /// Shown in place of the balance chart when the selected range has fewer than two balances.
  ///
  /// In en, this message translates to:
  /// **'No balance history for this period'**
  String get accountChartNoHistory;

  /// Investment account section: current positions.
  ///
  /// In en, this message translates to:
  /// **'Holdings'**
  String get accountTabHoldings;

  /// Investment account section: trades and other investment activity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get accountTabActivity;

  /// Investment account section: cash transactions.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get accountTabTransactions;

  /// Empty state of the holdings list.
  ///
  /// In en, this message translates to:
  /// **'No holdings synced yet'**
  String get holdingsEmpty;

  /// Error state of the holdings list.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load holdings'**
  String get holdingsLoadFailed;

  /// Shown instead of gain/loss when the provider sent no cost basis for a holding.
  ///
  /// In en, this message translates to:
  /// **'No cost basis'**
  String get holdingNoCostBasis;

  /// Empty state of the investment activity list.
  ///
  /// In en, this message translates to:
  /// **'No investment activity yet'**
  String get tradesEmpty;

  /// Error state of the investment activity list.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load activity'**
  String get tradesLoadFailed;

  /// Trade row label for a purchase when the server sent no activity label.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get tradeBuy;

  /// Trade row label for a sale when the server sent no activity label.
  ///
  /// In en, this message translates to:
  /// **'Sell'**
  String get tradeSell;

  /// How many investment accounts the dashboard investments card covers.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 account} other{{count} accounts}}'**
  String portfolioAccountCount(int count);

  /// Total unrealized gain or loss across holdings with a cost basis, e.g. 'Unrealized +$9,880.00 (+13.3%)'.
  ///
  /// In en, this message translates to:
  /// **'Unrealized {amount} ({percent})'**
  String portfolioUnrealizedGain(String amount, String percent);

  /// Section heading for the portfolio allocation bar.
  ///
  /// In en, this message translates to:
  /// **'Allocation'**
  String get portfolioAllocation;

  /// Allocation slice grouping every position after the largest few.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get portfolioAllocationOther;

  /// Allocation slice for uninvested cash in the investment accounts.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get portfolioAllocationCash;

  /// Error state of the portfolio screen.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your investments'**
  String get portfolioLoadFailed;

  /// Trade row subtitle: quantity traded at a price.
  ///
  /// In en, this message translates to:
  /// **'{quantity} @ {price}'**
  String tradeQuantityAtPrice(String quantity, String price);

  /// Bottom navigation label for the Activity (transactions) tab.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get shellNavActivity;

  /// Bottom navigation label for the Plan tab (budget, recurring, goals, bills).
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get shellNavPlan;

  /// Bottom navigation label for the Invest (portfolio) tab.
  ///
  /// In en, this message translates to:
  /// **'Invest'**
  String get shellNavInvest;

  /// Title of the settings screen and tooltip of the header button that opens it.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get shellSettingsTitle;

  /// Settings section for connections, imports, categories, tags, merchants, rules and exports.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get shellSectionData;

  /// Settings section for calendar, cash flow and recent transactions.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get shellSectionTools;

  /// Settings section for this app's own settings (theme, privacy, sign out).
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get shellSectionApp;

  /// Settings row: bank sync providers and connections (opens the web).
  ///
  /// In en, this message translates to:
  /// **'Connections'**
  String get shellConnections;

  /// Settings row: import data from a file (opens the web).
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get shellImport;

  /// Settings row: manage categories (opens the web).
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get shellCategories;

  /// Settings row: manage tags (opens the web).
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get shellTags;

  /// Settings row: manage merchants (opens the web).
  ///
  /// In en, this message translates to:
  /// **'Merchants'**
  String get shellMerchants;

  /// Settings row: manage transaction rules (opens the web).
  ///
  /// In en, this message translates to:
  /// **'Rules'**
  String get shellRules;

  /// Settings row: export your data (opens the web).
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get shellExport;

  /// Settings row: the user's profile (opens the web).
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get shellProfile;

  /// Settings row: account preferences such as currency and locale (opens the web).
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get shellPreferences;

  /// Settings row label showing the Sure server URL the app talks to.
  ///
  /// In en, this message translates to:
  /// **'Server'**
  String get shellServer;

  /// Accessibility label of the globe icon on rows that open a web page in the app.
  ///
  /// In en, this message translates to:
  /// **'Opens on the web'**
  String get shellOpensOnWeb;

  /// Plan tab segment: monthly budget.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get shellPlanBudget;

  /// Plan tab segment: recurring transactions.
  ///
  /// In en, this message translates to:
  /// **'Recurring'**
  String get shellPlanRecurring;

  /// Plan tab segment: savings goals.
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get shellPlanGoals;

  /// Plan tab segment: upcoming bills.
  ///
  /// In en, this message translates to:
  /// **'Bills'**
  String get shellPlanBills;

  /// Placeholder title for a section that isn't in the app yet.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get shellComingSoon;

  /// Placeholder body for a section that isn't in the app yet.
  ///
  /// In en, this message translates to:
  /// **'This part of the app is on its way.'**
  String get shellComingSoonBody;

  /// Plan tab, Goals segment: explains goals aren't in the app yet.
  ///
  /// In en, this message translates to:
  /// **'Goals live on the web for now. Open them here to track your progress.'**
  String get shellGoalsOnWeb;

  /// Plan tab, Bills segment: explains bills aren't in the app yet.
  ///
  /// In en, this message translates to:
  /// **'Bills live on the web for now. Open them here to see what\'s coming up.'**
  String get shellBillsOnWeb;

  /// Button and tooltip that open the current feature in the in-app web view.
  ///
  /// In en, this message translates to:
  /// **'Open on the web'**
  String get shellOpenOnWeb;

  /// Invest tab error state when accounts failed to load.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your accounts'**
  String get shellInvestLoadFailed;

  /// Web view toolbar button: go back one page.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get shellWebBack;

  /// Web view toolbar button: go forward one page.
  ///
  /// In en, this message translates to:
  /// **'Forward'**
  String get shellWebForward;

  /// Web view toolbar button on iOS: open the current page in Safari.
  ///
  /// In en, this message translates to:
  /// **'Open in Safari'**
  String get shellWebOpenInSafari;

  /// Web view toolbar button on other platforms: open the current page in the browser.
  ///
  /// In en, this message translates to:
  /// **'Open in browser'**
  String get shellWebOpenInBrowser;

  /// Web view error state title.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this page'**
  String get shellWebLoadFailed;

  /// Snackbar when a link can't be opened outside the app.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the link'**
  String get shellWebOpenFailed;

  /// Title of the Activity tab: every transaction across accounts.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get activity;

  /// Placeholder of the Activity search field. Searches names, notes and merchants.
  ///
  /// In en, this message translates to:
  /// **'Search transactions'**
  String get activitySearchHint;

  /// Tooltip of the button that empties the Activity search field.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get activityClearSearch;

  /// Heading of the date filter sheet on the Activity tab.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get activityFilterDate;

  /// Activity date filter: the current calendar month (the default).
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get activityDateThisMonth;

  /// Activity date filter: the previous calendar month.
  ///
  /// In en, this message translates to:
  /// **'Last month'**
  String get activityDateLastMonth;

  /// Activity date filter: today and the 89 days before it.
  ///
  /// In en, this message translates to:
  /// **'Last 90 days'**
  String get activityDateLast90Days;

  /// Activity date filter: the current calendar year.
  ///
  /// In en, this message translates to:
  /// **'This year'**
  String get activityDateThisYear;

  /// Activity date filter: no date limit.
  ///
  /// In en, this message translates to:
  /// **'All time'**
  String get activityDateAll;

  /// Activity date filter option that opens a date range picker.
  ///
  /// In en, this message translates to:
  /// **'Custom range…'**
  String get activityDateCustom;

  /// Activity filter chip and sheet title for categories.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get activityFilterCategory;

  /// Activity filter chip and sheet title for accounts.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get activityFilterAccount;

  /// Activity filter chip and sheet title for tags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get activityFilterTags;

  /// Activity filter chip and sheet title for income or expense.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get activityFilterType;

  /// Activity type filter option: both income and expenses.
  ///
  /// In en, this message translates to:
  /// **'All types'**
  String get activityTypeAll;

  /// Activity type filter option: money out only.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get activityTypeExpense;

  /// Activity type filter option: money in only.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get activityTypeIncome;

  /// Filter chip label with how many values are selected, e.g. 'Category · 2'.
  ///
  /// In en, this message translates to:
  /// **'{label} · {count}'**
  String activityFilterCount(String label, int count);

  /// Button that resets the Activity search and every filter.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get activityClearAll;

  /// Button in a filter sheet that deselects every value.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get activityFilterClear;

  /// Placeholder of the search field inside a long filter or category list.
  ///
  /// In en, this message translates to:
  /// **'Find'**
  String get activityFilterSearchHint;

  /// Shown in a filter or category sheet that has no values.
  ///
  /// In en, this message translates to:
  /// **'Nothing to choose from yet'**
  String get activityFilterNoOptions;

  /// Day header for transactions whose date could not be read.
  ///
  /// In en, this message translates to:
  /// **'No date'**
  String get activityUnknownDate;

  /// Activity empty state with the default view (this month, no filters).
  ///
  /// In en, this message translates to:
  /// **'No transactions this month'**
  String get activityEmpty;

  /// Button in the filtered empty state that resets the search and filters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get activityClearFilters;

  /// Error state of the Activity list.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load transactions'**
  String get activityLoadFailed;

  /// Tooltip of the Activity app bar button that starts a new transaction.
  ///
  /// In en, this message translates to:
  /// **'Add transaction'**
  String get activityAdd;

  /// Title of the sheet that picks the account for a new transaction.
  ///
  /// In en, this message translates to:
  /// **'Choose an account'**
  String get activityPickAccount;

  /// Shown when adding a transaction but there are no accounts.
  ///
  /// In en, this message translates to:
  /// **'Add an account first.'**
  String get activityNoAccounts;

  /// App bar title in Activity multi-select mode.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String activitySelectedCount(int count);

  /// Bottom bar action that sets one category on every selected transaction.
  ///
  /// In en, this message translates to:
  /// **'Categorize'**
  String get activityCategorize;

  /// Title of the sheet that picks the category for bulk categorize.
  ///
  /// In en, this message translates to:
  /// **'Choose a category'**
  String get activityPickCategory;

  /// Progress while bulk categorizing.
  ///
  /// In en, this message translates to:
  /// **'Categorizing {done} of {total}…'**
  String activityCategorizing(int done, int total);

  /// Result after every selected transaction was categorized.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Categorized 1 transaction} other{Categorized {count} transactions}}'**
  String activityCategorized(int count);

  /// Progress while deleting the selected transactions.
  ///
  /// In en, this message translates to:
  /// **'Deleting {done} of {total}…'**
  String activityDeleting(int done, int total);

  /// Result of a bulk categorize or delete where some items failed.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} done. {failed} failed and are still selected.'**
  String activityBulkPartial(int done, int total, int failed);

  /// Shown when no access token is available for an Activity action.
  ///
  /// In en, this message translates to:
  /// **'Your session expired. Sign in again.'**
  String get activitySessionExpired;

  /// Name of the Recurring segment of the Plan tab: bills, subscriptions and income that repeat.
  ///
  /// In en, this message translates to:
  /// **'Recurring'**
  String get recurring;

  /// Button that opens the form to add a recurring transaction.
  ///
  /// In en, this message translates to:
  /// **'Add recurring'**
  String get recurringAdd;

  /// Recurring list section: active items due by the end of this month, overdue included.
  ///
  /// In en, this message translates to:
  /// **'Upcoming this month'**
  String get recurringGroupUpcoming;

  /// Recurring list section: active items due after this month.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get recurringGroupLater;

  /// Recurring list section: items Sure detected that the user has not confirmed.
  ///
  /// In en, this message translates to:
  /// **'Suggested'**
  String get recurringGroupSuggested;

  /// Recurring list section: paused, inactive and ended items.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get recurringGroupInactive;

  /// Empty state title of the Recurring list.
  ///
  /// In en, this message translates to:
  /// **'No recurring transactions yet'**
  String get recurringEmptyTitle;

  /// Empty state body of the Recurring list.
  ///
  /// In en, this message translates to:
  /// **'Add bills, subscriptions and income that repeat to see what\'s coming up.'**
  String get recurringEmptyBody;

  /// Error state of the Recurring list.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load recurring transactions'**
  String get recurringLoadFailed;

  /// Button that reloads the Recurring list after an error.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get recurringRetry;

  /// Cadence of a weekly recurring item.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Weekly} other{Every {count} weeks}}'**
  String recurringEveryWeeks(int count);

  /// Cadence of a monthly recurring item.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Monthly} other{Every {count} months}}'**
  String recurringEveryMonths(int count);

  /// Cadence of a yearly recurring item.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Yearly} other{Every {count} years}}'**
  String recurringEveryYears(int count);

  /// Recurring item status.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get recurringStatusActive;

  /// Recurring item status.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get recurringStatusPaused;

  /// Recurring item status.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get recurringStatusInactive;

  /// Recurring item status: detected, not confirmed.
  ///
  /// In en, this message translates to:
  /// **'Suggested'**
  String get recurringStatusSuggested;

  /// Recurring item status.
  ///
  /// In en, this message translates to:
  /// **'Ended'**
  String get recurringStatusEnded;

  /// Marks a recurring item as money in; also the income option in the form.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get recurringIncome;

  /// Expense option in the recurring form.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get recurringExpense;

  /// Menu action that sets a recurring item inactive.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get recurringActionPause;

  /// Title of the confirm dialog for deleting a recurring item.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String recurringDeleteTitle(String name);

  /// Body of the confirm dialog for deleting a recurring item.
  ///
  /// In en, this message translates to:
  /// **'This removes the recurring item. Your past transactions stay as they are.'**
  String get recurringDeleteBody;

  /// Snackbar after deleting a recurring item.
  ///
  /// In en, this message translates to:
  /// **'Recurring item deleted'**
  String get recurringDeleted;

  /// Snackbar after pausing a recurring item.
  ///
  /// In en, this message translates to:
  /// **'{name} paused'**
  String recurringPausedMessage(String name);

  /// Snackbar after activating a recurring item.
  ///
  /// In en, this message translates to:
  /// **'{name} activated'**
  String recurringActivatedMessage(String name);

  /// Snackbar when pausing, activating or deleting a recurring item fails.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update. Please try again.'**
  String get recurringActionFailed;

  /// Title of the form that adds a recurring item.
  ///
  /// In en, this message translates to:
  /// **'New recurring'**
  String get recurringNewTitle;

  /// Title of the form that edits a recurring item.
  ///
  /// In en, this message translates to:
  /// **'Edit recurring'**
  String get recurringEditTitle;

  /// Recurring form field.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get recurringFieldName;

  /// Recurring form field.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get recurringFieldAmount;

  /// Recurring form field: 3-letter currency code.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get recurringFieldCurrency;

  /// Recurring form field: the account it is paid from or into.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get recurringFieldAccount;

  /// Account option meaning the recurring item is not tied to an account.
  ///
  /// In en, this message translates to:
  /// **'No account'**
  String get recurringNoAccount;

  /// Recurring form field.
  ///
  /// In en, this message translates to:
  /// **'Next expected date'**
  String get recurringFieldNextDate;

  /// Recurring form field: when it last happened.
  ///
  /// In en, this message translates to:
  /// **'Last occurrence'**
  String get recurringFieldLastDate;

  /// Recurring form switch: whether the item is expected.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get recurringFieldActive;

  /// Helper under the Active switch in the recurring form.
  ///
  /// In en, this message translates to:
  /// **'Inactive items aren\'t expected or counted in totals'**
  String get recurringFieldActiveHint;

  /// Recurring form switch: the bill is paid automatically.
  ///
  /// In en, this message translates to:
  /// **'Autopay'**
  String get recurringFieldAutopay;

  /// Recurring form field: web address where the bill is paid.
  ///
  /// In en, this message translates to:
  /// **'Payment link'**
  String get recurringFieldPaymentUrl;

  /// Recurring form field.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get recurringFieldNotes;

  /// Note in the add form: the app cannot set a cadence other than monthly.
  ///
  /// In en, this message translates to:
  /// **'New items repeat monthly on the day of the next expected date. Change the schedule on the web.'**
  String get recurringCadenceNote;

  /// Note in the edit form about fields the app cannot change.
  ///
  /// In en, this message translates to:
  /// **'Name, amount, currency, account and schedule can only be changed on the web.'**
  String get recurringLockedNote;

  /// Recurring form validation error.
  ///
  /// In en, this message translates to:
  /// **'Enter a name'**
  String get recurringErrorNameRequired;

  /// Recurring form validation error.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount greater than zero'**
  String get recurringErrorAmountInvalid;

  /// Recurring form validation error.
  ///
  /// In en, this message translates to:
  /// **'Use a 3-letter code, like USD'**
  String get recurringErrorCurrencyInvalid;

  /// Recurring form validation error.
  ///
  /// In en, this message translates to:
  /// **'Enter a link starting with http:// or https://'**
  String get recurringErrorUrlInvalid;

  /// Recurring form validation error on the last occurrence date.
  ///
  /// In en, this message translates to:
  /// **'Must be before the next expected date'**
  String get recurringErrorLastAfterNext;

  /// Error when saving a recurring item fails without a server message.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save. Please try again.'**
  String get recurringSaveFailed;

  /// Title of the Home insights card.
  ///
  /// In en, this message translates to:
  /// **'Insights'**
  String get insightsTitle;

  /// Button that acknowledges an insight so it stops showing.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get insightsDismiss;

  /// Label on a high-priority insight.
  ///
  /// In en, this message translates to:
  /// **'High priority'**
  String get insightsPriorityHigh;

  /// Snackbar when acknowledging an insight fails.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t dismiss the insight'**
  String get insightsDismissFailed;

  /// Title of the Home card comparing this period's spending with normal.
  ///
  /// In en, this message translates to:
  /// **'Spending vs normal'**
  String get spendingVsNormalTitle;

  /// Tooltip of the account screen's overflow menu button.
  ///
  /// In en, this message translates to:
  /// **'More actions'**
  String get accountActions;

  /// Menu item and screen title for setting an account's balance on a date.
  ///
  /// In en, this message translates to:
  /// **'Update balance'**
  String get accountActionsUpdateBalance;

  /// Menu item and screen title for recording a buy or sell.
  ///
  /// In en, this message translates to:
  /// **'Add trade'**
  String get accountActionsAddTrade;

  /// Title of the screen that edits an existing buy or sell.
  ///
  /// In en, this message translates to:
  /// **'Edit trade'**
  String get accountActionsEditTrade;

  /// Menu item and dialog title that starts a sync of all accounts.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get accountActionsSyncNow;

  /// Label of a date field in the balance and trade forms.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get accountActionsDate;

  /// Label of the balance field in the Update balance form.
  ///
  /// In en, this message translates to:
  /// **'New balance'**
  String get accountActionsNewBalance;

  /// The account's current balance shown above the Update balance form.
  ///
  /// In en, this message translates to:
  /// **'Current balance: {amount}'**
  String accountActionsCurrentBalance(String amount);

  /// Label of the optional note field in the Update balance form.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get accountActionsNote;

  /// Submit button of the balance and trade forms.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get accountActionsSave;

  /// Validation error for an empty required field.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get accountActionsRequired;

  /// Validation error when the new balance is empty.
  ///
  /// In en, this message translates to:
  /// **'Enter the new balance'**
  String get accountActionsBalanceRequired;

  /// Validation error when a number field has no digits.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid number'**
  String get accountActionsInvalidNumber;

  /// Validation error for a quantity or price of zero or less.
  ///
  /// In en, this message translates to:
  /// **'Must be greater than zero'**
  String get accountActionsMustBePositive;

  /// Validation error for a negative trade fee.
  ///
  /// In en, this message translates to:
  /// **'Fees can\'t be negative'**
  String get accountActionsFeeInvalid;

  /// Confirmation after the server accepted a new balance.
  ///
  /// In en, this message translates to:
  /// **'Balance updated'**
  String get accountActionsBalanceUpdated;

  /// Trade form segment for a purchase.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get accountActionsBuy;

  /// Trade form segment for a sale.
  ///
  /// In en, this message translates to:
  /// **'Sell'**
  String get accountActionsSell;

  /// Label of the ticker field in the trade form.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get accountActionsSecurity;

  /// Placeholder of the ticker field in the trade form.
  ///
  /// In en, this message translates to:
  /// **'Ticker, e.g. AAPL'**
  String get accountActionsSecurityHint;

  /// Validation error when the trade form's ticker is empty.
  ///
  /// In en, this message translates to:
  /// **'Enter a ticker'**
  String get accountActionsSecurityRequired;

  /// Helper under the read-only security field when editing a trade.
  ///
  /// In en, this message translates to:
  /// **'The security and fees can\'t be changed. Delete and re-add the trade instead.'**
  String get accountActionsEditTradeNote;

  /// Label of the share quantity field in the trade form.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get accountActionsQuantity;

  /// Label of the price field in the trade form.
  ///
  /// In en, this message translates to:
  /// **'Price per share'**
  String get accountActionsPrice;

  /// Label of the optional fee field in the trade form.
  ///
  /// In en, this message translates to:
  /// **'Fees (optional)'**
  String get accountActionsFee;

  /// Live total of a buy: quantity times price plus fees.
  ///
  /// In en, this message translates to:
  /// **'Total cost'**
  String get accountActionsTotalCost;

  /// Live total of a sell: quantity times price minus fees.
  ///
  /// In en, this message translates to:
  /// **'Total proceeds'**
  String get accountActionsTotalProceeds;

  /// Confirmation after a trade was created.
  ///
  /// In en, this message translates to:
  /// **'Trade added'**
  String get accountActionsTradeAdded;

  /// Confirmation after a trade was edited.
  ///
  /// In en, this message translates to:
  /// **'Trade updated'**
  String get accountActionsTradeUpdated;

  /// Confirmation after a trade was deleted.
  ///
  /// In en, this message translates to:
  /// **'Trade deleted'**
  String get accountActionsTradeDeleted;

  /// Button tooltip and dialog title for deleting a trade.
  ///
  /// In en, this message translates to:
  /// **'Delete trade'**
  String get accountActionsDeleteTrade;

  /// Confirmation text before deleting a trade.
  ///
  /// In en, this message translates to:
  /// **'Delete this trade? This can\'t be undone.'**
  String get accountActionsDeleteTradeConfirm;

  /// Sync dialog status before the server answered.
  ///
  /// In en, this message translates to:
  /// **'Starting sync...'**
  String get accountActionsSyncStarting;

  /// Sync dialog and status chip text while a sync runs.
  ///
  /// In en, this message translates to:
  /// **'Syncing...'**
  String get accountActionsSyncing;

  /// Time since Sync now started, e.g. '0:12 elapsed'.
  ///
  /// In en, this message translates to:
  /// **'{elapsed} elapsed'**
  String accountActionsSyncElapsed(String elapsed);

  /// Sync dialog and status chip text after a successful sync.
  ///
  /// In en, this message translates to:
  /// **'Sync complete'**
  String get accountActionsSyncComplete;

  /// Sync dialog and status chip text after a failed sync.
  ///
  /// In en, this message translates to:
  /// **'Sync failed'**
  String get accountActionsSyncFailed;

  /// Sync dialog text after a failed sync, with the server's reason.
  ///
  /// In en, this message translates to:
  /// **'Sync failed: {message}'**
  String accountActionsSyncFailedDetail(String message);

  /// Sync dialog text when the sync did not finish within two minutes.
  ///
  /// In en, this message translates to:
  /// **'Still syncing after 2 minutes. It will keep running in the background.'**
  String get accountActionsSyncTimeout;

  /// Closes the sync dialog while the sync keeps running.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get accountActionsHide;

  /// Closes the sync dialog after the sync finished.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get accountActionsClose;

  /// Status chip text when the family has never synced.
  ///
  /// In en, this message translates to:
  /// **'Not synced yet'**
  String get accountActionsNeverSynced;

  /// Status chip text for a sync that finished under a minute ago.
  ///
  /// In en, this message translates to:
  /// **'Synced just now'**
  String get accountActionsSyncedJustNow;

  /// Status chip text for a sync that finished minutes ago.
  ///
  /// In en, this message translates to:
  /// **'Synced {count}m ago'**
  String accountActionsSyncedMinutesAgo(int count);

  /// Status chip text for a sync that finished hours ago.
  ///
  /// In en, this message translates to:
  /// **'Synced {count}h ago'**
  String accountActionsSyncedHoursAgo(int count);

  /// Status chip text for a sync that finished days ago.
  ///
  /// In en, this message translates to:
  /// **'Synced {count}d ago'**
  String accountActionsSyncedDaysAgo(int count);

  /// Screen reader hint on the sync status chip.
  ///
  /// In en, this message translates to:
  /// **'Starts a sync of all accounts'**
  String get accountActionsSyncChipHint;

  /// Title of the transaction detail and edit screen.
  ///
  /// In en, this message translates to:
  /// **'Transaction'**
  String get txnDetail;

  /// Notice on the transaction screen while the device is offline.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline. Changes can be saved once you\'re back online.'**
  String get txnDetailOfflineNote;

  /// Shown under the amount field when the transaction is split.
  ///
  /// In en, this message translates to:
  /// **'Amount, date and type come from the split. Edit the split to change them.'**
  String get txnDetailSplitLockedFields;

  /// Title of the merchant picker sheet.
  ///
  /// In en, this message translates to:
  /// **'Choose merchant'**
  String get txnDetailChooseMerchant;

  /// Title of the tag picker sheet.
  ///
  /// In en, this message translates to:
  /// **'Choose tags'**
  String get txnDetailChooseTags;

  /// Placeholder of the search field in the picker sheets.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get txnDetailSearchHint;

  /// Picker row that creates a new category, merchant or tag with the searched name.
  ///
  /// In en, this message translates to:
  /// **'Create “{name}”'**
  String txnDetailCreateOption(String name);

  /// Error when creating a category, merchant or tag fails without a server message.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t create it. Please try again.'**
  String get txnDetailCreateFailed;

  /// Shown in a picker instead of the create row while offline.
  ///
  /// In en, this message translates to:
  /// **'Connect to the internet to create new items.'**
  String get txnDetailCreateOffline;

  /// Empty state of a picker sheet search.
  ///
  /// In en, this message translates to:
  /// **'No matches'**
  String get txnDetailPickerEmpty;

  /// Button that closes the multi-select tag picker.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get txnDetailDone;

  /// Button that opens the split editor for an unsplit transaction.
  ///
  /// In en, this message translates to:
  /// **'Split transaction'**
  String get txnDetailSplitAction;

  /// Shown when splitting is unavailable because the device is offline.
  ///
  /// In en, this message translates to:
  /// **'Splits need an internet connection.'**
  String get txnDetailSplitOffline;

  /// Error when the transaction's split could not be loaded.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the split details.'**
  String get txnDetailSplitLoadFailed;

  /// Title of the split editor screen.
  ///
  /// In en, this message translates to:
  /// **'Split transaction'**
  String get txnDetailSplitTitle;

  /// Split editor: the transaction's total that the parts must add up to.
  ///
  /// In en, this message translates to:
  /// **'Total {amount}'**
  String txnDetailSplitTotal(String amount);

  /// Split editor: how much of the total the parts don't cover yet.
  ///
  /// In en, this message translates to:
  /// **'Remaining: {amount}'**
  String txnDetailSplitRemaining(String amount);

  /// Split editor: the parts add up to more than the total.
  ///
  /// In en, this message translates to:
  /// **'Over by {amount}'**
  String txnDetailSplitOver(String amount);

  /// Split editor: the parts match the total exactly.
  ///
  /// In en, this message translates to:
  /// **'The parts add up to the total.'**
  String get txnDetailSplitBalanced;

  /// Split editor: explains the sign of part amounts.
  ///
  /// In en, this message translates to:
  /// **'Positive amounts go the same way as the total; use a negative amount for a part that goes the other way.'**
  String get txnDetailSplitSignHint;

  /// Split editor: heading of one part.
  ///
  /// In en, this message translates to:
  /// **'Part {number}'**
  String txnDetailSplitPartLabel(int number);

  /// Tooltip for the button that removes a part in the split editor.
  ///
  /// In en, this message translates to:
  /// **'Remove part'**
  String get txnDetailSplitRemoveRow;

  /// Label of a split part's name field; empty uses the transaction's name.
  ///
  /// In en, this message translates to:
  /// **'Name (optional)'**
  String get txnDetailSplitRowName;

  /// Validation error for a split part's amount.
  ///
  /// In en, this message translates to:
  /// **'Enter a nonzero amount with at most 4 decimals.'**
  String get txnDetailSplitInvalidAmount;

  /// Tooltip for the button that fills a part with what is left of the total.
  ///
  /// In en, this message translates to:
  /// **'Use remaining amount'**
  String get txnDetailSplitUseRemaining;

  /// Button that adds a part to the split.
  ///
  /// In en, this message translates to:
  /// **'Add part'**
  String get txnDetailSplitAddRow;

  /// Split editor: a split needs two or more parts.
  ///
  /// In en, this message translates to:
  /// **'Add at least two parts.'**
  String get txnDetailSplitNeedTwo;

  /// Button that saves the split.
  ///
  /// In en, this message translates to:
  /// **'Save split'**
  String get txnDetailSplitSave;

  /// Button that removes the split and restores the original transaction.
  ///
  /// In en, this message translates to:
  /// **'Remove split'**
  String get txnDetailSplitRemove;

  /// Title of the confirmation dialog for removing a split.
  ///
  /// In en, this message translates to:
  /// **'Remove split?'**
  String get txnDetailSplitRemoveConfirmTitle;

  /// Body of the confirmation dialog for removing a split.
  ///
  /// In en, this message translates to:
  /// **'The parts are deleted and the original transaction counts again.'**
  String get txnDetailSplitRemoveConfirmBody;

  /// Snackbar after the split was saved.
  ///
  /// In en, this message translates to:
  /// **'Split saved'**
  String get txnDetailSplitSaved;

  /// Snackbar after the split was removed.
  ///
  /// In en, this message translates to:
  /// **'Split removed'**
  String get txnDetailSplitRemoved;

  /// App bar title of the CSV import screen.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get dataInImportTitle;

  /// Header of the list of past imports.
  ///
  /// In en, this message translates to:
  /// **'Import history'**
  String get dataInHistoryHeader;

  /// Shown when the import history is empty.
  ///
  /// In en, this message translates to:
  /// **'No imports yet.'**
  String get dataInHistoryEmpty;

  /// Error when the import history fails to load.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load import history.'**
  String get dataInHistoryFailed;

  /// Button that retries loading.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get dataInRetry;

  /// Button that reloads an import's status.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get dataInRefresh;

  /// Number of rows in an import.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 row} other{{count} rows}}'**
  String dataInRowCount(int count);

  /// Number of invalid rows in an import.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 row has errors} other{{count} rows have errors}}'**
  String dataInInvalidRowCount(int count);

  /// Label before an import's status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get dataInStatusLabel;

  /// Label before an import's creation date.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get dataInCreatedLabel;

  /// Error in the import status sheet.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t refresh the status.'**
  String get dataInStatusLoadFailed;

  /// Import status pending.
  ///
  /// In en, this message translates to:
  /// **'Not started'**
  String get dataInStatusPending;

  /// Import status importing.
  ///
  /// In en, this message translates to:
  /// **'Importing…'**
  String get dataInStatusImporting;

  /// Import status complete.
  ///
  /// In en, this message translates to:
  /// **'Complete'**
  String get dataInStatusComplete;

  /// Import status failed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get dataInStatusFailed;

  /// Import status reverting.
  ///
  /// In en, this message translates to:
  /// **'Reverting…'**
  String get dataInStatusReverting;

  /// Import status revert_failed.
  ///
  /// In en, this message translates to:
  /// **'Revert failed'**
  String get dataInStatusRevertFailed;

  /// Import type TransactionImport.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get dataInTypeTransactions;

  /// Import type TradeImport.
  ///
  /// In en, this message translates to:
  /// **'Trades'**
  String get dataInTypeTrades;

  /// Import type AccountImport.
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get dataInTypeAccounts;

  /// Heading of the current import wizard step.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}: {title}'**
  String dataInStepOf(int step, int total, String title);

  /// Import wizard step 1 title.
  ///
  /// In en, this message translates to:
  /// **'Choose file'**
  String get dataInStepFile;

  /// Import wizard step 2 title.
  ///
  /// In en, this message translates to:
  /// **'Map columns'**
  String get dataInStepMap;

  /// Import wizard step 3 title.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get dataInStepPreview;

  /// Import wizard step 4 title.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get dataInStepPublish;

  /// Help text on the choose-file step.
  ///
  /// In en, this message translates to:
  /// **'Import transactions from a CSV file into one account. Files can be up to {size}.'**
  String dataInFileHelp(String size);

  /// Label of the account picker.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get dataInAccountLabel;

  /// Shown when the user has no accounts to import into.
  ///
  /// In en, this message translates to:
  /// **'Add an account first.'**
  String get dataInNoAccounts;

  /// Button that opens the file picker for a CSV.
  ///
  /// In en, this message translates to:
  /// **'Choose CSV file'**
  String get dataInChooseCsv;

  /// Button that opens the file picker for a statement.
  ///
  /// In en, this message translates to:
  /// **'Choose file'**
  String get dataInChooseFile;

  /// Button that replaces the picked file.
  ///
  /// In en, this message translates to:
  /// **'Change file'**
  String get dataInChooseAnother;

  /// Error when the picked file is not a CSV.
  ///
  /// In en, this message translates to:
  /// **'Choose a file that ends in .csv.'**
  String get dataInNotCsv;

  /// Error when the picked file has no content.
  ///
  /// In en, this message translates to:
  /// **'This file is empty.'**
  String get dataInFileEmpty;

  /// Error when the picked file is over the server's limit.
  ///
  /// In en, this message translates to:
  /// **'This file is too large. The limit is {size}.'**
  String dataInFileTooLarge(String size);

  /// Error when the picked file can't be read.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read the file.'**
  String get dataInReadFailed;

  /// Button that goes to the next wizard step.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get dataInContinue;

  /// Button that goes to the previous wizard step.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get dataInBack;

  /// What preflight found in the CSV.
  ///
  /// In en, this message translates to:
  /// **'Found {columns, plural, =1{1 column} other{{columns} columns}} and {rows, plural, =1{1 row} other{{rows} rows}}.'**
  String dataInDetected(int columns, int rows);

  /// Label of a required column picker.
  ///
  /// In en, this message translates to:
  /// **'{label} (required)'**
  String dataInRequiredLabel(String label);

  /// Column picker label.
  ///
  /// In en, this message translates to:
  /// **'Date column'**
  String get dataInColumnDate;

  /// Column picker label.
  ///
  /// In en, this message translates to:
  /// **'Amount column'**
  String get dataInColumnAmount;

  /// Column picker label.
  ///
  /// In en, this message translates to:
  /// **'Name column'**
  String get dataInColumnName;

  /// Column picker label.
  ///
  /// In en, this message translates to:
  /// **'Category column'**
  String get dataInColumnCategory;

  /// Column picker label.
  ///
  /// In en, this message translates to:
  /// **'Tags column'**
  String get dataInColumnTags;

  /// Column picker label.
  ///
  /// In en, this message translates to:
  /// **'Notes column'**
  String get dataInColumnNotes;

  /// Column picker option for not using a column.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get dataInColumnNone;

  /// Picker label.
  ///
  /// In en, this message translates to:
  /// **'Date format'**
  String get dataInDateFormat;

  /// Picker label.
  ///
  /// In en, this message translates to:
  /// **'Number format'**
  String get dataInNumberFormat;

  /// Picker label for the signage convention.
  ///
  /// In en, this message translates to:
  /// **'Amount signs'**
  String get dataInSignage;

  /// Signage option inflows_positive.
  ///
  /// In en, this message translates to:
  /// **'Income is positive'**
  String get dataInSignagePositive;

  /// Signage option inflows_negative.
  ///
  /// In en, this message translates to:
  /// **'Income is negative'**
  String get dataInSignageNegative;

  /// Picker label for col_sep.
  ///
  /// In en, this message translates to:
  /// **'Column separator'**
  String get dataInSeparator;

  /// Column separator option.
  ///
  /// In en, this message translates to:
  /// **'Comma (,)'**
  String get dataInSeparatorComma;

  /// Column separator option.
  ///
  /// In en, this message translates to:
  /// **'Semicolon (;)'**
  String get dataInSeparatorSemicolon;

  /// Shown until both required columns are mapped.
  ///
  /// In en, this message translates to:
  /// **'Choose the date and amount columns to continue.'**
  String get dataInNeedDateAndAmount;

  /// Preview step summary.
  ///
  /// In en, this message translates to:
  /// **'Showing {shown} of {total} rows.'**
  String dataInPreviewSummary(int shown, int total);

  /// Preview warning about invalid rows.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 row doesn\'t match the chosen formats.} other{{count} rows don\'t match the chosen formats.}}'**
  String dataInPreviewInvalid(int count);

  /// Warning on the preview when category or tags columns are mapped.
  ///
  /// In en, this message translates to:
  /// **'Categories and tags from the file may not be applied when importing from the app. You can set them on the web.'**
  String get dataInCategoriesNote;

  /// Preview with no data rows.
  ///
  /// In en, this message translates to:
  /// **'No rows to import.'**
  String get dataInPreviewEmpty;

  /// Preview row without a name.
  ///
  /// In en, this message translates to:
  /// **'(no name)'**
  String get dataInRowUntitled;

  /// Preview row error.
  ///
  /// In en, this message translates to:
  /// **'Date \"{value}\" doesn\'t match the date format.'**
  String dataInRowBadDate(String value);

  /// Preview row error.
  ///
  /// In en, this message translates to:
  /// **'Amount \"{value}\" isn\'t a number.'**
  String dataInRowBadAmount(String value);

  /// Button that starts the import.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get dataInPublish;

  /// Shown while the import is created.
  ///
  /// In en, this message translates to:
  /// **'Uploading…'**
  String get dataInUploading;

  /// Shown when the import finished.
  ///
  /// In en, this message translates to:
  /// **'Import complete'**
  String get dataInComplete;

  /// Shown when polling stopped after two minutes.
  ///
  /// In en, this message translates to:
  /// **'The import is still running. Check its status in the import history.'**
  String get dataInStillRunning;

  /// Button that stops watching the import.
  ///
  /// In en, this message translates to:
  /// **'Keep running in background'**
  String get dataInKeepInBackground;

  /// Snackbar after choosing to keep the import running in the background.
  ///
  /// In en, this message translates to:
  /// **'The import keeps running. Its status is in the import history.'**
  String get dataInRunningInBackground;

  /// Header above row errors after a failed import.
  ///
  /// In en, this message translates to:
  /// **'Rows the server rejected'**
  String get dataInRejectedRows;

  /// Button that resets the import wizard.
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get dataInStartOver;

  /// Button after an import finished.
  ///
  /// In en, this message translates to:
  /// **'Import another file'**
  String get dataInImportAnother;

  /// Link to the web import page.
  ///
  /// In en, this message translates to:
  /// **'More import types on the web'**
  String get dataInMoreTypesOnWeb;

  /// App bar title of the statement upload screen.
  ///
  /// In en, this message translates to:
  /// **'Upload statement'**
  String get dataInStatementTitle;

  /// Help text on the statement upload screen.
  ///
  /// In en, this message translates to:
  /// **'Add a PDF, CSV or XLSX statement to the Statement Vault. Files can be up to {size}.'**
  String dataInStatementHelp(String size);

  /// Error when the picked statement has another type.
  ///
  /// In en, this message translates to:
  /// **'Choose a PDF, CSV or XLSX file.'**
  String get dataInStatementWrongType;

  /// Button that uploads the statement.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get dataInUpload;

  /// Shown after a statement upload succeeded.
  ///
  /// In en, this message translates to:
  /// **'Uploaded {name}.'**
  String dataInStatementUploaded(String name);

  /// Link to the web statements page.
  ///
  /// In en, this message translates to:
  /// **'View statements on the web'**
  String get dataInStatementViewOnWeb;

  /// Shown when the statement was uploaded before.
  ///
  /// In en, this message translates to:
  /// **'Already uploaded on {date}.'**
  String dataInStatementDuplicate(String date);

  /// Shown when the statement is a duplicate the user can't see.
  ///
  /// In en, this message translates to:
  /// **'This file is already in the Statement Vault.'**
  String get dataInStatementDuplicateHidden;

  /// Fallback upload error.
  ///
  /// In en, this message translates to:
  /// **'The statement couldn\'t be uploaded.'**
  String get dataInStatementFailed;

  /// Shown before an account is picked.
  ///
  /// In en, this message translates to:
  /// **'Choose an account to see its statements.'**
  String get dataInStatementPickAccount;

  /// Error when the statement list fails to load.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load statements.'**
  String get dataInStatementListFailed;

  /// Empty statement list.
  ///
  /// In en, this message translates to:
  /// **'No statements for this account yet.'**
  String get dataInStatementListEmpty;

  /// Header of the statement list.
  ///
  /// In en, this message translates to:
  /// **'Recent statements'**
  String get dataInStatementRecent;

  /// A statement's period.
  ///
  /// In en, this message translates to:
  /// **'{start} – {end}'**
  String dataInStatementPeriod(String start, String end);

  /// When a statement was uploaded.
  ///
  /// In en, this message translates to:
  /// **'Added {date}'**
  String dataInStatementAdded(String date);

  /// Hint of the search field on the categories, tags and merchants screens.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get manageSearch;

  /// Tooltip of the button that clears the search field.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get manageClearSearch;

  /// Shown when a search finds nothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing matches “{query}”.'**
  String manageNoMatches(String query);

  /// Label of the name field in the create and edit forms.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get manageNameLabel;

  /// Validation error when the name field is empty.
  ///
  /// In en, this message translates to:
  /// **'Enter a name.'**
  String get manageNameRequired;

  /// Heading of the color swatch picker.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get manageColor;

  /// Screen reader label of one color swatch.
  ///
  /// In en, this message translates to:
  /// **'Color {number}'**
  String manageColorOption(int number);

  /// Swatch that lets the server pick a color.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get manageColorAutomatic;

  /// Button that opens the web page where an item can be edited.
  ///
  /// In en, this message translates to:
  /// **'Edit on the web'**
  String get manageEditOnWeb;

  /// Generic error after a failed create, save or delete.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again.'**
  String get manageActionFailed;

  /// Title of the categories screen.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get manageCategoriesTitle;

  /// Title of the empty state on the categories screen.
  ///
  /// In en, this message translates to:
  /// **'No categories yet'**
  String get manageCategoriesEmpty;

  /// Body of the empty state on the categories screen.
  ///
  /// In en, this message translates to:
  /// **'Add one with +. Categories sort your spending and income.'**
  String get manageCategoriesEmptyBody;

  /// Error when the category list can't be loaded.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load categories.'**
  String get manageCategoriesLoadFailed;

  /// Tooltip of the + button on the categories screen.
  ///
  /// In en, this message translates to:
  /// **'Add category'**
  String get manageCategoryAdd;

  /// Title of the create category form.
  ///
  /// In en, this message translates to:
  /// **'New category'**
  String get manageCategoryNew;

  /// Label of the optional parent picker in the create category form.
  ///
  /// In en, this message translates to:
  /// **'Parent category'**
  String get manageCategoryParent;

  /// Parent picker option for a top-level category.
  ///
  /// In en, this message translates to:
  /// **'None (top level)'**
  String get manageCategoryNoParent;

  /// Note in the create category form explaining the icon.
  ///
  /// In en, this message translates to:
  /// **'Sure picks an icon that fits the name. You can change it on the web.'**
  String get manageCategoryIconHint;

  /// Snackbar after a category was created.
  ///
  /// In en, this message translates to:
  /// **'Category “{name}” added'**
  String manageCategoryCreated(String name);

  /// Subcategory count in the category info sheet.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No subcategories} =1{1 subcategory} other{{count} subcategories}}'**
  String manageCategorySubcategories(int count);

  /// Category info sheet: the parent of a subcategory.
  ///
  /// In en, this message translates to:
  /// **'Subcategory of {parent}'**
  String manageCategoryInParent(String parent);

  /// Category info sheet: explains that editing happens on the web.
  ///
  /// In en, this message translates to:
  /// **'Rename, recolor, change the icon of, merge or delete categories on the web.'**
  String get manageCategoryInfoBody;

  /// Title of the tags screen.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get manageTagsTitle;

  /// Title of the empty state on the tags screen.
  ///
  /// In en, this message translates to:
  /// **'No tags yet'**
  String get manageTagsEmpty;

  /// Body of the empty state on the tags screen.
  ///
  /// In en, this message translates to:
  /// **'Tags group transactions across categories, like a trip or a project.'**
  String get manageTagsEmptyBody;

  /// Error when the tag list can't be loaded.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load tags.'**
  String get manageTagsLoadFailed;

  /// Tooltip of the + button on the tags screen.
  ///
  /// In en, this message translates to:
  /// **'Add tag'**
  String get manageTagAdd;

  /// Title of the create tag form.
  ///
  /// In en, this message translates to:
  /// **'New tag'**
  String get manageTagNew;

  /// Title of the edit tag form.
  ///
  /// In en, this message translates to:
  /// **'Edit tag'**
  String get manageTagEdit;

  /// Snackbar after a tag was created.
  ///
  /// In en, this message translates to:
  /// **'Tag “{name}” added'**
  String manageTagCreated(String name);

  /// Snackbar after a tag was renamed or recolored.
  ///
  /// In en, this message translates to:
  /// **'Tag saved'**
  String get manageTagSaved;

  /// Snackbar after a tag was deleted.
  ///
  /// In en, this message translates to:
  /// **'Tag deleted'**
  String get manageTagDeleted;

  /// Button in the edit tag form that deletes the tag.
  ///
  /// In en, this message translates to:
  /// **'Delete tag'**
  String get manageTagDelete;

  /// Title of the delete tag confirmation.
  ///
  /// In en, this message translates to:
  /// **'Delete “{name}”?'**
  String manageTagDeleteTitle(String name);

  /// Body of the delete tag confirmation.
  ///
  /// In en, this message translates to:
  /// **'The tag is removed from every transaction that has it. This can\'t be undone.'**
  String get manageTagDeleteBody;

  /// Title of the merchants screen.
  ///
  /// In en, this message translates to:
  /// **'Merchants'**
  String get manageMerchantsTitle;

  /// Title of the empty state on the merchants screen.
  ///
  /// In en, this message translates to:
  /// **'No merchants yet'**
  String get manageMerchantsEmpty;

  /// Body of the empty state on the merchants screen.
  ///
  /// In en, this message translates to:
  /// **'Merchants you add, and the ones your bank connections find, show up here.'**
  String get manageMerchantsEmptyBody;

  /// Error when the merchant list can't be loaded.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load merchants.'**
  String get manageMerchantsLoadFailed;

  /// Tooltip of the + button on the merchants screen.
  ///
  /// In en, this message translates to:
  /// **'Add merchant'**
  String get manageMerchantAdd;

  /// Title of the create merchant form.
  ///
  /// In en, this message translates to:
  /// **'New merchant'**
  String get manageMerchantNew;

  /// Label of the website field in the create merchant form.
  ///
  /// In en, this message translates to:
  /// **'Website (optional)'**
  String get manageMerchantWebsite;

  /// Validation error for the merchant website field.
  ///
  /// In en, this message translates to:
  /// **'Enter a web address like example.com.'**
  String get manageMerchantWebsiteInvalid;

  /// Snackbar after a merchant was created.
  ///
  /// In en, this message translates to:
  /// **'Merchant “{name}” added'**
  String manageMerchantCreated(String name);

  /// Snackbar when a merchant with that name already exists.
  ///
  /// In en, this message translates to:
  /// **'“{name}” already exists'**
  String manageMerchantExists(String name);

  /// Subtitle of a merchant the family created.
  ///
  /// In en, this message translates to:
  /// **'Added by you'**
  String get manageMerchantFamily;

  /// Subtitle of a merchant that came from a bank connection.
  ///
  /// In en, this message translates to:
  /// **'From a bank connection'**
  String get manageMerchantProvider;

  /// Merchant info sheet: explains that editing happens on the web.
  ///
  /// In en, this message translates to:
  /// **'Rename, recolor, set the website or logo of, merge or delete merchants on the web.'**
  String get manageMerchantInfoBody;

  /// Title of the data export screen.
  ///
  /// In en, this message translates to:
  /// **'Export data'**
  String get manageExportTitle;

  /// Explains what a data export contains.
  ///
  /// In en, this message translates to:
  /// **'An export is a ZIP file with your accounts, transactions, trades, categories, merchants and rules as CSV files, plus all of it in one all.ndjson file. Attachments are listed but their files aren\'t included.'**
  String get manageExportIntro;

  /// Button that starts a new data export.
  ///
  /// In en, this message translates to:
  /// **'Create export'**
  String get manageExportCreate;

  /// Snackbar after an export was started.
  ///
  /// In en, this message translates to:
  /// **'Export started. It can take a few minutes.'**
  String get manageExportStarted;

  /// Heading of the list of past exports.
  ///
  /// In en, this message translates to:
  /// **'Exports'**
  String get manageExportHistory;

  /// Shown when there are no exports.
  ///
  /// In en, this message translates to:
  /// **'No exports yet. Create one to get a copy of your data.'**
  String get manageExportEmpty;

  /// Error when the export list can't be loaded.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load exports.'**
  String get manageExportLoadFailed;

  /// Shown when a non-admin opens the export screen.
  ///
  /// In en, this message translates to:
  /// **'Only a family admin can export data.'**
  String get manageExportAdminOnly;

  /// Status of an export that hasn't started.
  ///
  /// In en, this message translates to:
  /// **'Queued'**
  String get manageExportStatusPending;

  /// Status of an export being built.
  ///
  /// In en, this message translates to:
  /// **'Preparing'**
  String get manageExportStatusProcessing;

  /// Status of a finished export.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get manageExportStatusCompleted;

  /// Status of an export that failed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get manageExportStatusFailed;

  /// Button that downloads a finished export and opens the share sheet.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get manageExportDownload;

  /// Snackbar when downloading an export failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t download the export.'**
  String get manageExportDownloadFailed;

  /// Shown when the app stopped checking an export that is taking long.
  ///
  /// In en, this message translates to:
  /// **'Still preparing. Pull down to check again.'**
  String get manageExportStillPreparing;

  /// Title shown when there are no insights.
  ///
  /// In en, this message translates to:
  /// **'No insights right now'**
  String get p3roInsightsEmpty;

  /// Body shown when there are no insights.
  ///
  /// In en, this message translates to:
  /// **'New insights about your spending show up here.'**
  String get p3roInsightsEmptyBody;

  /// Title shown when the server has insights disabled for this user.
  ///
  /// In en, this message translates to:
  /// **'Insights aren\'t turned on'**
  String get p3roInsightsUnavailable;

  /// Body shown when insights are disabled for this user.
  ///
  /// In en, this message translates to:
  /// **'Insights are a preview feature. Turn on preview features in your settings on the web to see them here.'**
  String get p3roInsightsUnavailableBody;

  /// Error when the insights list can't be loaded.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load insights.'**
  String get p3roInsightsLoadFailed;

  /// Small hint under the insights list explaining the swipe gesture.
  ///
  /// In en, this message translates to:
  /// **'Swipe to dismiss'**
  String get p3roInsightsDismissHint;

  /// Row at the top of the connections screen that opens the web providers page.
  ///
  /// In en, this message translates to:
  /// **'Manage connections on the web'**
  String get p3roConnectionsManageOnWeb;

  /// Title shown when the family has no bank or broker connections.
  ///
  /// In en, this message translates to:
  /// **'No connections yet'**
  String get p3roConnectionsEmpty;

  /// Body shown when there are no connections.
  ///
  /// In en, this message translates to:
  /// **'Connect a bank or broker on the web to sync accounts automatically.'**
  String get p3roConnectionsEmptyBody;

  /// Error when the connections list can't be loaded.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load connections.'**
  String get p3roConnectionsLoadFailed;

  /// Status of a working connection.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get p3roConnectionStatusConnected;

  /// Status of a connection that is syncing now.
  ///
  /// In en, this message translates to:
  /// **'Syncing'**
  String get p3roConnectionStatusSyncing;

  /// Status of a connection that needs action on the web.
  ///
  /// In en, this message translates to:
  /// **'Needs attention'**
  String get p3roConnectionStatusNeedsAttention;

  /// Status of a connection scheduled for deletion.
  ///
  /// In en, this message translates to:
  /// **'Being removed'**
  String get p3roConnectionStatusDeleting;

  /// Explains that a connection's login must be renewed.
  ///
  /// In en, this message translates to:
  /// **'The bank needs you to sign in again.'**
  String get p3roConnectionReconnect;

  /// Number of accounts in a connection.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No accounts} one{{count} account} other{{count} accounts}}'**
  String p3roConnectionAccounts(int count);

  /// Number of accounts in a connection that are not linked yet.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} account needs setup} other{{count} accounts need setup}}'**
  String p3roConnectionAccountsNeedSetup(int count);

  /// Shown when a connection has accounts waiting for setup.
  ///
  /// In en, this message translates to:
  /// **'Accounts are waiting to be set up.'**
  String get p3roConnectionPendingSetup;

  /// Button on a connection that needs attention; opens the web providers page.
  ///
  /// In en, this message translates to:
  /// **'Fix on the web'**
  String get p3roConnectionFixOnWeb;

  /// Row at the top of the rules screen that opens the web rules page.
  ///
  /// In en, this message translates to:
  /// **'Create or reorder rules on the web'**
  String get p3roRulesManageOnWeb;

  /// Title shown when there are no rules.
  ///
  /// In en, this message translates to:
  /// **'No rules yet'**
  String get p3roRulesEmpty;

  /// Body shown when there are no rules.
  ///
  /// In en, this message translates to:
  /// **'Rules categorize, tag and rename transactions automatically. Create them on the web.'**
  String get p3roRulesEmptyBody;

  /// Error when the rules list can't be loaded.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load rules.'**
  String get p3roRulesLoadFailed;

  /// A rule that runs.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get p3roRuleActive;

  /// A rule that is turned off.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get p3roRuleInactive;

  /// What a rule applies to.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get p3roRuleResourceTransaction;

  /// App bar title of the rule detail screen.
  ///
  /// In en, this message translates to:
  /// **'Rule'**
  String get p3roRuleTitle;

  /// Error when one rule can't be loaded.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this rule.'**
  String get p3roRuleLoadFailed;

  /// Shown when the rule was deleted.
  ///
  /// In en, this message translates to:
  /// **'This rule no longer exists.'**
  String get p3roRuleNotFound;

  /// Heading of the rule's conditions.
  ///
  /// In en, this message translates to:
  /// **'Conditions'**
  String get p3roRuleConditions;

  /// Heading of the rule's actions.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get p3roRuleActions;

  /// Heading of the rule's latest runs.
  ///
  /// In en, this message translates to:
  /// **'Recent runs'**
  String get p3roRuleRecentRuns;

  /// Shown when the rule has no runs.
  ///
  /// In en, this message translates to:
  /// **'This rule hasn\'t run yet.'**
  String get p3roRuleNoRuns;

  /// Error when the rule's runs can't be loaded.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load recent runs.'**
  String get p3roRuleRunsLoadFailed;

  /// The date from which a rule applies.
  ///
  /// In en, this message translates to:
  /// **'Applies to transactions from {date}'**
  String p3roRuleEffectiveFrom(String date);

  /// Summary of a rule with no conditions.
  ///
  /// In en, this message translates to:
  /// **'All transactions'**
  String get p3roRuleAllTransactions;

  /// Generated title of a rule without a name, e.g. 'If Name contains “Coffee”'.
  ///
  /// In en, this message translates to:
  /// **'If {condition}'**
  String p3roRuleIf(String condition);

  /// Heading of a group of conditions that must all match.
  ///
  /// In en, this message translates to:
  /// **'All of these match'**
  String get p3roRuleMatchAll;

  /// Heading of a group of conditions where one is enough.
  ///
  /// In en, this message translates to:
  /// **'Any of these match'**
  String get p3roRuleMatchAny;

  /// Quotes a text value in a rule condition.
  ///
  /// In en, this message translates to:
  /// **'“{value}”'**
  String p3roRuleQuoted(String value);

  /// Rule condition field: transaction name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get p3roRuleFieldName;

  /// Rule condition field: transaction amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get p3roRuleFieldAmount;

  /// Rule condition field: merchant.
  ///
  /// In en, this message translates to:
  /// **'Merchant'**
  String get p3roRuleFieldMerchant;

  /// Rule condition field: category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get p3roRuleFieldCategory;

  /// Rule condition field: tag.
  ///
  /// In en, this message translates to:
  /// **'Tag'**
  String get p3roRuleFieldTag;

  /// Rule condition field: account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get p3roRuleFieldAccount;

  /// Rule condition field: income, expense or transfer.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get p3roRuleFieldType;

  /// Rule condition field: bank-provided transaction details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get p3roRuleFieldDetails;

  /// Rule condition field: transaction notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get p3roRuleFieldNotes;

  /// Rule condition.
  ///
  /// In en, this message translates to:
  /// **'{field} contains {value}'**
  String p3roRuleOpContains(String field, String value);

  /// Rule condition.
  ///
  /// In en, this message translates to:
  /// **'{field} doesn\'t contain {value}'**
  String p3roRuleOpNotContains(String field, String value);

  /// Rule condition.
  ///
  /// In en, this message translates to:
  /// **'{field} starts with {value}'**
  String p3roRuleOpStartsWith(String field, String value);

  /// Rule condition.
  ///
  /// In en, this message translates to:
  /// **'{field} ends with {value}'**
  String p3roRuleOpEndsWith(String field, String value);

  /// Rule condition with a regular expression.
  ///
  /// In en, this message translates to:
  /// **'{field} matches the pattern {value}'**
  String p3roRuleOpRegex(String field, String value);

  /// Rule condition.
  ///
  /// In en, this message translates to:
  /// **'{field} is {value}'**
  String p3roRuleOpEquals(String field, String value);

  /// Rule condition.
  ///
  /// In en, this message translates to:
  /// **'{field} is not {value}'**
  String p3roRuleOpNotEquals(String field, String value);

  /// Rule condition.
  ///
  /// In en, this message translates to:
  /// **'{field} is empty'**
  String p3roRuleOpEmpty(String field);

  /// Rule condition.
  ///
  /// In en, this message translates to:
  /// **'{field} is not empty'**
  String p3roRuleOpNotEmpty(String field);

  /// Rule condition.
  ///
  /// In en, this message translates to:
  /// **'{field} is more than {value}'**
  String p3roRuleOpGreater(String field, String value);

  /// Rule condition.
  ///
  /// In en, this message translates to:
  /// **'{field} is at least {value}'**
  String p3roRuleOpAtLeast(String field, String value);

  /// Rule condition.
  ///
  /// In en, this message translates to:
  /// **'{field} is less than {value}'**
  String p3roRuleOpLess(String field, String value);

  /// Rule condition.
  ///
  /// In en, this message translates to:
  /// **'{field} is at most {value}'**
  String p3roRuleOpAtMost(String field, String value);

  /// Transaction type value in a rule condition.
  ///
  /// In en, this message translates to:
  /// **'income'**
  String get p3roRuleTypeIncome;

  /// Transaction type value in a rule condition.
  ///
  /// In en, this message translates to:
  /// **'expense'**
  String get p3roRuleTypeExpense;

  /// Transaction type value in a rule condition.
  ///
  /// In en, this message translates to:
  /// **'transfer'**
  String get p3roRuleTypeTransfer;

  /// Placeholder when a rule's category isn't known to the app.
  ///
  /// In en, this message translates to:
  /// **'a category'**
  String get p3roRuleSomeCategory;

  /// Placeholder when a rule's tag isn't known to the app.
  ///
  /// In en, this message translates to:
  /// **'a tag'**
  String get p3roRuleSomeTag;

  /// Placeholder when a rule's merchant isn't known to the app.
  ///
  /// In en, this message translates to:
  /// **'a merchant'**
  String get p3roRuleSomeMerchant;

  /// Placeholder when a rule's account isn't known to the app.
  ///
  /// In en, this message translates to:
  /// **'an account'**
  String get p3roRuleSomeAccount;

  /// Rule action.
  ///
  /// In en, this message translates to:
  /// **'Set category to {value}'**
  String p3roRuleActionSetCategory(String value);

  /// Rule action.
  ///
  /// In en, this message translates to:
  /// **'Add tag {value}'**
  String p3roRuleActionAddTag(String value);

  /// Rule action.
  ///
  /// In en, this message translates to:
  /// **'Set merchant to {value}'**
  String p3roRuleActionSetMerchant(String value);

  /// Rule action.
  ///
  /// In en, this message translates to:
  /// **'Rename to {value}'**
  String p3roRuleActionRename(String value);

  /// Rule action.
  ///
  /// In en, this message translates to:
  /// **'Mark as a transfer or payment to {value}'**
  String p3roRuleActionTransfer(String value);

  /// Rule action.
  ///
  /// In en, this message translates to:
  /// **'Set investment activity to {value}'**
  String p3roRuleActionActivityLabel(String value);

  /// Rule action.
  ///
  /// In en, this message translates to:
  /// **'Exclude from budgets and reports'**
  String get p3roRuleActionExclude;

  /// Rule action.
  ///
  /// In en, this message translates to:
  /// **'Categorize with AI'**
  String get p3roRuleActionAutoCategorize;

  /// Rule action.
  ///
  /// In en, this message translates to:
  /// **'Detect merchants with AI'**
  String get p3roRuleActionAutoMerchants;

  /// Rule action.
  ///
  /// In en, this message translates to:
  /// **'Categorize with the classifier (no AI)'**
  String get p3roRuleActionClassifier;

  /// Rule action.
  ///
  /// In en, this message translates to:
  /// **'Fill missing merchants from similar transactions'**
  String get p3roRuleActionFillMerchants;

  /// Rule action.
  ///
  /// In en, this message translates to:
  /// **'Send an email notification'**
  String get p3roRuleActionEmail;

  /// Rule action.
  ///
  /// In en, this message translates to:
  /// **'Split the transaction'**
  String get p3roRuleActionSplit;

  /// Status of a finished rule run.
  ///
  /// In en, this message translates to:
  /// **'Succeeded'**
  String get p3roRuleRunSuccess;

  /// Status of a rule run that failed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get p3roRuleRunFailed;

  /// Status of a rule run still in progress.
  ///
  /// In en, this message translates to:
  /// **'Running'**
  String get p3roRuleRunPending;

  /// A rule run someone started.
  ///
  /// In en, this message translates to:
  /// **'Run by hand'**
  String get p3roRuleRunManual;

  /// A rule run started by a sync or import.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get p3roRuleRunScheduled;

  /// Counts of a rule run.
  ///
  /// In en, this message translates to:
  /// **'{modified} of {processed} transactions changed'**
  String p3roRuleRunCounts(int modified, int processed);

  /// Transactions waiting in a running rule run.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} transaction queued} other{{count} transactions queued}}'**
  String p3roRuleRunQueued(int count);

  /// Footer of a holdings list when holdings with zero market value are hidden. amount is zero in the list's currency, e.g. $0.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 holding worth {amount} hidden} other{{count} holdings worth {amount} hidden}}'**
  String p3apZeroHoldingsHidden(int count, String amount);

  /// Footer of a holdings list when holdings with zero market value are shown.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 holding worth {amount} shown} other{{count} holdings worth {amount} shown}}'**
  String p3apZeroHoldingsShown(int count, String amount);

  /// Footer button that shows hidden zero-value holdings.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get p3apShow;

  /// Footer button that hides zero-value holdings.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get p3apHide;

  /// Shown in place of the holdings when all of them are worth zero and hidden.
  ///
  /// In en, this message translates to:
  /// **'Every holding is worth {amount}'**
  String p3apAllHoldingsZero(String amount);

  /// Title of the sheet that records a manual closing price for a holding's security.
  ///
  /// In en, this message translates to:
  /// **'Set price'**
  String get p3apSetPriceTitle;

  /// Explanation at the top of the Set price sheet.
  ///
  /// In en, this message translates to:
  /// **'Saves a closing price for a security no price provider tracks. Values update after the account syncs.'**
  String get p3apSetPriceIntro;

  /// Current price of the holding in the Set price sheet.
  ///
  /// In en, this message translates to:
  /// **'Current price: {price}'**
  String p3apCurrentPrice(String price);

  /// Label of the price field in the Set price sheet.
  ///
  /// In en, this message translates to:
  /// **'Price per share'**
  String get p3apPriceLabel;

  /// Validation error when the price field is empty.
  ///
  /// In en, this message translates to:
  /// **'Enter a price'**
  String get p3apPriceRequired;

  /// Validation error when the price is not a positive number.
  ///
  /// In en, this message translates to:
  /// **'Enter a price greater than 0'**
  String get p3apPriceInvalid;

  /// Snackbar after a manual price was saved.
  ///
  /// In en, this message translates to:
  /// **'Price saved. Values update after the account syncs.'**
  String get p3apPriceSaved;

  /// Error when the server refuses manual prices because it is not self-hosted.
  ///
  /// In en, this message translates to:
  /// **'Prices can only be set on a self-hosted server, because they are shared by everyone on the server.'**
  String get p3apPriceSelfHostedOnly;

  /// Error when the server finds no account of the user that may price this security.
  ///
  /// In en, this message translates to:
  /// **'This security can\'t be priced from your accounts. You need a trade in it, or to hold it in a linked account you can edit.'**
  String get p3apPriceNotAllowed;

  /// Hint on Home under net worth: the saved data shown was loaded from the server less than a minute ago.
  ///
  /// In en, this message translates to:
  /// **'Updated just now'**
  String get p3ocUpdatedJustNow;

  /// Hint on Home under net worth: how long ago the saved data shown was loaded from the server.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Updated {count} minute ago} other{Updated {count} minutes ago}}'**
  String p3ocUpdatedMinutesAgo(int count);

  /// Hint on Home under net worth: how long ago the saved data shown was loaded from the server.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Updated {count} hour ago} other{Updated {count} hours ago}}'**
  String p3ocUpdatedHoursAgo(int count);

  /// Hint on Home under net worth: how long ago the saved data shown was loaded from the server.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Updated {count} day ago} other{Updated {count} days ago}}'**
  String p3ocUpdatedDaysAgo(int count);

  /// Connectivity banner text when the device has no network and saved data is shown.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline. Data shown may be out of date.'**
  String get p3ocOfflineMayBeOutdated;

  /// Title of the Reports screen and of its Home entry card.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get p3rpTitle;

  /// Reports period chip: the family's current budget month.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get p3rpPeriodMonth;

  /// Reports period chip: the last 3 months (90 days).
  ///
  /// In en, this message translates to:
  /// **'3M'**
  String get p3rpPeriodThreeMonths;

  /// Reports period chip: year to date.
  ///
  /// In en, this message translates to:
  /// **'YTD'**
  String get p3rpPeriodYearToDate;

  /// Reports period chip: the last 12 months (365 days).
  ///
  /// In en, this message translates to:
  /// **'1Y'**
  String get p3rpPeriodYear;

  /// Header of the net worth section on the Reports screen.
  ///
  /// In en, this message translates to:
  /// **'Net worth'**
  String get p3rpNetWorth;

  /// Screen reader label for the net worth line chart.
  ///
  /// In en, this message translates to:
  /// **'Net worth over the selected period'**
  String get p3rpNetWorthChartLabel;

  /// Net worth section message when no account in the main currency has balances.
  ///
  /// In en, this message translates to:
  /// **'No balance history for this period.'**
  String get p3rpNetWorthNoHistory;

  /// Net worth section error message.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load net worth history.'**
  String get p3rpNetWorthFailed;

  /// Header of the cash flow section on the Reports screen.
  ///
  /// In en, this message translates to:
  /// **'Cash flow'**
  String get p3rpCashFlow;

  /// Cash flow section: money in (income) over the period.
  ///
  /// In en, this message translates to:
  /// **'In'**
  String get p3rpIn;

  /// Cash flow section: money out (spending) over the period.
  ///
  /// In en, this message translates to:
  /// **'Out'**
  String get p3rpOut;

  /// Cash flow section: In minus Out over the period.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get p3rpSaved;

  /// Under the saved amount: saved as a share of money in, e.g. '18.2% of In'.
  ///
  /// In en, this message translates to:
  /// **'{percent} of In'**
  String p3rpSavedShare(String percent);

  /// Cash flow and spending sections error message on the Reports screen.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load cash flow.'**
  String get p3rpCashFlowFailed;

  /// Header of the spending by category section on the Reports screen.
  ///
  /// In en, this message translates to:
  /// **'Spending by category'**
  String get p3rpSpending;

  /// Spending section message when the period has income but no expenses.
  ///
  /// In en, this message translates to:
  /// **'No spending in this period.'**
  String get p3rpNoSpending;

  /// Toggle under the top spending categories that shows every category.
  ///
  /// In en, this message translates to:
  /// **'Show all ({count})'**
  String p3rpShowAll(int count);

  /// Toggle that collapses the spending categories back to the top ones.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get p3rpShowLess;

  /// Screen reader text for a category's above-normal badge, e.g. '+32% above normal'.
  ///
  /// In en, this message translates to:
  /// **'{percent} above normal'**
  String p3rpAboveNormal(String percent);

  /// Relative date label for today, used in day headers and dates across the app.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get dsToday;

  /// Relative date label for yesterday, used in day headers and dates across the app.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get dsYesterday;

  /// Left button in a bottom sheet toolbar that closes the sheet without saving.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get dsCancel;

  /// Right button in a bottom sheet toolbar that saves the form.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get dsSave;

  /// Right button in a picker sheet toolbar that closes the picker.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get dsDone;

  /// Subtitle in a transaction row for a transaction split into several categories.
  ///
  /// In en, this message translates to:
  /// **'Split'**
  String get dsSplit;

  /// Subtitle in a transaction row for a transfer between accounts.
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get dsTransfer;

  /// Subtitle in a transaction row when the transaction has no category.
  ///
  /// In en, this message translates to:
  /// **'Uncategorized'**
  String get dsUncategorized;

  /// Swipe action on a transaction row that opens the category picker.
  ///
  /// In en, this message translates to:
  /// **'Categorize'**
  String get dsCategorize;

  /// Swipe action on a transaction row that deletes the transaction.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get dsDelete;

  /// Tiny badge on a transaction row that is waiting to sync to the server.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get dsPending;

  /// Tiny badge on a transaction row whose sync to the server failed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get dsFailed;

  /// Activity nav bar button that enters multi-select.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get dsaSelect;

  /// Activity no-results title when a search term is set.
  ///
  /// In en, this message translates to:
  /// **'No matches for \"{query}\"'**
  String dsaNoMatchesFor(String query);

  /// Activity no-results title when filters but no search term are set.
  ///
  /// In en, this message translates to:
  /// **'No matches'**
  String get dsaNoMatches;

  /// Activity no-results body.
  ///
  /// In en, this message translates to:
  /// **'Try fewer filters or a longer date range.'**
  String get dsaNoMatchesBody;

  /// Activity empty state when there are no transactions at all.
  ///
  /// In en, this message translates to:
  /// **'No transactions yet'**
  String get dsaEmptyTitle;

  /// Activity empty state body when there are no transactions at all.
  ///
  /// In en, this message translates to:
  /// **'Add one with + or connect an account on the web.'**
  String get dsaEmptyBody;

  /// Activity empty state body for the default view (this month) with no rows.
  ///
  /// In en, this message translates to:
  /// **'Transactions you add or sync this month show up here.'**
  String get dsaEmptyMonthBody;

  /// Activity one-line summary under the filters: date range, money in and money out.
  ///
  /// In en, this message translates to:
  /// **'{range} · In {inflow} · Out {outflow}'**
  String dsaSummary(String range, String inflow, String outflow);

  /// Shown under the Activity summary while not every page is loaded, since the totals cover only loaded rows.
  ///
  /// In en, this message translates to:
  /// **'Totals for the {loaded} of {total} loaded'**
  String dsaSummaryPartial(int loaded, int total);

  /// Error after a single-row categorize from the Activity swipe action fails.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t categorize the transaction.'**
  String get dsaCategorizeFailed;

  /// Account page subtitle part: the account was updated under a minute ago. Follows the account type, e.g. 'Brokerage · synced just now'.
  ///
  /// In en, this message translates to:
  /// **'synced just now'**
  String get dspSyncedJustNow;

  /// Account page subtitle part, e.g. 'Brokerage · synced 5m ago'.
  ///
  /// In en, this message translates to:
  /// **'synced {count}m ago'**
  String dspSyncedMinutesAgo(int count);

  /// Account page subtitle part, e.g. 'Brokerage · synced 9h ago'.
  ///
  /// In en, this message translates to:
  /// **'synced {count}h ago'**
  String dspSyncedHoursAgo(int count);

  /// Account page subtitle part, e.g. 'Brokerage · synced 3d ago'.
  ///
  /// In en, this message translates to:
  /// **'synced {count}d ago'**
  String dspSyncedDaysAgo(int count);

  /// Holding row subtitle: share count (abbreviated 'sh') and current price, e.g. '781.46 sh · $102.00'.
  ///
  /// In en, this message translates to:
  /// **'{quantity} sh · {price}'**
  String dspSharesAtPrice(String quantity, String price);

  /// Link under the account page's no-matches state that clears the category filter.
  ///
  /// In en, this message translates to:
  /// **'Clear filter'**
  String get dspClearFilter;

  /// Accessibility label of the account page's nav-bar button that enters multi-select.
  ///
  /// In en, this message translates to:
  /// **'Select transactions'**
  String get dspSelect;

  /// Accessibility label of the account page's nav-bar button that leaves multi-select.
  ///
  /// In en, this message translates to:
  /// **'Done selecting'**
  String get dspDoneSelecting;

  /// Accessibility label of the account page's nav-bar button that deletes the selected transactions.
  ///
  /// In en, this message translates to:
  /// **'Delete selected'**
  String get dspDeleteSelected;

  /// Tooltip of the account page's add-transaction button.
  ///
  /// In en, this message translates to:
  /// **'New transaction'**
  String get dspNewTransaction;

  /// Category row value on the transaction sheet when the transaction is split into parts.
  ///
  /// In en, this message translates to:
  /// **'Split ({count})'**
  String dstSplitValue(int count);

  /// Placeholder of the notes field on the transaction sheet.
  ///
  /// In en, this message translates to:
  /// **'Add a note'**
  String get dstAddNote;

  /// Accessibility label of the + button that adds tags on the transaction sheet.
  ///
  /// In en, this message translates to:
  /// **'Add tag'**
  String get dstAddTag;

  /// Row on the transaction sheet that sets the transaction up as recurring (opens the web app).
  ///
  /// In en, this message translates to:
  /// **'Recurring'**
  String get dstRecurring;

  /// Value of the Recurring row on the transaction sheet.
  ///
  /// In en, this message translates to:
  /// **'Set up'**
  String get dstRecurringSetUp;

  /// Row on the transaction sheet that opens the transaction in the web app.
  ///
  /// In en, this message translates to:
  /// **'Open on the web'**
  String get dstOpenOnWeb;

  /// Destructive button at the bottom of the transaction sheet.
  ///
  /// In en, this message translates to:
  /// **'Delete transaction'**
  String get dstDeleteTransaction;

  /// Accessibility label of the transaction sheet's hero amount, which opens the amount editor.
  ///
  /// In en, this message translates to:
  /// **'Edit amount'**
  String get dstEditAmount;

  /// Hint of the search field in the category picker.
  ///
  /// In en, this message translates to:
  /// **'Search categories'**
  String get dstSearchCategories;

  /// Category picker title when the search matches nothing.
  ///
  /// In en, this message translates to:
  /// **'No categories match'**
  String get dstNoCategoryMatches;

  /// Category picker body when the search matches nothing.
  ///
  /// In en, this message translates to:
  /// **'Try a different search.'**
  String get dstNoCategoryMatchesBody;

  /// Category picker title when the family has no categories.
  ///
  /// In en, this message translates to:
  /// **'No categories yet'**
  String get dstNoCategories;

  /// Small badge next to the Home net worth label when the balance sheet could not be refreshed.
  ///
  /// In en, this message translates to:
  /// **'Outdated'**
  String get dshOutdated;

  /// Home nav-bar button label that turns privacy mode off.
  ///
  /// In en, this message translates to:
  /// **'Show amounts'**
  String get dshShowAmounts;

  /// Home nav-bar button label that turns privacy mode on.
  ///
  /// In en, this message translates to:
  /// **'Hide amounts'**
  String get dshHideAmounts;

  /// One-line Home row comparing this month's spending with normal.
  ///
  /// In en, this message translates to:
  /// **'Spending {percent} above normal'**
  String dshSpendingAbove(String percent);

  /// One-line Home row comparing this month's spending with normal.
  ///
  /// In en, this message translates to:
  /// **'Spending {percent} below normal'**
  String dshSpendingBelow(String percent);

  /// One-line Home row when this month's spending is within half a percent of normal.
  ///
  /// In en, this message translates to:
  /// **'Spending about normal'**
  String get dshSpendingAboutNormal;

  /// Home section header above the latest transactions.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get dshRecent;

  /// Link on the Home Recent header that opens the Activity tab.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get dshSeeAll;

  /// Home section header above the account groups.
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get dshAccounts;

  /// Screen reader label of the + on the Home Accounts header.
  ///
  /// In en, this message translates to:
  /// **'Add account'**
  String get dshAddAccount;

  /// Home account group row title: account type and how many accounts it has.
  ///
  /// In en, this message translates to:
  /// **'{type} · {count}'**
  String dshGroupTitle(String type, int count);

  /// Row at the bottom of an account group list that hides the zero-balance accounts.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 empty account} other{{count} empty accounts}}'**
  String dshEmptyAccounts(int count);

  /// Link that reveals hidden zero-balance accounts.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get dshShow;

  /// Link that hides zero-balance accounts again.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get dshHide;

  /// Account group screen when the type no longer has any accounts.
  ///
  /// In en, this message translates to:
  /// **'No accounts of this type'**
  String get dshGroupNoAccounts;

  /// Account group name for bank (depository) accounts.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get dshTypeDepository;

  /// Account group name.
  ///
  /// In en, this message translates to:
  /// **'Credit cards'**
  String get dshTypeCreditCard;

  /// Account group name.
  ///
  /// In en, this message translates to:
  /// **'Investments'**
  String get dshTypeInvestment;

  /// Account group name.
  ///
  /// In en, this message translates to:
  /// **'Crypto'**
  String get dshTypeCrypto;

  /// Account group name.
  ///
  /// In en, this message translates to:
  /// **'Property'**
  String get dshTypeProperty;

  /// Account group name.
  ///
  /// In en, this message translates to:
  /// **'Vehicles'**
  String get dshTypeVehicle;

  /// Account group name.
  ///
  /// In en, this message translates to:
  /// **'Other assets'**
  String get dshTypeOtherAsset;

  /// Account group name.
  ///
  /// In en, this message translates to:
  /// **'Loans'**
  String get dshTypeLoan;

  /// Account group name.
  ///
  /// In en, this message translates to:
  /// **'Other liabilities'**
  String get dshTypeOtherLiability;

  /// Home first-run empty state body.
  ///
  /// In en, this message translates to:
  /// **'Connect a bank on the web, or add a manual account like a house or car.'**
  String get dshEmptyBody;

  /// Home first-run primary button; opens bank connections on the web.
  ///
  /// In en, this message translates to:
  /// **'Connect on the web'**
  String get dshConnectOnWeb;

  /// Home first-run link; opens the web's new account flow.
  ///
  /// In en, this message translates to:
  /// **'Add a manual account'**
  String get dshAddManualAccount;

  /// Home offline banner; age is a short duration like 2h.
  ///
  /// In en, this message translates to:
  /// **'Offline · showing data from {age} ago'**
  String dshOfflineShowing(String age);

  /// Home offline banner when the saved data is less than a minute old.
  ///
  /// In en, this message translates to:
  /// **'Offline · showing data from just now'**
  String get dshOfflineShowingJustNow;

  /// Short duration in minutes, e.g. 5m.
  ///
  /// In en, this message translates to:
  /// **'{count}m'**
  String dshAgoMinutes(int count);

  /// Short duration in hours, e.g. 9h.
  ///
  /// In en, this message translates to:
  /// **'{count}h'**
  String dshAgoHours(int count);

  /// Short duration in days, e.g. 3d.
  ///
  /// In en, this message translates to:
  /// **'{count}d'**
  String dshAgoDays(int count);

  /// Home sync pill when the last sync finished under a minute ago.
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get dshAgoNow;

  /// Home sync pill when the family has never synced.
  ///
  /// In en, this message translates to:
  /// **'Sync'**
  String get dshSyncShort;

  /// Home sync pill when the last sync failed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get dshSyncFailedShort;

  /// Swipe action on an account row that opens the new transaction form.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get dshAddTransaction;

  /// Invest tab empty state title.
  ///
  /// In en, this message translates to:
  /// **'No investments yet'**
  String get ds2iEmptyTitle;

  /// Invest tab empty state body.
  ///
  /// In en, this message translates to:
  /// **'Connect a brokerage or add an investment account on the web.'**
  String get ds2iEmptyBody;

  /// Accessibility label of the Invest tab's currency switcher (e.g. GBP | USD).
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get ds2iCurrency;

  /// After a budget category's spending when it has no limit, e.g. '$155 no limit'.
  ///
  /// In en, this message translates to:
  /// **'no limit'**
  String get ds2pNoLimit;

  /// Under a budget category row when spending exceeds its limit.
  ///
  /// In en, this message translates to:
  /// **'Over by {amount}'**
  String ds2pOverBy(String amount);

  /// After the Budget hero amount, e.g. '$2,140.00 left'.
  ///
  /// In en, this message translates to:
  /// **'left'**
  String get ds2pLeft;

  /// After the Budget hero amount when the month is over budget, e.g. '$120.00 over'.
  ///
  /// In en, this message translates to:
  /// **'over'**
  String get ds2pOver;

  /// Budget hero subtitle.
  ///
  /// In en, this message translates to:
  /// **'{spent} spent of {budgeted}'**
  String ds2pSpentOf(String spent, String budgeted);

  /// Days left in the current budget period.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day left} other{{count} days left}}'**
  String ds2pDaysLeft(int count);

  /// Budget empty state body.
  ///
  /// In en, this message translates to:
  /// **'Budgets are set up on the web. They show here once they exist.'**
  String get ds2pNoBudgetBody;

  /// Budget empty state button that opens the web budget page.
  ///
  /// In en, this message translates to:
  /// **'Set up on the web'**
  String get ds2pSetUpOnWeb;

  /// Link next to the Categories header that opens the web budget page.
  ///
  /// In en, this message translates to:
  /// **'Edit on web'**
  String get ds2pEditOnWeb;

  /// Recurring summary line of monthly totals.
  ///
  /// In en, this message translates to:
  /// **'Monthly out {outflow} · in {inflow}'**
  String ds2pMonthlySummary(String outflow, String inflow);

  /// Swipe action that makes a paused recurring item active again.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get ds2pResume;

  /// Settings profile row sub line after the server host; opens the web profile page.
  ///
  /// In en, this message translates to:
  /// **'Profile on web'**
  String get ds2sProfileOnWeb;

  /// Settings Data row that opens a sheet with Import CSV and Upload statement.
  ///
  /// In en, this message translates to:
  /// **'Import · Upload statement'**
  String get ds2sImportUpload;

  /// Row in the settings import sheet that opens the CSV import.
  ///
  /// In en, this message translates to:
  /// **'Import CSV'**
  String get ds2sImportCsv;

  /// Settings Data row that opens a chooser for categories, tags and merchants.
  ///
  /// In en, this message translates to:
  /// **'Categories, tags, merchants'**
  String get ds2sMetadata;

  /// Theme segment that follows the system appearance.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get ds2sThemeAuto;

  /// Settings switch label for the app lock on devices with Face ID.
  ///
  /// In en, this message translates to:
  /// **'Face ID lock'**
  String get ds2sFaceIdLock;

  /// Settings switch label for the app lock on devices with Touch ID.
  ///
  /// In en, this message translates to:
  /// **'Touch ID lock'**
  String get ds2sTouchIdLock;

  /// Settings switch label for the app lock when the biometric type is unknown.
  ///
  /// In en, this message translates to:
  /// **'Biometric lock'**
  String get ds2sBiometricLock;

  /// Settings Security row that opens the web security page.
  ///
  /// In en, this message translates to:
  /// **'Password and passkeys'**
  String get ds2sPasswordPasskeys;

  /// Settings App row showing the app version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get ds2sVersion;

  /// Settings App row that checks the store for a newer version.
  ///
  /// In en, this message translates to:
  /// **'Check for updates'**
  String get ds2sCheckForUpdates;

  /// Settings App row that opens the log viewer.
  ///
  /// In en, this message translates to:
  /// **'Debug logs'**
  String get ds2sDebugLogs;

  /// Centered destructive button at the bottom of Settings.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get ds2sSignOut;

  /// Quiet link under Sign out that opens the account actions sheet.
  ///
  /// In en, this message translates to:
  /// **'Clear local data · Reset · Delete account'**
  String get ds2sAccountActionsLink;

  /// Title of the sheet with clear data, reset and delete account.
  ///
  /// In en, this message translates to:
  /// **'Account actions'**
  String get ds2sAccountActions;

  /// Account actions row that removes cached data from the device.
  ///
  /// In en, this message translates to:
  /// **'Clear local data'**
  String get ds2sClearLocalData;

  /// Account actions row that resets the account on the server.
  ///
  /// In en, this message translates to:
  /// **'Reset account'**
  String get ds2sResetAccount;

  /// Account actions row that deletes the account on the server.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get ds2sDeleteAccount;

  /// Reports: after the net worth change amount, e.g. 'since Nov 1'.
  ///
  /// In en, this message translates to:
  /// **'since {date}'**
  String ds3rSince(String date);

  /// Reports: net worth held in another currency, not included in the total.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Also {amount} in 1 account} other{Also {amount} in {count} accounts}}'**
  String ds3rOtherCurrency(String amount, int count);

  /// Reports: body of the empty state when the period has no transactions.
  ///
  /// In en, this message translates to:
  /// **'Try a longer range.'**
  String get ds3rEmptyBody;

  /// Title of the new-transaction sheet.
  ///
  /// In en, this message translates to:
  /// **'New transaction'**
  String get ds3fNewTransaction;

  /// Bold toolbar action that creates the new transaction.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get ds3fAdd;

  /// Screen-reader label of the button that removes the chosen category in the new-transaction sheet.
  ///
  /// In en, this message translates to:
  /// **'Clear category'**
  String get ds3fClearCategory;

  /// Placeholder of an optional inline field in a form sheet.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get ds3fOptional;

  /// Line under the new-balance field showing the account's current balance.
  ///
  /// In en, this message translates to:
  /// **'Was {amount}'**
  String ds3fWasBalance(String amount);

  /// Update balance sheet row: the date the new balance applies to.
  ///
  /// In en, this message translates to:
  /// **'As of'**
  String get ds3fAsOf;

  /// Update balance sheet row label for the optional note.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get ds3fNote;

  /// Trade sheet row label for the optional fees.
  ///
  /// In en, this message translates to:
  /// **'Fees'**
  String get ds3fFee;

  /// Trade sheet row label for the price per share.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get ds3fPrice;

  /// Large title of the Assistant tab's chat list.
  ///
  /// In en, this message translates to:
  /// **'Assistant'**
  String get ds3aTitle;

  /// Compose button and empty-state button that start a new chat.
  ///
  /// In en, this message translates to:
  /// **'New chat'**
  String get ds3aNewChat;

  /// Placeholder of the chat list search field.
  ///
  /// In en, this message translates to:
  /// **'Search chats'**
  String get ds3aSearchHint;

  /// Screen-reader label of the search field's clear button.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get ds3aClearSearch;

  /// Title of the empty chat list.
  ///
  /// In en, this message translates to:
  /// **'Ask about your money'**
  String get ds3aEmptyTitle;

  /// Example question, in quotes, under the empty chat list title.
  ///
  /// In en, this message translates to:
  /// **'“How much did I spend on groceries last month?”'**
  String get ds3aEmptyBody;

  /// Shown when the chat search finds nothing.
  ///
  /// In en, this message translates to:
  /// **'No chats match “{query}”'**
  String ds3aNoMatches(String query);

  /// Body under the no-matches title in the chat list.
  ///
  /// In en, this message translates to:
  /// **'Try a different word.'**
  String get ds3aNoMatchesBody;

  /// Chat list title while selecting chats.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String ds3aSelectedCount(int count);

  /// Nav-bar action that selects or clears every chat.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get ds3aSelectAll;

  /// Nav-bar action that deletes the selected chats.
  ///
  /// In en, this message translates to:
  /// **'Delete selected'**
  String get ds3aDeleteSelected;

  /// Snackbar when deleting one chat fails.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete the chat.'**
  String get ds3aDeleteFailed;

  /// Compact time of a chat from less than a minute ago.
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get ds3aNow;

  /// Compact time of a chat from minutes ago, e.g. 5m.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m'**
  String ds3aMinutesShort(int minutes);

  /// Compact time of a chat from hours ago today, e.g. 2h.
  ///
  /// In en, this message translates to:
  /// **'{hours}h'**
  String ds3aHoursShort(int hours);

  /// Back link from a conversation to the chat list.
  ///
  /// In en, this message translates to:
  /// **'Chats'**
  String get ds3aBack;

  /// Tooltip of the conversation's ⋯ menu.
  ///
  /// In en, this message translates to:
  /// **'Chat actions'**
  String get ds3aMenu;

  /// Conversation menu item that edits the chat title.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get ds3aRename;

  /// Conversation menu item that reloads the chat.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get ds3aRefresh;

  /// Placeholder of the message field.
  ///
  /// In en, this message translates to:
  /// **'Ask anything…'**
  String get ds3aComposerHint;

  /// Screen-reader label of the send button.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get ds3aSend;

  /// Line under the message field.
  ///
  /// In en, this message translates to:
  /// **'AI responses are informational only.'**
  String get ds3aDisclaimer;

  /// Shown with animated dots while the assistant writes a reply.
  ///
  /// In en, this message translates to:
  /// **'Thinking'**
  String get ds3aThinking;

  /// Error panel title when the assistant's reply failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t get a reply.'**
  String get ds3aReplyFailed;

  /// Link in the reply error panel that asks for the reply again.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get ds3aRetry;

  /// Snackbar when a message could not be sent; the text is put back in the field.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send the message.'**
  String get ds3aSendFailed;

  /// Sign-in screen row that shows the backend URL and opens the backend settings.
  ///
  /// In en, this message translates to:
  /// **'Server'**
  String get ds4aServerRow;

  /// Quiet link on the sign-in screen that opens the API-key sign-in sheet.
  ///
  /// In en, this message translates to:
  /// **'Sign in with an API key'**
  String get ds4aApiKeyLink;

  /// Tooltip of the eye button in a password field when the password is hidden.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get ds4aShowPassword;

  /// Tooltip of the eye button in a password field when the password is shown.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get ds4aHidePassword;

  /// Tooltip of the close button on a sign-in error panel.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get ds4aDismissError;

  /// Label of the two-factor authentication code field on the sign-in screen.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get ds4aCodeLabel;

  /// Placeholder of the two-factor authentication code field.
  ///
  /// In en, this message translates to:
  /// **'6-digit code'**
  String get ds4aCodeHint;

  /// Title of the app-lock screen.
  ///
  /// In en, this message translates to:
  /// **'Sure+ is locked'**
  String get ds4aLockedTitle;

  /// Unlock button on the app-lock screen on devices with Face ID.
  ///
  /// In en, this message translates to:
  /// **'Unlock with Face ID'**
  String get ds4aUnlockFaceId;

  /// Unlock button on the app-lock screen on devices with Touch ID.
  ///
  /// In en, this message translates to:
  /// **'Unlock with Touch ID'**
  String get ds4aUnlockTouchId;

  /// Title of the Intro tab placeholder.
  ///
  /// In en, this message translates to:
  /// **'Intro experience coming soon'**
  String get ds4aIntroTitle;

  /// Body of the Intro tab placeholder.
  ///
  /// In en, this message translates to:
  /// **'We\'re building a richer onboarding journey to learn about your goals, milestones, and day-to-day needs. For now, start a conversation with Sure in the Assistant tab and tell it where you are in your financial journey.'**
  String get ds4aIntroBody;

  /// Nav-bar action on the debug log screen that opens the share sheet with the logs.
  ///
  /// In en, this message translates to:
  /// **'Share logs'**
  String get ds4tLogShare;

  /// Chip on the debug log screen that keeps the list scrolled to the newest entry.
  ///
  /// In en, this message translates to:
  /// **'Auto-scroll'**
  String get ds4tLogAutoScroll;

  /// Row on the account calendar showing the selected month's net change.
  ///
  /// In en, this message translates to:
  /// **'Monthly change'**
  String get ds4tCalendarMonthlyChange;

  /// Empty state on the account calendar when there is no asset (or liability) account.
  ///
  /// In en, this message translates to:
  /// **'No accounts of this type'**
  String get ds4tCalendarNoAccounts;

  /// Title of the empty state on the Export data screen.
  ///
  /// In en, this message translates to:
  /// **'No exports yet'**
  String get ds4dExportEmptyTitle;

  /// Body of the empty state on the Export data screen.
  ///
  /// In en, this message translates to:
  /// **'Create one to get a copy of your data.'**
  String get ds4dExportEmptyBody;

  /// Section header above the date, number, sign and separator format rows in the CSV import's column-mapping step.
  ///
  /// In en, this message translates to:
  /// **'Formats'**
  String get ds4dFormatsHeader;

  /// Value of a picker row (e.g. Account) when nothing is chosen yet.
  ///
  /// In en, this message translates to:
  /// **'Choose'**
  String get ds4dChoose;

  /// Value of the Transfer row in the transaction sheet when money went out to the other account.
  ///
  /// In en, this message translates to:
  /// **'To {account}'**
  String txnParityTransferTo(String account);

  /// Value of the Transfer row in the transaction sheet when money came in from the other account.
  ///
  /// In en, this message translates to:
  /// **'From {account}'**
  String txnParityTransferFrom(String account);

  /// Stands in for the other account's name in the Transfer row when the server does not send it.
  ///
  /// In en, this message translates to:
  /// **'another account'**
  String get txnParityTransferOtherAccount;

  /// Title of the read-only row showing how budgets and reports treat this transaction.
  ///
  /// In en, this message translates to:
  /// **'Budgets and reports'**
  String get txnParityBudgetsTitle;

  /// Budgets and reports value: the transaction is excluded from budgets and reports.
  ///
  /// In en, this message translates to:
  /// **'Excluded'**
  String get txnParityBudgetsExcluded;

  /// Budgets and reports value: a one-time transaction.
  ///
  /// In en, this message translates to:
  /// **'One-time'**
  String get txnParityBudgetsOneTime;

  /// Budgets and reports value: a transfer between accounts, left out of totals.
  ///
  /// In en, this message translates to:
  /// **'Transfer, not counted'**
  String get txnParityBudgetsFundsMovement;

  /// Budgets and reports value: a credit card payment, left out of totals.
  ///
  /// In en, this message translates to:
  /// **'Card payment, not counted'**
  String get txnParityBudgetsCcPayment;

  /// Budgets and reports value: a loan payment or investment contribution counted as spending.
  ///
  /// In en, this message translates to:
  /// **'Counted as expense'**
  String get txnParityBudgetsCountedExpense;

  /// Budgets and reports value: a normal transaction counted in budgets and reports.
  ///
  /// In en, this message translates to:
  /// **'Included'**
  String get txnParityBudgetsIncluded;

  /// Subtitle under the Budgets and reports row; tapping opens the transaction on the web.
  ///
  /// In en, this message translates to:
  /// **'Change on the web'**
  String get txnParityChangeOnWeb;

  /// Row in the transaction sheet that creates a recurring transaction from this one.
  ///
  /// In en, this message translates to:
  /// **'Mark as recurring'**
  String get txnParityMarkRecurring;

  /// Note under the Recurring row when offline.
  ///
  /// In en, this message translates to:
  /// **'Recurring needs an internet connection.'**
  String get txnParityRecurringOffline;

  /// Subtitle under 'Open on the web' in the transaction sheet, naming what lives on the web.
  ///
  /// In en, this message translates to:
  /// **'Attachments, transfer matching and more'**
  String get txnParityOpenOnWebSubtitle;

  /// Bills section header: bills past their due date.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get billsSectionOverdue;

  /// Bills section header: bills still due this month.
  ///
  /// In en, this message translates to:
  /// **'Due this month'**
  String get billsSectionDue;

  /// Folded Bills section header with the number of bills paid this month.
  ///
  /// In en, this message translates to:
  /// **'Paid this month · {count}'**
  String billsSectionPaid(int count);

  /// Bills section header: bills due after this month.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get billsSectionLater;

  /// Folded Bills section header with the number of paused bills.
  ///
  /// In en, this message translates to:
  /// **'Paused · {count}'**
  String billsSectionPaused(int count);

  /// Link that unfolds a Bills section.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get billsShow;

  /// Link that folds a Bills section.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get billsHide;

  /// Text after the big amount in the Bills summary, e.g. '$420.00 left to pay'.
  ///
  /// In en, this message translates to:
  /// **'left to pay'**
  String get billsLeftToPay;

  /// Line under the Bills summary amount, e.g. '$80.00 paid of $500.00 · 2 of 6 bills'.
  ///
  /// In en, this message translates to:
  /// **'{paid} paid of {total} · {paidCount} of {billCount, plural, =1{1 bill} other{{billCount} bills}}'**
  String billsPaidOf(String paid, String total, int paidCount, int billCount);

  /// Note under the Bills summary when some bills are in another currency and left out of the totals.
  ///
  /// In en, this message translates to:
  /// **'Also {count, plural, =1{1 bill} other{{count} bills}} in other currencies'**
  String billsOtherCurrencies(int count);

  /// Overdue bill row subtitle, e.g. 'Due Nov 3'.
  ///
  /// In en, this message translates to:
  /// **'Due {date}'**
  String billsDueOn(String date);

  /// Paid bill row subtitle, e.g. 'Paid Nov 5'.
  ///
  /// In en, this message translates to:
  /// **'Paid {date}'**
  String billsPaidOn(String date);

  /// Bill row subtitle part when the bill is paid automatically.
  ///
  /// In en, this message translates to:
  /// **'Autopay'**
  String get billsAutopay;

  /// Chip on a bill row whose type is subscription.
  ///
  /// In en, this message translates to:
  /// **'Subscription'**
  String get billsTypeSubscription;

  /// Chip on a bill row whose type is installment.
  ///
  /// In en, this message translates to:
  /// **'Installment'**
  String get billsTypeInstallment;

  /// Chip on a bill row with a free trial ending on a future date.
  ///
  /// In en, this message translates to:
  /// **'Trial ends {date}'**
  String billsTrialEnds(String date);

  /// Chip on a bill row that renews on a future date.
  ///
  /// In en, this message translates to:
  /// **'Renews {date}'**
  String billsRenews(String date);

  /// Small button on a bill row that opens its payment page in the browser.
  ///
  /// In en, this message translates to:
  /// **'Pay'**
  String get billsPay;

  /// Screen reader label of the Pay button on a bill row.
  ///
  /// In en, this message translates to:
  /// **'Open the payment page for {name}'**
  String billsPaySemantics(String name);

  /// Bills empty state title.
  ///
  /// In en, this message translates to:
  /// **'No bills yet'**
  String get billsEmptyTitle;

  /// Bills empty state body.
  ///
  /// In en, this message translates to:
  /// **'Mark a transaction as recurring, or find bills from your history on the web.'**
  String get billsEmptyBody;

  /// Bills empty state button that opens the web Bills page.
  ///
  /// In en, this message translates to:
  /// **'Find bills on the web'**
  String get billsFindOnWeb;

  /// Bills error state title.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load bills'**
  String get billsLoadFailed;

  /// Snackbar when a refresh fails and the last loaded bills stay on screen.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t refresh bills.'**
  String get billsRefreshFailed;

  /// Bills offline state title, when nothing was loaded yet.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline'**
  String get billsOfflineTitle;

  /// Bills offline state body.
  ///
  /// In en, this message translates to:
  /// **'Bills need an internet connection.'**
  String get billsOfflineBody;

  /// Swipe action on one connection: sync it now.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get spdConnectionSyncNow;

  /// Swipe action and confirm button: disconnect one bank or broker connection.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get spdConnectionDisconnect;

  /// Title of the confirm dialog before disconnecting a connection.
  ///
  /// In en, this message translates to:
  /// **'Disconnect {name}?'**
  String spdConnectionDisconnectTitle(String name);

  /// Body of the confirm dialog before disconnecting a connection.
  ///
  /// In en, this message translates to:
  /// **'Its accounts stop syncing. You can connect it again on the web.'**
  String get spdConnectionDisconnectBody;

  /// Status of a connection the server will delete shortly.
  ///
  /// In en, this message translates to:
  /// **'Scheduled for deletion'**
  String get spdConnectionStatusScheduled;

  /// Error when the server cannot sync this connection type (FinanceKit).
  ///
  /// In en, this message translates to:
  /// **'This connection updates from your device, not from the server. Manage it on the web.'**
  String get spdConnectionErrorSyncNotSupported;

  /// Error when the server cannot disconnect this connection type (FinanceKit).
  ///
  /// In en, this message translates to:
  /// **'This connection can\'t be disconnected here. Disconnect it on the web.'**
  String get spdConnectionErrorDisconnectNotSupported;

  /// Error when a sync needs an interactive security code (Sophtron).
  ///
  /// In en, this message translates to:
  /// **'This connection needs a security code to sync. Sync it on the web.'**
  String get spdConnectionErrorManualSync;

  /// Error when a connection was never authorized or lost its authorization (TrueLayer).
  ///
  /// In en, this message translates to:
  /// **'This connection isn\'t authorized. Reconnect it on the web.'**
  String get spdConnectionErrorNotConnected;

  /// Error when a connection needs the user to log in again (Trade Republic).
  ///
  /// In en, this message translates to:
  /// **'This connection needs a new login. Log in again on the web.'**
  String get spdConnectionErrorReconnect;

  /// Error when disconnecting failed because accounts could not be unlinked.
  ///
  /// In en, this message translates to:
  /// **'Some accounts couldn\'t be unlinked, so the connection is still connected. Try again on the web.'**
  String get spdConnectionErrorUnlinkFailed;

  /// Error when the user may not sync or disconnect this connection.
  ///
  /// In en, this message translates to:
  /// **'Only a family admin, or for Plaid the person who connected it, can manage this connection.'**
  String get spdConnectionErrorForbidden;

  /// Error when the app's API access is read-only (403 insufficient_scope).
  ///
  /// In en, this message translates to:
  /// **'This sign-in can only read data. Manage the connection on the web.'**
  String get spdConnectionErrorScope;

  /// Generic error when syncing or disconnecting a connection failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update the connection.'**
  String get spdConnectionActionFailed;

  /// Error when a write fails because the sign-in has read-only scope (403 insufficient_scope).
  ///
  /// In en, this message translates to:
  /// **'This sign-in can only view data. Sign in again with full access to make changes.'**
  String get spmReadOnlyAccess;

  /// Title of the edit category sheet.
  ///
  /// In en, this message translates to:
  /// **'Edit category'**
  String get spmCategoryEdit;

  /// Note in the edit category sheet: the icon can only be changed on the web.
  ///
  /// In en, this message translates to:
  /// **'Change the icon on the web.'**
  String get spmCategoryIconHintEdit;

  /// Snackbar after a category was edited.
  ///
  /// In en, this message translates to:
  /// **'Category saved'**
  String get spmCategorySaved;

  /// Snackbar after a category was deleted.
  ///
  /// In en, this message translates to:
  /// **'Category deleted'**
  String get spmCategoryDeleted;

  /// Destructive button in the edit category sheet and in the delete sheet.
  ///
  /// In en, this message translates to:
  /// **'Delete category'**
  String get spmCategoryDelete;

  /// Title of the delete category sheet.
  ///
  /// In en, this message translates to:
  /// **'Delete “{name}”?'**
  String spmCategoryDeleteTitle(String name);

  /// Delete category sheet: what happens to the transactions.
  ///
  /// In en, this message translates to:
  /// **'Its transactions move to the category you pick below, or stay uncategorized. This can\'t be undone.'**
  String get spmCategoryDeleteBody;

  /// Delete category sheet: what happens to the subcategories.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Its subcategory becomes a top-level category.} other{Its {count} subcategories become top-level categories.}}'**
  String spmCategoryDeleteSubcategories(int count);

  /// Section header above the replacement category list in the delete sheet.
  ///
  /// In en, this message translates to:
  /// **'Move transactions to'**
  String get spmCategoryDeleteMoveTo;

  /// Delete category sheet option: don't move the transactions to another category.
  ///
  /// In en, this message translates to:
  /// **'Leave uncategorized'**
  String get spmCategoryDeleteUncategorized;

  /// Title of the edit merchant sheet.
  ///
  /// In en, this message translates to:
  /// **'Edit merchant'**
  String get spmMerchantEdit;

  /// Snackbar after a merchant was edited.
  ///
  /// In en, this message translates to:
  /// **'Merchant saved'**
  String get spmMerchantSaved;

  /// Snackbar after a merchant was deleted.
  ///
  /// In en, this message translates to:
  /// **'Merchant deleted'**
  String get spmMerchantDeleted;

  /// Destructive button in the edit merchant sheet.
  ///
  /// In en, this message translates to:
  /// **'Delete merchant'**
  String get spmMerchantDelete;

  /// Title of the delete merchant confirmation.
  ///
  /// In en, this message translates to:
  /// **'Delete “{name}”?'**
  String spmMerchantDeleteTitle(String name);

  /// Body of the delete merchant confirmation.
  ///
  /// In en, this message translates to:
  /// **'Its transactions keep their details but lose the merchant, and its recurring transactions are removed. This can\'t be undone.'**
  String get spmMerchantDeleteBody;

  /// Profile screen: section header of the user's own fields.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get spmProfileYou;

  /// Profile screen: first name field label.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get spmProfileFirstName;

  /// Profile screen: last name field label.
  ///
  /// In en, this message translates to:
  /// **'Last name'**
  String get spmProfileLastName;

  /// Profile screen: read-only email row.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get spmProfileEmail;

  /// Profile screen: row that opens the web security settings.
  ///
  /// In en, this message translates to:
  /// **'Change on the web'**
  String get spmProfileChangeOnWeb;

  /// Profile screen: subtitle of the Change on the web row.
  ///
  /// In en, this message translates to:
  /// **'Email, password and MFA'**
  String get spmProfileChangeOnWebSubtitle;

  /// Profile screen: language picker row, for the user and for the household.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get spmProfileLanguage;

  /// Profile screen: language option that follows the household or browser.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get spmProfileLanguageAuto;

  /// Profile screen: default chart period picker row.
  ///
  /// In en, this message translates to:
  /// **'Default period'**
  String get spmProfileDefaultPeriod;

  /// Profile screen: section header of the household preferences.
  ///
  /// In en, this message translates to:
  /// **'Household'**
  String get spmProfileHousehold;

  /// Profile screen: read-only household name row.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get spmProfileHouseholdName;

  /// Profile screen: household currency picker row.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get spmProfileCurrency;

  /// Profile screen: household country picker row.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get spmProfileCountry;

  /// Profile screen: household time zone picker row.
  ///
  /// In en, this message translates to:
  /// **'Time zone'**
  String get spmProfileTimezone;

  /// Profile screen: household date format picker row.
  ///
  /// In en, this message translates to:
  /// **'Date format'**
  String get spmProfileDateFormat;

  /// Profile screen: note under the household group.
  ///
  /// In en, this message translates to:
  /// **'Household settings apply to everyone in your household.'**
  String get spmProfileHouseholdFooter;

  /// Profile screen: value of a preference the server has no value for.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get spmProfileNotSet;

  /// Snackbar after the profile was saved.
  ///
  /// In en, this message translates to:
  /// **'Profile saved'**
  String get spmProfileSaved;

  /// Profile screen: error state when GET /users/me fails.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your profile.'**
  String get spmProfileLoadFailed;

  /// Default period option (Period last_day).
  ///
  /// In en, this message translates to:
  /// **'Last day'**
  String get spmPeriodLastDay;

  /// Default period option (Period current_week).
  ///
  /// In en, this message translates to:
  /// **'Current week'**
  String get spmPeriodCurrentWeek;

  /// Default period option (Period last_7_days).
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get spmPeriodLast7Days;

  /// Default period option (Period current_month).
  ///
  /// In en, this message translates to:
  /// **'Current month'**
  String get spmPeriodCurrentMonth;

  /// Default period option (Period last_month).
  ///
  /// In en, this message translates to:
  /// **'Last month'**
  String get spmPeriodLastMonth;

  /// Default period option (Period last_30_days).
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get spmPeriodLast30Days;

  /// Default period option (Period last_90_days).
  ///
  /// In en, this message translates to:
  /// **'Last 90 days'**
  String get spmPeriodLast90Days;

  /// Default period option (Period current_year).
  ///
  /// In en, this message translates to:
  /// **'Current year'**
  String get spmPeriodCurrentYear;

  /// Default period option (Period last_365_days).
  ///
  /// In en, this message translates to:
  /// **'Last 365 days'**
  String get spmPeriodLast365Days;

  /// Default period option (Period last_5_years).
  ///
  /// In en, this message translates to:
  /// **'Last 5 years'**
  String get spmPeriodLast5Years;

  /// Default period option (Period last_10_years).
  ///
  /// In en, this message translates to:
  /// **'Last 10 years'**
  String get spmPeriodLast10Years;

  /// Default period option (Period all_time).
  ///
  /// In en, this message translates to:
  /// **'All time'**
  String get spmPeriodAllTime;

  /// Goals list section header for active goals.
  ///
  /// In en, this message translates to:
  /// **'Active · {count}'**
  String spgSectionActive(int count);

  /// Collapsed goals row for paused goals.
  ///
  /// In en, this message translates to:
  /// **'Paused · {count}'**
  String spgSectionPaused(int count);

  /// Collapsed goals row for completed goals.
  ///
  /// In en, this message translates to:
  /// **'Completed · {count}'**
  String spgSectionCompleted(int count);

  /// Collapsed goals row for archived goals.
  ///
  /// In en, this message translates to:
  /// **'Archived · {count}'**
  String spgSectionArchived(int count);

  /// Title of the new goal sheet and label of the + button.
  ///
  /// In en, this message translates to:
  /// **'New goal'**
  String get spgNewGoal;

  /// Title of the edit goal sheet.
  ///
  /// In en, this message translates to:
  /// **'Edit goal'**
  String get spgEditGoal;

  /// Action of the new goal sheet.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get spgCreate;

  /// Goals empty state title.
  ///
  /// In en, this message translates to:
  /// **'No goals yet'**
  String get spgEmptyTitle;

  /// Goals empty state body.
  ///
  /// In en, this message translates to:
  /// **'Set a target, link the accounts you save into, and watch your progress add up.'**
  String get spgEmptyBody;

  /// Goals empty state button.
  ///
  /// In en, this message translates to:
  /// **'Create your first goal'**
  String get spgCreateFirst;

  /// Shown when the server answers 403 feature_disabled for goals.
  ///
  /// In en, this message translates to:
  /// **'Goals are a preview feature'**
  String get spgPreviewTitle;

  /// Body of the goals preview-feature empty state.
  ///
  /// In en, this message translates to:
  /// **'Goals need preview features, which are turned off for your account.'**
  String get spgPreviewBody;

  /// Button opening the web preferences to turn on preview features.
  ///
  /// In en, this message translates to:
  /// **'Turn on preview features on the web'**
  String get spgPreviewAction;

  /// Goals load error.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your goals'**
  String get spgLoadFailed;

  /// Goal card due date, e.g. Due Apr 2027.
  ///
  /// In en, this message translates to:
  /// **'Due {date}'**
  String spgDue(String date);

  /// A goal without a target date.
  ///
  /// In en, this message translates to:
  /// **'No date'**
  String get spgNoDate;

  /// Goal card sub line for a reserve (maintained goal), which has no date.
  ///
  /// In en, this message translates to:
  /// **'Reserve'**
  String get spgReserve;

  /// A goal whose target date has passed.
  ///
  /// In en, this message translates to:
  /// **'Past due'**
  String get spgPastDue;

  /// Days until a goal's target date.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day left} other{{count} days left}}'**
  String spgDaysLeft(int count);

  /// Months until a goal's target date.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 month left} other{{count} months left}}'**
  String spgMonthsLeft(int count);

  /// Goal card progress amounts, e.g. $3,100 of $5,000.
  ///
  /// In en, this message translates to:
  /// **'{current} of {target}'**
  String spgAmountOf(String current, String target);

  /// Goal behind pace: extra per month needed.
  ///
  /// In en, this message translates to:
  /// **'Save {amount}/mo to catch up'**
  String spgCatchUp(String amount);

  /// Chip on a goal card with open pledges.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 pending pledge} other{{count} pending pledges}}'**
  String spgPendingPledges(int count);

  /// Goal status.
  ///
  /// In en, this message translates to:
  /// **'On track'**
  String get spgStatusOnTrack;

  /// Goal status.
  ///
  /// In en, this message translates to:
  /// **'Behind'**
  String get spgStatusBehind;

  /// Goal status.
  ///
  /// In en, this message translates to:
  /// **'Reached'**
  String get spgStatusReached;

  /// Goal status for a goal without a target date.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get spgStatusOpen;

  /// Goal status for a dated goal whose linked accounts lack the balance history to measure a pace.
  ///
  /// In en, this message translates to:
  /// **'Pace unknown'**
  String get spgStatusPaceUnknown;

  /// Goal status for a reserve at its target.
  ///
  /// In en, this message translates to:
  /// **'Reserve intact'**
  String get spgStatusFunded;

  /// Goal status for a reserve below its target.
  ///
  /// In en, this message translates to:
  /// **'Needs topping up'**
  String get spgStatusDepleted;

  /// Goal status.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get spgStatusPaused;

  /// Goal status.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get spgStatusCompleted;

  /// Goal status.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get spgStatusArchived;

  /// Goal detail hero under the amount.
  ///
  /// In en, this message translates to:
  /// **'of {target}'**
  String spgOfTarget(String target);

  /// Goal detail hero under the amount, with the target date.
  ///
  /// In en, this message translates to:
  /// **'of {target} · due {date}'**
  String spgOfTargetDue(String target, String date);

  /// Button and sheet title for recording a pledge on a goal.
  ///
  /// In en, this message translates to:
  /// **'I saved toward this'**
  String get spgSavedToward;

  /// Action of the pledge sheet.
  ///
  /// In en, this message translates to:
  /// **'Record'**
  String get spgPledgeRecord;

  /// Pledge sheet account row.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get spgPledgeFrom;

  /// Note under the pledge sheet.
  ///
  /// In en, this message translates to:
  /// **'Sure confirms it once the money shows up in that account.'**
  String get spgPledgeHint;

  /// Goal detail section header.
  ///
  /// In en, this message translates to:
  /// **'Pending pledges'**
  String get spgPendingHeader;

  /// Pending pledge row title.
  ///
  /// In en, this message translates to:
  /// **'{amount} from {account}'**
  String spgPledgeFromAccount(String amount, String account);

  /// Pending pledge row title when the account is not visible.
  ///
  /// In en, this message translates to:
  /// **'{amount} pledged'**
  String spgPledgeAmount(String amount);

  /// Pending transfer pledge sub line.
  ///
  /// In en, this message translates to:
  /// **'Confirms when it shows up'**
  String get spgPledgeConfirmsTransfer;

  /// Pending manual-save pledge sub line.
  ///
  /// In en, this message translates to:
  /// **'Confirms on your next balance update'**
  String get spgPledgeConfirmsManual;

  /// Pending pledge sub line with its expiry date.
  ///
  /// In en, this message translates to:
  /// **'{confirm} · expires {date}'**
  String spgPledgeExpires(String confirm, String date);

  /// Extends a pending pledge by 7 days.
  ///
  /// In en, this message translates to:
  /// **'Extend'**
  String get spgPledgeExtend;

  /// Snackbar after extending a pledge.
  ///
  /// In en, this message translates to:
  /// **'Pledge extended by 7 days'**
  String get spgPledgeExtended;

  /// Confirm dialog title.
  ///
  /// In en, this message translates to:
  /// **'Cancel this pledge?'**
  String get spgPledgeCancelTitle;

  /// Confirm dialog body.
  ///
  /// In en, this message translates to:
  /// **'The {amount} pledge will be removed. You can record a new one anytime.'**
  String spgPledgeCancelBody(String amount);

  /// Confirm dialog action and the cancel button's tooltip.
  ///
  /// In en, this message translates to:
  /// **'Cancel pledge'**
  String get spgPledgeCancelConfirm;

  /// Dismisses the cancel pledge dialog.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get spgPledgeKeep;

  /// Snackbar after cancelling a pledge.
  ///
  /// In en, this message translates to:
  /// **'Pledge cancelled'**
  String get spgPledgeCancelled;

  /// Snackbar after recording a pledge.
  ///
  /// In en, this message translates to:
  /// **'Pledge recorded'**
  String get spgPledgeSaved;

  /// Goal detail section header.
  ///
  /// In en, this message translates to:
  /// **'Funding accounts'**
  String get spgFundingHeader;

  /// A funding account the goal claims in full; placeholder of the earmark field.
  ///
  /// In en, this message translates to:
  /// **'Whole balance'**
  String get spgWholeBalance;

  /// Goal detail section header for the pace figures.
  ///
  /// In en, this message translates to:
  /// **'Plan'**
  String get spgPlanHeader;

  /// Goal detail row.
  ///
  /// In en, this message translates to:
  /// **'Monthly target'**
  String get spgMonthlyTarget;

  /// Goal detail row: average monthly savings.
  ///
  /// In en, this message translates to:
  /// **'Pace'**
  String get spgPace;

  /// An amount per month.
  ///
  /// In en, this message translates to:
  /// **'{amount}/mo'**
  String spgPerMonth(String amount);

  /// Goal detail row.
  ///
  /// In en, this message translates to:
  /// **'Projected completion'**
  String get spgProjected;

  /// Goal detail row.
  ///
  /// In en, this message translates to:
  /// **'Time left'**
  String get spgTimeLeft;

  /// Goal notes field and section.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get spgNotes;

  /// Goal detail footer link.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get spgEdit;

  /// Goal detail footer link to the web goal page.
  ///
  /// In en, this message translates to:
  /// **'Pause or archive on the web'**
  String get spgLifecycleOnWeb;

  /// Destructive button on the goal detail.
  ///
  /// In en, this message translates to:
  /// **'Delete goal'**
  String get spgDelete;

  /// Confirm dialog title.
  ///
  /// In en, this message translates to:
  /// **'Delete goal?'**
  String get spgDeleteTitle;

  /// Confirm dialog body.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"? Its pledges are removed too. This can\'t be undone.'**
  String spgDeleteBody(String name);

  /// Snackbar after deleting a goal.
  ///
  /// In en, this message translates to:
  /// **'Goal deleted'**
  String get spgDeleted;

  /// Snackbar after editing a goal.
  ///
  /// In en, this message translates to:
  /// **'Goal saved'**
  String get spgSaved;

  /// Snackbar after creating a goal.
  ///
  /// In en, this message translates to:
  /// **'Goal created'**
  String get spgCreated;

  /// Goal form row and sheet title for picking the icon and color.
  ///
  /// In en, this message translates to:
  /// **'Icon and color'**
  String get spgIconAndColor;

  /// Goal icon picker header.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get spgIcon;

  /// Goal kind one_off.
  ///
  /// In en, this message translates to:
  /// **'One-off goal'**
  String get spgKindOneOff;

  /// Hint for the one-off goal kind.
  ///
  /// In en, this message translates to:
  /// **'Save toward something, then close it when you spend it.'**
  String get spgKindOneOffHint;

  /// Goal kind maintained.
  ///
  /// In en, this message translates to:
  /// **'Reserve'**
  String get spgKindReserve;

  /// Hint for the reserve goal kind.
  ///
  /// In en, this message translates to:
  /// **'A balance to keep, like an emergency fund. It has no due date.'**
  String get spgKindReserveHint;

  /// Goal form field.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get spgName;

  /// Goal name placeholder.
  ///
  /// In en, this message translates to:
  /// **'Emergency fund'**
  String get spgNameHint;

  /// Goal form validation.
  ///
  /// In en, this message translates to:
  /// **'Enter a name'**
  String get spgNameRequired;

  /// Goal form target amount field.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get spgTarget;

  /// Amount validation in the goal and pledge forms.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount above zero'**
  String get spgTargetInvalid;

  /// Goal form target date row.
  ///
  /// In en, this message translates to:
  /// **'By'**
  String get spgBy;

  /// Goal form section of funding accounts.
  ///
  /// In en, this message translates to:
  /// **'Fund from'**
  String get spgFundFrom;

  /// Hint above the funding accounts.
  ///
  /// In en, this message translates to:
  /// **'Leave an amount blank to use the account\'s whole balance.'**
  String get spgFundFromHint;

  /// Shown when the user has no account that can fund a goal.
  ///
  /// In en, this message translates to:
  /// **'Add a cash, investment or crypto account to fund a goal.'**
  String get spgNoFundable;

  /// Goal form validation.
  ///
  /// In en, this message translates to:
  /// **'Pick at least one account to fund this goal.'**
  String get spgAccountsRequired;

  /// Link under the budget hero that opens the sheet for the month's total budget and expected income.
  ///
  /// In en, this message translates to:
  /// **'Edit totals'**
  String get spbEditTotals;

  /// Row label in the Edit totals sheet: the month's total spending budget.
  ///
  /// In en, this message translates to:
  /// **'Total budget'**
  String get spbTotalBudget;

  /// Row label in the Edit totals sheet: the income expected this month.
  ///
  /// In en, this message translates to:
  /// **'Expected income'**
  String get spbExpectedIncome;

  /// Line under the amount in the budget category sheet for the current month.
  ///
  /// In en, this message translates to:
  /// **'Spent {amount} this month'**
  String spbSpentThisMonth(String amount);

  /// Line under the amount in the budget category sheet for a past or future month.
  ///
  /// In en, this message translates to:
  /// **'Spent {amount}'**
  String spbSpentInPeriod(String amount);

  /// Switch row in the budget category sheet: carry what is left to next month.
  ///
  /// In en, this message translates to:
  /// **'Roll over unused amount'**
  String get spbRollover;

  /// Row in the budget category sheet that opens the category's transactions for the month.
  ///
  /// In en, this message translates to:
  /// **'Transactions'**
  String get spbTransactions;

  /// Shown when the server refuses a budget change because the budget is shared with the user read-only (403 forbidden).
  ///
  /// In en, this message translates to:
  /// **'This budget is shared with you read-only.'**
  String get spbSharedReadOnly;

  /// Validation error for a budget amount that is not a number or is negative.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount of 0 or more.'**
  String get spbInvalidAmount;

  /// Generic error when saving a budget or budget category failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the budget.'**
  String get spbSaveFailed;

  /// Snackbar after a budget or budget category was saved.
  ///
  /// In en, this message translates to:
  /// **'Budget saved'**
  String get spbSaved;

  /// Rules list row that opens the web rules page, on servers where rules can be created in the app.
  ///
  /// In en, this message translates to:
  /// **'Reorder rules on the web'**
  String get sprRulesReorderOnWeb;

  /// Rules list empty state body when rules can be created in the app.
  ///
  /// In en, this message translates to:
  /// **'Rules categorize, tag and rename transactions automatically. Tap + to create one.'**
  String get sprRulesEmptyBody;

  /// Rule editor sheet title for a new rule; also the + button label.
  ///
  /// In en, this message translates to:
  /// **'New rule'**
  String get sprRuleNew;

  /// Rule editor sheet title for an existing rule.
  ///
  /// In en, this message translates to:
  /// **'Edit rule'**
  String get sprRuleEdit;

  /// Rule editor row label for the rule name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get sprRuleName;

  /// Placeholder of the optional rule name field.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get sprRuleNameHint;

  /// Rule editor section header above the conditions.
  ///
  /// In en, this message translates to:
  /// **'If a transaction'**
  String get sprRuleIfHeader;

  /// Rule editor section header above the actions.
  ///
  /// In en, this message translates to:
  /// **'Then'**
  String get sprRuleThenHeader;

  /// Rule editor row that adds a condition.
  ///
  /// In en, this message translates to:
  /// **'Add condition'**
  String get sprRuleAddCondition;

  /// Rule editor row that adds a group of conditions matched with all/any.
  ///
  /// In en, this message translates to:
  /// **'Add condition group'**
  String get sprRuleAddGroup;

  /// Rule editor row that adds an action.
  ///
  /// In en, this message translates to:
  /// **'Add action'**
  String get sprRuleAddAction;

  /// Rule editor note when the rule has no conditions.
  ///
  /// In en, this message translates to:
  /// **'No conditions: the rule applies to every transaction.'**
  String get sprRuleNoConditions;

  /// Accessibility label of the remove button on a condition, group or action.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get sprRuleRemove;

  /// Title of the sheet that picks what a condition looks at (name, amount, category...).
  ///
  /// In en, this message translates to:
  /// **'Field'**
  String get sprRulePickField;

  /// Title of the sheet that picks a condition's operator (contains, is, more than...).
  ///
  /// In en, this message translates to:
  /// **'Comparison'**
  String get sprRulePickOperator;

  /// Title of the sheet that edits a condition or action value.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get sprRulePickValue;

  /// Title of the sheet that picks an action type.
  ///
  /// In en, this message translates to:
  /// **'Action'**
  String get sprRulePickAction;

  /// Title of the sheet that picks all/any for a condition group.
  ///
  /// In en, this message translates to:
  /// **'Match'**
  String get sprRulePickGroup;

  /// Placeholder pill for a condition or action value not set yet.
  ///
  /// In en, this message translates to:
  /// **'Choose…'**
  String get sprRuleChooseValue;

  /// Placeholder of the text value field.
  ///
  /// In en, this message translates to:
  /// **'Enter a value'**
  String get sprRuleEnterValue;

  /// Value pill of an add-tags action with several tags.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 tag} other{{count} tags}}'**
  String sprRuleTagsCount(int count);

  /// Condition operator pill: like (contains).
  ///
  /// In en, this message translates to:
  /// **'contains'**
  String get sprOpLike;

  /// Condition operator pill: not_like.
  ///
  /// In en, this message translates to:
  /// **'doesn\'t contain'**
  String get sprOpNotLike;

  /// Condition operator pill: starts_with.
  ///
  /// In en, this message translates to:
  /// **'starts with'**
  String get sprOpStartsWith;

  /// Condition operator pill: ends_with.
  ///
  /// In en, this message translates to:
  /// **'ends with'**
  String get sprOpEndsWith;

  /// Condition operator pill: matches_regex.
  ///
  /// In en, this message translates to:
  /// **'matches the pattern'**
  String get sprOpRegex;

  /// Condition operator pill: = (equal to).
  ///
  /// In en, this message translates to:
  /// **'is'**
  String get sprOpEquals;

  /// Condition operator pill: != (not equal to).
  ///
  /// In en, this message translates to:
  /// **'is not'**
  String get sprOpNotEquals;

  /// Condition operator pill: is_null.
  ///
  /// In en, this message translates to:
  /// **'is empty'**
  String get sprOpEmpty;

  /// Condition operator pill: is_not_null.
  ///
  /// In en, this message translates to:
  /// **'is not empty'**
  String get sprOpNotEmpty;

  /// Condition operator pill: >.
  ///
  /// In en, this message translates to:
  /// **'is more than'**
  String get sprOpGreater;

  /// Condition operator pill: >=.
  ///
  /// In en, this message translates to:
  /// **'is at least'**
  String get sprOpAtLeast;

  /// Condition operator pill: <.
  ///
  /// In en, this message translates to:
  /// **'is less than'**
  String get sprOpLess;

  /// Condition operator pill: <=.
  ///
  /// In en, this message translates to:
  /// **'is at most'**
  String get sprOpAtMost;

  /// Action pill: set_transaction_category.
  ///
  /// In en, this message translates to:
  /// **'Set category'**
  String get sprActSetCategory;

  /// Action pill: set_transaction_tags.
  ///
  /// In en, this message translates to:
  /// **'Add tags'**
  String get sprActAddTags;

  /// Action pill: set_transaction_merchant.
  ///
  /// In en, this message translates to:
  /// **'Set merchant'**
  String get sprActSetMerchant;

  /// Action pill: set_transaction_name.
  ///
  /// In en, this message translates to:
  /// **'Rename to'**
  String get sprActRename;

  /// Action pill: set_investment_activity_label.
  ///
  /// In en, this message translates to:
  /// **'Set investment activity'**
  String get sprActActivity;

  /// Action pill: set_as_transfer_or_payment (value is an account).
  ///
  /// In en, this message translates to:
  /// **'Mark as transfer or payment to'**
  String get sprActTransfer;

  /// Note on a split action in the rule editor; the split is kept as is.
  ///
  /// In en, this message translates to:
  /// **'Edit the split on the web'**
  String get sprRuleSplitOnWeb;

  /// Rule editor error when saving without actions.
  ///
  /// In en, this message translates to:
  /// **'Add at least one action.'**
  String get sprRuleNeedsAction;

  /// Rule editor error when a condition or action has no value.
  ///
  /// In en, this message translates to:
  /// **'Fill in every value, or remove the row.'**
  String get sprRuleMissingValue;

  /// Rule editor error when a condition group is empty.
  ///
  /// In en, this message translates to:
  /// **'Add a condition to each group, or remove the group.'**
  String get sprRuleEmptyGroup;

  /// Error under the amount value field.
  ///
  /// In en, this message translates to:
  /// **'Enter a number.'**
  String get sprRuleAmountInvalid;

  /// Snackbar after saving a rule.
  ///
  /// In en, this message translates to:
  /// **'Rule saved'**
  String get sprRuleSaved;

  /// Snackbar after deleting a rule.
  ///
  /// In en, this message translates to:
  /// **'Rule deleted'**
  String get sprRuleDeleted;

  /// Primary button on the rule detail that runs the rule on existing transactions.
  ///
  /// In en, this message translates to:
  /// **'Apply to past transactions'**
  String get sprRuleApply;

  /// Shown while the server applies the rule.
  ///
  /// In en, this message translates to:
  /// **'Applying… this can take a few seconds.'**
  String get sprRuleApplying;

  /// Title of the apply confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Apply this rule?'**
  String get sprRuleApplyTitle;

  /// Apply dialog: how many transactions the rule matches.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{It will change 1 transaction.} other{It will change {count} transactions.}}'**
  String sprRuleApplyCount(int count);

  /// Apply dialog: active rules above this one run first.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 active rule runs before it.} other{{count} active rules run before it.}}'**
  String sprRuleApplyAbove(int count);

  /// Apply dialog line for an AI categorize action with the server's cost estimate (USD).
  ///
  /// In en, this message translates to:
  /// **'Uses AI categorization · about {cost}'**
  String sprRuleApplyAiCost(String cost);

  /// Apply dialog line for an AI categorize action when the server has no cost estimate.
  ///
  /// In en, this message translates to:
  /// **'Uses AI categorization · cost unknown'**
  String get sprRuleApplyAiNoCost;

  /// Confirm button of the apply dialog.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get sprRuleApplyConfirm;

  /// Result after applying a rule.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Changed 1 transaction} other{Changed {count} transactions}}'**
  String sprRuleApplied(int count);

  /// Apply failed with 409 rules_running.
  ///
  /// In en, this message translates to:
  /// **'Another rule is running. Try again in a moment.'**
  String get sprRuleApplyRunning;

  /// Rule detail footer link that opens the editor.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get sprRuleEditLink;

  /// Rule detail footer link that opens the editor prefilled as a new rule.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get sprRuleDuplicate;

  /// Rule detail footer link that deletes the rule.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get sprRuleDelete;

  /// Delete rule confirmation title.
  ///
  /// In en, this message translates to:
  /// **'Delete this rule?'**
  String get sprRuleDeleteTitle;

  /// Delete rule confirmation body.
  ///
  /// In en, this message translates to:
  /// **'Transactions it already changed stay as they are.'**
  String get sprRuleDeleteBody;

  /// Name prefilled when duplicating a named rule.
  ///
  /// In en, this message translates to:
  /// **'{name} (copy)'**
  String sprRuleCopyName(String name);

  /// Title of the add account sheet.
  ///
  /// In en, this message translates to:
  /// **'Add account'**
  String get spaAddAccount;

  /// Title of the edit account sheet and the account menu item.
  ///
  /// In en, this message translates to:
  /// **'Edit account'**
  String get spaEditAccount;

  /// Row on the add account sheet that opens bank connections on the web.
  ///
  /// In en, this message translates to:
  /// **'Connect a bank'**
  String get spaConnectBank;

  /// Subtitle of the Connect a bank row.
  ///
  /// In en, this message translates to:
  /// **'Link accounts on the web'**
  String get spaConnectBankSub;

  /// Section header above the manual account types.
  ///
  /// In en, this message translates to:
  /// **'Or add one by hand'**
  String get spaOrByHand;

  /// Account type (Depository) on the add account sheet.
  ///
  /// In en, this message translates to:
  /// **'Cash or bank'**
  String get spaTypeDepository;

  /// Account type on the add account sheet.
  ///
  /// In en, this message translates to:
  /// **'Investment'**
  String get spaTypeInvestment;

  /// Account type on the add account sheet.
  ///
  /// In en, this message translates to:
  /// **'Crypto'**
  String get spaTypeCrypto;

  /// Account type on the add account sheet.
  ///
  /// In en, this message translates to:
  /// **'Property'**
  String get spaTypeProperty;

  /// Account type on the add account sheet.
  ///
  /// In en, this message translates to:
  /// **'Vehicle'**
  String get spaTypeVehicle;

  /// Account type on the add account sheet.
  ///
  /// In en, this message translates to:
  /// **'Credit card'**
  String get spaTypeCreditCard;

  /// Account type on the add account sheet.
  ///
  /// In en, this message translates to:
  /// **'Loan'**
  String get spaTypeLoan;

  /// Account type on the add account sheet.
  ///
  /// In en, this message translates to:
  /// **'Other asset'**
  String get spaTypeOtherAsset;

  /// Account type on the add account sheet.
  ///
  /// In en, this message translates to:
  /// **'Other liability'**
  String get spaTypeOtherLiability;

  /// Back link from the account details step to the type step.
  ///
  /// In en, this message translates to:
  /// **'‹ Type'**
  String get spaBackToType;

  /// Action that creates the account.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get spaAdd;

  /// Label over the balance field for bank accounts.
  ///
  /// In en, this message translates to:
  /// **'Current balance'**
  String get spaCurrentBalance;

  /// Label over the balance field for assets.
  ///
  /// In en, this message translates to:
  /// **'Current value'**
  String get spaCurrentValue;

  /// Label over the balance field for liabilities.
  ///
  /// In en, this message translates to:
  /// **'Amount owed'**
  String get spaAmountOwed;

  /// Shown under a linked account's read-only balance.
  ///
  /// In en, this message translates to:
  /// **'Synced from your bank'**
  String get spaSyncedFromBank;

  /// Account name row.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get spaName;

  /// Placeholder of the account name field.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get spaNameHint;

  /// Validation error when the account name is empty.
  ///
  /// In en, this message translates to:
  /// **'Enter a name'**
  String get spaNameRequired;

  /// Validation error when the balance is empty.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount'**
  String get spaBalanceRequired;

  /// Validation error for a field that is not a number.
  ///
  /// In en, this message translates to:
  /// **'Enter a number'**
  String get spaInvalidNumber;

  /// Validation error for a field that needs a whole number.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number'**
  String get spaInvalidWholeNumber;

  /// Currency row of the account form.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get spaCurrency;

  /// Subtype row of the account form.
  ///
  /// In en, this message translates to:
  /// **'Subtype'**
  String get spaSubtype;

  /// Subtype row label for property accounts.
  ///
  /// In en, this message translates to:
  /// **'Property type'**
  String get spaPropertyType;

  /// Error when a property is added without a property type.
  ///
  /// In en, this message translates to:
  /// **'Choose a property type'**
  String get spaPropertyTypeRequired;

  /// Picker option for no value.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get spaNone;

  /// Placeholder of an optional field.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get spaOptional;

  /// Placeholder of a field in the edit form that keeps its current value when left empty.
  ///
  /// In en, this message translates to:
  /// **'Unchanged'**
  String get spaUnchanged;

  /// Credit card field.
  ///
  /// In en, this message translates to:
  /// **'Available credit'**
  String get spaAvailableCredit;

  /// Credit card annual percentage rate field.
  ///
  /// In en, this message translates to:
  /// **'APR'**
  String get spaApr;

  /// Credit card field.
  ///
  /// In en, this message translates to:
  /// **'Minimum payment'**
  String get spaMinimumPayment;

  /// Credit card field.
  ///
  /// In en, this message translates to:
  /// **'Annual fee'**
  String get spaAnnualFee;

  /// Credit card field.
  ///
  /// In en, this message translates to:
  /// **'Expiration date'**
  String get spaExpirationDate;

  /// Credit card statement close day field.
  ///
  /// In en, this message translates to:
  /// **'Statement closes'**
  String get spaStatementCloseDay;

  /// Credit card payment due day field.
  ///
  /// In en, this message translates to:
  /// **'Payment due'**
  String get spaDueDay;

  /// A day of the month in the statement day pickers.
  ///
  /// In en, this message translates to:
  /// **'Day {day}'**
  String spaDayOfMonth(int day);

  /// Loan field.
  ///
  /// In en, this message translates to:
  /// **'Interest rate'**
  String get spaInterestRate;

  /// Loan field.
  ///
  /// In en, this message translates to:
  /// **'Rate type'**
  String get spaRateType;

  /// Loan rate type.
  ///
  /// In en, this message translates to:
  /// **'Fixed'**
  String get spaRateFixed;

  /// Loan rate type.
  ///
  /// In en, this message translates to:
  /// **'Variable'**
  String get spaRateVariable;

  /// Loan rate type.
  ///
  /// In en, this message translates to:
  /// **'Adjustable'**
  String get spaRateAdjustable;

  /// Loan term field.
  ///
  /// In en, this message translates to:
  /// **'Term'**
  String get spaTerm;

  /// Unit after the loan term.
  ///
  /// In en, this message translates to:
  /// **'months'**
  String get spaMonthsSuffix;

  /// Loan origination date field.
  ///
  /// In en, this message translates to:
  /// **'Start date'**
  String get spaStartDate;

  /// Loan initial balance field.
  ///
  /// In en, this message translates to:
  /// **'Original amount'**
  String get spaOriginalAmount;

  /// Loan field.
  ///
  /// In en, this message translates to:
  /// **'Down payment'**
  String get spaDownPayment;

  /// Vehicle field.
  ///
  /// In en, this message translates to:
  /// **'Make'**
  String get spaMake;

  /// Vehicle field.
  ///
  /// In en, this message translates to:
  /// **'Model'**
  String get spaModel;

  /// Vehicle model year field.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get spaYear;

  /// Vehicle field.
  ///
  /// In en, this message translates to:
  /// **'Mileage'**
  String get spaMileage;

  /// Vehicle field.
  ///
  /// In en, this message translates to:
  /// **'Mileage unit'**
  String get spaMileageUnit;

  /// Mileage unit.
  ///
  /// In en, this message translates to:
  /// **'Miles'**
  String get spaMiles;

  /// Mileage unit.
  ///
  /// In en, this message translates to:
  /// **'Kilometers'**
  String get spaKilometers;

  /// Vehicle field.
  ///
  /// In en, this message translates to:
  /// **'Purchase price'**
  String get spaPurchasePrice;

  /// Vehicle field.
  ///
  /// In en, this message translates to:
  /// **'Purchase date'**
  String get spaPurchaseDate;

  /// Property field.
  ///
  /// In en, this message translates to:
  /// **'Year built'**
  String get spaYearBuilt;

  /// Property field.
  ///
  /// In en, this message translates to:
  /// **'Area'**
  String get spaArea;

  /// Property field.
  ///
  /// In en, this message translates to:
  /// **'Area unit'**
  String get spaAreaUnit;

  /// Area unit.
  ///
  /// In en, this message translates to:
  /// **'Square feet'**
  String get spaSquareFeet;

  /// Area unit.
  ///
  /// In en, this message translates to:
  /// **'Square meters'**
  String get spaSquareMeters;

  /// Section header for the property address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get spaAddress;

  /// Address line 1.
  ///
  /// In en, this message translates to:
  /// **'Street'**
  String get spaStreet;

  /// Address line 2.
  ///
  /// In en, this message translates to:
  /// **'Apt, suite'**
  String get spaStreet2;

  /// Address locality.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get spaCity;

  /// Address region.
  ///
  /// In en, this message translates to:
  /// **'State or region'**
  String get spaRegion;

  /// Address postal code.
  ///
  /// In en, this message translates to:
  /// **'Postal code'**
  String get spaPostalCode;

  /// Address country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get spaCountry;

  /// Crypto field.
  ///
  /// In en, this message translates to:
  /// **'Tax treatment'**
  String get spaTaxTreatment;

  /// Tax treatment.
  ///
  /// In en, this message translates to:
  /// **'Taxable'**
  String get spaTaxable;

  /// Tax treatment.
  ///
  /// In en, this message translates to:
  /// **'Tax-deferred'**
  String get spaTaxDeferred;

  /// Tax treatment.
  ///
  /// In en, this message translates to:
  /// **'Tax-exempt'**
  String get spaTaxExempt;

  /// Section header for rarely used account fields.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get spaMore;

  /// Institution name field.
  ///
  /// In en, this message translates to:
  /// **'Institution'**
  String get spaInstitution;

  /// Notes field.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get spaNotes;

  /// Opening balance date field.
  ///
  /// In en, this message translates to:
  /// **'Opening balance date'**
  String get spaOpeningDate;

  /// Switch row.
  ///
  /// In en, this message translates to:
  /// **'Exclude from reports'**
  String get spaExcludeFromReports;

  /// Depository subtype.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get spaSubCash;

  /// Depository subtype.
  ///
  /// In en, this message translates to:
  /// **'Checking'**
  String get spaSubChecking;

  /// Depository subtype.
  ///
  /// In en, this message translates to:
  /// **'Savings'**
  String get spaSubSavings;

  /// Depository subtype.
  ///
  /// In en, this message translates to:
  /// **'Health Savings Account'**
  String get spaSubHsa;

  /// Depository subtype.
  ///
  /// In en, this message translates to:
  /// **'Certificate of Deposit'**
  String get spaSubCd;

  /// Depository subtype.
  ///
  /// In en, this message translates to:
  /// **'Money Market'**
  String get spaSubMoneyMarket;

  /// Loan subtype.
  ///
  /// In en, this message translates to:
  /// **'Mortgage'**
  String get spaSubMortgage;

  /// Loan subtype.
  ///
  /// In en, this message translates to:
  /// **'Student Loan'**
  String get spaSubStudentLoan;

  /// Loan subtype.
  ///
  /// In en, this message translates to:
  /// **'Auto Loan'**
  String get spaSubAutoLoan;

  /// Loan subtype.
  ///
  /// In en, this message translates to:
  /// **'Home Equity Loan'**
  String get spaSubHomeEquity;

  /// Loan subtype.
  ///
  /// In en, this message translates to:
  /// **'Line of Credit'**
  String get spaSubLineOfCredit;

  /// Loan subtype.
  ///
  /// In en, this message translates to:
  /// **'Business Loan'**
  String get spaSubBusinessLoan;

  /// Loan subtype.
  ///
  /// In en, this message translates to:
  /// **'Other Loan'**
  String get spaSubOtherLoan;

  /// Crypto subtype.
  ///
  /// In en, this message translates to:
  /// **'Crypto Wallet'**
  String get spaSubWallet;

  /// Crypto subtype.
  ///
  /// In en, this message translates to:
  /// **'Crypto Exchange'**
  String get spaSubExchange;

  /// Property subtype.
  ///
  /// In en, this message translates to:
  /// **'Single Family Home'**
  String get spaSubSingleFamily;

  /// Property subtype.
  ///
  /// In en, this message translates to:
  /// **'Multi-Family Home'**
  String get spaSubMultiFamily;

  /// Property subtype.
  ///
  /// In en, this message translates to:
  /// **'Condominium'**
  String get spaSubCondo;

  /// Property subtype.
  ///
  /// In en, this message translates to:
  /// **'Townhouse'**
  String get spaSubTownhouse;

  /// Property subtype.
  ///
  /// In en, this message translates to:
  /// **'Investment Property'**
  String get spaSubInvestmentProperty;

  /// Property subtype.
  ///
  /// In en, this message translates to:
  /// **'Second Home'**
  String get spaSubSecondHome;

  /// Property subtype.
  ///
  /// In en, this message translates to:
  /// **'Apartment'**
  String get spaSubApartment;

  /// Property subtype.
  ///
  /// In en, this message translates to:
  /// **'Plot / Land'**
  String get spaSubPlot;

  /// Property subtype.
  ///
  /// In en, this message translates to:
  /// **'Commercial Property'**
  String get spaSubCommercial;

  /// Property subtype.
  ///
  /// In en, this message translates to:
  /// **'Agricultural Land'**
  String get spaSubAgriLand;

  /// Snackbar after creating an account.
  ///
  /// In en, this message translates to:
  /// **'Account added'**
  String get spaCreated;

  /// Snackbar after editing an account.
  ///
  /// In en, this message translates to:
  /// **'Account saved'**
  String get spaSaved;

  /// Fallback error when saving an account fails.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the account'**
  String get spaSaveFailed;

  /// Destructive button on the edit account sheet.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get spaDeleteAccount;

  /// Delete account confirmation title.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String spaDeleteConfirmTitle(String name);

  /// Delete account confirmation body.
  ///
  /// In en, this message translates to:
  /// **'Its transactions and history are removed. This can\'t be undone.'**
  String get spaDeleteConfirmBody;

  /// Snackbar after deleting an account.
  ///
  /// In en, this message translates to:
  /// **'Account deleted'**
  String get spaDeleted;

  /// Error when an account write fails because the sign-in is read-only (403 insufficient_scope).
  ///
  /// In en, this message translates to:
  /// **'This sign-in can only view data. Sign in again with full access to change accounts.'**
  String get spaReadOnlyAccess;

  /// Invest tab empty state body when accounts can be added in the app.
  ///
  /// In en, this message translates to:
  /// **'Add an investment or crypto account, or connect a brokerage.'**
  String get spaInvestEmptyBody;

  /// Goals summary tile: amount contributed in the last 30 days.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get sg2SummaryLast30;

  /// Goals summary tile subtitle: the prior 30 days' contributions.
  ///
  /// In en, this message translates to:
  /// **'vs {amount}'**
  String sg2SummaryVsPrior(String amount);

  /// Goals summary tile: what the goals need saved this month.
  ///
  /// In en, this message translates to:
  /// **'Needs this month'**
  String get sg2SummaryNeedsThisMonth;

  /// Goals summary tile subtitle: number of goals behind pace.
  ///
  /// In en, this message translates to:
  /// **'{count} behind'**
  String sg2SummaryBehind(int count);

  /// Goals summary On track tile value, e.g. 2 of 3.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total}'**
  String sg2SummaryOnTrackValue(int count, int total);

  /// Goals summary On track tile subtitle: goals that reached their target.
  ///
  /// In en, this message translates to:
  /// **'{count} reached'**
  String sg2SummaryReached(int count);

  /// Goals summary On track tile subtitle part: active goals whose pace can't be measured, left out of the X of Y fraction.
  ///
  /// In en, this message translates to:
  /// **'{count} with pace unknown'**
  String sg2SummaryPaceUnknown(int count);

  /// Goals summary row: total saved toward goals.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get sg2SummarySaved;

  /// Goals summary row value: saved / target.
  ///
  /// In en, this message translates to:
  /// **'{saved} / {target}'**
  String sg2SummarySavedValue(String saved, String target);

  /// Goal detail action and sheet title: record money spent from the goal.
  ///
  /// In en, this message translates to:
  /// **'Spend from this goal'**
  String get sg2ActionConsume;

  /// Goal detail action.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get sg2ActionPause;

  /// Goal detail action.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get sg2ActionResume;

  /// Goal detail action and confirm button.
  ///
  /// In en, this message translates to:
  /// **'Mark complete'**
  String get sg2ActionComplete;

  /// Goal detail action.
  ///
  /// In en, this message translates to:
  /// **'Reopen'**
  String get sg2ActionReopen;

  /// Goal detail action and confirm button.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get sg2ActionArchive;

  /// Goal detail action.
  ///
  /// In en, this message translates to:
  /// **'Unarchive'**
  String get sg2ActionUnarchive;

  /// Confirm dialog title before completing a goal.
  ///
  /// In en, this message translates to:
  /// **'Mark this goal complete?'**
  String get sg2CompleteTitle;

  /// Confirm dialog body before completing a goal.
  ///
  /// In en, this message translates to:
  /// **'The money earmarked for it is released for your other goals on the same account. You can still archive or reopen it later.'**
  String get sg2CompleteBody;

  /// Confirm dialog title before archiving a goal.
  ///
  /// In en, this message translates to:
  /// **'Archive this goal?'**
  String get sg2ArchiveTitle;

  /// Confirm dialog body before archiving a goal.
  ///
  /// In en, this message translates to:
  /// **'Archived goals leave the main list, and you can restore them later. Archiving doesn\'t record what you reached; mark the goal complete first if you want that kept.'**
  String get sg2ArchiveBody;

  /// Snackbar after pausing a goal.
  ///
  /// In en, this message translates to:
  /// **'Goal paused'**
  String get sg2Paused;

  /// Snackbar after resuming a goal.
  ///
  /// In en, this message translates to:
  /// **'Goal resumed'**
  String get sg2Resumed;

  /// Snackbar after completing a goal.
  ///
  /// In en, this message translates to:
  /// **'Goal marked complete'**
  String get sg2Completed;

  /// Snackbar after reopening a goal.
  ///
  /// In en, this message translates to:
  /// **'Goal reopened'**
  String get sg2Reopened;

  /// Snackbar after archiving a goal.
  ///
  /// In en, this message translates to:
  /// **'Goal archived'**
  String get sg2Archived;

  /// Snackbar after unarchiving a goal.
  ///
  /// In en, this message translates to:
  /// **'Goal unarchived'**
  String get sg2Unarchived;

  /// Spend sheet row: the linked account the money came out of.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get sg2ConsumeFrom;

  /// Spend sheet action button.
  ///
  /// In en, this message translates to:
  /// **'Record'**
  String get sg2ConsumeRecord;

  /// Spend sheet footnote.
  ///
  /// In en, this message translates to:
  /// **'The amount you record stops being reserved for this goal, so your other goals on that account get their share back.'**
  String get sg2ConsumeHint;

  /// Snackbar after recording a spend from a goal.
  ///
  /// In en, this message translates to:
  /// **'Spend recorded'**
  String get sg2Consumed;

  /// Swipe action on a budget category row and the action of the move sheet: moves part of its budget to another category.
  ///
  /// In en, this message translates to:
  /// **'Move'**
  String get sb2Move;

  /// Title of the sheet that moves budget from one category to another.
  ///
  /// In en, this message translates to:
  /// **'Move budget'**
  String get sb2MoveTitle;

  /// Row label in the move-budget sheet for the category the money leaves.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get sb2From;

  /// Row label in the move-budget sheet for the category the money goes to.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get sb2To;

  /// Value of the To row before a category is picked.
  ///
  /// In en, this message translates to:
  /// **'Choose'**
  String get sb2Choose;

  /// Subtitle of the From row: what is left to spend in the category.
  ///
  /// In en, this message translates to:
  /// **'{amount} left'**
  String sb2AmountLeft(String amount);

  /// Snackbar after a budget move succeeded.
  ///
  /// In en, this message translates to:
  /// **'Budget moved'**
  String get sb2Moved;

  /// Generic error when a budget move fails.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t move the budget. Try again.'**
  String get sb2MoveFailed;

  /// Move refused: the amount is more than the source category can give.
  ///
  /// In en, this message translates to:
  /// **'This category doesn\'t have that much budget to move.'**
  String get sb2ErrInsufficientFunds;

  /// Move refused: the categories belong to different budgets.
  ///
  /// In en, this message translates to:
  /// **'Both categories must be in the same budget.'**
  String get sb2ErrDifferentBudgets;

  /// Move refused or blocked: the amount is zero, negative or not a number.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount greater than 0.'**
  String get sb2ErrNonPositive;

  /// Move refused: source and destination are the same category.
  ///
  /// In en, this message translates to:
  /// **'Pick a different category to move to.'**
  String get sb2ErrSameCategory;

  /// Move refused: one category is the parent of the other.
  ///
  /// In en, this message translates to:
  /// **'You can\'t move budget between a category and its own subcategory.'**
  String get sb2ErrParentChild;

  /// Move refused: one side is Uncategorized.
  ///
  /// In en, this message translates to:
  /// **'Uncategorized can\'t hold a budget.'**
  String get sb2ErrUncategorized;

  /// Appended to the Spent line in the budget category sheet: the median monthly spending.
  ///
  /// In en, this message translates to:
  /// **' · avg {amount}'**
  String sb2AvgSuffix(String amount);

  /// Body of the empty state for a month without a budget, when it can be set up in the app.
  ///
  /// In en, this message translates to:
  /// **'Copy an earlier month\'s amounts or start with an empty budget.'**
  String get sb2NoBudgetBody;

  /// Primary button of the empty budget month: copies the previous month's budget.
  ///
  /// In en, this message translates to:
  /// **'Copy {month}'**
  String sb2CopyMonth(String month);

  /// Secondary button of the empty budget month: sets up an empty budget.
  ///
  /// In en, this message translates to:
  /// **'Start from scratch'**
  String get sb2StartFromScratch;

  /// Shown when copying the previous month fails because no earlier month is set up.
  ///
  /// In en, this message translates to:
  /// **'There\'s no earlier budget to copy.'**
  String get sb2NothingToCopy;

  /// Generic error when copying or starting a budget month fails.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t set up the budget. Try again.'**
  String get sb2SetupFailed;

  /// Rules list section header for rules without a group.
  ///
  /// In en, this message translates to:
  /// **'Ungrouped'**
  String get sr2Ungrouped;

  /// Fallback name of a rule group the app has no name for.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get sr2GroupUnnamed;

  /// Row at the bottom of the rules list that opens the rule groups screen.
  ///
  /// In en, this message translates to:
  /// **'Manage groups'**
  String get sr2ManageGroups;

  /// Title of the rule groups screen.
  ///
  /// In en, this message translates to:
  /// **'Groups'**
  String get sr2GroupsTitle;

  /// Rule groups screen error state and snackbar.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load groups'**
  String get sr2GroupsLoadFailed;

  /// Rule groups screen empty state title.
  ///
  /// In en, this message translates to:
  /// **'No groups yet'**
  String get sr2GroupsEmpty;

  /// Rule groups screen empty state body.
  ///
  /// In en, this message translates to:
  /// **'Groups keep related rules together. Tap + to add one.'**
  String get sr2GroupsEmptyBody;

  /// Subtitle of a rule group row: how many rules it holds.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No rules} one{1 rule} other{{count} rules}}'**
  String sr2GroupRuleCount(int count);

  /// Title of the add rule group sheet and the + button label.
  ///
  /// In en, this message translates to:
  /// **'New group'**
  String get sr2GroupNew;

  /// Title of the rename rule group sheet.
  ///
  /// In en, this message translates to:
  /// **'Rename group'**
  String get sr2GroupRename;

  /// Name field label on the rule group sheet.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get sr2GroupName;

  /// Name field placeholder on the rule group sheet.
  ///
  /// In en, this message translates to:
  /// **'e.g. Subscriptions'**
  String get sr2GroupNameHint;

  /// Error when saving a rule group without a name.
  ///
  /// In en, this message translates to:
  /// **'Enter a name.'**
  String get sr2GroupNameRequired;

  /// Delete rule group confirmation title.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String sr2GroupDeleteTitle(String name);

  /// Delete rule group confirmation body.
  ///
  /// In en, this message translates to:
  /// **'Its rules stay, without a group.'**
  String get sr2GroupDeleteBody;

  /// Snackbar after deleting a rule group.
  ///
  /// In en, this message translates to:
  /// **'Group deleted'**
  String get sr2GroupDeleted;

  /// Rule editor row and picker title for the rule's group.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get sr2RuleGroup;

  /// Picker choice and row value for no group, category or merchant.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get sr2RuleGroupNone;

  /// Rule editor group picker choice that names a new group.
  ///
  /// In en, this message translates to:
  /// **'New group…'**
  String get sr2RuleGroupNew;

  /// Rules list nav bar button that turns on reorder mode.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get sr2RulesEdit;

  /// Screen reader label of a rule group's drag handle in reorder mode.
  ///
  /// In en, this message translates to:
  /// **'Move {name}'**
  String sr2MoveGroup(String name);

  /// Screen reader label of a rule's drag handle in reorder mode.
  ///
  /// In en, this message translates to:
  /// **'Move {name}'**
  String sr2MoveRule(String name);

  /// Row at the top of the rules list that runs every rule on existing transactions.
  ///
  /// In en, this message translates to:
  /// **'Apply all rules'**
  String get sr2ApplyAll;

  /// Title of the apply all rules confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'Apply all rules?'**
  String get sr2ApplyAllTitle;

  /// Apply all dialog: how many rules run.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Runs your 1 rule on existing transactions.} other{Runs all {count} rules on existing transactions.}}'**
  String sr2ApplyAllBody(int count);

  /// Snackbar after apply all rules was queued.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Queued 1 rule} other{Queued {count} rules}}'**
  String sr2ApplyAllQueued(int count);

  /// Split editor choice: each split is a fixed amount.
  ///
  /// In en, this message translates to:
  /// **'Fixed'**
  String get sr2SplitFixed;

  /// Split editor choice: each split is a percentage.
  ///
  /// In en, this message translates to:
  /// **'Percentage'**
  String get sr2SplitPercentage;

  /// Split editor row that adds a split.
  ///
  /// In en, this message translates to:
  /// **'Add split'**
  String get sr2SplitAdd;

  /// Title of the sheet that adds a split row.
  ///
  /// In en, this message translates to:
  /// **'New split'**
  String get sr2SplitNew;

  /// Title of the sheet that edits a split row.
  ///
  /// In en, this message translates to:
  /// **'Edit split'**
  String get sr2SplitEdit;

  /// Split row name field label.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get sr2SplitName;

  /// Split row name field placeholder.
  ///
  /// In en, this message translates to:
  /// **'e.g. Rent'**
  String get sr2SplitNameHint;

  /// Error for a split row without a name.
  ///
  /// In en, this message translates to:
  /// **'Enter a name.'**
  String get sr2SplitNameRequired;

  /// Split row share field label for a percentage split.
  ///
  /// In en, this message translates to:
  /// **'Percent'**
  String get sr2SplitSharePercent;

  /// Split row share field label for a fixed split.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get sr2SplitShareAmount;

  /// Error for a split share that isn't a positive number.
  ///
  /// In en, this message translates to:
  /// **'Enter a number above zero.'**
  String get sr2SplitShareInvalid;

  /// Split row title when it has no name.
  ///
  /// In en, this message translates to:
  /// **'Unnamed split'**
  String get sr2SplitUnnamed;

  /// Split row subtitle when it has no category or merchant.
  ///
  /// In en, this message translates to:
  /// **'No category'**
  String get sr2SplitNoCategory;

  /// Running total of a percentage split.
  ///
  /// In en, this message translates to:
  /// **'Total {total}%'**
  String sr2SplitTotalPercent(String total);

  /// Running total of a fixed split.
  ///
  /// In en, this message translates to:
  /// **'Total {total}'**
  String sr2SplitTotalAmount(String total);

  /// Running total of a fixed split against the rule's exact amount condition.
  ///
  /// In en, this message translates to:
  /// **'Total {total} of {amount}'**
  String sr2SplitTotalOf(String total, String amount);

  /// Explains what an all-fixed split needs.
  ///
  /// In en, this message translates to:
  /// **'Fixed splits need an \"Amount is\" condition (not inside an \"any\" group), and the splits must add up to that amount.'**
  String get sr2SplitFixedHelp;

  /// Split editor error: wrong number of rows.
  ///
  /// In en, this message translates to:
  /// **'Add 2 to 20 splits.'**
  String get sr2SplitCount;

  /// Split editor error: percentages don't total 100.
  ///
  /// In en, this message translates to:
  /// **'The percentages must add up to 100%.'**
  String get sr2SplitPercentTotal;

  /// Split editor error: fixed splits without an exact amount condition.
  ///
  /// In en, this message translates to:
  /// **'Add an \"Amount is\" condition to save fixed splits.'**
  String get sr2SplitFixedNeedsAmount;

  /// Split editor error: fixed shares don't sum to the condition amount.
  ///
  /// In en, this message translates to:
  /// **'The splits must add up to {amount}.'**
  String sr2SplitFixedMustMatch(String amount);

  /// Note after picking a split removed the rule's other actions.
  ///
  /// In en, this message translates to:
  /// **'A split must be the rule\'s only action, so the other actions were removed.'**
  String get sr2SplitOnlyAction;

  /// Section header for a loan's rate changes in the edit account sheet.
  ///
  /// In en, this message translates to:
  /// **'Rate changes'**
  String get sa2RateChanges;

  /// Row that adds a rate change to a loan.
  ///
  /// In en, this message translates to:
  /// **'Add rate change'**
  String get sa2AddRateChange;

  /// Title of the sheet that adds or edits one loan rate change.
  ///
  /// In en, this message translates to:
  /// **'Rate change'**
  String get sa2RateChange;

  /// Date a loan rate change applies from.
  ///
  /// In en, this message translates to:
  /// **'Effective date'**
  String get sa2EffectiveDate;

  /// Annual interest rate of a loan rate change.
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get sa2Rate;

  /// Validation error when a rate change has no rate.
  ///
  /// In en, this message translates to:
  /// **'Enter a rate'**
  String get sa2RateRequired;

  /// Validation error when a rate change is below 0 or above 100 percent.
  ///
  /// In en, this message translates to:
  /// **'Enter a rate from 0 to 100'**
  String get sa2RateOutOfRange;

  /// Loan field: annual insurance rate in percent.
  ///
  /// In en, this message translates to:
  /// **'Insurance rate'**
  String get sa2InsuranceRate;

  /// Loan field: how the insurance premium is charged.
  ///
  /// In en, this message translates to:
  /// **'Insurance type'**
  String get sa2InsuranceType;

  /// Insurance type: charged on the original balance.
  ///
  /// In en, this message translates to:
  /// **'Level term'**
  String get sa2InsuranceLevelTerm;

  /// Insurance type: charged on what is still owed.
  ///
  /// In en, this message translates to:
  /// **'Decreasing'**
  String get sa2InsuranceDecreasing;

  /// Loan field: how the lender measures each period against a year.
  ///
  /// In en, this message translates to:
  /// **'Day count convention'**
  String get sa2DayCount;

  /// Day count convention option.
  ///
  /// In en, this message translates to:
  /// **'30/360'**
  String get sa2DayCountThirty360;

  /// Day count convention option.
  ///
  /// In en, this message translates to:
  /// **'Actual/365'**
  String get sa2DayCountActual365;

  /// Day count convention option.
  ///
  /// In en, this message translates to:
  /// **'Actual/actual'**
  String get sa2DayCountActualActual;

  /// Loan switch: linked transfers repay only principal.
  ///
  /// In en, this message translates to:
  /// **'Principal-only transfers'**
  String get sa2PrincipalOnly;

  /// Subtitle of the principal-only transfers switch.
  ///
  /// In en, this message translates to:
  /// **'Interest is recorded separately'**
  String get sa2PrincipalOnlySub;

  /// Duplicate banner title when the server's duplicate confidence is low.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get s4tDuplicateReview;

  /// Duplicate banner title when the server's duplicate confidence is medium or high.
  ///
  /// In en, this message translates to:
  /// **'Possible duplicate'**
  String get s4tDuplicatePossible;

  /// Duplicate banner action: merge this pending transaction into the suggested posted one.
  ///
  /// In en, this message translates to:
  /// **'Merge'**
  String get s4tDuplicateMerge;

  /// Duplicate banner action: dismiss the duplicate suggestion.
  ///
  /// In en, this message translates to:
  /// **'Not a duplicate'**
  String get s4tDuplicateDismiss;

  /// Row on a pending transaction that opens a picker of posted transactions to merge it into.
  ///
  /// In en, this message translates to:
  /// **'Match to posted transaction'**
  String get s4tPendingMatch;

  /// Title of the sheet that picks the posted transaction a pending one became.
  ///
  /// In en, this message translates to:
  /// **'Posted transaction'**
  String get s4tPendingMatchTitle;

  /// Empty state of the posted-transaction picker.
  ///
  /// In en, this message translates to:
  /// **'No posted transactions to match'**
  String get s4tPendingMatchEmpty;

  /// Button that loads the next page of candidates.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get s4tLoadMore;

  /// Error when a picker's list could not be loaded.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this list.'**
  String get s4tLoadFailed;

  /// Row and sheet title: mark this transaction as one side of a transfer.
  ///
  /// In en, this message translates to:
  /// **'Mark as transfer'**
  String get s4tMarkAsTransfer;

  /// Section header in the Mark as transfer sheet: transactions that could be the other side.
  ///
  /// In en, this message translates to:
  /// **'Matching transactions'**
  String get s4tTransferMatching;

  /// Section header in the Mark as transfer sheet: accounts where the other side can be created.
  ///
  /// In en, this message translates to:
  /// **'Or create the other side in'**
  String get s4tTransferCreateIn;

  /// Shown when the Mark as transfer sheet has no candidate transactions.
  ///
  /// In en, this message translates to:
  /// **'No matching transactions'**
  String get s4tTransferNoMatches;

  /// Shown when there is no account to create the other side of a transfer in.
  ///
  /// In en, this message translates to:
  /// **'No other accounts'**
  String get s4tTransferNoAccounts;

  /// Transfer status: an automatic match nobody has confirmed yet.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get s4tTransferPending;

  /// Transfer status: a confirmed transfer.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get s4tTransferConfirmed;

  /// Transfer row value, e.g. 'Pending · Savings'.
  ///
  /// In en, this message translates to:
  /// **'{status} · {account}'**
  String s4tTransferValue(String status, String account);

  /// Transfer sheet line naming the account on the other side.
  ///
  /// In en, this message translates to:
  /// **'With {account}'**
  String s4tTransferWith(String account);

  /// Destructive action that unmatches a transfer or dismisses a transfer suggestion.
  ///
  /// In en, this message translates to:
  /// **'Not a transfer'**
  String get s4tNotATransfer;

  /// Title of the confirm dialog for Not a transfer.
  ///
  /// In en, this message translates to:
  /// **'Not a transfer?'**
  String get s4tNotATransferTitle;

  /// Body of the confirm dialog when unmatching a transfer.
  ///
  /// In en, this message translates to:
  /// **'The transfer link is removed and these transactions won\'t be matched again. Both transactions stay.'**
  String get s4tNotATransferBody;

  /// Body of the confirm dialog when dismissing a transfer suggestion.
  ///
  /// In en, this message translates to:
  /// **'The suggested matches for this transaction won\'t be offered again.'**
  String get s4tNotATransferHintBody;

  /// Transfer match error not_a_candidate.
  ///
  /// In en, this message translates to:
  /// **'That transaction can\'t be matched with this one.'**
  String get s4tReasonNotACandidate;

  /// Transfer match error already_linked.
  ///
  /// In en, this message translates to:
  /// **'One of these transactions is already part of a transfer.'**
  String get s4tReasonAlreadyLinked;

  /// Transfer match error same_account.
  ///
  /// In en, this message translates to:
  /// **'Both sides of a transfer can\'t be in the same account.'**
  String get s4tReasonSameAccount;

  /// Transfer match error split_transaction.
  ///
  /// In en, this message translates to:
  /// **'A split transaction can\'t be part of a transfer.'**
  String get s4tReasonSplit;

  /// Transfer match error excluded_transaction.
  ///
  /// In en, this message translates to:
  /// **'An excluded transaction can\'t be part of a transfer.'**
  String get s4tReasonExcluded;

  /// Transfer match error invalid_transfer.
  ///
  /// In en, this message translates to:
  /// **'These transactions can\'t make a transfer.'**
  String get s4tReasonInvalidTransfer;

  /// Banner title when the transaction's edits are protected from provider sync.
  ///
  /// In en, this message translates to:
  /// **'Protected from sync'**
  String get s4tSyncLockedTitle;

  /// Banner line listing the locked fields, e.g. 'Locked: Name, Category'.
  ///
  /// In en, this message translates to:
  /// **'Locked: {fields}'**
  String s4tSyncLockedFields(String fields);

  /// Banner line when the transaction is protected but no single field is listed.
  ///
  /// In en, this message translates to:
  /// **'Your edits won\'t be overwritten by sync.'**
  String get s4tSyncLockedNoFields;

  /// Banner action: let provider sync update this transaction again.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get s4tUnlock;

  /// Title of the unlock confirm dialog.
  ///
  /// In en, this message translates to:
  /// **'Allow sync to update?'**
  String get s4tUnlockTitle;

  /// Body of the unlock confirm dialog.
  ///
  /// In en, this message translates to:
  /// **'Your changes to this transaction may be overwritten on the next sync.'**
  String get s4tUnlockBody;

  /// Locked field name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get s4tFieldName;

  /// Locked field name.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get s4tFieldDate;

  /// Locked field name.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get s4tFieldAmount;

  /// Locked field name.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get s4tFieldNotes;

  /// Locked field name.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get s4tFieldCategory;

  /// Locked field name.
  ///
  /// In en, this message translates to:
  /// **'Merchant'**
  String get s4tFieldMerchant;

  /// Locked field name.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get s4tFieldTags;

  /// Locked field name: the transaction kind.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get s4tFieldKind;

  /// Locked field name.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get s4tFieldCurrency;

  /// Reconcile row label; tapping moves the transaction to its next reconciled status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get s4tStatus;

  /// Reconciled status.
  ///
  /// In en, this message translates to:
  /// **'Unreconciled'**
  String get s4tStatusUnreconciled;

  /// Reconciled status.
  ///
  /// In en, this message translates to:
  /// **'Cleared'**
  String get s4tStatusCleared;

  /// Reconciled status.
  ///
  /// In en, this message translates to:
  /// **'Reconciled'**
  String get s4tStatusReconciled;

  /// Shown after Mark as recurring created a recurring series.
  ///
  /// In en, this message translates to:
  /// **'Added to recurring'**
  String get s4tAddedToRecurring;

  /// Shown when Mark as recurring finds an existing series.
  ///
  /// In en, this message translates to:
  /// **'Already recurring'**
  String get s4tAlreadyRecurring;

  /// Link that opens the recurring series.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get s4tOpen;

  /// Title of the transaction's receipts row.
  ///
  /// In en, this message translates to:
  /// **'Receipts'**
  String get s4rReceipts;

  /// Title of the sheet and label of the + tile that attach a file.
  ///
  /// In en, this message translates to:
  /// **'Add receipt'**
  String get s4rAddReceipt;

  /// Add-receipt option: open the camera.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get s4rTakePhoto;

  /// Add-receipt option: pick from the photo library.
  ///
  /// In en, this message translates to:
  /// **'Choose photo'**
  String get s4rChoosePhoto;

  /// Add-receipt option: pick a PDF or image file.
  ///
  /// In en, this message translates to:
  /// **'Choose file'**
  String get s4rChooseFile;

  /// Refusal before upload when 10 files are attached.
  ///
  /// In en, this message translates to:
  /// **'A transaction can have at most 10 attachments.'**
  String get s4rTooMany;

  /// Refusal before upload of a file over 10 MB.
  ///
  /// In en, this message translates to:
  /// **'Files can be at most 10 MB.'**
  String get s4rTooLarge;

  /// Refusal before upload of another file type.
  ///
  /// In en, this message translates to:
  /// **'Only JPEG, PNG, GIF, WebP and PDF files can be attached.'**
  String get s4rWrongType;

  /// Accessibility label of the + tile while a file uploads.
  ///
  /// In en, this message translates to:
  /// **'Uploading…'**
  String get s4rUploading;

  /// Snackbar after a file is attached.
  ///
  /// In en, this message translates to:
  /// **'Receipt added'**
  String get s4rAttached;

  /// Snackbar when the camera or photo picker fails.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the camera or photos.'**
  String get s4rPickFailed;

  /// Confirm dialog title for deleting an attachment.
  ///
  /// In en, this message translates to:
  /// **'Delete attachment?'**
  String get s4rDeleteTitle;

  /// Confirm dialog body for deleting an attachment.
  ///
  /// In en, this message translates to:
  /// **'“{name}” will be removed from this transaction.'**
  String s4rDeleteContent(String name);

  /// Snackbar after an attachment is deleted.
  ///
  /// In en, this message translates to:
  /// **'Attachment deleted'**
  String get s4rDeleted;

  /// Shown when an attachment can't be downloaded.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the file.'**
  String get s4rLoadFailed;

  /// Accessibility label of an attachment thumbnail.
  ///
  /// In en, this message translates to:
  /// **'Open {name}'**
  String s4rOpenFile(String name);

  /// Action row and sheet title: turn the transaction into a trade.
  ///
  /// In en, this message translates to:
  /// **'Convert to trade'**
  String get s4rConvertToTrade;

  /// Sheet action that converts the transaction into a trade.
  ///
  /// In en, this message translates to:
  /// **'Convert'**
  String get s4rConvert;

  /// Snackbar after the transaction became a trade.
  ///
  /// In en, this message translates to:
  /// **'Converted'**
  String get s4rConverted;

  /// Section header of the security choice.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get s4rSecurity;

  /// Security option that reveals a ticker text field.
  ///
  /// In en, this message translates to:
  /// **'Other ticker…'**
  String get s4rOtherTicker;

  /// Label of the ticker text field.
  ///
  /// In en, this message translates to:
  /// **'Ticker'**
  String get s4rTicker;

  /// Hint of the ticker field when the server can look tickers up.
  ///
  /// In en, this message translates to:
  /// **'e.g. AAPL'**
  String get s4rTickerHint;

  /// Hint of the ticker field when the server can't look tickers up.
  ///
  /// In en, this message translates to:
  /// **'Enter the exact ticker'**
  String get s4rExactTickerHint;

  /// Label of the share count field.
  ///
  /// In en, this message translates to:
  /// **'Shares'**
  String get s4rShares;

  /// Note under the shares and price fields.
  ///
  /// In en, this message translates to:
  /// **'Enter shares or price. The other is worked out from the amount.'**
  String get s4rSharesOrPriceNote;

  /// Convert error not_investment_account.
  ///
  /// In en, this message translates to:
  /// **'Only investment accounts can have trades.'**
  String get s4rErrNotInvestment;

  /// Convert error already_converted.
  ///
  /// In en, this message translates to:
  /// **'This transaction has already been converted.'**
  String get s4rErrAlreadyConverted;

  /// Convert error select_security.
  ///
  /// In en, this message translates to:
  /// **'Choose a security.'**
  String get s4rErrSelectSecurity;

  /// Convert error security_not_found.
  ///
  /// In en, this message translates to:
  /// **'That security wasn\'t found.'**
  String get s4rErrSecurityNotFound;

  /// Convert error enter_ticker.
  ///
  /// In en, this message translates to:
  /// **'Enter a ticker.'**
  String get s4rErrEnterTicker;

  /// Convert error enter_qty_or_price.
  ///
  /// In en, this message translates to:
  /// **'Enter shares or price.'**
  String get s4rErrEnterQtyOrPrice;

  /// Convert error invalid_qty_or_price.
  ///
  /// In en, this message translates to:
  /// **'Shares and price must be more than zero.'**
  String get s4rErrInvalidQtyOrPrice;

  /// Settings row and screen title: the household's members and invitations.
  ///
  /// In en, this message translates to:
  /// **'Household'**
  String get s4hHousehold;

  /// Household screen: section header of the members list.
  ///
  /// In en, this message translates to:
  /// **'Members'**
  String get s4hMembers;

  /// Household screen: section header of the pending invitations.
  ///
  /// In en, this message translates to:
  /// **'Invited'**
  String get s4hInvited;

  /// Household screen: the signed-in user's own row title.
  ///
  /// In en, this message translates to:
  /// **'{name} (you)'**
  String s4hYou(String name);

  /// Household role: admin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get s4hRoleAdmin;

  /// Household role: member.
  ///
  /// In en, this message translates to:
  /// **'Member'**
  String get s4hRoleMember;

  /// Household role: guest.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get s4hRoleGuest;

  /// Household role: the server's super admin.
  ///
  /// In en, this message translates to:
  /// **'Super admin'**
  String get s4hRoleSuperAdmin;

  /// Household screen: subtitle of a pending invitation.
  ///
  /// In en, this message translates to:
  /// **'{role} · expires {date}'**
  String s4hInvitedSubtitle(String role, String date);

  /// Swipe action and confirm button that revokes an invitation.
  ///
  /// In en, this message translates to:
  /// **'Revoke'**
  String get s4hRevoke;

  /// Confirm dialog title before revoking an invitation.
  ///
  /// In en, this message translates to:
  /// **'Revoke the invitation to {email}?'**
  String s4hRevokeTitle(String email);

  /// Confirm dialog body before revoking an invitation.
  ///
  /// In en, this message translates to:
  /// **'Their invite link will stop working.'**
  String get s4hRevokeBody;

  /// Snackbar after an invitation was revoked.
  ///
  /// In en, this message translates to:
  /// **'Invitation revoked'**
  String get s4hRevoked;

  /// Nav-bar + label and the invite sheet's action.
  ///
  /// In en, this message translates to:
  /// **'Invite'**
  String get s4hInvite;

  /// Title of the invite sheet.
  ///
  /// In en, this message translates to:
  /// **'Invite someone'**
  String get s4hInviteTitle;

  /// Invite sheet: email field label.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get s4hEmail;

  /// Invite sheet: validation error for a missing or malformed email.
  ///
  /// In en, this message translates to:
  /// **'Enter an email address'**
  String get s4hEmailInvalid;

  /// Invite sheet: label of the role choice.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get s4hRole;

  /// Snackbar after an emailed invitation was created.
  ///
  /// In en, this message translates to:
  /// **'Invitation sent to {email}'**
  String s4hInviteSent(String email);

  /// Snackbar after an invitation was created on a server that does not email invitations.
  ///
  /// In en, this message translates to:
  /// **'Invitation created. Copy the accept link from your profile on the web.'**
  String get s4hInviteCreated;

  /// Household screen: note under the list when the server sends no invitation email.
  ///
  /// In en, this message translates to:
  /// **'Invitations on this server aren\'t emailed. Copy the accept link from your profile on the web.'**
  String get s4hLinkOnlyNote;

  /// Household screen: link to the web profile page where invite links are shown.
  ///
  /// In en, this message translates to:
  /// **'Open profile on the web'**
  String get s4hOpenProfileOnWeb;

  /// Household screen: error when the members list failed to load.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your household'**
  String get s4hLoadFailed;

  /// Account menu item and screen title: who the account is shared with.
  ///
  /// In en, this message translates to:
  /// **'Sharing'**
  String get s4hSharing;

  /// Sharing screens: error when loading failed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load sharing'**
  String get s4hSharingLoadFailed;

  /// Sharing segment: not shared.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get s4hPermNone;

  /// Sharing segment: read only.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get s4hPermView;

  /// Sharing segment: read and write.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get s4hPermEdit;

  /// Sharing segment: full control.
  ///
  /// In en, this message translates to:
  /// **'Full'**
  String get s4hPermFull;

  /// Account sharing screen for someone the account is shared with.
  ///
  /// In en, this message translates to:
  /// **'Shared by {owner} · {permission}'**
  String s4hSharedBy(String owner, String permission);

  /// The permission someone was given on a shared account: full control.
  ///
  /// In en, this message translates to:
  /// **'Full control'**
  String get s4hPermissionFullControl;

  /// The permission someone was given on a shared account: read and write.
  ///
  /// In en, this message translates to:
  /// **'Can edit'**
  String get s4hPermissionReadWrite;

  /// The permission someone was given on a shared account: read only.
  ///
  /// In en, this message translates to:
  /// **'View only'**
  String get s4hPermissionReadOnly;

  /// Account sharing switch: count a shared account in the user's own totals.
  ///
  /// In en, this message translates to:
  /// **'Include in my finances'**
  String get s4hIncludeInFinances;

  /// Sharing screens: empty state when there is nobody to share with.
  ///
  /// In en, this message translates to:
  /// **'No one else is in your household yet.'**
  String get s4hNoOtherMembers;

  /// Account sharing screen: note under the member list.
  ///
  /// In en, this message translates to:
  /// **'Choose what each person can do with this account.'**
  String get s4hAccountSharingFooter;

  /// Settings row and screen title: who can see the user's personal budget.
  ///
  /// In en, this message translates to:
  /// **'Budget sharing'**
  String get s4hBudgetSharing;

  /// Budget sharing screen: note under the member list.
  ///
  /// In en, this message translates to:
  /// **'Choose who can view or edit your personal budget.'**
  String get s4hBudgetSharingFooter;

  /// Settings row that opens the API keys list.
  ///
  /// In en, this message translates to:
  /// **'API keys'**
  String get s4sSettingsApiKeys;

  /// Settings row that opens the AI settings (admins only).
  ///
  /// In en, this message translates to:
  /// **'AI'**
  String get s4sSettingsAi;

  /// Generic failure message for a settings action.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again.'**
  String get s4sActionFailed;

  /// Title of the API keys screen.
  ///
  /// In en, this message translates to:
  /// **'API keys'**
  String get s4sApiKeysTitle;

  /// Shown when the API key list fails to load.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load API keys.'**
  String get s4sApiKeysLoadFailed;

  /// Empty state title of the API keys screen.
  ///
  /// In en, this message translates to:
  /// **'No API keys'**
  String get s4sApiKeysEmpty;

  /// Empty state body of the API keys screen.
  ///
  /// In en, this message translates to:
  /// **'Create a key to connect another app or script to your account.'**
  String get s4sApiKeysEmptyBody;

  /// Title of the create-key sheet and label of the + button.
  ///
  /// In en, this message translates to:
  /// **'New API key'**
  String get s4sApiKeyNew;

  /// Action of the create-key sheet.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get s4sApiKeyCreate;

  /// Name field of the create-key sheet.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get s4sApiKeyName;

  /// Placeholder of the key name field.
  ///
  /// In en, this message translates to:
  /// **'e.g. Budget script'**
  String get s4sApiKeyNameHint;

  /// Validation error for an empty key name.
  ///
  /// In en, this message translates to:
  /// **'Enter a name'**
  String get s4sApiKeyNameRequired;

  /// Label of the read / read & write choice.
  ///
  /// In en, this message translates to:
  /// **'Access'**
  String get s4sApiKeyAccess;

  /// API key scope: read only.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get s4sApiKeyScopeRead;

  /// API key scope: read and write.
  ///
  /// In en, this message translates to:
  /// **'Read & write'**
  String get s4sApiKeyScopeReadWrite;

  /// Marks the key this app is signed in with.
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get s4sApiKeyThisDevice;

  /// An API key that was never used.
  ///
  /// In en, this message translates to:
  /// **'Never used'**
  String get s4sApiKeyNeverUsed;

  /// An API key used under a minute ago.
  ///
  /// In en, this message translates to:
  /// **'Used just now'**
  String get s4sApiKeyUsedJustNow;

  /// An API key used minutes ago.
  ///
  /// In en, this message translates to:
  /// **'Used {count}m ago'**
  String s4sApiKeyUsedMinutesAgo(int count);

  /// An API key used hours ago.
  ///
  /// In en, this message translates to:
  /// **'Used {count}h ago'**
  String s4sApiKeyUsedHoursAgo(int count);

  /// An API key used days ago.
  ///
  /// In en, this message translates to:
  /// **'Used {count}d ago'**
  String s4sApiKeyUsedDaysAgo(int count);

  /// An API key last used on a date, e.g. 'Used Nov 10'.
  ///
  /// In en, this message translates to:
  /// **'Used {date}'**
  String s4sApiKeyUsedOn(String date);

  /// Swipe action and confirm button that revokes an API key.
  ///
  /// In en, this message translates to:
  /// **'Revoke'**
  String get s4sApiKeyRevoke;

  /// Title of the revoke confirmation.
  ///
  /// In en, this message translates to:
  /// **'Revoke “{name}”?'**
  String s4sApiKeyRevokeTitle(String name);

  /// Body of the revoke confirmation.
  ///
  /// In en, this message translates to:
  /// **'Apps and scripts using this key stop working right away. This can\'t be undone.'**
  String get s4sApiKeyRevokeBody;

  /// Snackbar after revoking a key.
  ///
  /// In en, this message translates to:
  /// **'API key revoked'**
  String get s4sApiKeyRevoked;

  /// Title of the banner that shows a new key once.
  ///
  /// In en, this message translates to:
  /// **'“{name}” created'**
  String s4sApiKeyCreated(String name);

  /// Warning under a newly created key.
  ///
  /// In en, this message translates to:
  /// **'Shown once. Store it somewhere safe.'**
  String get s4sApiKeyShownOnce;

  /// Button that copies the new key.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get s4sApiKeyCopy;

  /// Snackbar after copying the new key.
  ///
  /// In en, this message translates to:
  /// **'Key copied'**
  String get s4sApiKeyCopied;

  /// Hides the banner with the new key.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get s4sApiKeyDismiss;

  /// Shown on 429 when creating a key.
  ///
  /// In en, this message translates to:
  /// **'Too many keys created. Try again later.'**
  String get s4sApiKeyTooMany;

  /// Shown on 403 insufficient_scope for key writes.
  ///
  /// In en, this message translates to:
  /// **'Creating or revoking a key needs a sign-in with read & write access.'**
  String get s4sApiKeyNeedsWrite;

  /// Swipe action on a connection that opens its sync schedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get s4sSchedule;

  /// Title of the sync schedule sheet.
  ///
  /// In en, this message translates to:
  /// **'Sync schedule'**
  String get s4sScheduleTitle;

  /// Sync schedule option: the usual sync, no extra schedule.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get s4sScheduleDefault;

  /// Sync schedule option in minutes.
  ///
  /// In en, this message translates to:
  /// **'Every {count} min'**
  String s4sScheduleEveryMinutes(int count);

  /// Sync schedule option in hours.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Every hour} other{Every {count} hours}}'**
  String s4sScheduleEveryHours(int count);

  /// Under the schedule list: when the next scheduled sync runs.
  ///
  /// In en, this message translates to:
  /// **'Next sync {time}'**
  String s4sScheduleNext(String time);

  /// Shown when the schedule fails to load.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the sync schedule.'**
  String get s4sScheduleLoadFailed;

  /// Snackbar after changing a schedule.
  ///
  /// In en, this message translates to:
  /// **'Sync schedule saved'**
  String get s4sScheduleSaved;

  /// Title of the AI settings screen.
  ///
  /// In en, this message translates to:
  /// **'AI'**
  String get s4sAiTitle;

  /// Shown when AI settings fail to load.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load AI settings.'**
  String get s4sAiLoadFailed;

  /// Section header for the Bayes classifier.
  ///
  /// In en, this message translates to:
  /// **'Classifier'**
  String get s4sAiClassifierSection;

  /// Switch that turns the Category classifier rule on or off.
  ///
  /// In en, this message translates to:
  /// **'Categorize with the classifier'**
  String get s4sAiClassifierSwitch;

  /// Subtitle of the classifier switch.
  ///
  /// In en, this message translates to:
  /// **'Categorizes uncategorized transactions after each sync, before any AI provider.'**
  String get s4sAiClassifierSwitchSub;

  /// Row that queues a classifier run.
  ///
  /// In en, this message translates to:
  /// **'Run now'**
  String get s4sAiRunNow;

  /// Title of the run confirmation.
  ///
  /// In en, this message translates to:
  /// **'Run the classifier now?'**
  String get s4sAiRunNowTitle;

  /// Body of the run confirmation.
  ///
  /// In en, this message translates to:
  /// **'It categorizes your uncategorized transactions. This may take a few moments.'**
  String get s4sAiRunNowBody;

  /// Confirm button of the run confirmation.
  ///
  /// In en, this message translates to:
  /// **'Run'**
  String get s4sAiRun;

  /// Row that queues clearing the classifier's locks.
  ///
  /// In en, this message translates to:
  /// **'Clear category locks'**
  String get s4sAiClearLocks;

  /// Title of the clear-locks confirmation.
  ///
  /// In en, this message translates to:
  /// **'Clear the classifier\'s locks?'**
  String get s4sAiClearLocksTitle;

  /// Body of the clear-locks confirmation.
  ///
  /// In en, this message translates to:
  /// **'Unlocks the categories the classifier locked and the merchants the matcher locked, so rules and AI can change them again. The categories and merchants stay.'**
  String get s4sAiClearLocksBody;

  /// Confirm button of the clear-locks confirmation.
  ///
  /// In en, this message translates to:
  /// **'Clear locks'**
  String get s4sAiClearLocksConfirm;

  /// Snackbar after a classifier job is queued.
  ///
  /// In en, this message translates to:
  /// **'Queued'**
  String get s4sAiQueued;

  /// Row that opens the classifier settings screen.
  ///
  /// In en, this message translates to:
  /// **'Classifier settings'**
  String get s4sAiClassifierSettings;

  /// Banner shown on classifier_rule_missing.
  ///
  /// In en, this message translates to:
  /// **'The Category classifier rule was deleted, so there\'s nothing to turn on.'**
  String get s4sAiRuleMissing;

  /// Banner action that recreates the classifier rule.
  ///
  /// In en, this message translates to:
  /// **'Add the classifier rule again'**
  String get s4sAiRuleAddAgain;

  /// Snackbar after recreating the classifier rule.
  ///
  /// In en, this message translates to:
  /// **'Classifier rule added'**
  String get s4sAiRuleAdded;

  /// Section header for the AI prompts.
  ///
  /// In en, this message translates to:
  /// **'Prompts'**
  String get s4sAiPromptsSection;

  /// A prompt that has a custom override.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get s4sAiPromptCustom;

  /// A prompt that uses the built-in text.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get s4sAiPromptDefault;

  /// Prompt name: chat_system.
  ///
  /// In en, this message translates to:
  /// **'Chat system prompt'**
  String get s4sAiPromptChatSystem;

  /// Prompt name: categorize_transactions.
  ///
  /// In en, this message translates to:
  /// **'Categorizer'**
  String get s4sAiPromptCategorize;

  /// Prompt name: detect_merchants.
  ///
  /// In en, this message translates to:
  /// **'Merchant detector'**
  String get s4sAiPromptDetectMerchants;

  /// Prompt name: insight_dig_in.
  ///
  /// In en, this message translates to:
  /// **'Insight dig-in message'**
  String get s4sAiPromptInsightDigIn;

  /// Character count of a prompt against the maximum length.
  ///
  /// In en, this message translates to:
  /// **'{count} / {max}'**
  String s4sAiPromptCount(String count, String max);

  /// Shown when a prompt exceeds the maximum length.
  ///
  /// In en, this message translates to:
  /// **'This prompt is too long.'**
  String get s4sAiPromptTooLong;

  /// Button that resets a prompt to the built-in text.
  ///
  /// In en, this message translates to:
  /// **'Reset to default'**
  String get s4sAiPromptReset;

  /// Title of the reset confirmation.
  ///
  /// In en, this message translates to:
  /// **'Reset to the default prompt?'**
  String get s4sAiPromptResetTitle;

  /// Body of the reset confirmation.
  ///
  /// In en, this message translates to:
  /// **'This discards your custom prompt and restores the built-in instructions.'**
  String get s4sAiPromptResetBody;

  /// Confirm button of the prompt reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get s4sAiPromptReset2;

  /// Warning shown when a custom prompt dropped its JSON example.
  ///
  /// In en, this message translates to:
  /// **'This prompt no longer includes the “{key}” JSON example. Requests still ask for that shape, so it usually works, but a prompt that asks for another output format will break it.'**
  String s4sAiPromptFormatRisk(String key);

  /// Snackbar after saving a prompt.
  ///
  /// In en, this message translates to:
  /// **'Prompt saved'**
  String get s4sAiPromptSaved;

  /// Section header for AI usage.
  ///
  /// In en, this message translates to:
  /// **'Usage · last 30 days'**
  String get s4sAiUsageSection;

  /// AI usage row: estimated total cost.
  ///
  /// In en, this message translates to:
  /// **'Total cost'**
  String get s4sAiUsageCost;

  /// AI usage row: number of requests.
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get s4sAiUsageRequests;

  /// AI usage row that opens the per-model list.
  ///
  /// In en, this message translates to:
  /// **'By model'**
  String get s4sAiUsageByModel;

  /// Subtitle of a model in the per-model usage list.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} request} other{{count} requests}}'**
  String s4sAiUsageModelRequests(int count);

  /// Empty state of the per-model usage list.
  ///
  /// In en, this message translates to:
  /// **'No AI requests in the last 30 days.'**
  String get s4sAiUsageNone;

  /// Shown when AI usage fails to load.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load usage.'**
  String get s4sAiUsageLoadFailed;

  /// Title of the classifier settings screen.
  ///
  /// In en, this message translates to:
  /// **'Classifier settings'**
  String get s4sClsTitle;

  /// Classifier settings group.
  ///
  /// In en, this message translates to:
  /// **'Training'**
  String get s4sClsTraining;

  /// Classifier settings group.
  ///
  /// In en, this message translates to:
  /// **'Words'**
  String get s4sClsWords;

  /// Classifier settings group.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get s4sClsAmount;

  /// Classifier settings group.
  ///
  /// In en, this message translates to:
  /// **'Account and merchant'**
  String get s4sClsAccountMerchant;

  /// Classifier settings group.
  ///
  /// In en, this message translates to:
  /// **'Merchant matcher'**
  String get s4sClsMatcher;

  /// Classifier settings group.
  ///
  /// In en, this message translates to:
  /// **'Scoring'**
  String get s4sClsScoring;

  /// Classifier settings group.
  ///
  /// In en, this message translates to:
  /// **'Classifier'**
  String get s4sClsClassifier;

  /// Classifier settings group for settings the app has no label for.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get s4sClsOther;

  /// Classifier setting skip_self_labels.
  ///
  /// In en, this message translates to:
  /// **'Don\'t learn from its own unconfirmed guesses'**
  String get s4sClsSkipSelfLabels;

  /// Classifier setting self_label_grace_days.
  ///
  /// In en, this message translates to:
  /// **'Count a guess as accepted after (days)'**
  String get s4sClsSelfLabelGraceDays;

  /// Classifier setting exclude_transfers.
  ///
  /// In en, this message translates to:
  /// **'Exclude transfers'**
  String get s4sClsExcludeTransfers;

  /// Classifier setting max_training_transactions.
  ///
  /// In en, this message translates to:
  /// **'Training transactions'**
  String get s4sClsMaxTraining;

  /// Classifier setting include_notes.
  ///
  /// In en, this message translates to:
  /// **'Include notes'**
  String get s4sClsIncludeNotes;

  /// Classifier setting word_split.
  ///
  /// In en, this message translates to:
  /// **'Words are made of'**
  String get s4sClsWordSplit;

  /// word_split choice ascii.
  ///
  /// In en, this message translates to:
  /// **'a–z, 0–9'**
  String get s4sClsWordSplitAscii;

  /// word_split choice unicode.
  ///
  /// In en, this message translates to:
  /// **'Any script'**
  String get s4sClsWordSplitUnicode;

  /// word_split choice symbols.
  ///
  /// In en, this message translates to:
  /// **'With symbols'**
  String get s4sClsWordSplitSymbols;

  /// Classifier setting drop_numbers.
  ///
  /// In en, this message translates to:
  /// **'Exclude numbers'**
  String get s4sClsDropNumbers;

  /// Classifier setting keep_single_chars.
  ///
  /// In en, this message translates to:
  /// **'Include one-character words'**
  String get s4sClsKeepSingleChars;

  /// Classifier setting drop_codes.
  ///
  /// In en, this message translates to:
  /// **'Exclude reference codes'**
  String get s4sClsDropCodes;

  /// Classifier setting spread_filter.
  ///
  /// In en, this message translates to:
  /// **'Exclude words every category uses alike'**
  String get s4sClsSpreadFilter;

  /// Classifier setting spread_margin.
  ///
  /// In en, this message translates to:
  /// **'Spread margin'**
  String get s4sClsSpreadMargin;

  /// Classifier setting bigrams.
  ///
  /// In en, this message translates to:
  /// **'Include word pairs'**
  String get s4sClsBigrams;

  /// Classifier setting merchant_name_words.
  ///
  /// In en, this message translates to:
  /// **'Include the merchant\'s name as words'**
  String get s4sClsMerchantNameWords;

  /// Classifier setting amount_field.
  ///
  /// In en, this message translates to:
  /// **'Include the amount'**
  String get s4sClsAmountField;

  /// Classifier setting amount_by_direction.
  ///
  /// In en, this message translates to:
  /// **'Include money in or out'**
  String get s4sClsAmountByDirection;

  /// Classifier setting account_field.
  ///
  /// In en, this message translates to:
  /// **'Include the account'**
  String get s4sClsAccountField;

  /// Classifier setting merchant_field.
  ///
  /// In en, this message translates to:
  /// **'Include the merchant'**
  String get s4sClsMerchantField;

  /// Classifier setting lock_similar_merchants.
  ///
  /// In en, this message translates to:
  /// **'Lock the merchants the matcher sets'**
  String get s4sClsLockSimilarMerchants;

  /// Classifier setting similar_threshold.
  ///
  /// In en, this message translates to:
  /// **'Similarity'**
  String get s4sClsSimilarThreshold;

  /// Classifier setting similar_min_neighbours.
  ///
  /// In en, this message translates to:
  /// **'Merchants agreeing'**
  String get s4sClsSimilarMinNeighbours;

  /// Classifier setting similar_common_share.
  ///
  /// In en, this message translates to:
  /// **'Cutoff'**
  String get s4sClsSimilarCommonShare;

  /// Classifier setting similar_skip_self.
  ///
  /// In en, this message translates to:
  /// **'Don\'t copy from its own unconfirmed merchants'**
  String get s4sClsSimilarSkipSelf;

  /// Classifier setting similar_self_grace_days.
  ///
  /// In en, this message translates to:
  /// **'Count a merchant as accepted after (days)'**
  String get s4sClsSimilarSelfGraceDays;

  /// Classifier setting complement.
  ///
  /// In en, this message translates to:
  /// **'Use complement naive Bayes'**
  String get s4sClsComplement;

  /// Classifier setting smoothing.
  ///
  /// In en, this message translates to:
  /// **'Smoothing'**
  String get s4sClsSmoothing;

  /// Classifier setting prior.
  ///
  /// In en, this message translates to:
  /// **'Include how often each category is used'**
  String get s4sClsPrior;

  /// Classifier setting binary.
  ///
  /// In en, this message translates to:
  /// **'Exclude repeated words'**
  String get s4sClsBinary;

  /// Classifier setting separate_fields.
  ///
  /// In en, this message translates to:
  /// **'Score the merchant and account apart'**
  String get s4sClsSeparateFields;

  /// Classifier setting threshold.
  ///
  /// In en, this message translates to:
  /// **'Threshold'**
  String get s4sClsThreshold;

  /// Classifier setting lock_results.
  ///
  /// In en, this message translates to:
  /// **'Lock the categories the classifier sets'**
  String get s4sClsLockResults;

  /// Allowed range under a numeric classifier setting.
  ///
  /// In en, this message translates to:
  /// **'{min}–{max}'**
  String s4sClsRange(String min, String max);

  /// Semantic label of a stepper's minus button.
  ///
  /// In en, this message translates to:
  /// **'Decrease'**
  String get s4sClsDecrease;

  /// Semantic label of a stepper's plus button.
  ///
  /// In en, this message translates to:
  /// **'Increase'**
  String get s4sClsIncrease;

  /// Title of the Add connection sheet and the + button's label.
  ///
  /// In en, this message translates to:
  /// **'Add connection'**
  String get s4cAddConnection;

  /// Subtitle of the Plaid US entry.
  ///
  /// In en, this message translates to:
  /// **'Most US banks'**
  String get s4cPlaidUs;

  /// Subtitle of the Plaid EU entry.
  ///
  /// In en, this message translates to:
  /// **'Most EU banks'**
  String get s4cPlaidEu;

  /// Subtitle of the SimpleFIN entry.
  ///
  /// In en, this message translates to:
  /// **'Paste a setup token'**
  String get s4cPasteSetupToken;

  /// Subtitle of a provider connected with an API key.
  ///
  /// In en, this message translates to:
  /// **'API key'**
  String get s4cApiKeySubtitle;

  /// Add connection sheet with no providers.
  ///
  /// In en, this message translates to:
  /// **'Ask an admin to add connections'**
  String get s4cNoneAvailable;

  /// Add connection sheet when the list fails to load.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the providers.'**
  String get s4cLoadAvailableFailed;

  /// Snackbar after a connection was added.
  ///
  /// In en, this message translates to:
  /// **'Connected · syncing'**
  String get s4cConnectedSyncing;

  /// A web connect flow ended in an error.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t finish connecting. Try again, or open Connections on the web.'**
  String get s4cConnectError;

  /// Snackbar action that opens Connections on the web.
  ///
  /// In en, this message translates to:
  /// **'Open on web'**
  String get s4cOpenOnWeb;

  /// The server rate-limited handoff links.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Try again in a minute.'**
  String get s4cTooManyAttempts;

  /// Banner for a connection that needs a new sign-in.
  ///
  /// In en, this message translates to:
  /// **'{name} needs you to sign in again'**
  String s4cReconnectBanner(String name);

  /// Banner and swipe action that reconnects a connection.
  ///
  /// In en, this message translates to:
  /// **'Reconnect'**
  String get s4cReconnect;

  /// Bold action of the token connection sheet.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get s4cConnect;

  /// SimpleFIN setup token field.
  ///
  /// In en, this message translates to:
  /// **'Setup token'**
  String get s4cSetupToken;

  /// API key field.
  ///
  /// In en, this message translates to:
  /// **'API key'**
  String get s4cApiKey;

  /// API secret field.
  ///
  /// In en, this message translates to:
  /// **'API secret'**
  String get s4cApiSecret;

  /// Access token field.
  ///
  /// In en, this message translates to:
  /// **'Token'**
  String get s4cToken;

  /// IBKR Flex query ID field.
  ///
  /// In en, this message translates to:
  /// **'Query ID'**
  String get s4cQueryId;

  /// Optional API base URL field.
  ///
  /// In en, this message translates to:
  /// **'Base URL'**
  String get s4cBaseUrl;

  /// Optional connection name field.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get s4cName;

  /// Placeholder of an optional field.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get s4cOptional;

  /// Placeholder and error of a required field.
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get s4cRequired;

  /// Section header of the optional connection fields.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get s4cMore;

  /// Date row: how far back to import transactions.
  ///
  /// In en, this message translates to:
  /// **'Sync history from'**
  String get s4cSyncFrom;

  /// SimpleFIN helper line; site is bridge.simplefin.org.
  ///
  /// In en, this message translates to:
  /// **'Get a setup token at {site}.'**
  String s4cSimplefinHelp(String site);

  /// SimpleFIN create error blank_token.
  ///
  /// In en, this message translates to:
  /// **'Paste your setup token first.'**
  String get s4cErrorBlankToken;

  /// SimpleFIN create error invalid_token.
  ///
  /// In en, this message translates to:
  /// **'That setup token isn\'t valid. Copy it again from SimpleFIN.'**
  String get s4cErrorInvalidToken;

  /// SimpleFIN create error token_compromised.
  ///
  /// In en, this message translates to:
  /// **'That setup token was already used or has expired. Get a new one from SimpleFIN.'**
  String get s4cErrorTokenCompromised;

  /// SimpleFIN create error create_failed.
  ///
  /// In en, this message translates to:
  /// **'SimpleFIN couldn\'t set up the connection. Try again.'**
  String get s4cErrorCreateFailed;

  /// Create error unexpected, or any failure without a message.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while connecting. Try again.'**
  String get s4cErrorUnexpected;

  /// Title of the account setup sheet.
  ///
  /// In en, this message translates to:
  /// **'Set up accounts'**
  String get s4cSetupTitle;

  /// Account setup while the provider's first sync runs.
  ///
  /// In en, this message translates to:
  /// **'Waiting for {provider}… (first sync)'**
  String s4cWaiting(String provider);

  /// Account setup gave up waiting for the first sync.
  ///
  /// In en, this message translates to:
  /// **'Still syncing. You can finish setup later from Connections.'**
  String get s4cStillSyncing;

  /// Bold action of the account setup sheet.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get s4cImport;

  /// Closes account setup, leaving the accounts pending.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get s4cLater;

  /// Snackbar after account setup.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Imported 1 account · syncing} other{Imported {count} accounts · syncing}}'**
  String s4cImported(int count);

  /// Account setup row that opens the web's link flow.
  ///
  /// In en, this message translates to:
  /// **'Link to an existing account instead?'**
  String get s4cLinkExisting;

  /// Picker title: the Sure account to link.
  ///
  /// In en, this message translates to:
  /// **'Choose an account'**
  String get s4cChooseAccount;

  /// Picker title: the type of an imported account.
  ///
  /// In en, this message translates to:
  /// **'Account type'**
  String get s4cAccountType;

  /// Semantic label of an account's import checkbox.
  ///
  /// In en, this message translates to:
  /// **'Import {name}'**
  String s4cImportAccount(String name);

  /// Account setup failed to load.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the accounts.'**
  String get s4cPendingLoadFailed;

  /// Connection row: open account setup.
  ///
  /// In en, this message translates to:
  /// **'Finish setup'**
  String get s4cFinishSetup;

  /// complete_setup error invalid_account_type.
  ///
  /// In en, this message translates to:
  /// **'One of the account types isn\'t allowed. Pick another type.'**
  String get s4cErrorInvalidType;

  /// complete_setup error invalid_subtype.
  ///
  /// In en, this message translates to:
  /// **'One of the subtypes isn\'t allowed. Pick another.'**
  String get s4cErrorInvalidSubtype;

  /// complete_setup error unknown_account.
  ///
  /// In en, this message translates to:
  /// **'An account is no longer waiting for setup. Close and try again.'**
  String get s4cErrorUnknownAccount;

  /// complete_setup error link_not_supported.
  ///
  /// In en, this message translates to:
  /// **'Linking to an existing account happens on the web.'**
  String get s4cErrorLinkNotSupported;

  /// complete_setup error invalid_sync_start_date.
  ///
  /// In en, this message translates to:
  /// **'Pick a start date no later than today.'**
  String get s4cErrorInvalidDate;

  /// complete_setup error setup_failed.
  ///
  /// In en, this message translates to:
  /// **'The accounts couldn\'t be created. Try again.'**
  String get s4cErrorSetupFailed;

  /// Display name for depository (bank) accounts.
  ///
  /// In en, this message translates to:
  /// **'Bank Account'**
  String get accountTypeDepository;

  /// Display name for credit card accounts.
  ///
  /// In en, this message translates to:
  /// **'Credit Card'**
  String get accountTypeCreditCard;

  /// Display name for investment accounts.
  ///
  /// In en, this message translates to:
  /// **'Investment'**
  String get accountTypeInvestment;

  /// Display name for loan accounts.
  ///
  /// In en, this message translates to:
  /// **'Loan'**
  String get accountTypeLoan;

  /// Display name for property accounts.
  ///
  /// In en, this message translates to:
  /// **'Property'**
  String get accountTypeProperty;

  /// Display name for vehicle accounts.
  ///
  /// In en, this message translates to:
  /// **'Vehicle'**
  String get accountTypeVehicle;

  /// Display name for crypto accounts.
  ///
  /// In en, this message translates to:
  /// **'Crypto'**
  String get accountTypeCrypto;

  /// Display name for other asset accounts.
  ///
  /// In en, this message translates to:
  /// **'Other Asset'**
  String get accountTypeOtherAsset;

  /// Display name for other liability accounts.
  ///
  /// In en, this message translates to:
  /// **'Other Liability'**
  String get accountTypeOtherLiability;

  /// Badge on a transaction waiting to be synced.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get syncStatusPending;

  /// Screen-reader label for a transaction waiting to be synced.
  ///
  /// In en, this message translates to:
  /// **'Transaction pending sync'**
  String get syncStatusPendingSemantics;

  /// Badge on a transaction waiting to be deleted on the server.
  ///
  /// In en, this message translates to:
  /// **'Deleting'**
  String get syncStatusDeleting;

  /// Screen-reader label for a transaction waiting to be deleted.
  ///
  /// In en, this message translates to:
  /// **'Transaction pending deletion'**
  String get syncStatusDeletingSemantics;

  /// Badge on a transaction whose sync failed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get syncStatusFailed;

  /// Screen-reader label for a transaction whose sync failed.
  ///
  /// In en, this message translates to:
  /// **'Sync failed'**
  String get syncStatusFailedSemantics;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'fr', 'sv'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
    case 'sv':
      return AppLocalizationsSv();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
