// To parse this JSON data, do
//
//     final register = registerFromJson(jsonString);

import 'dart:convert';

RegisterModel RegisterModelFromJson(String str) => RegisterModel.fromJson(json.decode(str));

String RegisterModelToJson(RegisterModel data) => json.encode(data.toJson());

class RegisterModel {
    bool status;
    String message;

    RegisterModel({
        required this.status,
        required this.message,
    });

    factory RegisterModel.fromJson(Map<String, dynamic> json) => RegisterModel(
        status: json["status"],
        message: json["message"],
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
    };
}
