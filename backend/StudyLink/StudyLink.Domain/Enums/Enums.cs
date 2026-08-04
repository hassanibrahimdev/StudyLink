using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace StudyLink.Domain.Enums;

public enum AuthProvider
{
    Local = 0,
    Google = 1,
    Github = 2,
}
public enum PlatformRole
{
    User = 0,
    PlatformAdmin = 1,
}

public enum UserStatus
{
    Active = 0,
    Suspended = 1,
    Restricted = 2,
    Deactivated = 3,
}

public enum ClassMemberRole
{
    Owner = 0,
    Student = 1,
    Admin = 2,
}

public enum JoinRequestStatus
{
    Pending = 0,
    Approved = 1,
    Rejected = 2,
}

public enum ContentVisibility
{
    Everyone = 0,
    AdminOnly = 1,
}