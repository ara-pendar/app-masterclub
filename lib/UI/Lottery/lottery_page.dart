import 'package:club_customer/Classes/lottery.dart';
import 'package:club_customer/Model/lottery_model.dart';
import 'package:club_customer/UI/Lottery/lottery_detail.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sticky_header/flutter_sticky_header.dart';


class LotteryPage extends StatefulWidget {
  @override
  _LotteryPageState createState() => _LotteryPageState();
}

class _LotteryPageState extends State<LotteryPage> {

  bool onLoading=true;
  bool errorFromServer=false;
  Map<TypeOfLottery,List<Lottery>> response={};
  //List<Gift> gifts;

  int count=0;

  @override
  void initState() {
    super.initState();
    getBaseDataFromSever();
  }


  getBaseDataFromSever() async {
    try{
      response=await LotteryModel().getLotteryList();
      setState(() {
        //gifts=response;
        onLoading=false;
        errorFromServer=false;
      });
    }catch(error){
      setState(() {
        errorFromServer=true;
        onLoading=false;
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    return DefaultStickyHeaderController(
      child: Scaffold(
        appBar: AppBar(
          iconTheme: IconThemeData(
            //color: Colors.white, //change your color here
          ),
          title: Text("انتخاب قرعه کشی",style: TextStyle(fontFamily: "Yekan"),),
          centerTitle: true,
        ),
        body: onLoading ? Center(child: CircularProgressIndicator()) : errorFromServer ? Center(child: Text("خطا در دریافت اطلاعات"),) :  CustomScrollView(
          slivers: [
            _StickyHeaderList(lotteries: response.values.first,typeOfLottery: response.keys.first,),
            _StickyHeaderList(lotteries: response.values.last,typeOfLottery: response.keys.last,),
          ],
          reverse: false,
        ),
      ),
    );

  }
}

class _StickyHeaderList extends StatelessWidget {
  const _StickyHeaderList({
    Key? key,
    required this.lotteries,
    required this.typeOfLottery
  }) : super(key: key);

  final List<Lottery> lotteries;
  final TypeOfLottery typeOfLottery;

  @override
  Widget build(BuildContext context) {
    return SliverStickyHeader(
      header: Header(title:typeOfLottery== TypeOfLottery.Active ? "قرعه کشی های فعال" : "قرعه کشی های پیشین" ,),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
              (context, i) =>
                  GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context)=>LotteryDetail(lottery: lotteries[i], typeOfLottery: typeOfLottery,)));
                    },
                    child: ListTile(
                      title: Text(lotteries[i].title),
                      subtitle: Text("مهلت شرکت در قرعه کشی : "+lotteries[i].toDateShamsi),
                      trailing: Icon(Icons.arrow_forward_ios),
          ),
                  ),
          childCount: lotteries.length,
        ),
      ),
    );
  }
}


class Header extends StatelessWidget {
  const Header({
    Key? key,
    required this.title,
    this.color = Colors.lightBlue,
  }) : super(key: key);

  final String title;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      color: color,
      padding: EdgeInsets.symmetric(horizontal: 16.0),
      alignment: Alignment.centerLeft,
      child: Row(
        children: [
          Icon(Icons.card_giftcard,size: 34,),
          SizedBox(width: 10,),
          Text(title,style: const TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }
}
