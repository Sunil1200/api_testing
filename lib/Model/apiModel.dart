

class MyObject{
  final int id;
  final String name;
  final Map<String, dynamic> data;

  MyObject({
    required this.id,
    required this.name,
    required this.data,
  });

  factory MyObject.fromjson (Map<String, dynamic> json){
    return MyObject(
      id: int.parse(json["id"].toString()),
      name: json["name"],
      data: json["data"] != null ? Map<String,dynamic>.from(json["data"]) : {},
    );
  }}  