class CallingListModel {
  final String id;
  final String name;
  final int totalCalls;
  final int pendingCalls;
  final int doneCalls;
  final int scheduledCalls;

  const CallingListModel({
    required this.id,
    required this.name,
    this.totalCalls = 50,
    this.pendingCalls = 28,
    this.doneCalls = 22,
    this.scheduledCalls = 9,
  });

  factory CallingListModel.fromJson(Map<String, dynamic> json) {
    return CallingListModel(
      id: json['_id']?.toString() ?? json['id']?.toString() ?? '68626fb697757cb741f449b9',
      name: json['name']?.toString() ?? json['listName']?.toString() ?? 'Test List',
      totalCalls: json['totalCalls'] as int? ?? json['count'] as int? ?? 50,
      pendingCalls: json['pendingCalls'] as int? ?? json['pending'] as int? ?? 28,
      doneCalls: json['doneCalls'] as int? ?? json['done'] as int? ?? 22,
      scheduledCalls: json['scheduledCalls'] as int? ?? json['scheduled'] as int? ?? 9,
    );
  }
}
