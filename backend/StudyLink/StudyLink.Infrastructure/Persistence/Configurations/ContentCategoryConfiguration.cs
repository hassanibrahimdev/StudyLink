using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Builders;
using StudyLink.Domain.Entities;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Infrastructure.Persistence.Configurations
{
    public class ContentCategoryConfiguration : IEntityTypeConfiguration<ContentCategory>
    {
        public void Configure(EntityTypeBuilder<ContentCategory> builder)
        {

            builder.ToTable("ContentCategories");

            builder.HasKey(x => x.Id);


            builder.Property(x => x.Name)
                .IsRequired()
                .HasMaxLength(25);
            builder.Property(x => x.Description)
            .HasMaxLength(500);

            builder.HasIndex(x => new { x.ClassId, x.Name }).IsUnique();

            builder.HasOne(x => x.Class)
            .WithMany(x => x.ContentCategories)
            .HasForeignKey(x => x.ClassId)
            .OnDelete(DeleteBehavior.Cascade);
        }
    }
}
