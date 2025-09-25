import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:citizen_aug25/screen/home.dart';
import 'package:citizen_aug25/Models/RollHonourApi.dart';
import 'package:citizen_aug25/screen/member_details.dart';
import 'package:citizen_aug25/services/global_var.dart' as g; // <— alias import
class RollHonour extends StatefulWidget {
  static String id='roll_honour';

  @override
  State<RollHonour> createState() => _RollHonourState();
}

class _RollHonourState extends State<RollHonour> {
  late Future<List<RollHonourApi>> fut_inst;
  List<RollHonourApi> postList = [];
  String _selectedValue = '1';

  Future<List<RollHonourApi>> getPostApi() async{
    postList = [];
    final response = await http.get(Uri.parse('${g.d_url}/native_app/roll_honour.php'));
    var data = jsonDecode(response.body.toString());
    if(response.statusCode==200)
    {
      for(Map i in data)
      {
        postList.add(RollHonourApi.fromJson(i));
      }
      print(postList);
      return postList;
    }
    else
    {
      return postList;
    }
  }
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fut_inst=getPostApi();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
          appBar: AppBar(
            backgroundColor: Color(0Xff00529c),
            leading: GestureDetector(
                onTap: (){
                  Navigator.pop(context);
                },
                child: Icon(Icons.arrow_back_outlined, color: Color(0XFFFFFFFF),)),
            title: Text('Roll Of Honour', style: TextStyle(color: Colors.white),),
            /*  actions: [
            CommotteeMenu()
          ], */
          ),
          body: Container(
            margin: EdgeInsets.symmetric(vertical: 0,horizontal: 0),
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("images/moroccan-flower.png"),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Color(0xAAFFCF01).withOpacity(0.8), // yellow overlay with transparency
                  BlendMode.overlay, // blend texture and color
                ),
              ),
            ),
            child: Column(
              children: [
                Expanded(child:
      
      
                FutureBuilder(
                    future: fut_inst,
      
                    builder: (context,snapshot)
                    {
                      if(!snapshot.hasData)
                      {
                        return SpinKitRotatingCircle(
                          color: Colors.blueAccent,
                          size: 50.0,
                        );
                      }
                      else
                      {
      
      
      
                        return ListView.builder(itemBuilder: (context,index)
                        {
                          return Container(
                            child: Row(
                              children: [
                                Container(
                                  child: Container(
                                    padding: EdgeInsets.symmetric(vertical: 5.0, horizontal: 10.0),
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          Color(0xFFdf0000), // lighter red / coral
                                          Color(0xFFfa0f0f),
                                          Color(0xFFfa3d3d),
                                          Color(0xFFfb5353),
                                          // deep red
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ),
                                      borderRadius: BorderRadius.circular(10.0), // slightly more rounded
                                    ),
                                    child: Text(
                                      postList[index].name.toString(),
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 18.0,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
      
      
                                  padding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 7.0),
                                ),
      
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      ListView.builder(itemBuilder: (context,nindex){
                                        return Wrap(
                                          children: [
                                            Text(postList[index].memberPostArr?[nindex].name as String, style: TextStyle(color: Color(0XFF2252a8), fontWeight: FontWeight.bold, fontSize: 16.0),),
                                            Text(' : ', style: TextStyle(color: Color(0XFF2252a8), fontWeight: FontWeight.bold, fontSize: 16.0),),
                                            GestureDetector(
                                                onTap : (){
                                                  num? numLink = postList[index].memberPostArr?[nindex].numLink;
                                                  if(numLink!>0)
                                                  {
                                                    //                           print('Inside Non 0 Condition');
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(builder: (context) => MemberDetails(mem_id:
                                                      postList[index].memberPostArr?[nindex].member.toString()
                                                        ,)),
                                                    );
                                                  }
                                                },
                                                child: Text(postList[index].memberPostArr?[nindex].fullName as String, style: TextStyle(color: Color(0XFF000000), fontWeight: FontWeight.bold, fontSize: 16.0),)),
                                          ],
                                        );
                                      },
      
                                        itemCount: postList[index].memberPostArr?.length,
                                        shrinkWrap: true,
                                        physics: ClampingScrollPhysics(),
      
                                      ),
                                    ],
                                  ),
                                ),
      
      
                              ],
                            ),
                            decoration: BoxDecoration(
                                border: Border(
                                    bottom: BorderSide(color: Color(0XFFf03a17), width: 1.0)
                                )
                            ),
                          );
                        },
                          itemCount: postList.length,
                        );
      
                      }
                    }
      
      
      
      
                ),
      
      
      
                ),
              ],
      
            ),
          )
      
      
      
      ),
    );
  }
}
