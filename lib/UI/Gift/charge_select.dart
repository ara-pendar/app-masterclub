import 'package:club_customer/Classes/charge_operator.dart';
import 'package:club_customer/Classes/charge_price.dart';
import 'package:club_customer/Component/progressbar.dart';
import 'package:club_customer/Model/lottery_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ChargeSelectPage extends StatefulWidget {
  final List<ChargeOperator> chargeOperator;

  const ChargeSelectPage({Key? key, required this.chargeOperator}) : super(key: key);

  @override
  _ChargeSelectPageState createState() => _ChargeSelectPageState();
}

class _ChargeSelectPageState extends State<ChargeSelectPage> {
  List<DropdownMenuItem<int>> chargeOperator = [];
  int? _currentOperator;

  List<DropdownMenuItem<int>> chargeAmount = [];
  int? _currentChargeAmount;

  GlobalKey<FormState> _keyForm = new GlobalKey();
  String message = "";

  @override
  void initState() {
    super.initState();

    if (widget.chargeOperator.length > 0) {
      widget.chargeOperator.forEach((element) {
        chargeOperator.add(DropdownMenuItem(
          value: element.id,
          child: Text(element.operatorName),
        ));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
            /*color: Colors.white,*/ //change your color here
            ),
        title: Text(
          "انتخاب کارت شارژ",
          style: TextStyle(fontFamily: "Yekan"),
        ),
        centerTitle: true,
      ),
      body: Form(
        key: _keyForm,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 16, right: 8, left: 8),
              child: DropdownButtonHideUnderline(
                child: ButtonTheme(
                  child: DropdownButtonFormField<int>(
                    validator: (value) {
                      if (value == null) return "این فیلد الزامی می باشد";
                      return null;
                    },
                    hint: Text("اپراتور را انتخاب نمایید"),
                    decoration: InputDecoration(
                      border: new OutlineInputBorder(
                        borderRadius: const BorderRadius.all(
                          const Radius.circular(10.0),
                        ),
                      ),
                    ),
                    value: _currentOperator,
                    items: chargeOperator,
                    onChanged: (int? value) async {
                      if (value == null) return;
                      Progressbar progressbar = new Progressbar(context: context);
                      progressbar.onLoading();
                      var result = await LotteryModel().getChargePriceOperator(value);
                      progressbar.dismiss();
                      if (result != null) {
                        setState(() {
                          _currentOperator = value;
                          fillChargePriceList(result);
                        });
                      }
                    },
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 16, right: 8, left: 8),
              child: DropdownButtonHideUnderline(
                child: ButtonTheme(
                  child: DropdownButtonFormField<int>(
                    validator: (value) {
                      if (value == null) return "این فیلد الزامی می باشد";
                      return null;
                    },
                    hint: Text("مقدار شارژ را انتخاب نمایید"),
                    decoration: InputDecoration(
                      border: new OutlineInputBorder(
                        borderRadius: const BorderRadius.all(
                          const Radius.circular(10.0),
                        ),
                      ),
                    ),
                    value: _currentChargeAmount,
                    items: chargeAmount,
                    onChanged: (int? value) async {
                      if (value == null) return;
                      setState(() {
                        _currentChargeAmount = value;
                      });
                    },
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 16, right: 8, left: 8),
              child: Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: RaisedButton(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        color: Color(0xFFe8ec7b),
                        child: Text("دریافت شارژ موبایل", style: TextStyle(fontSize: 18)),
                        onPressed: () async {
                          if (_keyForm.currentState!.validate()) {
                            Progressbar progressbar = new Progressbar(context: context);
                            progressbar.onLoading();
                            var result = await LotteryModel().checkConfirmChargeCard(
                              _currentOperator!,
                              _currentChargeAmount!,
                            );
                            progressbar.dismiss();
                            if (result != null) {
                              _showAlertForFinalizedChargeCard(context, result);
                            }
                          }
                        },
                      ),
                    ),
                  )
                ],
              ),
            ),
            if (message.isNotEmpty) ...[
              Padding(
                padding: EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                child: Container(
                  color: Color(0xffdff0d8),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                                child: Text(" پین شارژ " + message,
                              style: TextStyle(fontSize: 16),
                            )),
                          ],
                        ),
                        ElevatedButton(
                            onPressed: () {
                              Clipboard.setData(new ClipboardData(text: message)).then((_) {
                                Fluttertoast.showToast(msg: "پین کپی شد");
                              });
                            },
                            child: Text("کپی"))
                      ],
                    ),
                  ),
                ),
              )
            ]
          ],
        ),
      ),
    );
  }

  _showAlertForFinalizedChargeCard(BuildContext context, String message) async {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        // return object of type Dialog
        return AlertDialog(
          title: Center(
              child: Text(
            message,
            style: TextStyle(fontSize: 16),
          )),
          content: Row(
            children: <Widget>[
              Expanded(
                flex: 4,
                child: RaisedButton(
                  color: Color(0xff115273),
                  child: new Text("بله", style: TextStyle(fontSize: 12, color: Colors.white)),
                  onPressed: () async {
                    Navigator.pop(context);
                    finalizedChargeCard();
                    message = "";
                  },
                ),
              ),
              Expanded(
                  child: SizedBox(
                width: 1,
              )),
              Expanded(
                flex: 4,
                child: RaisedButton(
                  color: Color(0xffEE7969),
                  child: new Text("خیر", style: TextStyle(fontSize: 12, color: Colors.white)),
                  onPressed: () async {
                    Navigator.pop(context);
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  finalizedChargeCard() async {
    Progressbar progressbar = new Progressbar(context: context);
    progressbar.onLoading();
    var result = await LotteryModel().finalizedChargeCard(
      context,
      _currentOperator!,
      _currentChargeAmount!,
    );
    progressbar.dismiss();
    if (result != null) {
      setState(() {
        message = result;
      });
    }
  }

  fillChargePriceList(List<ChargePrice> result) {
    if (result.length == 0) return;

    chargeAmount.clear();

    result.forEach((element) {
      chargeAmount.add(DropdownMenuItem(
        value: element.id,
        child: Text(element.priceAmount),
      ));
    });
  }
}
