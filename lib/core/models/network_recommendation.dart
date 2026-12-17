/// Categories for business network discovery.
enum NetworkCategory {
  suppliers,
  mentors,
  investors,
  manufacturers,
  distributors,
  businessCommunities,
  governmentSupport,
  incubators,
  professionalServices,
  businessEvents,
}

/// Verification status for network entries.
enum VerificationStatus { demoSample, communitySubmitted, verifiedPartner }

/// Reusable network recommendation card model.
class NetworkRecommendation {
  const NetworkRecommendation({
    required this.id,
    required this.organisationName,
    required this.category,
    required this.location,
    required this.description,
    required this.reasonForRecommendation,
    required this.contactInfo,
    required this.websiteOrSource,
    required this.verificationStatus,
    this.isSaved = false,
    this.isDemonstration = true,
  });

  final String id;
  final String organisationName;
  final NetworkCategory category;
  final String location;
  final String description;
  final String reasonForRecommendation;
  final String contactInfo;
  final String websiteOrSource;
  final VerificationStatus verificationStatus;
  final bool isSaved;
  final bool isDemonstration;

  NetworkRecommendation copyWith({bool? isSaved}) {
    return NetworkRecommendation(
      id: id,
      organisationName: organisationName,
      category: category,
      location: location,
      description: description,
      reasonForRecommendation: reasonForRecommendation,
      contactInfo: contactInfo,
      websiteOrSource: websiteOrSource,
      verificationStatus: verificationStatus,
      isSaved: isSaved ?? this.isSaved,
      isDemonstration: isDemonstration,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'organisationName': organisationName,
    'category': category.name,
    'location': location,
    'description': description,
    'reasonForRecommendation': reasonForRecommendation,
    'contactInfo': contactInfo,
    'websiteOrSource': websiteOrSource,
    'verificationStatus': verificationStatus.name,
    'isSaved': isSaved,
    'isDemonstration': isDemonstration,
  };

  factory NetworkRecommendation.fromJson(Map<String, dynamic> json) {
    return NetworkRecommendation(
      id: json['id'] as String,
      organisationName: json['organisationName'] as String? ?? '',
      category: NetworkCategory.values.firstWhere(
        (c) => c.name == json['category'],
        orElse: () => NetworkCategory.businessCommunities,
      ),
      location: json['location'] as String? ?? '',
      description: json['description'] as String? ?? '',
      reasonForRecommendation: json['reasonForRecommendation'] as String? ?? '',
      contactInfo: json['contactInfo'] as String? ?? '',
      websiteOrSource: json['websiteOrSource'] as String? ?? '',
      verificationStatus: VerificationStatus.values.firstWhere(
        (v) => v.name == json['verificationStatus'],
        orElse: () => VerificationStatus.demoSample,
      ),
      isSaved: json['isSaved'] as bool? ?? false,
      isDemonstration: json['isDemonstration'] as bool? ?? true,
    );
  }
}
