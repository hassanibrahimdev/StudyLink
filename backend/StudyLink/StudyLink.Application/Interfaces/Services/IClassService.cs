using StudyLink.Domain.Entities;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Application.Interfaces.Services
{
    public interface IClassService
    {
        public Task CreateClassAsync(Guid ownerId, string name, string? description, bool isPrivate);
        public Task<List<Class>> getUserClasses(Guid userId);

        public Task JoinClass(Guid userId, string joinCode);
        public Task LeaveClass(Guid userId, Guid classId);
        public Task<List<ContentCategory>> GetClassContentCategories(Guid classId);
        public Task<ClassMember> GetClassMember(Guid userId,Guid classId);
        public Task CreateContentCategory(Guid classId, string name, string? description);
        
    }
}
