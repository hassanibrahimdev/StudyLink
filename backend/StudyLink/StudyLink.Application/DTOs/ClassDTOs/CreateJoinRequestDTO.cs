using StudyLink.Domain.Enums;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Application.DTOs.ClassDTOs
{
    public class CreateJoinRequestDTO
    {
        public Guid ClassId { get; set; }
        public Guid UserId { get; set; }
        public JoinRequestStatus Status { get; set; } = JoinRequestStatus.Pending;
        public DateTime RequestedAt { get; set; } = DateTime.UtcNow;
    }
}
