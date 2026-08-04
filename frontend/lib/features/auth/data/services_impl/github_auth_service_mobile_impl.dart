import 'package:study_link/features/auth/domain/services/github_auth_service.dart';
import 'package:url_launcher/url_launcher.dart';

class GithubAuthServiceMobileImpl extends GithubAuthService {
  @override
  Future<void> signIn() async {
    final uri = Uri.https(
      "github.com",
      "/login/oauth/authorize",
      {
        "client_id": "Ov23lipTuCCMWHVlHlUm",
        "redirect_uri": "studylink://app/github-callback",
        "scope": "read:user user:email",
        "state": DateTime.now().millisecondsSinceEpoch.toString(),
      },
    );

    final launched = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );

    if (!launched) {
      throw Exception("Could not open GitHub.");
    }
  }
}

GithubAuthService createGithubAuthService() {
  return GithubAuthServiceMobileImpl();
}
