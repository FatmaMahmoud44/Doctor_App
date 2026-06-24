import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:permission_handler/permission_handler.dart';

class FindNearby extends StatefulWidget {
  const FindNearby({super.key});

  @override
  State<FindNearby> createState() => _FindNearbyState();
}

class _FindNearbyState extends State<FindNearby> {
  final Set <Marker> markers = {};
  LatLng? currentposition;
  MapController controller = MapController();

  @override
  void initState() {
    super.initState();
    requestLocationpermission();
    moveToCurrentLocation();
  }

  Future <void> requestLocationpermission() async {
    final status = await Permission.location.request();
    if (status.isGranted) {
      getCurrentLocation();
    }
  }

  Future <void> getCurrentLocation() async {
    try {
      final position = await Geolocator.getCurrentPosition();
      currentposition = LatLng(position.latitude, position.longitude);
      moveToCurrentLocation();
    }
    catch (e) {
      print("Error getting location $e");
    }
  }

  Future <void> moveToCurrentLocation() async {
    if (currentposition != null) {
      setState(() {
        markers.clear();
        markers.add(
            Marker(
              point: currentposition!,
              width: 40,
              height: 40,
              child: Icon(
                Icons.location_on,
                color: Colors.red,
                size: 40,
              ),
            )
      );
      controller.move(currentposition!,17);
    });
  }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Stack(
        children: [
          FlutterMap(
            mapController: controller,
          options: MapOptions(
            initialCenter: LatLng(30.4643532604127, 30.936138099161354),
            initialZoom: 13.0,
        
          ),
        
          children: [TileLayer(
            urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
            subdomains: ['a', 'b', 'c'],
            userAgentPackageName: 'com.example.doctor_app',
          ),
            MarkerLayer(markers: markers.toList(),)
          ],),
          Container(
            height: 300,
            decoration: BoxDecoration(
                gradient: LinearGradient(
                    begin: Alignment.center,
                    end: Alignment.topCenter,
                    colors: [ Colors.white.withOpacity(0),Colors.white])
            ),
          ),
          Column(crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 60,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: (){
                        Navigator.pop(context);
                      },
                        child: Icon(Icons.arrow_back_ios,color: Colors.black,)),
                    SizedBox(width:110 ,),
                    Text("Find Nearby",
                      style:TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.black
                      ) ,)
                  ],
                ),
              ),
              SizedBox(height: 32,),
               SizedBox(
                  height: 100,
                 // width: 360,
                  child: Row(mainAxisAlignment: MainAxisAlignment.center,
                  //  crossAxisAlignment: CrossAxisAlignment.center,
                    children: [

                      SizedBox(
                        height:46 ,width: 300,
                        child: SearchBar(
                          shape: WidgetStatePropertyAll(
                            RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          backgroundColor: WidgetStatePropertyAll(
                            Color.fromRGBO(245, 245, 245, 1),
                          ),

                          leading: Icon(Icons.search,color:Colors.grey,),
                          hintText: "Search",
                          hintStyle: WidgetStatePropertyAll(
                              TextStyle(
                                color:Colors.grey,
                              )),
                        ),
                      ),
                      ///Image.asset("assets/Filter.png",)
                    ],
                  ),
                ),

              Spacer(),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15)
                ),
                height: 91,
                width: 343,
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: SizedBox(
                        height: 73,
                        width: 73,
                        child: Image.asset("assets/d1.png"),
                      ),
                    ),
                    SizedBox(width: 8),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Dr. Randy Wigham",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            " General | RSUD Gatot Subroto ",
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                          SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(Icons.star, color: Colors.amber),
                              Text("4.8",
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,

                                ),),
                              SizedBox(width: 4),
                              Text("(4,279 reviews)",
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,

                                ),

                              ),
                            ],
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(height: 32,)
            ],
          )
        ]
      ),

    );
  }
}
