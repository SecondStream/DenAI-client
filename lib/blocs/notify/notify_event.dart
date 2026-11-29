part of 'notify_bloc.dart';

abstract class NotifyEvent {}

class ErrorOccurredEvent extends NotifyEvent {
  final ErrType type;
  final Object? error;
  final StackTrace? stackTrace;

  ErrorOccurredEvent({required this.type, this.error, this.stackTrace}) {
    if (error != null) {
      AppLogger.error('ErrorOccurredEvent: ${type.name}', error: error, stackTrace: stackTrace);
    }
  }
}

class NotifyInfoEvent extends NotifyEvent {
  final String message;

  NotifyInfoEvent({required this.message});
}

class ChatReceivedNotifyEvent extends NotifyEvent {
  final WSMessageChat message;

  ChatReceivedNotifyEvent({required this.message});
}
