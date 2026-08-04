using StudyLink.Domain.Enums;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Domain.Entities
{
    public class ClassMember
    {
        public Guid Id { get; set; }
        public Guid ClassId { get; set; }
        public Guid UserId { get; set; }
        public ClassMemberRole Role { get; set; } = ClassMemberRole.Student;
        public DateTime JoinedAt { get; set; } = DateTime.UtcNow;
        public Class Class { get; set; } = null!;
        public User User { get; set; } = null!;
    }
}
