import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'login_page.dart';
import 'workouts_page.dart';
import 'tips_page.dart';
import 'profile_page.dart';
import 'notifications_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;
  List<Map<String, dynamic>> workouts = [];
  Map<String, dynamic> userProfile = {};

  final SupabaseClient _supabase = Supabase.instance.client;

  final List<String> availableWorkouts = [
    'Кардиотренировка',
    'Силовая тренировка',
    'Интервальная тренировка',
    'Гибкость и растяжка',
    'Фитнес-класс',
    'Йога',
    'Боевые искусства',
    'Плавание',
    'Ходьба и бег',
    'Игровые виды спорта'
  ];

  @override
  void initState() {
    super.initState();
    _loadUserData();
    _loadWorkouts();
  }

  // Загрузка данных пользователя
  Future<void> _loadUserData() async {
    try {
      final user = _supabase.auth.currentUser;
      if (user != null) {
        final response = await _supabase
            .from('Sport_pril')
            .select()
            .eq('user_id', user.id)
            .single();

        print('Данные пользователя из Sport_pril: $response');
        
        setState(() {
          userProfile = response;
        });
      }
    } catch (e) {
      print('Ошибка загрузки данных пользователя: $e');
    }
  }

  // Загрузка тренировок пользователя из Supabase
  Future<void> _loadWorkouts() async {
    try {
      final user = _supabase.auth.currentUser;
      if (user != null) {
        final response = await _supabase
            .from('user_workouts')
            .select()
            .eq('user_id', user.id)
            .order('created_at', ascending: false);

        setState(() {
          workouts = List<Map<String, dynamic>>.from(response);
        });
      }
    } catch (e) {
      print('Ошибка загрузки тренировок: $e');
    }
  }

  // Сохранение тренировки в Supabase
  Future<void> _saveWorkout(String workoutName, String duration) async {
    try {
      final user = _supabase.auth.currentUser;
      if (user != null) {
        final workoutDate = _getCurrentDate();
        
        await _supabase
            .from('user_workouts')
            .insert({
              'user_id': user.id,
              'workout_name': workoutName,
              'duration': duration,
              'workout_date': workoutDate,
            });

        // Перезагружаем тренировки
        await _loadWorkouts();
      }
    } catch (e) {
      print('Ошибка сохранения тренировки: $e');
    }
  }

  // Удаление тренировки из Supabase
  Future<void> _deleteWorkout(String workoutId) async {
    try {
      await _supabase
          .from('user_workouts')
          .delete()
          .eq('id', workoutId);

      // Перезагружаем тренировки
      await _loadWorkouts();
    } catch (e) {
      print('Ошибка удаления тренировки: $e');
    }
  }

  // Метод для получения даты
  String _getCurrentDate() {
    DateTime now = DateTime.now();
    List<String> months = [
      'января', 'февраля', 'марта', 'апреля', 'мая', 'июня',
      'июля', 'августа', 'сентября', 'октября', 'ноября', 'декабря'
    ];
    return '${now.day} ${months[now.month - 1]} ${now.year}';
  }

  // Получение тренировок на сегодня
  List<Map<String, dynamic>> get _todayWorkouts {
    final today = _getCurrentDate();
    return workouts.where((workout) => workout['workout_date'] == today).toList();
  }

  // Метод для расчета средней продолжительности
  String getAverageDuration() {
    if (workouts.isEmpty) return '0 минут';
    
    int totalMinutes = 0;
    for (var workout in workouts) {
      String duration = workout['duration']!;
      if (duration.contains('час')) {
        int hours = int.tryParse(duration.split(' ')[0]) ?? 0;
        totalMinutes += hours * 60;
      } else if (duration.contains('мин')) {
        int minutes = int.tryParse(duration.split(' ')[0]) ?? 0;
        totalMinutes += minutes;
      }
    }
    
    int average = totalMinutes ~/ workouts.length;
    return '$average минут';
  }

  // Получение уникальных дат тренировок
  List<String> getUniqueWorkoutDates() {
    Set<String> dates = {};
    for (var workout in workouts) {
      dates.add(workout['workout_date']);
    }
    return dates.toList()..sort((a, b) => b.compareTo(a)); // Сортировка по убыванию
  }

  // Получение тренировок по дате
  List<Map<String, dynamic>> getWorkoutsByDate(String date) {
    return workouts.where((workout) => workout['workout_date'] == date).toList();
  }

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  Widget _getCurrentPage() {
    switch (_currentIndex) {
      case 0:
        return _buildHomeContent();
      case 1:
        return WorkoutsPage(
          totalWorkouts: workouts.length,
          averageDuration: getAverageDuration(),
          workoutDate: _getCurrentDate(),
        );
      case 2:
        return TipsPage(
          totalWorkouts: workouts.length,
          averageDuration: getAverageDuration(),
          workoutDate: _getCurrentDate(),
        );
      case 3:
        return ProfilePage(
          totalWorkouts: workouts.length,
          averageDuration: getAverageDuration(),
          workoutDates: getUniqueWorkoutDates(),
          workouts: workouts,
          userProfile: userProfile,
          onDeleteWorkout: _deleteWorkout,
        );
      default:
        return _buildHomeContent();
    }
  }

  void _showLogoutConfirmation() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Подтверждение'),
          content: const Text('Вы точно хотите выйти?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Нет'),
            ),
            TextButton(
              onPressed: () async {
                await _supabase.auth.signOut();
                Navigator.of(context).pop();
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                  (route) => false,
                );
              },
              child: const Text('Да'),
            ),
          ],
        );
      },
    );
  }

  void _showDeleteConfirmation(int index) {
    final workout = _todayWorkouts[index];
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Удаление'),
          content: Text('Удалить тренировку "${workout['workout_name']}"?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Нет'),
            ),
            TextButton(
              onPressed: () {
                _deleteWorkout(workout['id']);
                Navigator.of(context).pop();
              },
              child: const Text('Да'),
            ),
          ],
        );
      },
    );
  }

  void _showWorkoutSelection() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.grey[800],
      builder: (BuildContext context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.8,
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Text(
                'Выберите тренировку',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  itemCount: availableWorkouts.length,
                  itemBuilder: (context, index) {
                    final workout = availableWorkouts[index];
                    return Container(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.purple[50],
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.purple.withAlpha(77),
                        ),
                      ),
                      child: ListTile(
                        title: Text(
                          workout,
                          style: TextStyle(
                            color: Colors.purple[700],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        onTap: () {
                          Navigator.pop(context);
                          _showDurationDialog(workout);
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showDurationDialog(String workoutName) {
    TextEditingController numberController = TextEditingController();
    String selectedTimeUnit = 'мин';
    
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return AlertDialog(
              title: Text('Длительность $workoutName'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Введите длительность тренировки:',
                    style: TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 16),
                  
                  TextField(
                    controller: numberController,
                    decoration: const InputDecoration(
                      hintText: 'Например: 30, 45, 1, 2',
                      labelText: 'Число',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                  
                  const SizedBox(height: 16),
                  
                  const Text(
                    'Выберите единицы измерения:',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 8),
                  
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          setStateDialog(() {
                            selectedTimeUnit = 'мин';
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: selectedTimeUnit == 'мин' 
                              ? Colors.purple 
                              : Colors.grey[300],
                          foregroundColor: selectedTimeUnit == 'мин' 
                              ? Colors.white 
                              : Colors.black,
                        ),
                        child: const Text('Минуты'),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          setStateDialog(() {
                            selectedTimeUnit = 'час';
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: selectedTimeUnit == 'час' 
                              ? Colors.purple 
                              : Colors.grey[300],
                          foregroundColor: selectedTimeUnit == 'час' 
                              ? Colors.white 
                              : Colors.black,
                        ),
                        child: const Text('Часы'),
                      ),
                    ],
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text('Отмена'),
                ),
                ElevatedButton(
                  onPressed: numberController.text.isNotEmpty
                      ? () {
                          final number = numberController.text.trim();
                          String duration;
                          
                          if (selectedTimeUnit == 'час') {
                            final numValue = int.tryParse(number) ?? 1;
                            if (numValue == 1) {
                              duration = '1 час';
                            } else if (numValue >= 2 && numValue <= 4) {
                              duration = '$number часа';
                            } else {
                              duration = '$number часов';
                            }
                          } else {
                            duration = '$number мин';
                          }
                          
                          _saveWorkout(workoutName, duration);
                          Navigator.pop(context);
                          
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Тренировка "$workoutName" добавлена!'),
                              duration: const Duration(seconds: 2),
                              backgroundColor: Colors.green,
                            ),
                          );
                        }
                      : null,
                  child: const Text('Добавить'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/1.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Container(
                color: Colors.transparent,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    if (_currentIndex == 0)
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.black),
                        onPressed: _showLogoutConfirmation,
                      )
                    else
                      const SizedBox(width: 48),
                    
                    const Spacer(),
                    
                    if (_currentIndex == 0)
                      IconButton(
                        icon: const Icon(Icons.notifications, color: Colors.black),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => NotificationsPage(
                                totalWorkouts: workouts.length,
                                averageDuration: getAverageDuration(),
                                workoutDate: _getCurrentDate(),
                              ),
                            ),
                          );
                        },
                      ),
                  ],
                ),
              ),
              
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(24.0),
                  child: _getCurrentPage(),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.purple,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Главная',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.fitness_center),
            label: 'Тренировки',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.article),
            label: 'Подсказки',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Профиль',
          ),
        ],
      ),
    );
  }

  Widget _buildHomeContent() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: _showWorkoutSelection,
            child: Container(
              width: double.infinity,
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
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.purple,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.add,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Text(
                      'Запланировать новую тренировку',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.purple,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 20),
          
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(25),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Text(
              'Планируй тренировки так же серьёзно, как важные встречи!',
              style: TextStyle(
                fontSize: 14,
                color: Colors.black87,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          
          const SizedBox(height: 40),
          
          Container(
            width: double.infinity,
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Сегодня вы записаны на:',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                
                const SizedBox(height: 20),
                
                _todayWorkouts.isEmpty
                    ? const Padding(
                        padding: EdgeInsets.symmetric(vertical: 20),
                        child: Text(
                          'На сегодня нет запланированных тренировок',
                          style: TextStyle(
                            color: Colors.grey,
                            fontStyle: FontStyle.italic,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      )
                    : Column(
                        children: _todayWorkouts.asMap().entries.map((entry) {
                          final index = entry.key;
                          final workout = entry.value;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: GestureDetector(
                              onTap: () {
                                _showDeleteConfirmation(index);
                              },
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Colors.purple[50],
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: Colors.purple.withAlpha(77),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          workout['workout_name']!,
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.purple[700],
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          workout['workout_date']!,
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.purple[500],
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      workout['duration']!,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.purple[700],
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}