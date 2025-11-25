class WeatherApi {
    WeatherApi({
        required this.location,
        required this.current,
    });

    final Location? location;
    final Current? current;

    WeatherApi copyWith({
        Location? location,
        Current? current,
    }) {
        return WeatherApi(
            location: location ?? this.location,
            current: current ?? this.current,
        );
    }

    factory WeatherApi.fromJson(Map<String, dynamic> json) {
        return WeatherApi(
            location: json["location"] == null ? null : Location.fromJson(json["location"]),
            current: json["current"] == null ? null : Current.fromJson(json["current"]),
        );
    }

    Map<String, dynamic> toJson() => {
        "location": location?.toJson(),
        "current": current?.toJson(),
    };

    @override
    String toString() {
        return "$location, $current, ";
    }
}

class Current {
    Current({
        required this.tempC,
        required this.condition,
        required this.windKph,
        required this.humidity,
        required this.visKm,
        required this.uv,
    });

    final num? tempC;
    final Condition? condition;
    final num? windKph;
    final int? humidity;
    final num? visKm;
    final num? uv;

    Current copyWith({
        num? tempC,
        Condition? condition,
        num? windKph,
        int? humidity,
        num? visKm,
        num? uv,
    }) {
        return Current(
            tempC: tempC ?? this.tempC,
            condition: condition ?? this.condition,
            windKph: windKph ?? this.windKph,
            humidity: humidity ?? this.humidity,
            visKm: visKm ?? this.visKm,
            uv: uv ?? this.uv,
        );
    }

    factory Current.fromJson(Map<String, dynamic> json) {
        return Current(
            tempC: json["temp_c"],
            condition: json["condition"] == null ? null : Condition.fromJson(json["condition"]),
            windKph: json["wind_kph"],
            humidity: json["humidity"],
            visKm: json["vis_km"],
            uv: json["uv"],
        );
    }

    Map<String, dynamic> toJson() => {
        "temp_c": tempC,
        "condition": condition?.toJson(),
        "wind_kph": windKph,
        "humidity": humidity,
        "vis_km": visKm,
        "uv": uv,
    };

    @override
    String toString() {
        return " $tempC, $condition, $windKph, $humidity, $visKm, $uv, ";
    }
}

class Condition {
    Condition({
        required this.text,
    });

    final String? text;

    Condition copyWith({
        String? text,
    }) {
        return Condition(
            text: text ?? this.text,
        );
    }

    factory Condition.fromJson(Map<String, dynamic> json) {
        return Condition(
            text: json["text"],
        );
    }

    Map<String, dynamic> toJson() => {
        "text": text,
    };

    @override
    String toString() {
        return "$text, ";
    }
}

class Location {
    Location({
        required this.name,
        required this.country,
        this.localtime,
    });

    final String? name;
    final String? country;
    final String? localtime;

    Location copyWith({
        String? name,
        String? country,
        String? localtime,
    }) {
        return Location(
            name: name ?? this.name,
            country: country ?? this.country,
            localtime: localtime ?? this.localtime,
        );
    }

    factory Location.fromJson(Map<String, dynamic> json) {
        return Location(
            name: json["name"],
            country: json["country"],
            localtime: json["localtime"],
        );
    }

    Map<String, dynamic> toJson() => {
        "name": name,
        "country": country,
        "localtime": localtime,
    };

    @override
    String toString() {
        return "$name, $country ";
    }
}