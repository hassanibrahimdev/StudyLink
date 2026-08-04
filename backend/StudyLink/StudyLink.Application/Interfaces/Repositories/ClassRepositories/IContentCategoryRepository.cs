using StudyLink.Application.DTOs.ClassDTOs;
using StudyLink.Domain.Entities;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Application.Interfaces.Repositories.ClassRepositories
{
    public interface IContentCategoryRepository
    {
        public Task<ContentCategory> SaveAsync(CreateContentCategoryDTO dto);
        public Task<List<ContentCategory>> GetAllByClassIdAsync(Guid classId);
        
    }
}
