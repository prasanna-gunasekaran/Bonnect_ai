import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ta.dart';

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
    Locale('ta'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'BConnect AI'**
  String get appName;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Connect. Create. Grow.'**
  String get appTagline;

  /// No description provided for @welcomeQuestion.
  ///
  /// In en, this message translates to:
  /// **'Have a business idea?'**
  String get welcomeQuestion;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We will help you take the next step.'**
  String get welcomeSubtitle;

  /// No description provided for @welcomeIntro.
  ///
  /// In en, this message translates to:
  /// **'Simple step-by-step guidance to start, manage, and grow your own business — in your language.'**
  String get welcomeIntro;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @continueBtn.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueBtn;

  /// No description provided for @backBtn.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get backBtn;

  /// No description provided for @saveBtn.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveBtn;

  /// No description provided for @cancelBtn.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelBtn;

  /// No description provided for @deleteBtn.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteBtn;

  /// No description provided for @editBtn.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editBtn;

  /// No description provided for @closeBtn.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get closeBtn;

  /// No description provided for @confirmBtn.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirmBtn;

  /// No description provided for @startBtn.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get startBtn;

  /// No description provided for @revisitBtn.
  ///
  /// In en, this message translates to:
  /// **'Revisit'**
  String get revisitBtn;

  /// No description provided for @addBtn.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addBtn;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search...'**
  String get searchHint;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageTamil.
  ///
  /// In en, this message translates to:
  /// **'தமிழ்'**
  String get languageTamil;

  /// No description provided for @chooseLanguage.
  ///
  /// In en, this message translates to:
  /// **'Choose your language'**
  String get chooseLanguage;

  /// No description provided for @chooseLanguageHint.
  ///
  /// In en, this message translates to:
  /// **'You can change this anytime in Settings.'**
  String get chooseLanguageHint;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navNetwork.
  ///
  /// In en, this message translates to:
  /// **'Network'**
  String get navNetwork;

  /// No description provided for @navProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get navProgress;

  /// No description provided for @navGrow.
  ///
  /// In en, this message translates to:
  /// **'Grow'**
  String get navGrow;

  /// No description provided for @navEarnings.
  ///
  /// In en, this message translates to:
  /// **'Earnings'**
  String get navEarnings;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Business Profile'**
  String get navProfile;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @navHelp.
  ///
  /// In en, this message translates to:
  /// **'Help & Accessibility'**
  String get navHelp;

  /// No description provided for @onboardingStepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String onboardingStepOf(int current, int total);

  /// No description provided for @onboardingNameTitle.
  ///
  /// In en, this message translates to:
  /// **'What should we call you?'**
  String get onboardingNameTitle;

  /// No description provided for @onboardingNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your name so we can greet you personally.'**
  String get onboardingNameHint;

  /// No description provided for @onboardingNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get onboardingNameLabel;

  /// No description provided for @onboardingNameError.
  ///
  /// In en, this message translates to:
  /// **'Please enter your name or tap Skip if you prefer.'**
  String get onboardingNameError;

  /// No description provided for @skipForNow.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get skipForNow;

  /// No description provided for @onboardingStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'Where are you in your business journey?'**
  String get onboardingStatusTitle;

  /// No description provided for @onboardingStatusHint.
  ///
  /// In en, this message translates to:
  /// **'Choose the option that fits you best right now.'**
  String get onboardingStatusHint;

  /// No description provided for @statusWantIdea.
  ///
  /// In en, this message translates to:
  /// **'I want to find a business idea'**
  String get statusWantIdea;

  /// No description provided for @statusHaveIdea.
  ///
  /// In en, this message translates to:
  /// **'I already have a business idea'**
  String get statusHaveIdea;

  /// No description provided for @statusStarted.
  ///
  /// In en, this message translates to:
  /// **'I have started my business'**
  String get statusStarted;

  /// No description provided for @statusWantToGrow.
  ///
  /// In en, this message translates to:
  /// **'I want to grow my existing business'**
  String get statusWantToGrow;

  /// No description provided for @onboardingIdeaTitle.
  ///
  /// In en, this message translates to:
  /// **'What kind of business would you like to start or improve?'**
  String get onboardingIdeaTitle;

  /// No description provided for @onboardingIdeaHint.
  ///
  /// In en, this message translates to:
  /// **'For example: tailoring, food stall, grocery shop, handicrafts, or farming products.'**
  String get onboardingIdeaHint;

  /// No description provided for @onboardingIdeaLabel.
  ///
  /// In en, this message translates to:
  /// **'Business idea or type'**
  String get onboardingIdeaLabel;

  /// No description provided for @onboardingIdeaExamples.
  ///
  /// In en, this message translates to:
  /// **'Quick examples:'**
  String get onboardingIdeaExamples;

  /// No description provided for @exampleTailoring.
  ///
  /// In en, this message translates to:
  /// **'Tailoring & Clothing'**
  String get exampleTailoring;

  /// No description provided for @exampleFood.
  ///
  /// In en, this message translates to:
  /// **'Home Food / Tiffin'**
  String get exampleFood;

  /// No description provided for @exampleGrocery.
  ///
  /// In en, this message translates to:
  /// **'Local Shop / Kirana'**
  String get exampleGrocery;

  /// No description provided for @exampleCrafts.
  ///
  /// In en, this message translates to:
  /// **'Handicrafts'**
  String get exampleCrafts;

  /// No description provided for @notSureYet.
  ///
  /// In en, this message translates to:
  /// **'I am not sure yet'**
  String get notSureYet;

  /// No description provided for @onboardingLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Where would you like to run your business?'**
  String get onboardingLocationTitle;

  /// No description provided for @onboardingLocationHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your village, town, or city. Location permission is not required.'**
  String get onboardingLocationHint;

  /// No description provided for @onboardingLocationLabel.
  ///
  /// In en, this message translates to:
  /// **'Village, town, or city'**
  String get onboardingLocationLabel;

  /// No description provided for @onboardingBudgetTitle.
  ///
  /// In en, this message translates to:
  /// **'How much money can you invest in your business?'**
  String get onboardingBudgetTitle;

  /// No description provided for @onboardingBudgetHint.
  ///
  /// In en, this message translates to:
  /// **'This helps us suggest realistic next steps. You can change this later.'**
  String get onboardingBudgetHint;

  /// No description provided for @budgetRangeUnder10k.
  ///
  /// In en, this message translates to:
  /// **'Under ₹10,000'**
  String get budgetRangeUnder10k;

  /// No description provided for @budgetRange10kTo50k.
  ///
  /// In en, this message translates to:
  /// **'₹10,000 – ₹50,000'**
  String get budgetRange10kTo50k;

  /// No description provided for @budgetRange50kTo2L.
  ///
  /// In en, this message translates to:
  /// **'₹50,000 – ₹2,00,000'**
  String get budgetRange50kTo2L;

  /// No description provided for @budgetRangeAbove2L.
  ///
  /// In en, this message translates to:
  /// **'Above ₹2,00,000'**
  String get budgetRangeAbove2L;

  /// No description provided for @budgetCustomLabel.
  ///
  /// In en, this message translates to:
  /// **'Or enter custom amount (₹)'**
  String get budgetCustomLabel;

  /// No description provided for @onboardingExperienceTitle.
  ///
  /// In en, this message translates to:
  /// **'What is your business experience?'**
  String get onboardingExperienceTitle;

  /// No description provided for @onboardingExperienceHint.
  ///
  /// In en, this message translates to:
  /// **'There is no right or wrong answer.'**
  String get onboardingExperienceHint;

  /// No description provided for @expCompletelyNew.
  ///
  /// In en, this message translates to:
  /// **'I am completely new'**
  String get expCompletelyNew;

  /// No description provided for @expSomeExperience.
  ///
  /// In en, this message translates to:
  /// **'I have some experience'**
  String get expSomeExperience;

  /// No description provided for @expAlreadyRunning.
  ///
  /// In en, this message translates to:
  /// **'I already run a business'**
  String get expAlreadyRunning;

  /// No description provided for @onboardingGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'What is your main goal?'**
  String get onboardingGoalTitle;

  /// No description provided for @onboardingGoalHint.
  ///
  /// In en, this message translates to:
  /// **'Tell us what success looks like for you.'**
  String get onboardingGoalHint;

  /// No description provided for @goalAdditionalIncome.
  ///
  /// In en, this message translates to:
  /// **'Earn additional income'**
  String get goalAdditionalIncome;

  /// No description provided for @goalStartOwn.
  ///
  /// In en, this message translates to:
  /// **'Start my own business'**
  String get goalStartOwn;

  /// No description provided for @goalSupportFamily.
  ///
  /// In en, this message translates to:
  /// **'Support my family'**
  String get goalSupportFamily;

  /// No description provided for @goalGrowExisting.
  ///
  /// In en, this message translates to:
  /// **'Grow my existing business'**
  String get goalGrowExisting;

  /// No description provided for @goalFindCustomers.
  ///
  /// In en, this message translates to:
  /// **'Find new customers'**
  String get goalFindCustomers;

  /// No description provided for @goalOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get goalOther;

  /// No description provided for @goalCustomLabel.
  ///
  /// In en, this message translates to:
  /// **'Tell us your goal'**
  String get goalCustomLabel;

  /// No description provided for @onboardingModeTitle.
  ///
  /// In en, this message translates to:
  /// **'How would you like the app to help you?'**
  String get onboardingModeTitle;

  /// No description provided for @onboardingModeHint.
  ///
  /// In en, this message translates to:
  /// **'You can switch between modes anytime in Settings.'**
  String get onboardingModeHint;

  /// No description provided for @guidedModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Guided Mode (Recommended)'**
  String get guidedModeTitle;

  /// No description provided for @guidedModeDesc.
  ///
  /// In en, this message translates to:
  /// **'Larger buttons, simple words, one clear next step at a time, and extra help.'**
  String get guidedModeDesc;

  /// No description provided for @standardModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Standard Mode'**
  String get standardModeTitle;

  /// No description provided for @standardModeDesc.
  ///
  /// In en, this message translates to:
  /// **'More details, charts, filters, and full dashboard information.'**
  String get standardModeDesc;

  /// No description provided for @onboardingReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Review your profile'**
  String get onboardingReviewTitle;

  /// No description provided for @onboardingReviewHint.
  ///
  /// In en, this message translates to:
  /// **'Check your details below. Tap Edit on anything you want to change.'**
  String get onboardingReviewHint;

  /// No description provided for @confirmAndStart.
  ///
  /// In en, this message translates to:
  /// **'Confirm & Open My Business'**
  String get confirmAndStart;

  /// No description provided for @homeGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hello, {name}!'**
  String homeGreeting(String name);

  /// No description provided for @homeGreetingDefault.
  ///
  /// In en, this message translates to:
  /// **'Hello, Entrepreneur!'**
  String get homeGreetingDefault;

  /// No description provided for @stageLabel.
  ///
  /// In en, this message translates to:
  /// **'Stage {number} of 10'**
  String stageLabel(int number);

  /// No description provided for @nextStepTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Next Recommended Step'**
  String get nextStepTitle;

  /// No description provided for @basicGuidanceBadge.
  ///
  /// In en, this message translates to:
  /// **'Basic Guidance (Phase 1 Rule-Based)'**
  String get basicGuidanceBadge;

  /// No description provided for @helpTooltip.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get helpTooltip;

  /// No description provided for @businessJourneyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Business Journey'**
  String get businessJourneyTitle;

  /// No description provided for @businessOverviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Business Overview'**
  String get businessOverviewTitle;

  /// No description provided for @currentStageLabel.
  ///
  /// In en, this message translates to:
  /// **'Current Stage'**
  String get currentStageLabel;

  /// No description provided for @completedTasksLabel.
  ///
  /// In en, this message translates to:
  /// **'Completed Steps'**
  String get completedTasksLabel;

  /// No description provided for @upcomingTasksLabel.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Steps'**
  String get upcomingTasksLabel;

  /// No description provided for @budgetLabel.
  ///
  /// In en, this message translates to:
  /// **'Money Planned to Invest'**
  String get budgetLabel;

  /// No description provided for @budgetNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not decided yet'**
  String get budgetNotSet;

  /// No description provided for @importantReminders.
  ///
  /// In en, this message translates to:
  /// **'Important Reminders'**
  String get importantReminders;

  /// No description provided for @reminderLocalSave.
  ///
  /// In en, this message translates to:
  /// **'Your information is saved safely on this device.'**
  String get reminderLocalSave;

  /// No description provided for @askAiTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask BConnect AI'**
  String get askAiTitle;

  /// No description provided for @askAiSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Live AI co-founder will be available in Phase 2. You can explore suggested questions below.'**
  String get askAiSubtitle;

  /// No description provided for @askAiInputHint.
  ///
  /// In en, this message translates to:
  /// **'Type your business question...'**
  String get askAiInputHint;

  /// No description provided for @voiceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Voice input is not available in Phase 1 (preview only).'**
  String get voiceUnavailable;

  /// No description provided for @readAloudUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Read-aloud is not available in Phase 1 (preview only).'**
  String get readAloudUnavailable;

  /// No description provided for @micLabel.
  ///
  /// In en, this message translates to:
  /// **'Voice input (Unavailable in Phase 1)'**
  String get micLabel;

  /// No description provided for @readAloudLabel.
  ///
  /// In en, this message translates to:
  /// **'Read aloud (Unavailable in Phase 1)'**
  String get readAloudLabel;

  /// No description provided for @suggestedQuestionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Suggested questions:'**
  String get suggestedQuestionsLabel;

  /// No description provided for @sqNextStep.
  ///
  /// In en, this message translates to:
  /// **'What should I do next?'**
  String get sqNextStep;

  /// No description provided for @sqMoneyNeeded.
  ///
  /// In en, this message translates to:
  /// **'How much money do I need?'**
  String get sqMoneyNeeded;

  /// No description provided for @sqCustomers.
  ///
  /// In en, this message translates to:
  /// **'Who will buy my products?'**
  String get sqCustomers;

  /// No description provided for @sqSuppliers.
  ///
  /// In en, this message translates to:
  /// **'How can I find suppliers?'**
  String get sqSuppliers;

  /// No description provided for @aiPhase1NoticeTitle.
  ///
  /// In en, this message translates to:
  /// **'Phase 1 Preview Notice'**
  String get aiPhase1NoticeTitle;

  /// No description provided for @aiPhase1NoticeBody.
  ///
  /// In en, this message translates to:
  /// **'Live AI answers are not active in Phase 1. Your question has been noted. Use the Business Journey stages and Basic Guidance cards for step-by-step help right now.'**
  String get aiPhase1NoticeBody;

  /// No description provided for @stageStatusNotStarted.
  ///
  /// In en, this message translates to:
  /// **'Not Started'**
  String get stageStatusNotStarted;

  /// No description provided for @stageStatusInProgress.
  ///
  /// In en, this message translates to:
  /// **'In Progress'**
  String get stageStatusInProgress;

  /// No description provided for @stageStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get stageStatusCompleted;

  /// No description provided for @markStageInProgress.
  ///
  /// In en, this message translates to:
  /// **'Mark as In Progress'**
  String get markStageInProgress;

  /// No description provided for @markStageCompleted.
  ///
  /// In en, this message translates to:
  /// **'Mark as Completed'**
  String get markStageCompleted;

  /// No description provided for @stageChecklistTitle.
  ///
  /// In en, this message translates to:
  /// **'Simple Steps for This Stage'**
  String get stageChecklistTitle;

  /// No description provided for @stageNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Your personal notes for this stage'**
  String get stageNotesLabel;

  /// No description provided for @stageNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Write ideas, contacts, or reminders here...'**
  String get stageNotesHint;

  /// No description provided for @stage1Title.
  ///
  /// In en, this message translates to:
  /// **'Discover Your Idea'**
  String get stage1Title;

  /// No description provided for @stage1Summary.
  ///
  /// In en, this message translates to:
  /// **'Find a business idea that fits your skills and local needs.'**
  String get stage1Summary;

  /// No description provided for @stage2Title.
  ///
  /// In en, this message translates to:
  /// **'Improve Your Idea'**
  String get stage2Title;

  /// No description provided for @stage2Summary.
  ///
  /// In en, this message translates to:
  /// **'Make your product or service clearer and more useful.'**
  String get stage2Summary;

  /// No description provided for @stage3Title.
  ///
  /// In en, this message translates to:
  /// **'Understand Your Customers'**
  String get stage3Title;

  /// No description provided for @stage3Summary.
  ///
  /// In en, this message translates to:
  /// **'Know who will buy your products and why they need them.'**
  String get stage3Summary;

  /// No description provided for @stage4Title.
  ///
  /// In en, this message translates to:
  /// **'Plan Your Business'**
  String get stage4Title;

  /// No description provided for @stage4Summary.
  ///
  /// In en, this message translates to:
  /// **'Write down what you will sell, where, and how.'**
  String get stage4Summary;

  /// No description provided for @stage5Title.
  ///
  /// In en, this message translates to:
  /// **'Plan Your Investment'**
  String get stage5Title;

  /// No description provided for @stage5Summary.
  ///
  /// In en, this message translates to:
  /// **'Estimate the money needed to start and run safely.'**
  String get stage5Summary;

  /// No description provided for @stage6Title.
  ///
  /// In en, this message translates to:
  /// **'Government Rules and Registrations'**
  String get stage6Title;

  /// No description provided for @stage6Summary.
  ///
  /// In en, this message translates to:
  /// **'Learn about simple local permissions and registrations.'**
  String get stage6Summary;

  /// No description provided for @stage7Title.
  ///
  /// In en, this message translates to:
  /// **'Find Funding'**
  String get stage7Title;

  /// No description provided for @stage7Summary.
  ///
  /// In en, this message translates to:
  /// **'Explore savings, family support, or small business loans.'**
  String get stage7Summary;

  /// No description provided for @stage8Title.
  ///
  /// In en, this message translates to:
  /// **'Find Business Resources'**
  String get stage8Title;

  /// No description provided for @stage8Summary.
  ///
  /// In en, this message translates to:
  /// **'Find where to buy materials, tools, and supplies.'**
  String get stage8Summary;

  /// No description provided for @stage9Title.
  ///
  /// In en, this message translates to:
  /// **'Launch Your Business'**
  String get stage9Title;

  /// No description provided for @stage9Summary.
  ///
  /// In en, this message translates to:
  /// **'Open your business and serve your first customers.'**
  String get stage9Summary;

  /// No description provided for @stage10Title.
  ///
  /// In en, this message translates to:
  /// **'Grow Your Business'**
  String get stage10Title;

  /// No description provided for @stage10Summary.
  ///
  /// In en, this message translates to:
  /// **'Keep customers happy and reach more people.'**
  String get stage10Summary;

  /// No description provided for @networkTitle.
  ///
  /// In en, this message translates to:
  /// **'My Network'**
  String get networkTitle;

  /// No description provided for @networkSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Find people and groups who can support your business.'**
  String get networkSubtitle;

  /// No description provided for @networkPhase1Notice.
  ///
  /// In en, this message translates to:
  /// **'Demonstration records only. Live local business discovery will be added in Phase 2.'**
  String get networkPhase1Notice;

  /// No description provided for @networkSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name, city, or support type...'**
  String get networkSearchHint;

  /// No description provided for @locationFilterHint.
  ///
  /// In en, this message translates to:
  /// **'Filter by location (e.g. Chennai, Madurai)'**
  String get locationFilterHint;

  /// No description provided for @savedConnectionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved Connections'**
  String get savedConnectionsTitle;

  /// No description provided for @allCategories.
  ///
  /// In en, this message translates to:
  /// **'All Categories'**
  String get allCategories;

  /// No description provided for @saveConnection.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveConnection;

  /// No description provided for @savedConnection.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get savedConnection;

  /// No description provided for @demoBadge.
  ///
  /// In en, this message translates to:
  /// **'Demonstration Sample'**
  String get demoBadge;

  /// No description provided for @reasonLabel.
  ///
  /// In en, this message translates to:
  /// **'Why this is shown'**
  String get reasonLabel;

  /// No description provided for @contactLabel.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get contactLabel;

  /// No description provided for @sourceLabel.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get sourceLabel;

  /// No description provided for @networkEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No matching connections found'**
  String get networkEmptyTitle;

  /// No description provided for @networkEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Try clearing your search or choosing another category.'**
  String get networkEmptyBody;

  /// No description provided for @catSuppliers.
  ///
  /// In en, this message translates to:
  /// **'Suppliers'**
  String get catSuppliers;

  /// No description provided for @catMentors.
  ///
  /// In en, this message translates to:
  /// **'Mentors'**
  String get catMentors;

  /// No description provided for @catInvestors.
  ///
  /// In en, this message translates to:
  /// **'Investors'**
  String get catInvestors;

  /// No description provided for @catManufacturers.
  ///
  /// In en, this message translates to:
  /// **'Manufacturers'**
  String get catManufacturers;

  /// No description provided for @catDistributors.
  ///
  /// In en, this message translates to:
  /// **'Distributors'**
  String get catDistributors;

  /// No description provided for @catCommunities.
  ///
  /// In en, this message translates to:
  /// **'Business Communities'**
  String get catCommunities;

  /// No description provided for @catGovtSupport.
  ///
  /// In en, this message translates to:
  /// **'Government Support'**
  String get catGovtSupport;

  /// No description provided for @catIncubators.
  ///
  /// In en, this message translates to:
  /// **'Incubators'**
  String get catIncubators;

  /// No description provided for @catProfServices.
  ///
  /// In en, this message translates to:
  /// **'Professional Services'**
  String get catProfServices;

  /// No description provided for @catEvents.
  ///
  /// In en, this message translates to:
  /// **'Business Events'**
  String get catEvents;

  /// No description provided for @progressTitle.
  ///
  /// In en, this message translates to:
  /// **'My Progress'**
  String get progressTitle;

  /// No description provided for @progressSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track your important steps and daily tasks.'**
  String get progressSubtitle;

  /// No description provided for @overallProgressLabel.
  ///
  /// In en, this message translates to:
  /// **'Task Progress'**
  String get overallProgressLabel;

  /// No description provided for @addTaskBtn.
  ///
  /// In en, this message translates to:
  /// **'Add Task'**
  String get addTaskBtn;

  /// No description provided for @editTaskTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Task'**
  String get editTaskTitle;

  /// No description provided for @newTaskTitle.
  ///
  /// In en, this message translates to:
  /// **'New Task'**
  String get newTaskTitle;

  /// No description provided for @taskTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'What needs to be done?'**
  String get taskTitleLabel;

  /// No description provided for @taskDescLabel.
  ///
  /// In en, this message translates to:
  /// **'Simple explanation (optional)'**
  String get taskDescLabel;

  /// No description provided for @taskPriorityLabel.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get taskPriorityLabel;

  /// No description provided for @priorityLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get priorityLow;

  /// No description provided for @priorityMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get priorityMedium;

  /// No description provided for @priorityHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get priorityHigh;

  /// No description provided for @taskDueDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Due date (optional)'**
  String get taskDueDateLabel;

  /// No description provided for @pickDate.
  ///
  /// In en, this message translates to:
  /// **'Choose Date'**
  String get pickDate;

  /// No description provided for @clearDate.
  ///
  /// In en, this message translates to:
  /// **'Clear Date'**
  String get clearDate;

  /// No description provided for @markComplete.
  ///
  /// In en, this message translates to:
  /// **'Mark as Complete'**
  String get markComplete;

  /// No description provided for @markIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Mark as Incomplete'**
  String get markIncomplete;

  /// No description provided for @completedTasksTab.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completedTasksTab;

  /// No description provided for @activeTasksTab.
  ///
  /// In en, this message translates to:
  /// **'To Do'**
  String get activeTasksTab;

  /// No description provided for @milestonesTitle.
  ///
  /// In en, this message translates to:
  /// **'Important Steps (Milestones)'**
  String get milestonesTitle;

  /// No description provided for @progressEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No tasks added yet'**
  String get progressEmptyTitle;

  /// No description provided for @progressEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add your first small step to start tracking your real progress.'**
  String get progressEmptyBody;

  /// No description provided for @deleteTaskConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this task?'**
  String get deleteTaskConfirmTitle;

  /// No description provided for @deleteTaskConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This task will be removed from your device.'**
  String get deleteTaskConfirmBody;

  /// No description provided for @growTitle.
  ///
  /// In en, this message translates to:
  /// **'Grow My Business'**
  String get growTitle;

  /// No description provided for @growSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Practical ideas to reach customers and improve your business.'**
  String get growSubtitle;

  /// No description provided for @growPhase1Notice.
  ///
  /// In en, this message translates to:
  /// **'Educational sample strategies (Phase 1). Not personalised AI advice.'**
  String get growPhase1Notice;

  /// No description provided for @savedStrategies.
  ///
  /// In en, this message translates to:
  /// **'Saved Strategies'**
  String get savedStrategies;

  /// No description provided for @allStrategies.
  ///
  /// In en, this message translates to:
  /// **'All Strategies'**
  String get allStrategies;

  /// No description provided for @saveStrategy.
  ///
  /// In en, this message translates to:
  /// **'Save Strategy'**
  String get saveStrategy;

  /// No description provided for @savedStrategy.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get savedStrategy;

  /// No description provided for @actionStepsLabel.
  ///
  /// In en, this message translates to:
  /// **'Action Steps:'**
  String get actionStepsLabel;

  /// No description provided for @estBudgetLabel.
  ///
  /// In en, this message translates to:
  /// **'Estimated Budget:'**
  String get estBudgetLabel;

  /// No description provided for @stratBeforeLaunch.
  ///
  /// In en, this message translates to:
  /// **'Before Launch'**
  String get stratBeforeLaunch;

  /// No description provided for @stratLaunch.
  ///
  /// In en, this message translates to:
  /// **'Launch Your Business'**
  String get stratLaunch;

  /// No description provided for @stratFindCustomers.
  ///
  /// In en, this message translates to:
  /// **'Find New Customers'**
  String get stratFindCustomers;

  /// No description provided for @stratKeepCustomers.
  ///
  /// In en, this message translates to:
  /// **'Keep Existing Customers'**
  String get stratKeepCustomers;

  /// No description provided for @stratImprove.
  ///
  /// In en, this message translates to:
  /// **'Improve Your Business'**
  String get stratImprove;

  /// No description provided for @stratExpand.
  ///
  /// In en, this message translates to:
  /// **'Expand Your Business'**
  String get stratExpand;

  /// No description provided for @earningsTitle.
  ///
  /// In en, this message translates to:
  /// **'My Earnings'**
  String get earningsTitle;

  /// No description provided for @earningsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Simple record of money coming in and going out.'**
  String get earningsSubtitle;

  /// No description provided for @moneyEarned.
  ///
  /// In en, this message translates to:
  /// **'Money Earned'**
  String get moneyEarned;

  /// No description provided for @moneyEarnedDesc.
  ///
  /// In en, this message translates to:
  /// **'Total money received from sales or services.'**
  String get moneyEarnedDesc;

  /// No description provided for @moneySpent.
  ///
  /// In en, this message translates to:
  /// **'Money Spent'**
  String get moneySpent;

  /// No description provided for @moneySpentDesc.
  ///
  /// In en, this message translates to:
  /// **'Total money paid for materials, rent, or costs.'**
  String get moneySpentDesc;

  /// No description provided for @moneyRemaining.
  ///
  /// In en, this message translates to:
  /// **'Money Remaining'**
  String get moneyRemaining;

  /// No description provided for @moneyRemainingDesc.
  ///
  /// In en, this message translates to:
  /// **'Cash surplus (Money Earned minus Money Spent).'**
  String get moneyRemainingDesc;

  /// No description provided for @cashSurplusNote.
  ///
  /// In en, this message translates to:
  /// **'Note: Money Remaining is your recorded cash surplus, which may differ from accounting profit.'**
  String get cashSurplusNote;

  /// No description provided for @addIncomeBtn.
  ///
  /// In en, this message translates to:
  /// **'Add Income'**
  String get addIncomeBtn;

  /// No description provided for @addExpenseBtn.
  ///
  /// In en, this message translates to:
  /// **'Add Expense'**
  String get addExpenseBtn;

  /// No description provided for @editTransactionTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Record'**
  String get editTransactionTitle;

  /// No description provided for @amountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount (₹)'**
  String get amountLabel;

  /// No description provided for @amountError.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid amount greater than 0.'**
  String get amountError;

  /// No description provided for @categoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get categoryLabel;

  /// No description provided for @descriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get descriptionLabel;

  /// No description provided for @dateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get dateLabel;

  /// No description provided for @transactionHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Transaction History'**
  String get transactionHistoryTitle;

  /// No description provided for @monthlyBreakdownTitle.
  ///
  /// In en, this message translates to:
  /// **'Monthly Summary'**
  String get monthlyBreakdownTitle;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filterIncome.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get filterIncome;

  /// No description provided for @filterExpense.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get filterExpense;

  /// No description provided for @earningsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No money records yet'**
  String get earningsEmptyTitle;

  /// No description provided for @earningsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Tap Add Income or Add Expense to record your business money.'**
  String get earningsEmptyBody;

  /// No description provided for @deleteTransactionTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this record?'**
  String get deleteTransactionTitle;

  /// No description provided for @deleteTransactionBody.
  ///
  /// In en, this message translates to:
  /// **'This will permanently remove the record and update your totals.'**
  String get deleteTransactionBody;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Business Profile'**
  String get profileTitle;

  /// No description provided for @profileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Shared across all sections of BConnect AI.'**
  String get profileSubtitle;

  /// No description provided for @businessNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Business name (if you have one)'**
  String get businessNameLabel;

  /// No description provided for @businessDescLabel.
  ///
  /// In en, this message translates to:
  /// **'Short description of your business'**
  String get businessDescLabel;

  /// No description provided for @businessTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Business type'**
  String get businessTypeLabel;

  /// No description provided for @saveProfileSuccess.
  ///
  /// In en, this message translates to:
  /// **'Business profile saved.'**
  String get saveProfileSuccess;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @interfaceModeLabel.
  ///
  /// In en, this message translates to:
  /// **'App Experience Mode'**
  String get interfaceModeLabel;

  /// No description provided for @accessibilitySection.
  ///
  /// In en, this message translates to:
  /// **'Accessibility'**
  String get accessibilitySection;

  /// No description provided for @textSizeLabel.
  ///
  /// In en, this message translates to:
  /// **'Text Size'**
  String get textSizeLabel;

  /// No description provided for @textSizeNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get textSizeNormal;

  /// No description provided for @textSizeLarge.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get textSizeLarge;

  /// No description provided for @textSizeExtraLarge.
  ///
  /// In en, this message translates to:
  /// **'Extra Large'**
  String get textSizeExtraLarge;

  /// No description provided for @reduceMotionLabel.
  ///
  /// In en, this message translates to:
  /// **'Reduce Animations'**
  String get reduceMotionLabel;

  /// No description provided for @reduceMotionDesc.
  ///
  /// In en, this message translates to:
  /// **'Minimise screen transitions and movement.'**
  String get reduceMotionDesc;

  /// No description provided for @dataPrivacySection.
  ///
  /// In en, this message translates to:
  /// **'Data & Privacy'**
  String get dataPrivacySection;

  /// No description provided for @localStorageNotice.
  ///
  /// In en, this message translates to:
  /// **'Phase 1 stores your business data only in this browser or device. Browser local storage is not an encrypted database. Never enter Aadhaar, PAN, or bank details.'**
  String get localStorageNotice;

  /// No description provided for @resetDataBtn.
  ///
  /// In en, this message translates to:
  /// **'Reset All Local Data'**
  String get resetDataBtn;

  /// No description provided for @resetDataConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset all local data?'**
  String get resetDataConfirmTitle;

  /// No description provided for @resetDataConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This will erase your profile, tasks, and earnings records on this device.'**
  String get resetDataConfirmBody;

  /// No description provided for @resetDataSuccess.
  ///
  /// In en, this message translates to:
  /// **'All local data has been cleared.'**
  String get resetDataSuccess;

  /// No description provided for @aboutAppTitle.
  ///
  /// In en, this message translates to:
  /// **'About BConnect AI'**
  String get aboutAppTitle;

  /// No description provided for @aboutAppDesc.
  ///
  /// In en, this message translates to:
  /// **'Phase 1 Foundation — Inclusive GenAI-powered entrepreneurship ecosystem (offline-ready PWA).'**
  String get aboutAppDesc;

  /// No description provided for @helpTitle.
  ///
  /// In en, this message translates to:
  /// **'Help & Accessibility'**
  String get helpTitle;

  /// No description provided for @helpTerminologyTitle.
  ///
  /// In en, this message translates to:
  /// **'Simple Business Words Guide'**
  String get helpTerminologyTitle;

  /// No description provided for @helpOfflineBadge.
  ///
  /// In en, this message translates to:
  /// **'Offline Mode Active'**
  String get helpOfflineBadge;

  /// No description provided for @offlineBannerText.
  ///
  /// In en, this message translates to:
  /// **'You are offline. Locally saved data works normally; cloud AI requires internet (Phase 2).'**
  String get offlineBannerText;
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
      <String>['en', 'ta'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ta':
      return AppLocalizationsTa();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
