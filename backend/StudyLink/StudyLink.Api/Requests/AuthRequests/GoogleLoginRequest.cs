using System.ComponentModel.DataAnnotations;

namespace StudyLink.Api.Requests.AuthRequests
{
    public class GoogleLoginRequest
    {
        public string? Code { get; set; }
        public string? idToken { get; set; }
    }
}
