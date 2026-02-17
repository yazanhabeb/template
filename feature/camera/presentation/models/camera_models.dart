class CameraFilter {
  final String name;
  final String id;
  final String icon;

  CameraFilter({
    required this.name,
    required this.id,
    required this.icon,
  });
}

class EventCamera {
  final String eventId;
  final String eventName;
  final int guestCount;
  final String? eventImage;
  final int shotsRemaining;
  final bool allowMessages;

  EventCamera({
    required this.eventId,
    required this.eventName,
    required this.guestCount,
    this.allowMessages=false,
    this.eventImage,
    this.shotsRemaining = 8,
  });
}

class CameraMediaState {
  final String eventId;
  final List<AddedMedia> addedMedias;
  final List<String> removedMedias;
  final bool itOpened;
  final int shotsRemaining;

  CameraMediaState({
    required this.eventId,
    required this.addedMedias,
    required this.removedMedias,
    this.itOpened = false,
    this.shotsRemaining = 0,
  });

  CameraMediaState copyWith({
    String? eventId,
    List<AddedMedia>? addedMedias,
    List<String>? removedMedias,
    bool? itOpened,
    int? shotsRemaining,
  }) {
    return CameraMediaState(
      eventId: eventId ?? this.eventId,
      addedMedias: addedMedias ?? this.addedMedias,
      removedMedias: removedMedias ?? this.removedMedias,
      itOpened: itOpened ?? this.itOpened,
      shotsRemaining: shotsRemaining ?? this.shotsRemaining,
    );
  }
}

class AddedMedia {
  final String mediaId;
  final String type;
  final int durationSeconds;
  final String message;
  final String path;

  AddedMedia({
    required this.mediaId,
    required this.type,
    required this.durationSeconds,
    required this.message,
    required this.path,
  });

  AddedMedia copyWith({
    String? mediaId,
    String? type,
    int? durationSeconds,
    String? message,
    String? path,
  }) {
    return AddedMedia(
      mediaId: mediaId ?? this.mediaId,
      type: type ?? this.type,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      message: message ?? this.message,
      path: path ?? this.path,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'mediaId': mediaId,
      'type': type,
      'durationSeconds': durationSeconds,
      'message': message,
      'path': path,
    };
  }
}
