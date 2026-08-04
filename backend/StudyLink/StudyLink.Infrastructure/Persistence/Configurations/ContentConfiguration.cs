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
    public class ContentConfiguration : IEntityTypeConfiguration<Content>
    {
        public void Configure(EntityTypeBuilder<Content> builder)
        {
            builder.ToTable("Contents");

            builder.HasKey(x => x.Id);

            builder.Property(x => x.Title)
                .IsRequired()
                .HasMaxLength(100);

            builder.Property(x => x.Description)
                .HasMaxLength(500);

            
            builder.Property(x => x.FileName)
                .HasMaxLength(255);

            builder.Property(x => x.FileType)
                .HasMaxLength(100);

            builder.Property(x => x.FileUrl)
                .HasMaxLength(2048);

            builder.Property(x => x.Visibility)
                .IsRequired();

            builder.Property(x => x.IsPinned)
                .IsRequired();

            builder.HasOne(x => x.Class)
                .WithMany(x => x.Contents)
                .HasForeignKey(x => x.ClassId)
                .OnDelete(DeleteBehavior.Cascade);

            builder.HasOne(x => x.Category)
                .WithMany(x => x.Contents)
                .HasForeignKey(x => x.CategoryId)
                .OnDelete(DeleteBehavior.Cascade);

            builder.HasOne(x => x.UploadedByUser)
                .WithMany(x => x.UploadedContents)
                .HasForeignKey(x => x.UploadedBy)
                .OnDelete(DeleteBehavior.Restrict);
            builder.HasIndex(x => new { x.ClassId, x.CategoryId });
            builder.HasIndex(x => new { x.ClassId, x.IsPinned });
            builder.HasIndex(x => x.ClassId);

            builder.HasIndex(x => x.CategoryId);

            builder.HasIndex(x => x.UploadedBy);

            builder.HasIndex(x => x.CreatedAt);


        }
    }
}
