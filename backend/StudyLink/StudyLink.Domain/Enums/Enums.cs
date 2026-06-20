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
    Facebook = 2,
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
