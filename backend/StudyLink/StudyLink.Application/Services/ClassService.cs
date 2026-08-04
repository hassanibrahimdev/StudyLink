using StudyLink.Application.DTOs.ClassDTOs;
using StudyLink.Application.Exceptions.ClassExceptions;
using StudyLink.Application.Interfaces.Repositories.ClassRepositories;
using StudyLink.Application.Interfaces.Services;
using StudyLink.Domain.Entities;
using StudyLink.Domain.Enums;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Application.Services
{
    public class ClassService : IClassService
    {
        private const string Characters = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789";
        string? joinCode;

        private readonly IClassRepository _classRepository;
        private readonly IClassMemberRepository _classMemberRepository;
        private readonly IJoinRequestRepository _joinRequestRepository;
        private readonly IUnitOfWork _unitOfWork;
        private readonly IContentCategoryRepository _contentCategoryRepository;
        public ClassService(IClassRepository classRepository, IClassMemberRepository classMemberRepository, IJoinRequestRepository joinRequestRepository, IUnitOfWork unitOfWork, IContentCategoryRepository contentCategoryRepository)
        {
            _classRepository = classRepository;
            _classMemberRepository = classMemberRepository;
            _joinRequestRepository = joinRequestRepository;
            _unitOfWork = unitOfWork;
            _contentCategoryRepository = contentCategoryRepository;
        }
        public async Task CreateClassAsync(Guid ownerId, string name, string? description, bool isPrivate)
        {
            await _unitOfWork.ExecuteTransactionAsync(async () =>
            {

                do
                {
                    joinCode = GenerateJoinCode();
                }
                while (await _classRepository.ExistsByJoinCode(joinCode));
                DateTime now = DateTime.UtcNow;
                CreateClassDTO createClassDTO = new CreateClassDTO
                {
                    OwnerId = ownerId,
                    Name = name,
                    Description = description,
                    IsPrivate = isPrivate,
                    JoinCode = joinCode,
                    
                };
                Class c = await _classRepository.SaveAsync(createClassDTO);

                CreateClassMemberDTO createClassMemberDTO = new CreateClassMemberDTO
                {
                    ClassId = c.Id,
                    UserId = ownerId,
                    Role = ClassMemberRole.Owner,
                    JoinedAt = now
                };
                await _classMemberRepository.SaveAsync(createClassMemberDTO);

                var categories = new List<CreateContentCategoryDTO>
                    {
                        new()
                        {
                            ClassId = c.Id,
                            Name = "Chat",
                            CreatedAt = now
                        },
                        new()
                        {
                            ClassId = c.Id,
                            Name = "Announcements",
                            Description = "Class announcements",
                            CreatedAt = now
                        },
                        new()
                        {
                            ClassId = c.Id,
                            Name = "Resources",
                            Description = "Class resources",
                            CreatedAt = now
                        }
                    };

                foreach (var category in categories)
                {
                    await _contentCategoryRepository.SaveAsync(category);
                }
            });

        }

        public string GenerateJoinCode(int length = 8)
        {
            var result = new char[length];

            for (int i = 0; i < length; i++)
            {
                result[i] = Characters[RandomNumberGenerator.GetInt32(Characters.Length)];
            }

            return new string(result);
        }

        public async Task<List<Class>> getUserClasses(Guid userId)
        {
            return await _classRepository.getUserClasses(userId);
        }

        public async Task JoinClass(Guid userId, string joinCode)
        {
            Class? c = await _classRepository.GetByJoinCodeAsync(joinCode);
            if (c == null)
            {
                throw new ClassNotFoundException();
            }
            if (await _classMemberRepository.ExistsByClassIdAndUserId(c.Id, userId))
            {
                throw new UserAlreadyMemberException();
            }
            if (!c.IsPrivate)
            {
                CreateClassMemberDTO createClassMemberDTO = new CreateClassMemberDTO
                {
                    ClassId = c.Id,
                    UserId = userId,
                    Role = ClassMemberRole.Student,
                    JoinedAt = DateTime.UtcNow
                };
                await _classMemberRepository.SaveAsync(createClassMemberDTO);
                return;
            }

            CreateJoinRequestDTO dto = new CreateJoinRequestDTO
            {
                ClassId = c.Id,
                UserId = userId,
                Status = JoinRequestStatus.Pending,
                RequestedAt = DateTime.UtcNow,

            };
            await _joinRequestRepository.SaveAsync(dto);
        }

        public async Task LeaveClass(Guid userId, Guid classId)
        {
            Random random = new Random();
            await _unitOfWork.ExecuteTransactionAsync(async () =>
            {
                Class? c = await _classRepository.GetById(classId);

                if (c == null)
                    throw new ClassNotFoundException();
                User? newOwner;

                if (c.OwnerId == userId)
                {
                    List<User> admins = await _classMemberRepository.GetAdminsByClassId(classId);
                    if (admins.Count != 0)
                    {
                        int randomIndex = random.Next(admins.Count);
                        newOwner = admins[randomIndex];
                    }
                    else

                    {
                        List<User> students = await _classMemberRepository.GetStudentsByClassId(classId);
                        Console.WriteLine(students);
                        if (students.Count != 0)
                        {
                            int randomIndex = random.Next(students.Count);
                            newOwner = students[randomIndex];
                        }
                        else
                        {
                            await _classRepository.DeleteAsync(classId);
                            return;
                        }
                    }
                    c.OwnerId = newOwner.Id;
                    await _classRepository.UpdateAsync(c);
                }
                // remove member
                await _classMemberRepository.DeleteByClassIdAndUserId(classId, userId);
            });
        }

        public async Task<List<ContentCategory>> GetClassContentCategories(Guid classId)
        {
            if (!await _classRepository.ExistsById(classId))
            {
                throw new ClassNotFoundException();
            }
            return await _contentCategoryRepository.GetAllByClassIdAsync(classId);

        }

        public async Task CreateContentCategory(Guid classId, string name, string? description)
        {
            if (!await _classRepository.ExistsById(classId))
            {
                throw new ClassNotFoundException();
            }

            CreateContentCategoryDTO createContentCategoryDTO = new CreateContentCategoryDTO
            {
                ClassId = classId,
                Name = name,
                Description = description,
                CreatedAt = DateTime.UtcNow
            };

            await _contentCategoryRepository.SaveAsync(createContentCategoryDTO);
        }

        public async Task<ClassMember> GetClassMember(Guid userId, Guid classId)
        {
            return await _classMemberRepository.GetByClassIdAndUserId(classId, userId);

        }
    }
}
