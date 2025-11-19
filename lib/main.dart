import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Center(
        child: Container(
          width: 350,
          height: 450,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: Colors.blue,
              width: 2
            )
          ),

          // Шапка
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                children: [
                  Expanded(
                      child: Container(
                        height: 60,
                        color: Colors.blue,
                      )
                  ),
                ],
              ),

              SizedBox(height: 10,),

              //Основная информация
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,

                    //Иконка
                    children: [
                      CircleAvatar(
                        radius: 40,
                        backgroundColor: Colors.blueAccent,
                        child: Icon(
                          Icons.person,
                          size: 60,
                          color: Colors.white,
                        ),
                      ),

                      SizedBox(height: 10,),

                      //Текст под иконкой
                      Text(
                        'Петр Иванов',
                        style: TextStyle(
                          fontSize: 24,
                          color: Colors.black,
                          fontWeight: FontWeight.w500
                        ),
                      ),

                      SizedBox(height: 30,),

                      //Контактная информация
                      Container(
                        constraints: BoxConstraints(maxWidth: 250),
                        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(12)
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(
                                  Icons.email,
                                  color: Colors.black,
                                  size: 20,
                                ),

                                SizedBox(width: 8,),

                                Text(
                                  'hello@mail.ru',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500
                                  ),
                                )
                              ],
                            ),

                            SizedBox(height: 8,),

                            Row(
                              children: [
                                Icon(
                                  Icons.phone,
                                  color: Colors.black,
                                  size: 20,
                                ),

                                SizedBox(width: 8,),

                                Text(
                                  '+7 999 123 45 67',
                                  style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500
                                  ),
                                )
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 30,),

                      //Кнопка
                      ElevatedButton(
                        onPressed: () {
                          print('Нажал');
                        },

                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(12)
                          )
                        ),

                        child: Text(
                          'Свяжитесь со мной',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}