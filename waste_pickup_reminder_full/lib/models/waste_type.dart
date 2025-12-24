class WasteType {
  final String id;
  final String name;
  WasteType({required this.id, required this.name});

  static List<WasteType> sample() => [
        WasteType(id: 'organic', name: 'Organic'),
        WasteType(id: 'plastic', name: 'Plastic'),
        WasteType(id: 'paper', name: 'Paper'),
        WasteType(id: 'metal', name: 'Metal'),
      ];
}
