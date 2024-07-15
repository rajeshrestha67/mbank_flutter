class EventResponseDetails {
  EventResponseDetails({
    num? id,
    String? title,
    String? description,
    dynamic webUrl,
    dynamic imageUrl,
    String? service,
    dynamic destination,
    String? serviceIdentifier,
    String? buttonLabel,
    bool? webService,}){
    _id = id;
    _title = title;
    _description = description;
    _webUrl = webUrl;
    _imageUrl = imageUrl;
    _service = service;
    _destination = destination;
    _serviceIdentifier = serviceIdentifier;
    _buttonLabel = buttonLabel;
    _webService = webService;
  }

  EventResponseDetails.fromJson(dynamic json) {
    _id = json['id'];
    _title = json['title'];
    _description = json['description'];
    _webUrl = json['webUrl'];
    _imageUrl = json['imageUrl'];
    _service = json['service'];
    _destination = json['destination'];
    _serviceIdentifier = json['serviceIdentifier'];
    _buttonLabel = json['buttonLabel'];
    _webService = json['webService'];
  }
  num? _id;
  String? _title;
  String? _description;
  dynamic _webUrl;
  dynamic _imageUrl;
  String? _service;
  dynamic _destination;
  String? _serviceIdentifier;
  String? _buttonLabel;
  bool? _webService;
  EventResponseDetails copyWith({  num? id,
    String? title,
    String? description,
    dynamic webUrl,
    dynamic imageUrl,
    String? service,
    dynamic destination,
    String? serviceIdentifier,
    String? buttonLabel,
    bool? webService,
  }) => EventResponseDetails(  id: id ?? _id,
    title: title ?? _title,
    description: description ?? _description,
    webUrl: webUrl ?? _webUrl,
    imageUrl: imageUrl ?? _imageUrl,
    service: service ?? _service,
    destination: destination ?? _destination,
    serviceIdentifier: serviceIdentifier ?? _serviceIdentifier,
    buttonLabel: buttonLabel ?? _buttonLabel,
    webService: webService ?? _webService,
  );
  num? get id => _id;
  String? get title => _title;
  String? get description => _description;
  dynamic get webUrl => _webUrl;
  dynamic get imageUrl => _imageUrl;
  String? get service => _service;
  dynamic get destination => _destination;
  String? get serviceIdentifier => _serviceIdentifier;
  String? get buttonLabel => _buttonLabel;
  bool? get webService => _webService;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['title'] = _title;
    map['description'] = _description;
    map['webUrl'] = _webUrl;
    map['imageUrl'] = _imageUrl;
    map['service'] = _service;
    map['destination'] = _destination;
    map['serviceIdentifier'] = _serviceIdentifier;
    map['buttonLabel'] = _buttonLabel;
    map['webService'] = _webService;
    return map;
  }

}