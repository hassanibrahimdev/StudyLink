using StudyLink.Domain.Enums;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Domain.Entities
{
    public class Content
    {
        public Guid Id { get; set; }

        public Guid ClassId { get; set; }
        public Guid CategoryId { get; set; }
        public Guid UploadedBy { get; set; }


        public string Title { get; set; }
        public string? Description { get; set; }

        public string? FileName { get; set; }
        public string? FileType { get; set; }
        public string? FileUrl { get; set; }
        public long? FileSize { get; set; }

        public ContentVisibility Visibility { get; set; } = ContentVisibility.Everyone;
        public bool IsPinned { get; set; } = false;

        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
        public DateTime? UpdatedAt { get; set; }


        public ContentCategory Category { get; set; } = null!;
        public Class Class { get; set; } = null!;
        public User UploadedByUser { get; set; } = null!;
    }
}
