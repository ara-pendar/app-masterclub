class UserDb{

  static String dbTableName="User";

  int? userId;
  String? userFirstName;
  String? userFamily;
  String? userNationalCode;
  String? userBranchName;
  String? userCodeMedicalCouncil;
  String? userBranchAddress;
  int? userCityId;
  String? userCityName;
  int? userStateId;
  String? userStateName;
  String? userMobile;
  String? username;
  String? password;
  String? token;
  String? branchAddress;
  String? cardNumber;
  String? accountNumber;
  String? postalCode;
  int? bankTypeId;
  String? code;


  //not in database
  int? storeTypeId;

  UserDb.signUp({
    this.userId,
    this.userFirstName,
    this.userFamily,
    this.userNationalCode,
    this.userBranchName,
    this.userCodeMedicalCouncil,
    this.userBranchAddress,
    this.userCityId,
    this.userCityName,
    this.userStateId,
    this.userStateName,
    this.userMobile,
    this.username,
    this.password,
    this.token,
    this.storeTypeId,
    this.branchAddress,
    this.cardNumber,
    this.accountNumber,
    this.postalCode,
    this.bankTypeId,
    this.code,
  });

  UserDb();

  UserDb.mapFromDb(Map<String,dynamic> userData){
    this.userId=userData["userId"];
    this.userFirstName=userData["userFirstName"];
    this.userFamily=userData["userFamily"];
    this.userNationalCode=userData["userNationalCode"];
    this.userBranchName=userData["userBranchName"];
    this.userCodeMedicalCouncil=userData["userCodeMedicalCouncil"];
    this.userBranchAddress=userData["userBranchAddress"];
    this.userCityId=userData["userCityId"];
    this.userCityName=userData["userCityName"];
    this.userStateId=userData["userStateId"];
    this.userStateName=userData["userStateName"];
    this.userMobile=userData["userMobile"];
    this.username=userData["userName"];
    this.password=userData["userPassword"];
    this.token=userData["userToken"];
  }


  Map<String,dynamic> mapForDbFromServer(Map<String,dynamic> userData,String username,String password,String token)
  =>{
    "userId":userData["Id"],
    "userName":username,
    "userPassword":password,
    "userToken":token,
    "userFirstName":userData["Name"],
    "userFamily":userData["Family"],
    "userNationalCode":userData["NationalCode"],
    "userBranchName":userData["BranchName"],
    "userCodeMedicalCouncil":userData["CodeMedicalCouncil"],
    "userBranchAddress":userData["BranchAddress"],
    "userCityId":userData["CityId"],
    "userCityName":userData["CityName"],
    "userStateId":userData["StateId"],
    "userStateName":userData["StateName"],
    "userMobile":userData["Mobile"],
  };


  Map<String,dynamic> mapForDb(UserDb user)
  =>{
    "userId":user.userId,
    "userName":user.username,
    "userPassword":user.password,
    "userToken":user.token,
    "userFirstName":user.userFirstName,
    "userFamily":user.userFamily,
    "userNationalCode":user.userNationalCode,
    "userBranchName":user.userBranchAddress,
    "userCodeMedicalCouncil":user.userCodeMedicalCouncil,
    "userBranchAddress":user.userBranchAddress,
    "userCityId":user.userCityId,
    "userCityName":user.userCityName,
    "userStateId":user.userStateId,
    "userStateName":user.userStateName,
    "userMobile":user.userMobile,
  };


}