// Interface pour les objets pouvant être sérialisés en JSON
abstract class JsonSerializable {
  Map<String, dynamic> toJson();
}
