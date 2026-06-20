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
    public class VerifyCodeConfiguration : IEntityTypeConfiguration<VerifyEmail>
    {
        public void Configure(EntityTypeBuilder<VerifyEmail> builder)
        {
            builder.HasKey(x => x.Id);

            builder.Property(x => x.Code)
                .IsRequired()
                .HasMaxLength(10);
            builder.HasOne(x => x.User)
                .WithOne(x => x.VerifyEmail)
                .HasForeignKey<VerifyEmail>(x => x.UserId)
                .OnDelete(DeleteBehavior.Cascade);

            builder.HasIndex(x => x.UserId)
               .IsUnique();

        }
    }
}
