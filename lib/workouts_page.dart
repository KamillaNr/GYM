import 'package:flutter/material.dart';

class WorkoutsPage extends StatelessWidget {
  final int totalWorkouts;
  final String averageDuration;
  final String workoutDate;
  
  const WorkoutsPage({
    super.key,
    required this.totalWorkouts,
    required this.averageDuration,
    required this.workoutDate,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Center(
          child: Text(
            'Перечень тренировок',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.purple,
            ),
          ),
        ),
        
        const SizedBox(height: 20),
        
        Expanded(
          child: ListView(
            children: [
              _buildWorkoutCard(
                'Кардиотренировки',
                'Повышение выносливости, укрепление сердечно-сосудистой системы, снижение веса',
              ),
              _buildWorkoutCard(
                'Силовые тренировки',
                'Развитие силы мышц, увеличение мышечной массы, улучшение фигуры',
              ),
              _buildWorkoutCard(
                'Интервальные тренировки',
                'Чередование интенсивных нагрузок и отдыха, быстрое жиросжигание',
              ),
              _buildWorkoutCard(
                'Гибкость и растяжка',
                'Улучшение гибкости тела, профилактика травм, расслабление мышц',
              ),
              _buildWorkoutCard(
                'Йога',
                'Гармония духа и тела, улучшение подвижности суставов, снятие стресса',
              ),
              _buildWorkoutCard(
                'Ходьба и бег',
                'Доступный способ поддерживать физическую активность, оздоровление организма',
              ),
              _buildWorkoutCard(
                'Фитнес-класс',
                'Групповые занятия под руководством тренера, мотивация и поддержка',
              ),
              _buildWorkoutCard(
                'Боевые искусства',
                'Развитие координации, самодисциплины и навыков самообороны',
              ),
              _buildWorkoutCard(
                'Плавание',
                'Укрепление всех групп мышц без нагрузки на суставы, улучшение дыхания',
              ),
              _buildWorkoutCard(
                'Игровые виды спорта',
                'Развитие командного духа, координации и стратегического мышления',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildWorkoutCard(String title, String description) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(25),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.purple,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
              height: 1.4,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}