import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/quiz_question.dart';
import '../data/quiz_data.dart';

enum QuizStatus { idle, playing, finished }

class QuizState {
  final List<QuizQuestion> questions;
  final int currentIndex;
  final List<int?> answers;
  final QuizStatus status;

  const QuizState({
    this.questions = const [],
    this.currentIndex = 0,
    this.answers = const [],
    this.status = QuizStatus.idle,
  });

  int get total => questions.length;
  int get correctCount =>
      answers.where((a) => a != null && questions[answers.indexOf(a)].correctIndex == a).length;
  bool get isLastQuestion => currentIndex >= questions.length - 1;
  QuizQuestion? get current =>
      questions.isEmpty ? null : questions[currentIndex];
  int? get currentAnswer =>
      answers.isEmpty ? null : answers[currentIndex];

  int get score {
    int c = 0;
    for (int i = 0; i < questions.length; i++) {
      if (i < answers.length && answers[i] == questions[i].correctIndex) c++;
    }
    return c;
  }

  QuizState copyWith({
    List<QuizQuestion>? questions,
    int? currentIndex,
    List<int?>? answers,
    QuizStatus? status,
  }) =>
      QuizState(
        questions: questions ?? this.questions,
        currentIndex: currentIndex ?? this.currentIndex,
        answers: answers ?? this.answers,
        status: status ?? this.status,
      );
}

class QuizNotifier extends StateNotifier<QuizState> {
  QuizNotifier() : super(const QuizState());

  void startQuiz(int count) {
    final shuffled = List<QuizQuestion>.from(quizData)..shuffle();
    final selected = shuffled.take(count).toList();
    state = QuizState(
      questions: selected,
      currentIndex: 0,
      answers: List.filled(selected.length, null),
      status: QuizStatus.playing,
    );
  }

  void answer(int index) {
    if (state.currentAnswer != null) return;
    final newAnswers = List<int?>.from(state.answers);
    newAnswers[state.currentIndex] = index;
    state = state.copyWith(answers: newAnswers);
  }

  void next() {
    if (state.isLastQuestion) {
      state = state.copyWith(status: QuizStatus.finished);
    } else {
      state = state.copyWith(currentIndex: state.currentIndex + 1);
    }
  }

  void reset() {
    state = const QuizState();
  }
}

final quizProvider =
    StateNotifierProvider<QuizNotifier, QuizState>((_) => QuizNotifier());
