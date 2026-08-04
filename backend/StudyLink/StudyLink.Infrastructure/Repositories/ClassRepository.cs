using Microsoft.EntityFrameworkCore;
using StudyLink.Application.DTOs.ClassDTOs;
using StudyLink.Application.Interfaces.Repositories.ClassRepositories;
using StudyLink.Domain.Entities;
using StudyLink.Infrastructure.Persistence;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Infrastructure.Repositories
{
    public class ClassRepository : IClassRepository
    {

        private readonly StudyLinkDbContext _context;
        public ClassRepository(StudyLinkDbContext context)
        {
            _context = context;
        }

        public async Task<bool> ExistsByJoinCode(string joinCode)
        {
            return await _context.Classes.AnyAsync(x => x.JoinCode == joinCode);
        }

        public async Task<bool> ExistsById(Guid id)
        {
            return await _context.Classes.AnyAsync(x => x.Id == id);
        }


        public async Task<Class> SaveAsync(CreateClassDTO dto)
        {
            Class c = new Class
            {
                Name = dto.Name,
                Description = dto.Description,
                JoinCode = dto.JoinCode,
                IsPrivate = false,
                CreatedAt = DateTime.UtcNow,
                IsArchived = false,
                OwnerId = dto.OwnerId
            };

            await _context.Classes.AddAsync(c);
            await _context.SaveChangesAsync();
            return c;
        }
        public async Task<List<Class>> getUserClasses(Guid userId)
        {
            List<Class> classes = await _context.ClassMembers
                .Where(cm => cm.UserId == userId)
                .Select(cm => cm.Class)
                .ToListAsync();
            return classes;
        }

        public async Task<Class?> GetByJoinCodeAsync(string joinCode)
        {
            return await _context.Classes.FirstOrDefaultAsync(x => x.JoinCode == joinCode);
        }

        public async Task<Class?> GetById(Guid id)
        {
            return await _context.Classes.FirstOrDefaultAsync(x => x.Id == id);
        }

        public async Task UpdateAsync(Class c)
        {
            _context.Classes.Update(c);
            await _context.SaveChangesAsync();
        }

        public async Task DeleteAsync(Guid id)
        {
            var c = await GetById(id);
            if (c != null)
            {
                _context.Classes.Remove(c);
                await _context.SaveChangesAsync();
            }
        }
    }
}
