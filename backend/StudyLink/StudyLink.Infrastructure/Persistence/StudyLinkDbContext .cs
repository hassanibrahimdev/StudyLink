using Microsoft.EntityFrameworkCore;
using StudyLink.Domain.Entities;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Infrastructure.Persistence
{
    public class StudyLinkDbContext : DbContext
    {
        public StudyLinkDbContext(DbContextOptions<StudyLinkDbContext> options) : base(options) { }

        public DbSet<User> Users => Set<User>();
        public DbSet<UserSession> UserSessions => Set<UserSession>();
        public DbSet<VerifyEmail> VerifyEmails => Set<VerifyEmail>();
        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            modelBuilder.ApplyConfigurationsFromAssembly(
                typeof(StudyLinkDbContext).Assembly);

            base.OnModelCreating(modelBuilder);
        }

    }
}
