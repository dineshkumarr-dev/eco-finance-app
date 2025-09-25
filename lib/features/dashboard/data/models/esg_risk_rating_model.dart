import '../../../../shared/core_imports.dart';

@immutable
class EsgRiskRatingModel {
  final double environmentScore;
  final String esgPerformance;
  final double governanceScore;
  final double socialScore;
  final double totalEsg;

  const EsgRiskRatingModel({
    required this.environmentScore,
    required this.esgPerformance,
    required this.governanceScore,
    required this.socialScore,
    required this.totalEsg,
  });

  factory EsgRiskRatingModel.fromJson(Map<String, dynamic> json) {
    return EsgRiskRatingModel(
      environmentScore: (json['environmentScore'] as num).toDouble(),
      esgPerformance: json['esgPerformance'] as String,
      governanceScore: (json['governanceScore'] as num).toDouble(),
      socialScore: (json['socialScore'] as num).toDouble(),
      totalEsg: (json['totalEsg'] as num).toDouble(),
    );
  }
}