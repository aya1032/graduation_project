class AnswerOption {
  const AnswerOption({required this.label, required this.value});
  final String label;
  final int value;
}

class QuestionModel {
  const QuestionModel({
    required this.id,
    required this.text,
    required this.options,
  });

  final String id;
  final String text;
  final List<AnswerOption> options;

  // الشكل المتوقع من الباك: { id, text, options:[{label,value}] }
  factory QuestionModel.fromJson(Map<String, dynamic> json) => QuestionModel(
        id: json['id'].toString(),
        text: json['text'] as String,
        options: (json['options'] as List)
            .map((o) => AnswerOption(
                  label: o['label'] as String,
                  value: (o['value'] as num).toInt(),
                ))
            .toList(),
      );
}