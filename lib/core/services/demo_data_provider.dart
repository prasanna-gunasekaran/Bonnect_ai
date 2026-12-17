import '../models/business_stage.dart';
import '../models/business_strategy.dart';
import '../models/network_recommendation.dart';

/// Provides static Phase 1 educational content and explicitly labelled
/// demonstration records. Kept strictly separate from user business data.
abstract final class DemoDataProvider {
  static List<BusinessStage> buildStages(
    Map<int, StageStatus> statuses,
    Map<int, String> notes,
  ) {
    return List.generate(10, (index) {
      final num = index + 1;
      return BusinessStage(
        stageNumber: num,
        id: 'stage_$num',
        titleKey: 'stage${num}Title',
        summaryKey: 'stage${num}Summary',
        guidanceKey: 'stage${num}Guidance',
        checklistKeys: ['step1', 'step2', 'step3'],
        status: statuses[num] ?? StageStatus.notStarted,
        notes: notes[num] ?? '',
      );
    });
  }

  /// Explicitly labelled demonstration network records (no real/invented contacts).
  static const List<NetworkRecommendation> demoNetworkRecords = [
    NetworkRecommendation(
      id: 'demo_net_1',
      organisationName: 'Sample Local Packaging & Supply Co-op',
      category: NetworkCategory.suppliers,
      location: 'Chennai (Sample Region)',
      description:
          'Demonstration example of a small-quantity packaging and raw material supplier.',
      reasonForRecommendation:
          'Example match for early-stage businesses needing low minimum order quantities.',
      contactInfo: 'Available in Phase 2 live directory',
      websiteOrSource: 'Phase 1 Demonstration Record',
      verificationStatus: VerificationStatus.demoSample,
      isDemonstration: true,
    ),
    NetworkRecommendation(
      id: 'demo_net_2',
      organisationName: 'Sample Women & Rural Entrepreneurship Mentor Circle',
      category: NetworkCategory.mentors,
      location: 'Madurai (Sample Region)',
      description:
          'Demonstration example of experienced local business owners offering peer guidance.',
      reasonForRecommendation:
          'Example match for first-time founders seeking step-by-step advice.',
      contactInfo: 'Available in Phase 2 live directory',
      websiteOrSource: 'Phase 1 Demonstration Record',
      verificationStatus: VerificationStatus.demoSample,
      isDemonstration: true,
    ),
    NetworkRecommendation(
      id: 'demo_net_3',
      organisationName: 'Sample District MSME & Registration Helpdesk',
      category: NetworkCategory.governmentSupport,
      location: 'Coimbatore (Sample Region)',
      description:
          'Demonstration example of public guidance on Udyam registration and local permits.',
      reasonForRecommendation:
          'Example match for understanding basic government rules and registrations.',
      contactInfo: 'Available in Phase 2 live directory',
      websiteOrSource: 'Phase 1 Demonstration Record',
      verificationStatus: VerificationStatus.demoSample,
      isDemonstration: true,
    ),
    NetworkRecommendation(
      id: 'demo_net_4',
      organisationName: 'Sample Community Micro-Business Network',
      category: NetworkCategory.businessCommunities,
      location: 'Trichy (Sample Region)',
      description:
          'Demonstration example of a local self-help and small-vendor peer group.',
      reasonForRecommendation:
          'Example match for sharing customers, bulk buying, and local trust.',
      contactInfo: 'Available in Phase 2 live directory',
      websiteOrSource: 'Phase 1 Demonstration Record',
      verificationStatus: VerificationStatus.demoSample,
      isDemonstration: true,
    ),
    NetworkRecommendation(
      id: 'demo_net_5',
      organisationName: 'Sample Regional Food & Craft Incubator',
      category: NetworkCategory.incubators,
      location: 'Salem (Sample Region)',
      description:
          'Demonstration example of shared workspace, training, and product testing support.',
      reasonForRecommendation:
          'Example match for turning a home idea into a market-ready product.',
      contactInfo: 'Available in Phase 2 live directory',
      websiteOrSource: 'Phase 1 Demonstration Record',
      verificationStatus: VerificationStatus.demoSample,
      isDemonstration: true,
    ),
  ];

  /// Educational sample strategies across all 6 categories.
  static const List<BusinessStrategy> sampleStrategies = [
    BusinessStrategy(
      id: 'strat_1',
      titleEn: 'Test Your Product with 5 Neighbours First',
      titleTa: 'முதலில் 5 அண்டை வீட்டாரிடம் சோதித்துப் பாருங்கள்',
      summaryEn:
          'Before spending a lot of money, share small samples and ask honest questions about taste, quality, and price.',
      summaryTa:
          'அதிக பணம் செலவழிக்கும் முன், சிறிய மாதிரிகளைக் கொடுத்து தரம் மற்றும் விலை பற்றி கருத்துக் கேளுங்கள்.',
      category: StrategyCategory.beforeLaunch,
      topic: StrategyTopic.productImprovement,
      estimatedBudgetInr: 500,
      stepsEn: [
        'Make 5 small sample packs of your product.',
        'Ask 5 people you trust to try them and share what they liked or disliked.',
        'Adjust your product or price before buying bulk materials.',
      ],
      stepsTa: [
        'உங்கள் பொருளின் 5 சிறிய மாதிரிகளைத் தயாரிக்கவும்.',
        'நம்பிக்கையான 5 பேரிடம் கொடுத்து கருத்துக் கேளுங்கள்.',
        'மொத்தமாகப் பொருள் வாங்கும் முன் தேவையான மாற்றங்களைச் செய்யுங்கள்.',
      ],
    ),
    BusinessStrategy(
      id: 'strat_2',
      titleEn: 'Simple & Fair Pricing Formula',
      titleTa: 'எளிய மற்றும் நியாயமான விலை நிர்ணயம்',
      summaryEn:
          'Cover all material costs, your time, and a small margin so you never sell at a hidden loss.',
      summaryTa:
          'பொருட்களின் செலவு, உங்கள் உழைப்பு மற்றும் சிறிய லாபம் சேர்த்து விலை வையுங்கள்.',
      category: StrategyCategory.beforeLaunch,
      topic: StrategyTopic.pricing,
      stepsEn: [
        'Write down the cost of materials for 1 item.',
        'Add transport, packaging, and electricity share.',
        'Add a fair margin for your time and check local shop prices.',
      ],
      stepsTa: [
        '1 பொருளுக்கான மூலப்பொருள் செலவை எழுதுங்கள்.',
        'போக்குவரத்து, பேக்கிங் செலவுகளைச் சேர்க்கவும்.',
        'உங்கள் உழைப்புக்கான லாபத்தைச் சேர்த்து உள்ளூர் விலையுடன் ஒப்பிடுங்கள்.',
      ],
    ),
    BusinessStrategy(
      id: 'strat_3',
      titleEn: 'Clear Name & Simple Signboard at Your Shop',
      titleTa: 'தெளிவான பெயர் மற்றும் எளிய பெயர்ப்பலகை',
      summaryEn:
          'Help people walking by immediately understand what you sell and when you are open.',
      summaryTa:
          'கடையின் வழியே செல்பவர்கள் நீங்கள் என்ன விற்கிறீர்கள் என்பதை எளிதாகப் புரிந்துகொள்ள உதவும்.',
      category: StrategyCategory.launchBusiness,
      topic: StrategyTopic.branding,
      estimatedBudgetInr: 1000,
      stepsEn: [
        'Pick a short, easy-to-remember business name.',
        'Write what you sell clearly in Tamil and English.',
        'Display your opening hours and phone number visibly.',
      ],
      stepsTa: [
        'எளிதாக நினைவில் நிற்கும் சிறிய பெயரைத் தேர்ந்தெடுக்கவும்.',
        'நீங்கள் விற்பனை செய்வதை தமிழ் மற்றும் ஆங்கிலத்தில் தெளிவாக எழுதுங்கள்.',
        'கடை திறந்திருக்கும் நேரத்தையும் தொலைபேசி எண்ணையும் போடுங்கள்.',
      ],
    ),
    BusinessStrategy(
      id: 'strat_4',
      titleEn: 'WhatsApp Status & Local Neighbourhood Groups',
      titleTa: 'வாட்ஸ்அப் ஸ்டேட்டஸ் மற்றும் உள்ளூர் குழுக்கள்',
      summaryEn:
          'Share clear photos of fresh stock, daily specials, or completed orders with local contacts.',
      summaryTa:
          'புதிய பொருட்கள் மற்றும் தினசரி சிறப்புகளின் புகைப்படங்களை உள்ளூர் தொடர்புகளுடன் பகிருங்கள்.',
      category: StrategyCategory.findNewCustomers,
      topic: StrategyTopic.socialMediaMarketing,
      estimatedBudgetInr: 0,
      stepsEn: [
        'Take 2 bright, clean photos of your product in daylight.',
        'Post on WhatsApp Status with price and how to order.',
        'Share politely in local community groups once or twice a week.',
      ],
      stepsTa: [
        'பகல் வெளிச்சத்தில் உங்கள் பொருளின் 2 தெளிவான புகைப்படங்களை எடுங்கள்.',
        'விலை மற்றும் ஆர்டர் செய்யும் முறையுடன் வாட்ஸ்அப் ஸ்டேட்டஸில் போடுங்கள்.',
        'வாரத்திற்கு 1-2 முறை உள்ளூர் குழுக்களில் பகிருங்கள்.',
      ],
    ),
    BusinessStrategy(
      id: 'strat_5',
      titleEn: 'Festival & Weekend Special Combos',
      titleTa: 'திருவிழா மற்றும் வார இறுதி சிறப்புத் தொகுப்புகள்',
      summaryEn:
          'Bundle 2 or 3 popular items together during festivals so families buy more at once.',
      summaryTa:
          'பண்டிகை காலங்களில் 2 அல்லது 3 பொருட்களைச் சேர்த்து சிறப்பு விலையில் வழங்குங்கள்.',
      category: StrategyCategory.findNewCustomers,
      topic: StrategyTopic.festivalCampaigns,
      estimatedBudgetInr: 500,
      stepsEn: [
        'Choose 2 items that go well together.',
        'Offer a small combo saving or neat gift wrap.',
        'Tell regular customers 5 days before the festival.',
      ],
      stepsTa: [
        'ஒன்றாகப் பயன்படும் 2 பொருட்களைத் தேர்ந்தெடுக்கவும்.',
        'சிறிய தள்ளுபடி அல்லது அழகான பேக்கிங் வழங்குங்கள்.',
        'பண்டிகைக்கு 5 நாட்களுக்கு முன்பே வாடிக்கையாளர்களிடம் சொல்லுங்கள்.',
      ],
    ),
    BusinessStrategy(
      id: 'strat_6',
      titleEn: 'Simple Thank-You & Repeat Customer Care',
      titleTa: 'நன்றி கூறுவதும் வாடிக்கையாளர்களைத் தக்கவைப்பதும்',
      summaryEn:
          'A friendly greeting, consistent quality, and remembering regular buyers builds lasting trust.',
      summaryTa:
          'அன்பான பேச்சு, நிலையான தரம் மற்றும் வழக்கமான வாடிக்கையாளர்களை நினைவில் கொள்வது நம்பிக்கையை வளர்க்கும்.',
      category: StrategyCategory.keepExistingCustomers,
      topic: StrategyTopic.customerEngagement,
      estimatedBudgetInr: 0,
      stepsEn: [
        'Greet every buyer warmly and thank them.',
        'Ask if the previous item worked well for them.',
        'Keep quality the same every single time.',
      ],
      stepsTa: [
        'ஒவ்வொரு வாடிக்கையாளரையும் அன்புடன் வரவேற்று நன்றி சொல்லுங்கள்.',
        'முன்பு வாங்கிய பொருள் எப்படி இருந்தது என்று கேளுங்கள்.',
        'ஒவ்வொரு முறையும் ஒரே தரத்தைப் பராமரியுங்கள்.',
      ],
    ),
    BusinessStrategy(
      id: 'strat_7',
      titleEn: 'Track Top-Selling Items Weekly',
      titleTa: 'அதிகம் விற்கும் பொருட்களை வாரந்தோறும் கவனியுங்கள்',
      summaryEn:
          'Notice which items sell fastest and which sit unsold so you invest money where it works best.',
      summaryTa:
          'எந்தப் பொருட்கள் வேகமாக விற்கின்றன என்பதைக் கவனித்து அதில் அதிக கவனம் செலுத்துங்கள்.',
      category: StrategyCategory.improveBusiness,
      topic: StrategyTopic.localPromotions,
      estimatedBudgetInr: 0,
      stepsEn: [
        'Check your My Earnings notes every Sunday.',
        'List your top 3 fastest-selling products.',
        'Reduce money spent on slow-moving items.',
      ],
      stepsTa: [
        'ஒவ்வொரு ஞாயிறும் உங்கள் வருமானக் கணக்கைப் பாருங்கள்.',
        'அதிகம் விற்பனையாகும் முதல் 3 பொருட்களைக் குறிக்கவும்.',
        'மெதுவாக விற்கும் பொருட்களில் செலவைக் குறையுங்கள்.',
      ],
    ),
    BusinessStrategy(
      id: 'strat_8',
      titleEn: 'Supply Nearby Shops or Events',
      titleTa: 'அருகிலுள்ள கடைகள் அல்லது நிகழ்வுகளுக்கு வழங்குங்கள்',
      summaryEn:
          'Once your product is steady, partner with 2–3 nearby shops or local events for bulk orders.',
      summaryTa:
          'உங்கள் தொழில் நிலையானவுடன், அருகிலுள்ள 2-3 கடைகளுக்கு மொத்தமாக வழங்க முயற்சி செய்யுங்கள்.',
      category: StrategyCategory.expandBusiness,
      topic: StrategyTopic.businessExpansion,
      estimatedBudgetInr: 2000,
      stepsEn: [
        'Prepare a neat 1-page price list for shopkeepers.',
        'Visit 3 nearby shops during quiet afternoon hours.',
        'Offer a small trial batch first to build confidence.',
      ],
      stepsTa: [
        'கடைக்காரர்களுக்காக எளிய விலைப்பட்டியல் தயாரிக்கவும்.',
        'மதிய நேரத்தில் அருகிலுள்ள 3 கடைகளை நேரில் சந்தியுங்கள்.',
        'நம்பிக்கையை வளர்க்க முதலில் சிறிய அளவில் கொடுத்துப் பாருங்கள்.',
      ],
    ),
  ];
}
