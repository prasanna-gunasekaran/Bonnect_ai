// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'BConnect AI';

  @override
  String get appTagline => 'Connect. Create. Grow.';

  @override
  String get welcomeQuestion => 'Have a business idea?';

  @override
  String get welcomeSubtitle => 'We will help you take the next step.';

  @override
  String get welcomeIntro =>
      'Simple step-by-step guidance to start, manage, and grow your own business — in your language.';

  @override
  String get getStarted => 'Get Started';

  @override
  String get continueBtn => 'Continue';

  @override
  String get backBtn => 'Back';

  @override
  String get saveBtn => 'Save';

  @override
  String get cancelBtn => 'Cancel';

  @override
  String get deleteBtn => 'Delete';

  @override
  String get editBtn => 'Edit';

  @override
  String get closeBtn => 'Close';

  @override
  String get confirmBtn => 'Confirm';

  @override
  String get startBtn => 'Start';

  @override
  String get revisitBtn => 'Revisit';

  @override
  String get addBtn => 'Add';

  @override
  String get searchHint => 'Search...';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageTamil => 'தமிழ்';

  @override
  String get chooseLanguage => 'Choose your language';

  @override
  String get chooseLanguageHint => 'You can change this anytime in Settings.';

  @override
  String get navHome => 'Home';

  @override
  String get navNetwork => 'Network';

  @override
  String get navProgress => 'Progress';

  @override
  String get navGrow => 'Grow';

  @override
  String get navEarnings => 'Earnings';

  @override
  String get navProfile => 'Business Profile';

  @override
  String get navSettings => 'Settings';

  @override
  String get navHelp => 'Help & Accessibility';

  @override
  String onboardingStepOf(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get onboardingNameTitle => 'What should we call you?';

  @override
  String get onboardingNameHint =>
      'Enter your name so we can greet you personally.';

  @override
  String get onboardingNameLabel => 'Your name';

  @override
  String get onboardingNameError =>
      'Please enter your name or tap Skip if you prefer.';

  @override
  String get skipForNow => 'Skip for now';

  @override
  String get onboardingStatusTitle => 'Where are you in your business journey?';

  @override
  String get onboardingStatusHint =>
      'Choose the option that fits you best right now.';

  @override
  String get statusWantIdea => 'I want to find a business idea';

  @override
  String get statusHaveIdea => 'I already have a business idea';

  @override
  String get statusStarted => 'I have started my business';

  @override
  String get statusWantToGrow => 'I want to grow my existing business';

  @override
  String get onboardingIdeaTitle =>
      'What kind of business would you like to start or improve?';

  @override
  String get onboardingIdeaHint =>
      'For example: tailoring, food stall, grocery shop, handicrafts, or farming products.';

  @override
  String get onboardingIdeaLabel => 'Business idea or type';

  @override
  String get onboardingIdeaExamples => 'Quick examples:';

  @override
  String get exampleTailoring => 'Tailoring & Clothing';

  @override
  String get exampleFood => 'Home Food / Tiffin';

  @override
  String get exampleGrocery => 'Local Shop / Kirana';

  @override
  String get exampleCrafts => 'Handicrafts';

  @override
  String get notSureYet => 'I am not sure yet';

  @override
  String get onboardingLocationTitle =>
      'Where would you like to run your business?';

  @override
  String get onboardingLocationHint =>
      'Enter your village, town, or city. Location permission is not required.';

  @override
  String get onboardingLocationLabel => 'Village, town, or city';

  @override
  String get onboardingBudgetTitle =>
      'How much money can you invest in your business?';

  @override
  String get onboardingBudgetHint =>
      'This helps us suggest realistic next steps. You can change this later.';

  @override
  String get budgetRangeUnder10k => 'Under ₹10,000';

  @override
  String get budgetRange10kTo50k => '₹10,000 – ₹50,000';

  @override
  String get budgetRange50kTo2L => '₹50,000 – ₹2,00,000';

  @override
  String get budgetRangeAbove2L => 'Above ₹2,00,000';

  @override
  String get budgetCustomLabel => 'Or enter custom amount (₹)';

  @override
  String get onboardingExperienceTitle => 'What is your business experience?';

  @override
  String get onboardingExperienceHint => 'There is no right or wrong answer.';

  @override
  String get expCompletelyNew => 'I am completely new';

  @override
  String get expSomeExperience => 'I have some experience';

  @override
  String get expAlreadyRunning => 'I already run a business';

  @override
  String get onboardingGoalTitle => 'What is your main goal?';

  @override
  String get onboardingGoalHint => 'Tell us what success looks like for you.';

  @override
  String get goalAdditionalIncome => 'Earn additional income';

  @override
  String get goalStartOwn => 'Start my own business';

  @override
  String get goalSupportFamily => 'Support my family';

  @override
  String get goalGrowExisting => 'Grow my existing business';

  @override
  String get goalFindCustomers => 'Find new customers';

  @override
  String get goalOther => 'Other';

  @override
  String get goalCustomLabel => 'Tell us your goal';

  @override
  String get onboardingModeTitle => 'How would you like the app to help you?';

  @override
  String get onboardingModeHint =>
      'You can switch between modes anytime in Settings.';

  @override
  String get guidedModeTitle => 'Guided Mode (Recommended)';

  @override
  String get guidedModeDesc =>
      'Larger buttons, simple words, one clear next step at a time, and extra help.';

  @override
  String get standardModeTitle => 'Standard Mode';

  @override
  String get standardModeDesc =>
      'More details, charts, filters, and full dashboard information.';

  @override
  String get onboardingReviewTitle => 'Review your profile';

  @override
  String get onboardingReviewHint =>
      'Check your details below. Tap Edit on anything you want to change.';

  @override
  String get confirmAndStart => 'Confirm & Open My Business';

  @override
  String homeGreeting(String name) {
    return 'Hello, $name!';
  }

  @override
  String get homeGreetingDefault => 'Hello, Entrepreneur!';

  @override
  String stageLabel(int number) {
    return 'Stage $number of 10';
  }

  @override
  String get nextStepTitle => 'Your Next Recommended Step';

  @override
  String get basicGuidanceBadge => 'Basic Guidance (Phase 1 Rule-Based)';

  @override
  String get helpTooltip => 'Help';

  @override
  String get businessJourneyTitle => 'Your Business Journey';

  @override
  String get businessOverviewTitle => 'Business Overview';

  @override
  String get currentStageLabel => 'Current Stage';

  @override
  String get completedTasksLabel => 'Completed Steps';

  @override
  String get upcomingTasksLabel => 'Upcoming Steps';

  @override
  String get budgetLabel => 'Money Planned to Invest';

  @override
  String get budgetNotSet => 'Not decided yet';

  @override
  String get importantReminders => 'Important Reminders';

  @override
  String get reminderLocalSave =>
      'Your information is saved safely on this device.';

  @override
  String get askAiTitle => 'Ask BConnect AI';

  @override
  String get askAiSubtitle =>
      'Live AI co-founder will be available in Phase 2. You can explore suggested questions below.';

  @override
  String get askAiInputHint => 'Type your business question...';

  @override
  String get voiceUnavailable =>
      'Voice input is not available in Phase 1 (preview only).';

  @override
  String get readAloudUnavailable =>
      'Read-aloud is not available in Phase 1 (preview only).';

  @override
  String get micLabel => 'Voice input (Unavailable in Phase 1)';

  @override
  String get readAloudLabel => 'Read aloud (Unavailable in Phase 1)';

  @override
  String get suggestedQuestionsLabel => 'Suggested questions:';

  @override
  String get sqNextStep => 'What should I do next?';

  @override
  String get sqMoneyNeeded => 'How much money do I need?';

  @override
  String get sqCustomers => 'Who will buy my products?';

  @override
  String get sqSuppliers => 'How can I find suppliers?';

  @override
  String get aiPhase1NoticeTitle => 'Phase 1 Preview Notice';

  @override
  String get aiPhase1NoticeBody =>
      'Live AI answers are not active in Phase 1. Your question has been noted. Use the Business Journey stages and Basic Guidance cards for step-by-step help right now.';

  @override
  String get stageStatusNotStarted => 'Not Started';

  @override
  String get stageStatusInProgress => 'In Progress';

  @override
  String get stageStatusCompleted => 'Completed';

  @override
  String get markStageInProgress => 'Mark as In Progress';

  @override
  String get markStageCompleted => 'Mark as Completed';

  @override
  String get stageChecklistTitle => 'Simple Steps for This Stage';

  @override
  String get stageNotesLabel => 'Your personal notes for this stage';

  @override
  String get stageNotesHint => 'Write ideas, contacts, or reminders here...';

  @override
  String get stage1Title => 'Discover Your Idea';

  @override
  String get stage1Summary =>
      'Find a business idea that fits your skills and local needs.';

  @override
  String get stage2Title => 'Improve Your Idea';

  @override
  String get stage2Summary =>
      'Make your product or service clearer and more useful.';

  @override
  String get stage3Title => 'Understand Your Customers';

  @override
  String get stage3Summary =>
      'Know who will buy your products and why they need them.';

  @override
  String get stage4Title => 'Plan Your Business';

  @override
  String get stage4Summary => 'Write down what you will sell, where, and how.';

  @override
  String get stage5Title => 'Plan Your Investment';

  @override
  String get stage5Summary =>
      'Estimate the money needed to start and run safely.';

  @override
  String get stage6Title => 'Government Rules and Registrations';

  @override
  String get stage6Summary =>
      'Learn about simple local permissions and registrations.';

  @override
  String get stage7Title => 'Find Funding';

  @override
  String get stage7Summary =>
      'Explore savings, family support, or small business loans.';

  @override
  String get stage8Title => 'Find Business Resources';

  @override
  String get stage8Summary =>
      'Find where to buy materials, tools, and supplies.';

  @override
  String get stage9Title => 'Launch Your Business';

  @override
  String get stage9Summary =>
      'Open your business and serve your first customers.';

  @override
  String get stage10Title => 'Grow Your Business';

  @override
  String get stage10Summary => 'Keep customers happy and reach more people.';

  @override
  String get networkTitle => 'My Network';

  @override
  String get networkSubtitle =>
      'Find people and groups who can support your business.';

  @override
  String get networkPhase1Notice =>
      'Demonstration records only. Live local business discovery will be added in Phase 2.';

  @override
  String get networkSearchHint => 'Search by name, city, or support type...';

  @override
  String get locationFilterHint => 'Filter by location (e.g. Chennai, Madurai)';

  @override
  String get savedConnectionsTitle => 'Saved Connections';

  @override
  String get allCategories => 'All Categories';

  @override
  String get saveConnection => 'Save';

  @override
  String get savedConnection => 'Saved';

  @override
  String get demoBadge => 'Demonstration Sample';

  @override
  String get reasonLabel => 'Why this is shown';

  @override
  String get contactLabel => 'Contact';

  @override
  String get sourceLabel => 'Source';

  @override
  String get networkEmptyTitle => 'No matching connections found';

  @override
  String get networkEmptyBody =>
      'Try clearing your search or choosing another category.';

  @override
  String get catSuppliers => 'Suppliers';

  @override
  String get catMentors => 'Mentors';

  @override
  String get catInvestors => 'Investors';

  @override
  String get catManufacturers => 'Manufacturers';

  @override
  String get catDistributors => 'Distributors';

  @override
  String get catCommunities => 'Business Communities';

  @override
  String get catGovtSupport => 'Government Support';

  @override
  String get catIncubators => 'Incubators';

  @override
  String get catProfServices => 'Professional Services';

  @override
  String get catEvents => 'Business Events';

  @override
  String get progressTitle => 'My Progress';

  @override
  String get progressSubtitle => 'Track your important steps and daily tasks.';

  @override
  String get overallProgressLabel => 'Task Progress';

  @override
  String get addTaskBtn => 'Add Task';

  @override
  String get editTaskTitle => 'Edit Task';

  @override
  String get newTaskTitle => 'New Task';

  @override
  String get taskTitleLabel => 'What needs to be done?';

  @override
  String get taskDescLabel => 'Simple explanation (optional)';

  @override
  String get taskPriorityLabel => 'Priority';

  @override
  String get priorityLow => 'Low';

  @override
  String get priorityMedium => 'Medium';

  @override
  String get priorityHigh => 'High';

  @override
  String get taskDueDateLabel => 'Due date (optional)';

  @override
  String get pickDate => 'Choose Date';

  @override
  String get clearDate => 'Clear Date';

  @override
  String get markComplete => 'Mark as Complete';

  @override
  String get markIncomplete => 'Mark as Incomplete';

  @override
  String get completedTasksTab => 'Completed';

  @override
  String get activeTasksTab => 'To Do';

  @override
  String get milestonesTitle => 'Important Steps (Milestones)';

  @override
  String get progressEmptyTitle => 'No tasks added yet';

  @override
  String get progressEmptyBody =>
      'Add your first small step to start tracking your real progress.';

  @override
  String get deleteTaskConfirmTitle => 'Delete this task?';

  @override
  String get deleteTaskConfirmBody =>
      'This task will be removed from your device.';

  @override
  String get growTitle => 'Grow My Business';

  @override
  String get growSubtitle =>
      'Practical ideas to reach customers and improve your business.';

  @override
  String get growPhase1Notice =>
      'Educational sample strategies (Phase 1). Not personalised AI advice.';

  @override
  String get savedStrategies => 'Saved Strategies';

  @override
  String get allStrategies => 'All Strategies';

  @override
  String get saveStrategy => 'Save Strategy';

  @override
  String get savedStrategy => 'Saved';

  @override
  String get actionStepsLabel => 'Action Steps:';

  @override
  String get estBudgetLabel => 'Estimated Budget:';

  @override
  String get stratBeforeLaunch => 'Before Launch';

  @override
  String get stratLaunch => 'Launch Your Business';

  @override
  String get stratFindCustomers => 'Find New Customers';

  @override
  String get stratKeepCustomers => 'Keep Existing Customers';

  @override
  String get stratImprove => 'Improve Your Business';

  @override
  String get stratExpand => 'Expand Your Business';

  @override
  String get earningsTitle => 'My Earnings';

  @override
  String get earningsSubtitle =>
      'Simple record of money coming in and going out.';

  @override
  String get moneyEarned => 'Money Earned';

  @override
  String get moneyEarnedDesc => 'Total money received from sales or services.';

  @override
  String get moneySpent => 'Money Spent';

  @override
  String get moneySpentDesc =>
      'Total money paid for materials, rent, or costs.';

  @override
  String get moneyRemaining => 'Money Remaining';

  @override
  String get moneyRemainingDesc =>
      'Cash surplus (Money Earned minus Money Spent).';

  @override
  String get cashSurplusNote =>
      'Note: Money Remaining is your recorded cash surplus, which may differ from accounting profit.';

  @override
  String get addIncomeBtn => 'Add Income';

  @override
  String get addExpenseBtn => 'Add Expense';

  @override
  String get editTransactionTitle => 'Edit Record';

  @override
  String get amountLabel => 'Amount (₹)';

  @override
  String get amountError => 'Please enter a valid amount greater than 0.';

  @override
  String get categoryLabel => 'Category';

  @override
  String get descriptionLabel => 'Description (optional)';

  @override
  String get dateLabel => 'Date';

  @override
  String get transactionHistoryTitle => 'Transaction History';

  @override
  String get monthlyBreakdownTitle => 'Monthly Summary';

  @override
  String get filterAll => 'All';

  @override
  String get filterIncome => 'Income';

  @override
  String get filterExpense => 'Expenses';

  @override
  String get earningsEmptyTitle => 'No money records yet';

  @override
  String get earningsEmptyBody =>
      'Tap Add Income or Add Expense to record your business money.';

  @override
  String get deleteTransactionTitle => 'Delete this record?';

  @override
  String get deleteTransactionBody =>
      'This will permanently remove the record and update your totals.';

  @override
  String get profileTitle => 'Business Profile';

  @override
  String get profileSubtitle => 'Shared across all sections of BConnect AI.';

  @override
  String get businessNameLabel => 'Business name (if you have one)';

  @override
  String get businessDescLabel => 'Short description of your business';

  @override
  String get businessTypeLabel => 'Business type';

  @override
  String get saveProfileSuccess => 'Business profile saved.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get interfaceModeLabel => 'App Experience Mode';

  @override
  String get accessibilitySection => 'Accessibility';

  @override
  String get textSizeLabel => 'Text Size';

  @override
  String get textSizeNormal => 'Normal';

  @override
  String get textSizeLarge => 'Large';

  @override
  String get textSizeExtraLarge => 'Extra Large';

  @override
  String get reduceMotionLabel => 'Reduce Animations';

  @override
  String get reduceMotionDesc => 'Minimise screen transitions and movement.';

  @override
  String get dataPrivacySection => 'Data & Privacy';

  @override
  String get localStorageNotice =>
      'Phase 1 stores your business data only in this browser or device. Browser local storage is not an encrypted database. Never enter Aadhaar, PAN, or bank details.';

  @override
  String get resetDataBtn => 'Reset All Local Data';

  @override
  String get resetDataConfirmTitle => 'Reset all local data?';

  @override
  String get resetDataConfirmBody =>
      'This will erase your profile, tasks, and earnings records on this device.';

  @override
  String get resetDataSuccess => 'All local data has been cleared.';

  @override
  String get aboutAppTitle => 'About BConnect AI';

  @override
  String get aboutAppDesc =>
      'Phase 1 Foundation — Inclusive GenAI-powered entrepreneurship ecosystem (offline-ready PWA).';

  @override
  String get helpTitle => 'Help & Accessibility';

  @override
  String get helpTerminologyTitle => 'Simple Business Words Guide';

  @override
  String get helpOfflineBadge => 'Offline Mode Active';

  @override
  String get offlineBannerText =>
      'You are offline. Locally saved data works normally; cloud AI requires internet (Phase 2).';
}
