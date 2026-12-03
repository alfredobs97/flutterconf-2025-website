/// Data models ported from `src/types/index.ts` and `src/lib/agenda-data.ts`.
library;

class Socials {
  const Socials({this.twitter, this.linkedin});

  final String? twitter;
  final String? linkedin;
}

class Speaker {
  const Speaker({
    required this.name,
    required this.title,
    required this.company,
    required this.avatarUrl,
    required this.bio,
    required this.talkTitle,
    required this.talkAbstract,
    required this.socials,
  });

  final String name;
  final String title;
  final String company;
  final String avatarUrl;
  final String bio;
  final String talkTitle;

  /// May contain `\n` line breaks (paragraphs).
  final String talkAbstract;
  final Socials socials;
}

class CommunitySpeaker {
  const CommunitySpeaker({required this.name, required this.title, required this.avatarUrl, required this.socials});

  final String name;
  final String title;
  final String avatarUrl;
  final Socials socials;
}

enum AgendaEventType { talk, workshop, panel, breakEvent }

class AgendaEvent {
  const AgendaEvent({
    required this.time,
    required this.title,
    required this.type,
    required this.duration,
    this.speaker,
  });

  /// Start time `HH:mm`.
  final String time;
  final String title;
  final String? speaker;
  final AgendaEventType type;

  /// Minutes.
  final int duration;
}

enum SessionType { session, breakSession, event }

enum SessionTrack { morning, afternoon }

/// Agenda entry of an edition (`Edition.agenda`).
class Session {
  const Session({
    required this.time,
    required this.title,
    required this.type,
    required this.track,
    this.speaker,
    this.role,
    this.imageUrl,
    this.descriptionKey,
    this.language,
  });

  /// e.g. `09:00 - 09:30`.
  final String time;
  final String title;
  final String? speaker;
  final String? role;
  final String? imageUrl;

  /// Translation key, e.g. `edition2026.agenda.sessions.ivannaDesc` (use `context.t`).
  final String? descriptionKey;
  final SessionType type;
  final SessionTrack track;

  /// `es` or `en` (language of the talk).
  final String? language;
}
