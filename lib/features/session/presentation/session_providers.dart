import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:snowtracker/features/session/presentation/session_controller.dart';
import 'package:snowtracker/features/session/presentation/session_view_state.dart';

final sessionControllerProvider =
    NotifierProvider<SessionController, SessionViewState>(
      SessionController.new,
    );
