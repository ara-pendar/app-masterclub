import 'package:club_customer/Classes/city.dart';
import 'package:club_customer/Classes/state_shoptype.dart';
import 'package:club_customer/Component/progressbar.dart';
import 'package:club_customer/Database/Classes/user_db.dart';
import 'package:club_customer/Database/LocalDatabase.dart';
import 'package:club_customer/Model/main_model.dart';
import 'package:club_customer/Model/user_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:persian/persian.dart';

class EditProfilePage extends StatefulWidget {
  final StateShopBankType stateShopType;

  const EditProfilePage({Key? key,required this.stateShopType}) : super(key: key);
  @override
  _EditProfilePageState createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {

  var db=LocalDatabase.db;
  GlobalKey<FormState> _keyForm=new GlobalKey();
  late UserDb userDb;
  late bool readyForView=false;
  late bool doesValidationError=false;
  late String firstName;
  late String lastName;
  late String nationalCode;
  late String branchName;
  late String mobile;

  List<DropdownMenuItem<int>> stateList=[];
  int? _currentState;

  List<DropdownMenuItem<int>> cityList=[];
  int? _currentCity;

  List<DropdownMenuItem<int>> shopTypeList=[];
  int? _currentShopType;

  fillStateAndShopType() async {
    widget.stateShopType.states.forEach((state) {
      stateList.add(
          DropdownMenuItem(value: state.id,child:Text(state.title!),)
      );
    });

    widget.stateShopType.shopType.forEach((shopType) {
      shopTypeList.add(
          DropdownMenuItem(value: shopType.id,child:Text(shopType.title!),)
      );
    });

  }

  fillCityList(List<City> cities){
    _currentCity=null;
    cityList.clear();

    cities.forEach((city) {
      cityList.add(
          DropdownMenuItem(value: city.id,child:Text(city.title),)
      );
    });
  }

  getUserData() async {
    var userDatabase=await db.getData(tableName: UserDb.dbTableName);
    userDb=UserDb.mapFromDb( Map<String,dynamic>.from(userDatabase[0]));
    firstName=userDb.userFirstName!;lastName=userDb.userFamily!;nationalCode=userDb.userNationalCode!;
    branchName=userDb.userBranchName!;mobile=userDb.userMobile!;
    setState(() {
      readyForView=true;
    });
  }

  @override
  void initState() {
    super.initState();
    getUserData();
    fillStateAndShopType();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: !readyForView ? CircularProgressIndicator() : SingleChildScrollView(
        child: Form(
          key:_keyForm ,
          child: Stack(
            children: [
              Container(height: !doesValidationError ? 1000 :1200,),
              Container(
                height: 330,
                decoration: BoxDecoration(
                    image: DecorationImage(
                        image:AssetImage("assets/images/entrance_banner.png"),
                        fit:BoxFit.cover
                    )
                ),
              ),
              Positioned.fill(
                  top: 200,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 16),
                    child: Container(
                      decoration: BoxDecoration(
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.3),
                              spreadRadius: 1,
                              blurRadius: 1,
                              offset: Offset(0, 1), // changes position of shadow
                            ),
                          ],
                          color: Colors.white.withOpacity(.85),
                          borderRadius: BorderRadius.all(Radius.circular(16))
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 16),
                              child: Text("ویرایش پروفایل",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 18),),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 16,right: 8,left: 8),
                              child: Theme(
                                data:Theme.of(context).copyWith(accentColor: Colors.white),
                                child: TextFormField(
                                  initialValue: firstName,
                                  validator: (value){
                                    if(value==null || value.isEmpty)
                                      return "لطفا نام را وارد نمایید";

                                    return null;
                                  },
                                  onChanged: (value){
                                    firstName=value;
                                  },
                                  decoration: new InputDecoration(
                                      border: new OutlineInputBorder(
                                        borderRadius: const BorderRadius.all(
                                          const Radius.circular(10.0),
                                        ),
                                        borderSide:  BorderSide(color: Colors.white),
                                      ),

                                      filled: true,
                                      labelStyle: new TextStyle(color: Colors.grey),
                                      labelText: "نام",
                                      fillColor: Colors.transparent),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 16,right: 8,left: 8),
                              child: Theme(
                                data:Theme.of(context).copyWith(accentColor: Colors.white),
                                child: TextFormField(
                                  initialValue: lastName,
                                  validator: (value){
                                    if(value==null || value.isEmpty)
                                      return "لطفا نام خانوادگی را وارد نمایید";

                                    return null;
                                  },
                                  onChanged: (value){
                                    lastName=value;
                                  },
                                  decoration: new InputDecoration(
                                      border: new OutlineInputBorder(
                                        borderRadius: const BorderRadius.all(
                                          const Radius.circular(10.0),
                                        ),
                                        borderSide:  BorderSide(color: Colors.white),
                                      ),
                                      filled: true,
                                      labelText: "نام خانوادگی" ,
                                      labelStyle: new TextStyle(color: Colors.grey),
                                      fillColor: Colors.transparent),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 16,right: 8,left: 8),
                              child: Theme(
                                data:Theme.of(context).copyWith(accentColor: Colors.white),
                                child: TextFormField(
                                  initialValue: nationalCode,
                                  keyboardType: TextInputType.number,
                                  validator: (value){
                                    if(value==null || value.isEmpty)
                                      return "لطفا کدملی خود را وارد نمایید";
                                    else if(value.length!=10)
                                      return "کدملی 10 رقم می باشد";

                                    return null;
                                  },
                                  onChanged: (value){
                                    nationalCode=value;
                                  },
                                  decoration: new InputDecoration(
                                      border: new OutlineInputBorder(
                                        borderRadius: const BorderRadius.all(
                                          const Radius.circular(10.0),
                                        ),
                                        borderSide:  BorderSide(color: Colors.white),
                                      ),
                                      filled: true,
                                      labelText: "کدملی" ,
                                      labelStyle: new TextStyle(color: Colors.grey),
                                      fillColor: Colors.transparent),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 16,right: 8,left: 8),
                              child: Theme(
                                data:Theme.of(context).copyWith(accentColor: Colors.white),
                                child: TextFormField(
                                  enabled: false,
                                  initialValue: mobile,
                                  keyboardType: TextInputType.number,
                                  validator: (value){
                                    if(value==null || value.isEmpty)
                                      return "لطفا شماره همراه خود را وارد نمایید";
                                    else if(value.substring(0,2) !="09"  || value.length!=11)
                                      return "شماره همراه اشتباه هست";

                                    return null;
                                  },
                                  onChanged: (value){
                                    mobile=value;
                                  },
                                  decoration: new InputDecoration(
                                      border: new OutlineInputBorder(
                                        borderRadius: const BorderRadius.all(
                                          const Radius.circular(10.0),
                                        ),
                                        borderSide:  BorderSide(color: Colors.white),
                                      ),
                                      filled: true,
                                      labelText: "شماره همراه" ,
                                      labelStyle: new TextStyle(color: Colors.grey),
                                      fillColor: Colors.transparent),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 16,right: 8,left: 8),
                              child:  DropdownButtonHideUnderline(
                                child: ButtonTheme(
                                  child: DropdownButtonFormField<int>(
                                    validator: (value){
                                      if(value==null)
                                        return "این فیلد الزامی می باشد";
                                      return null;
                                    },
                                    hint: Text("استان را انتخاب نمایید"),
                                    decoration: InputDecoration(
                                        border: new OutlineInputBorder(
                                            borderRadius: const BorderRadius.all(
                                              const Radius.circular(10.0),
                                            ),
                                        ),
                                    ),
                                    value: _currentState,
                                    items: stateList,
                                    onChanged: (int? value) async {
                                      if(value==null) return;
                                      Progressbar progressbar=new Progressbar(context: context);
                                      progressbar.onLoading();
                                      var result= await UserModel().getCityBasedOnState(stateId: value);
                                      progressbar.dismiss();
                                      if(result!=null){
                                        setState(() {
                                          _currentState=value;
                                          fillCityList(result);
                                        });
                                      }

                                    },
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 16,right: 8,left: 8),
                              child:  DropdownButtonHideUnderline(
                                child: ButtonTheme(
                                  child: DropdownButtonFormField<int>(
                                    validator: (value){
                                      if(value==null)
                                        return "این فیلد الزامی می باشد";
                                      return null;
                                    },
                                    hint: Text("شهر را انتخاب نمایید"),
                                    decoration: InputDecoration(
                                      border: new OutlineInputBorder(
                                        borderRadius: const BorderRadius.all(
                                          const Radius.circular(10.0),
                                        ),
                                      ),

                                    ),
                                    value: _currentCity,
                                    items: cityList,
                                    onChanged: (int? value) {
                                      setState(() {
                                        _currentCity=value;
                                      });
                                    },
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 16,right: 8,left: 8),
                              child: Theme(
                                data:Theme.of(context).copyWith(accentColor: Colors.white),
                                child: TextFormField(
                                  initialValue: branchName,
                                  validator: (value){
                                    if(value==null || value.isEmpty)
                                      return "نام تعمیرگاه را وارد نمایید";
                                    return null;
                                  },
                                  onChanged: (value){
                                    branchName=value;
                                  },
                                  decoration: new InputDecoration(
                                      border: new OutlineInputBorder(
                                        borderRadius: const BorderRadius.all(
                                          const Radius.circular(10.0),
                                        ),
                                        borderSide:  BorderSide(color: Colors.white),
                                      ),
                                      filled: true,
                                      labelText: "نام تعمیرگاه" ,
                                      labelStyle: new TextStyle(color: Colors.grey),
                                      fillColor: Colors.transparent),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 16,right: 8,left: 8),
                              child:  DropdownButtonHideUnderline(
                                child: ButtonTheme(
                                  child: DropdownButtonFormField<int>(
                                    validator: (value){
                                      if(value==null)
                                        return "این فیلد الزامی می باشد";
                                      return null;
                                    },
                                    hint: Text("دسته بندی تعمیرگاه"),
                                    decoration: InputDecoration(
                                      border: new OutlineInputBorder(
                                        borderRadius: const BorderRadius.all(
                                          const Radius.circular(10.0),
                                        ),
                                      ),

                                    ),
                                    value: _currentShopType,
                                    items: shopTypeList,
                                    onChanged: (int? value) {
                                      setState(() {
                                        _currentShopType=value;
                                      });
                                    },
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 16,right: 8,left: 8),
                              child:Row(
                                children: [
                                  Expanded(
                                    child: SizedBox(
                                      height: 50,
                                      child: RaisedButton(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        color: Color(0xff000066),
                                        child: Text("ویرایش",style: TextStyle(fontSize: 18,color: Colors.white)),
                                        onPressed: () async {
                                          if(_keyForm.currentState!.validate()){
                                            setState(() {
                                              doesValidationError=false;
                                            });

                                            var user=UserDb.signUp(
                                              userFirstName:firstName,
                                              userFamily: lastName,
                                              userNationalCode: nationalCode.withEnglishNumbers(),
                                              userBranchName: branchName,
                                              userMobile: mobile.withEnglishNumbers(),
                                              userCityId: _currentCity,
                                              storeTypeId: _currentShopType,
                                              token: userDb.token
                                            );

                                            Progressbar progressbar=new Progressbar(context: context);
                                            progressbar.onLoading();
                                            var result= await UserModel().editUser(user);
                                            progressbar.dismiss();
                                            if(result){
                                              await Provider.of<MainModel>(context,listen: false).setUserData();
                                              Fluttertoast.showToast(msg: "اطلاعات با موفقیت ویرایش شد",gravity: ToastGravity.CENTER);
                                            }

                                          }else{
                                            setState(() {
                                              doesValidationError=true;
                                            });
                                          }
                                        },
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                            /*Padding(
                              padding: const EdgeInsets.only(top: 32,right: 8,left: 8),
                              child:Column(
                                children: [
                                  Center(child: Text("رمز خود را فراموش کردم",style: TextStyle(color: Color(0xff4d5bb6)),))
                                ],
                              ),
                            ),*/
                          ],
                        ),
                      ),
                    ),
                  ))
            ],
          ),
        ),
      ),
    );
  }

}
