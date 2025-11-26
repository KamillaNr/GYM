import 'package:flutter/material.dart';

class NotificationsPage extends StatelessWidget {
  final int totalWorkouts;
  final String averageDuration;
  final String workoutDate;
  
  const NotificationsPage({
    super.key,
    required this.totalWorkouts,
    required this.averageDuration,
    required this.workoutDate,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Уведомления',
          style: TextStyle(
            color: Colors.purple,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/1.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: ListView(
                    children: [
                      _buildMotivationCard(
                        'Внимание!',
                        'Обнаружена возможность стать лучше. Активируйте ее с помощью утренней тренировки',
                      ),
                      _buildMotivationCard(
                        'Не откладывай на завтра!',
                        'То, что можно сделать сегодня. Каждая тренировка - это шаг к лучшей версии себя',
                      ),
                      _buildMotivationCard(
                        'Помни о цели!',
                        'Мечты не работают, пока не работаешь ты. Сегодняшние усилия - завтрашние результаты',
                      ),
                      _buildMotivationCard(
                        'Ты можешь больше!',
                        'Пределы существуют только в голове. Преодолей себя и достигни новых высот',
                      ),
                      _buildMotivationCard(
                        'Баланс и гармония',
                        'Забота о теле - это проявление любви к себе. Слушай свое тело и дари ему движение',
                      ),
                      _buildMotivationCard(
                        'Маленькие шаги',
                        'Каждая минута тренировки имеет значение. Небольшие, но регулярные усилия творят чудеса',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMotivationCard(String title, String message) {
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
            message,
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