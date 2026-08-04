using StudyLink.Domain.Enums;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Domain.Entities
{
    public class User
    {
        public Guid Id {  get; set; }

        public string FirstName { get; set; } = string.Empty;
        public string LastName { get; set; }= string.Empty;
        public string Username {  get; set; } = string.Empty;
        public string Email { get; set; } = string.Empty;
        public string? Password {  get; set; }
        public bool EmailConfirmed { get; set; } = false;
        public AuthProvider Provider { get; set; } = AuthProvider.Local;
        public string? ProviderId { get; set; }
        public string? ProfileImageUrl {  get; set; }
        public string? Bio {  get; set; }
        public PlatformRole Role { get; set; } = PlatformRole.User;
        public UserStatus Status { get; set; } = UserStatus.Active;
        public bool IsDeleted { get; set; } = false;
        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
        public DateTime? UpdatedAt {  get; set; }
        public DateTime? LastLoginAt {  get; set; }
        public DateTime? RestrictedUntil { get; set; }
        public ICollection<UserSession> UserSessions { get; set; } = new List<UserSession>();
        public VerifyEmail VerifyEmail { get; set; } = null!;
        public ICollection<Class> OwnedClasses { get; set; } = [];

        public ICollection<ClassMember> ClassMemberships { get; set; } = [];

        public ICollection<JoinRequest> JoinRequests { get; set; } = [];

        public ICollection<JoinRequest> ReviewedJoinRequests { get; set; } = [];
        public ICollection<Content> UploadedContents { get; set; } = [];
    }
}
