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
    public class ClassMemberConfiguration : IEntityTypeConfiguration<ClassMember>
    {
        public void Configure(EntityTypeBuilder<ClassMember> builder)
        {
            builder.ToTable("ClassMembers");

            builder.HasKey(x => x.Id);

            builder.Property(x => x.Role)
                .HasConversion<string>();

            builder.Property(x => x.JoinedAt)
                .IsRequired();

            builder.HasIndex(x => new { x.ClassId, x.UserId })
                .IsUnique();

            builder.HasOne(x => x.Class)
                .WithMany(x => x.Members)
                .HasForeignKey(x => x.ClassId)
                .OnDelete(DeleteBehavior.Cascade);

            builder.HasOne(x => x.User)
                .WithMany(x => x.ClassMemberships)
                .HasForeignKey(x => x.UserId)
                .OnDelete(DeleteBehavior.Cascade);
        }
    }
}
