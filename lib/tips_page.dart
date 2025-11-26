import 'package:flutter/material.dart';

class TipsPage extends StatelessWidget {
  final int totalWorkouts;
  final String averageDuration;
  final String workoutDate;
  
  const TipsPage({
    super.key,
    required this.totalWorkouts,
    required this.averageDuration,
    required this.workoutDate,
  });

  void _showWorkoutTipDetail(BuildContext context, String workout, String description, List<String> benefits, IconData icon, Color color) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Заголовок
                Center(
                  child: Text(
                    workout,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ),
                
                const SizedBox(height: 16),
                
                // Иконка тренировки
                Center(
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      icon,
                      size: 40,
                      color: color,
                    ),
                  ),
                ),
                
                const SizedBox(height: 20),
                
                // Описание
                const Text(
                  'Почему стоит совмещать:',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                    height: 1.4,
                  ),
                ),
                
                const SizedBox(height: 16),
                
                // Преимущества
                const Text(
                  'Преимущества:',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                ...benefits.map((benefit) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.check_circle,
                        color: Colors.green,
                        size: 18,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          benefit,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.black87,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                )),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text(
                'Закрыть',
                style: TextStyle(color: Colors.purple),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Заголовок (без статистики)
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.95),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.purple.withAlpha(80),
                blurRadius: 15,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const Column(
            children: [
              Text(
                'Умные подсказки',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.purple,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Идеальные дополнения для каждой тренировки',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black87,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        
        const SizedBox(height: 25),
        
        // Список подсказок
        Expanded(
          child: ListView(
            children: [
              _buildWorkoutTip(
                context,
                '1',
                'Кардиотренировка',
                'Добавить:',
                '+ Силовые тренировки\n+ Растяжка / Йога',
                'после кардио полезно укреплять мышцы и растягивать тело, чтобы избежать перенапряжения',
                Colors.red[400]!,
                Icons.directions_run,
              ),
              _buildWorkoutTip(
                context,
                '2',
                'Силовая тренировка',
                'Добавить:',
                '+ Кардио\n+ Йога / Гибкость',
                'кардио ускоряет восстановление и улучшает выносливость, растяжка снижает мышечное напряжение',
                Colors.blue[600]!,
                Icons.fitness_center,
              ),
              _buildWorkoutTip(
                context,
                '3',
                'Интервальная тренировка',
                'Добавить:',
                '+ Йога / Гибкость\n+ Плавание',
                'после интенсивных нагрузок полезно расслабить тело и улучшить дыхание',
                Colors.orange[600]!,
                Icons.speed,
              ),
              _buildWorkoutTip(
                context,
                '4',
                'Гибкость и растяжка',
                'Добавить:',
                '+ Легкие силовые\n+ Кардио / Ходьба',
                'для баланса стоит добавить динамику и укрепление мышц',
                Colors.green[500]!,
                Icons.self_improvement,
              ),
              _buildWorkoutTip(
                context,
                '5',
                'Фитнес-класс',
                'Добавить:',
                '+ Индивидуальные силовые\n+ Кардио',
                'для комплексного развития и персонализации нагрузки',
                Colors.purple[500]!,
                Icons.group,
              ),
              _buildWorkoutTip(
                context,
                '6',
                'Йога',
                'Добавить:',
                '+ Кардиотренировки\n+ Силовые упражнения',
                'для развития выносливости и укрепления мышечного корсета',
                Colors.teal[500]!,
                Icons.self_improvement,
              ),
              _buildWorkoutTip(
                context,
                '7',
                'Боевые искусства',
                'Добавить:',
                '+ Силовые тренировки\n+ Растяжка',
                'сила для ударов, растяжка для гибкости и предотвращения травм',
                Colors.deepOrange[500]!,
                Icons.sports_martial_arts,
              ),
              _buildWorkoutTip(
                context,
                '8',
                'Плавание',
                'Добавить:',
                '+ Бег\n+ Йoga',
                'для развития выносливости и улучшения дыхания с гибкостью',
                Colors.cyan[600]!,
                Icons.pool,
              ),
              _buildWorkoutTip(
                context,
                '9',
                'Ходьба и бег',
                'Добавить:',
                '+ Силовые упражнения\n+ Растяжка',
                'для укрепления мышц и предотвращения травм',
                Colors.lightBlue[500]!,
                Icons.directions_walk,
              ),
              _buildWorkoutTip(
                context,
                '10',
                'Игровые виды спорта',
                'Добавить:',
                '+ Интервальные тренировки\n+ Йога',
                'для развития скорости, выносливости и координации',
                Colors.indigo[500]!,
                Icons.sports_soccer,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildWorkoutTip(BuildContext context, String number, String workout, String addText, String recommendations, String description, Color color, IconData icon) {
    return GestureDetector(
      onTap: () {
        // Детальная информация для каждой тренировки
        Map<String, dynamic> workoutDetails = _getWorkoutDetails(workout);
        _showWorkoutTipDetail(
          context, 
          workout, 
          workoutDetails['description']!, 
          workoutDetails['benefits']!,
          icon,
          color
        );
      },
      child: Container(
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
          border: Border.all(
            color: color.withOpacity(0.3),
            width: 2,
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Разноцветный номер в кружке
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
                border: Border.all(
                  color: color,
                  width: 2,
                ),
              ),
              child: Center(
                child: Text(
                  number,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ),
            ),
            
            const SizedBox(width: 16),
            
            // Содержимое
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Название тренировки
                  Text(
                    workout,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                  
                  const SizedBox(height: 8),
                  
                  // "Добавить:"
                  Text(
                    addText,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  
                  const SizedBox(height: 4),
                  
                  // Рекомендации
                  Text(
                    recommendations,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.purple,
                      fontWeight: FontWeight.w500,
                      height: 1.4,
                    ),
                  ),
                  
                  const SizedBox(height: 8),
                  
                  // Описание
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.black54,
                      height: 1.4,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),

            // Иконка тренировки
            Icon(
              icon,
              color: color,
              size: 24,
            ),
          ],
        ),
      ),
    );
  }

  Map<String, dynamic> _getWorkoutDetails(String workout) {
    switch (workout) {
      case 'Кардиотренировка':
        return {
          'description': 'Кардиотренировки отлично развивают сердечно-сосудистую систему и выносливость, но для гармоничного развития тела их стоит дополнять другими видами активности.',
          'benefits': [
            'Силовые тренировки помогают укрепить мышцы и предотвратить их потерю',
            'Растяжка улучшает гибкость и снижает риск травм',
            'Комбинация кардио и силовых ускоряет метаболизм',
            'Йога помогает восстановить дыхание и расслабить мышцы после интенсивного кардио'
          ]
        };
      
      case 'Силовая тренировка':
        return {
          'description': 'Силовые тренировки развивают мышечную массу и силу, но для баланса и предотвращения закрепощения мышц важно добавлять кардио и растяжку.',
          'benefits': [
            'Кардио улучшает работу сердечно-сосудистой системы',
            'Растяжка увеличивает подвижность суставов',
            'Комбинация способствует более равномерному развитию тела',
            'Снижает риск мышечного дисбаланса'
          ]
        };

      case 'Интервальная тренировка':
        return {
          'description': 'Интервальные тренировки интенсивно нагружают организм, поэтому важно дополнять их восстановительными практиками.',
          'benefits': [
            'Йога помогает снять мышечное напряжение',
            'Плавание мягко развивает выносливость',
            'Растяжка ускоряет восстановление',
            'Баланс интенсивности и расслабления повышает эффективность'
          ]
        };

      case 'Гибкость и растяжка':
        return {
          'description': 'Растяжка развивает гибкость, но для полноценного развития нуждается в силовом компоненте.',
          'benefits': [
            'Силовые упражнения укрепляют мышцы',
            'Кардио улучшает общую выносливость',
            'Комбинация предотвращает гипермобильность суставов',
            'Повышает функциональность движений'
          ]
        };

      case 'Фитнес-класс':
        return {
          'description': 'Групповые занятия дают мотивацию, но индивидуальный подход помогает проработать слабые места.',
          'benefits': [
            'Индивидуальные тренировки корректируют технику',
            'Кардио дополняет групповые занятия',
            'Персонализированный подход ускоряет прогресс',
            'Баланс между групповой и индивидуальной работой'
          ]
        };

      case 'Йога':
        return {
          'description': 'Йога развивает гибкость и осознанность, но для комплексного развития нужны динамические нагрузки.',
          'benefits': [
            'Кардио улучшает работу сердечно-сосудистой системы',
            'Силовые упражнения укрепляют мышечный корсет',
            'Комбинация повышает выносливость',
            'Динамика и статика дополняют друг друга'
          ]
        };

      case 'Боевые искусства':
        return {
          'description': 'Боевые искусства требуют сочетания силы, скорости и гибкости для максимальной эффективности.',
          'benefits': [
            'Силовые тренировки увеличивают мощность ударов',
            'Растяжка улучшает гибкость и маневренность',
            'Комплексное развитие всех физических качеств',
            'Снижает риск травм при резких движениях'
          ]
        };

      case 'Плавание':
        return {
          'description': 'Плавание развивает дыхательную систему и выносливость, но для гармоничного развития нужны нагрузки на суше.',
          'benefits': [
            'Бег укрепляет костную ткань',
            'Йога улучшает осанку и гибкость',
            'Комбинация водных и наземных тренировок',
            'Развивает разные группы мышц'
          ]
        };

      case 'Ходьба и бег':
        return {
          'description': 'Бег и ходьба отлично для кардио, но для предотвращения травм нужны дополнительные упражнения.',
          'benefits': [
            'Силовые упражнения укрепляют мышцы ног и корпуса',
            'Растяжка предотвращает мышечный дисбаланс',
            'Улучшает технику бега',
            'Снижает риск травм коленей и спины'
          ]
        };

      case 'Игровые виды спорта':
        return {
          'description': 'Игровые виды спорта развивают координацию, но для повышения эффективности нужны специализированные тренировки.',
          'benefits': [
            'Интервальные тренировки улучшают скоростную выносливость',
            'Йога развивает баланс и концентрацию',
            'Повышает общую athletic performance',
            'Улучшает реакцию и координацию движений'
          ]
        };
      
      default:
        return {
          'description': 'Эта тренировка отлично сочетается с предложенными вариантами для комплексного развития физической формы.',
          'benefits': [
            'Улучшает общую физическую подготовку',
            'Снижает риск травм',
            'Повышает эффективность тренировок',
            'Способствует гармоничному развитию тела'
          ]
        };
    }
  }
}