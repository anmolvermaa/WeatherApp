import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

// void main() {
//   runApp(MainScreenn());
// }

// Its the class which is used to change the data or we can this is an mutable class.
class MainScreenn extends StatefulWidget {
  const MainScreenn({super.key});

  // Calls the sate method which include our builder. we didn't created the stateclass direcly here because the State is
  // an abstract class and <T is the MainScreenn>.
  @override
  State<MainScreenn> createState() => _MainScreennState();
}

// This state class includes the fontend and logic of the app.
class _MainScreennState extends State<MainScreenn> {
  late Future<Map<String, dynamic>> weather;

  String Api =
      "https://api.openweathermap.org/data/2.5/forecast?q=yamunanagar,india&APPID=90b347f4100787fec89659fb97d67d1e";

  // fetch the data through the Api and async is used so, it can fetch data without affecting the UI.
  Future<Map<String, dynamic>> fetchData() async {
    try {
      final result = await http.get(Uri.parse(Api));

      // Stores the data into the final value
      final value = jsonDecode(result.body);

      // To check whether the api is working or not
      if (value['cod'] != '200') {
        throw value['message'];
      }

      return value;
    } catch (e) {
      throw e.toString();
    }
  }

  @override
  void initState() {
    super.initState();
    weather = fetchData();
  }

  // Main builder method for the UI.
  @override
  Widget build(BuildContext context) {
    // Scaffold provies the structure
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(
          "Weather App",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                weather = fetchData();
              });
            },
            icon: Icon(Icons.refresh),
          ),
        ],
      ),

      // FutureBuilder = To change or update the data and ui, future contains the super object,
      // and builder have two parameter 1st is context(Location) and 2nd. is snapshot = snapshot tells the state of the data
      //is null, waiting , error, etc.
      body: FutureBuilder(
        future: weather,
        builder: (context, snapshot) {
          // print(snapshot);
          // print(snapshot.runtimeType);

          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator.adaptive(
                strokeCap: StrokeCap.round,
                strokeWidth: 5,
                backgroundColor: Colors.amber,
              ),
            );
          }
          if (snapshot.hasError) {
            return Center(child: Text(snapshot.error.toString()));
          }

          final data = snapshot.data!;
          final currentItem = data['list'][0];
          final currentWeather = currentItem['main']['temp'];
          final currentSky = currentItem['weather'][0]['main'];
          final currrentHumdity = currentItem['main']['humidity'];
          final currentWindspeed = currentItem['wind']['speed'];
          final currentPressure = currentItem['main']['pressure'];

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: double.infinity,
                  child: SizedBox(
                    child: Card(
                      color: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                      ),
                      elevation: 10,
                      child: ClipRRect(
                        // Provied the border to the card
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                        child: BackdropFilter(
                          // Apply blur effect to the card
                          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  "$currentWeather k",
                                  style: TextStyle(
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(height: 20),
                                Icon(
                                  currentSky == "Clouds" || currentSky == "Rain"
                                      ? Icons.cloud
                                      : Icons.sunny,
                                  size: 65,
                                  color: Colors.white,
                                ),
                                SizedBox(height: 20),
                                Text(
                                  currentSky,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text("Weather Forecast", style: TextStyle(fontSize: 24)),
                const SizedBox(height: 8),

                // SingleChildScrollView(
                //   scrollDirection: Axis.horizontal,
                //   child: Row(
                //     children: [
                //       for (int i = 1; i <= 5; i++)
                //         weatherForeCast(
                //           time: data['list'][i]['dt_txt'].toString().substring(
                //             11,
                //             16,
                //           ),
                //           temp: data['list'][i]['main']['temp'].toString(),
                //           icon:
                //               data['list'][i]['weather'][0]['main'] ==
                //                           'Clouds' ||
                //                       data['list'][i]['weather'][0]['main'] ==
                //                           'Rain'
                //                   ? Icons.cloud_sharp
                //                   : Icons.sunny,
                //         ),
                //     ],
                //   ),
                // ),

                // ListView.builder is same as recyclerView in android.
                SizedBox(
                  height: 123,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 5,
                    itemBuilder: (context, index) {
                      final currentData = data['list'][index + 1];
                      final time = DateTime.parse(currentData['dt_txt']);
                      return weatherForeCast(
                        time: DateFormat.j().format(time),
                        temp: currentData['main']['temp'].toString(),
                        icon:
                            currentData['weather'][0]['main'] == 'Clouds' ||
                                    currentData['weather'][0]['main'] == 'Rain'
                                ? Icons.cloud
                                : Icons.sunny,
                      );
                    },
                  ),
                ),
                const SizedBox(height: 25),
                Text("Aditional Information", style: TextStyle(fontSize: 24)),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    AdditionalFun(
                      iconData: Icons.water_drop,
                      name: "Humidity",
                      value: currrentHumdity.toString(),
                    ),
                    AdditionalFun(
                      iconData: Icons.air,
                      name: "Wind speed",
                      value: currentWindspeed.toString(),
                    ),
                    AdditionalFun(
                      iconData: Icons.beach_access,
                      name: "Pressure",
                      value: currentPressure.toString(),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class weatherForeCast extends StatelessWidget {
  final String time, temp;
  final IconData icon;

  const weatherForeCast({
    super.key,
    required this.time,
    required this.temp,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 100,
      child: Card(
        elevation: 5,
        child: Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(12)),
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Text(
                time,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              SizedBox(height: 10),
              Icon(icon, size: 37, color: Colors.white),
              SizedBox(height: 8),
              Text(temp, style: TextStyle(color: Colors.grey, fontSize: 15)),
            ],
          ),
        ),
      ),
    );
  }
}

class AdditionalFun extends StatelessWidget {
  final IconData iconData;
  final String name;
  final String value;

  const AdditionalFun({
    super.key,
    required this.iconData,
    required this.name,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(iconData, size: 32, color: Colors.white),
        SizedBox(height: 8),
        Text(name),
        SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ],
    );
  }
}
