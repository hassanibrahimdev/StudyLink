import 'package:study_link/features/auth/domain/services/github_auth_service.dart';
import 'package:web/web.dart' as web;

class GithubAuthServiceWebImpl extends GithubAuthService {
  @override
  Future<void> signIn() async {
    final url =
        "https://github.com/login/oauth/authorize"
        "?client_id=Ov23liDn3vrK1O0BjIxV"
        "&redirect_uri=http://localhost:5000/github-callback"
        "&scope=read:user user:email"
        "&prompt=login";

    web.window.location.href = url;
  }
}

GithubAuthService createGithubAuthService() {
  return GithubAuthServiceWebImpl();
}
