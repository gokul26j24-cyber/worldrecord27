import 'package:material_ui/material_ui.dart';

import 'app.dart';
import 'providers/bookmarks_provider.dart';
import 'providers/settings_provider.dart';
import 'providers/user_progress_provider.dart';
import 'services/offline_content_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SettingsStore.instance.load();
  await OfflineContentService.instance.ensureCached();
  await BookmarksStore.instance.load();
  await UserProgressStore.instance.load();
  runApp(const FreediaApp());
}
