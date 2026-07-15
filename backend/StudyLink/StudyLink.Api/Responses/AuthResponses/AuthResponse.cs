using StudyLink.Domain.Entities;

namespace StudyLink.Api.Responses.AuthResponses
{
    public class AuthResponse
    {
        public required UserResponse User {  get; set; }
        public required string RefreshToken { get; set; }
        public required string AccessToken { get; set; }
    }
}