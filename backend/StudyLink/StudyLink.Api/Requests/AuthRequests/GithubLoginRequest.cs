namespace StudyLink.Api.Requests.AuthRequests
{
    public class GithubLoginRequest
    {
        required public string Code { get; set; }
        required public string Platform { get; set; }
    }
}
