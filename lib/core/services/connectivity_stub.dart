import 'dart:async';

/// Non-web fallback connectivity stream (assumes online).
Stream<bool> watchOnlineStatus() => Stream<bool>.value(true);
bool getCurrentOnlineStatus() => true;
