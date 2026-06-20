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
    public class UserConfiguration : IEntityTypeConfiguration<User>
    {
        public void Configure(EntityTypeBuilder<User> builder)
        {
            builder.HasKey(x => x.Id);

            builder.Property(x => x.FirstName).IsRequired()
                .HasMaxLength(20);

            builder.Property(x => x.LastName).IsRequired()
                .HasMaxLength(20);

            builder.Property(x => x.Username).IsRequired()
                .HasMaxLength(20);
            builder.HasIndex(x => x.Username)
                .IsUnique();


            builder.Property(x => x.Email).IsRequired()
                .HasMaxLength(100);
            builder.HasIndex(x => x.Email)
                .IsUnique();

            builder.Property(x => x.Bio).HasMaxLength(300);


            builder.Property(x => x.Provider)
                .HasConversion<string>();
            builder.Property(x => x.Role)
                .HasConversion<string>();
            builder.Property(x => x.Status)
                .HasConversion<string>();
        }
    }
}
