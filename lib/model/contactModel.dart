class ContactModel {
  int id;
  String name;
  String profession;
  String phone_no;
  String address;
  String email;
  String website;
  String image;
  bool favarite;

  ContactModel({
    this.id = -1,
    required this.name,
    required this.profession,
    required this.phone_no,
    this.address = "",
    required this.email,
    this.website = "",
    this.image = "",
    this.favarite = false,
  });


  Map<String, dynamic> toMap() {
    final MAP = <String, dynamic>
    {
      // tableColId:id,
      tableColName: name,
      tableColEmail: email,
      tableColPhone: phone_no,
      tableColProfession: profession,
      tableColImage: image,
      tableColWebsite: website,
      tableColAddress :address,
      tableColFavorite: favarite ? 1 : 0,
    };
    if (id > 0) {
      MAP[tableColId] = id;
    }
    return MAP;
  }

  factory ContactModel.fromTable(Map<String, dynamic> map) =>
      ContactModel(
          id: map[tableColId],
          name: map[tableColName],
          profession: map[tableColProfession],
          phone_no: map[tableColPhone],
          email: map[tableColEmail],
          address: map[tableColAddress],
          website: map[tableColWebsite],
          image: map[tableColImage],
          favarite: map[tableColFavorite] == 1 ? true: false,
      );

}

String tableName = "STORAGE_TABLE";
String tableColId = "ID";
String tableColName = "NAME";
String tableColProfession = "PROFESSION";
String tableColPhone = "PHONE";
String tableColEmail = "EMAIL";
String tableColWebsite = "WEBSITE";
String tableColImage = "IMAGE";
String tableColAddress ="ADDRESS";
String tableColFavorite = "FAVORITE";


