using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using StudyLink.Api.Requests.ClassRequests;
using StudyLink.Api.Responses;
using StudyLink.Api.Responses.ClassResponses;
using StudyLink.Application.Exceptions;
using StudyLink.Application.Exceptions.ClassExceptions;
using StudyLink.Application.Interfaces.Services;
using StudyLink.Domain.Entities;
using StudyLink.Domain.Enums;
using System.Security.Claims;

namespace StudyLink.Api.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    [Authorize]
    public class ClassController : ControllerBase
    {
        private readonly IClassService _classService;
        public ClassController(IClassService classService)
        {
            _classService = classService;
        }

        [HttpGet("{v}")]
        public async Task<IActionResult> GetUserClasses([FromRoute] string v)
        {
            if (v != "1")
            {
                throw new InvalidApiVersionException();
            }
            var userId = User.FindFirstValue(ClaimTypes.NameIdentifier);

            if (userId == null)
            {
                return Unauthorized();
            }

            Guid userGuid = Guid.Parse(userId);
            var classes = await _classService.getUserClasses(userGuid);
            List<GetUserClassesResponse> response = classes
                .Select(c => new GetUserClassesResponse
                {
                    Id = c.Id,
                    Name = c.Name,
                    Description = c.Description,
                    JoinCode = c.JoinCode,
                    IsPrivate = c.IsPrivate,
                    IsArchived = c.IsArchived,
                    CreatedAt = c.CreatedAt
                })
                .ToList();

            return Ok(response);
        }

        [HttpPost("{v}")]
        public async Task<IActionResult> CreateClass([FromRoute] string v, [FromBody] CreateClassRequest request)
        {
            if (v != "1")
            {
                throw new InvalidApiVersionException();
            }
            var userId = User.FindFirstValue(ClaimTypes.NameIdentifier);

            if (userId == null)
            {
                return Unauthorized();
            }
            Guid userGuid = Guid.Parse(userId);
            await _classService.CreateClassAsync(userGuid, request.Name, request.Description, request.IsPrivate);

            return Ok();
        }

        [HttpPost("{v}/join")]
        public async Task<IActionResult> JoinClass([FromRoute] string v, [FromBody] JoinClassResquest request)
        {
            if (v != "1")
            {
                throw new InvalidApiVersionException();
            }
            var userId = User.FindFirstValue(ClaimTypes.NameIdentifier);
            if (userId == null)
            {
                return Unauthorized();
            }
            Guid userGuid = Guid.Parse(userId);
            await _classService.JoinClass(userGuid, request.Code);
            return Ok();
        }

        [HttpDelete("{v}/leave/{classId}")]
        public async Task<IActionResult> LeaveClass([FromRoute] string v, [FromRoute] Guid classId)
        {
            if (v != "1")
            {
                throw new InvalidApiVersionException();
            }
            var userId = User.FindFirstValue(ClaimTypes.NameIdentifier);
            if (userId == null)
            {
                return Unauthorized();
            }
            Guid userGuid = Guid.Parse(userId);
            await _classService.LeaveClass(userGuid, classId);
            return Ok();
        }

        [HttpGet("{v}/content-categories/{classId}")]
        public async Task<IActionResult> GetContentCategories([FromRoute] string v, [FromRoute] Guid classId)
        {
            if (v != "1")
            {
                throw new InvalidApiVersionException();
            }

            List<ContentCategory> categories = await _classService.GetClassContentCategories(classId);
            return Ok(categories);
        }

        [HttpPost("{v}/content-categories/{classId}")]
        public async Task<IActionResult> CreateContentCategory([FromRoute] string v, [FromRoute] Guid classId, [FromBody] CreateContentCategoryRequest request)
        {
            if (v != "1")
            {
                throw new InvalidApiVersionException();
            }

            var userId = User.FindFirstValue(ClaimTypes.NameIdentifier);
            if (userId == null)
            {
                return Unauthorized();
            }
            Guid userGuid = Guid.Parse(userId);
            ClassMember member = await _classService.GetClassMember(userGuid, classId);
            if (member.Role != ClassMemberRole.Owner && member.Role != ClassMemberRole.Admin)
            {
                throw new InsufficientPermissionsException();
            }
            await _classService.CreateContentCategory(classId, request.Name, request.Description);

            return Ok();
        }
        [HttpGet("{v}/student/{classId}")]
        public async Task<IActionResult> GetClassMember([FromRoute] string v, [FromRoute] Guid classId)
        {
            if (v != "1")
            {
                throw new InvalidApiVersionException();
            }
            var userId = User.FindFirstValue(ClaimTypes.NameIdentifier);
            if (userId == null)
            {
                return Unauthorized();
            }
            Guid userGuid = Guid.Parse(userId);
            ClassMember member = await _classService.GetClassMember(userGuid, classId);
            
            return Ok(member);
        }
    }
}

