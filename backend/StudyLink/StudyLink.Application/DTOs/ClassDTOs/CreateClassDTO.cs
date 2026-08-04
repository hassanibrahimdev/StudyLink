using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Application.DTOs.ClassDTOs
{
    public class CreateClassDTO
    {
        public Guid OwnerId { get; set; }
        public string Name { get; set; }
        public string? Description { get; set; }
        public bool IsPrivate { get; set; }
        public string JoinCode { get; set; }

    }
}
