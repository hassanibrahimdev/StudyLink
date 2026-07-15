using StudyLink.Domain.Entities;
using StudyLink.Domain.Enums;

namespace StudyLink.Api.Responses.AuthResponses
{
    public class UserResponse
    {
        public Guid Id { get; set; }
        public required string FirstName { get; set; }
        public required string LastName { get; set; }
        public required string Username { get; set; } 
        public required string Email { get; set; } 
        public string? ProfileImageUrl { get; set; }
        public string? Bio { get; set; }
        public required PlatformRole Role { get; set; } 
        public required UserStatus Status { get; set; }
        public required DateTime CreatedAt { get; set; } 
        public DateTime? LastLoginAt { get; set; }
    }
}
