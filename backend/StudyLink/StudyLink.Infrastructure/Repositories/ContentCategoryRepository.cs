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
    public class ContentCategoryRepository : IContentCategoryRepository
    {
        private readonly StudyLinkDbContext _dbContext;

        public ContentCategoryRepository(StudyLinkDbContext dbContext)
        {
            _dbContext = dbContext;
        }

        public async Task<List<ContentCategory>> GetAllByClassIdAsync(Guid classId)
        {
            List<ContentCategory> categories = await _dbContext.ContentCategories
                .AsNoTracking()
                .Where(c => c.ClassId == classId)
                .OrderBy(c => c.CreatedAt)
                .ToListAsync();
            return categories;
        }

        public async Task<ContentCategory> SaveAsync(CreateContentCategoryDTO dto)
        {
            ContentCategory category = new ContentCategory
            {
                ClassId = dto.ClassId,
                Name = dto.Name,
                Description = dto.Description,
                CreatedAt = DateTime.UtcNow
            };
            await _dbContext.ContentCategories.AddAsync(category);
            await _dbContext.SaveChangesAsync();
            return category;
        }
    }
}
