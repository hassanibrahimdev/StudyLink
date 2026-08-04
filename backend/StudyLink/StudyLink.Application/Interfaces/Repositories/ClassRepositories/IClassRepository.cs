
using StudyLink.Application.DTOs.ClassDTOs;
using StudyLink.Domain.Entities;

namespace StudyLink.Application.Interfaces.Repositories.ClassRepositories
{
    public interface IClassRepository
    {
        public Task<bool> ExistsByJoinCode(string joinCode);
        public Task<bool> ExistsById(Guid id);

        public Task<Class> SaveAsync(CreateClassDTO createClassDto);
        public Task<Class?> GetByJoinCodeAsync(string joinCode);
        public Task<List<Class>> getUserClasses(Guid userId);
        public Task<Class?> GetById(Guid id);

        public Task UpdateAsync(Class c);
        public Task DeleteAsync(Guid id);
    }
}
