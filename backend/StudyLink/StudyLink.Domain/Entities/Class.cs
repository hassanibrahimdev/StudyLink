using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Domain.Entities
{
    public class Class
    {
        public Guid Id { get; set; }
        public Guid OwnerId { get; set; }
        public string Name { get; set; } = string.Empty;
        public string? Description { get; set; }
        public required string JoinCode { get; set; }
        public bool IsPrivate { get; set; } = true;
        public bool IsArchived { get; set; } = false;
        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
        public DateTime? LastUpdatedAt { get; set; }
        public User Owner { get; set; } = null!;
        public ICollection<ClassMember> Members { get; set; } = [];
        public ICollection<JoinRequest> JoinRequests { get; set; } = [];
        public ICollection<ContentCategory> ContentCategories { get; set; } = [];
        public ICollection<Content> Contents { get; set; } = [];

    }
}
