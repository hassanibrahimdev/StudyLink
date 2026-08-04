using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

namespace StudyLink.Infrastructure.Migrations
{
    /// <inheritdoc />
    public partial class SolveSomeErrors : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropForeignKey(
                name: "FK_VerifyEmail_Users_UserId",
                table: "VerifyEmail");

            migrationBuilder.DropPrimaryKey(
                name: "PK_VerifyEmail",
                table: "VerifyEmail");

            migrationBuilder.RenameTable(
                name: "VerifyEmail",
                newName: "VerifyEmails");

            migrationBuilder.RenameIndex(
                name: "IX_VerifyEmail_UserId",
                table: "VerifyEmails",
                newName: "IX_VerifyEmails_UserId");

            migrationBuilder.AlterColumn<string>(
                name: "Code",
                table: "VerifyEmails",
                type: "character varying(10)",
                maxLength: 10,
                nullable: false,
                oldClrType: typeof(string),
                oldType: "text");

            migrationBuilder.AddPrimaryKey(
                name: "PK_VerifyEmails",
                table: "VerifyEmails",
                column: "Id");

            migrationBuilder.AddForeignKey(
                name: "FK_VerifyEmails_Users_UserId",
                table: "VerifyEmails",
                column: "UserId",
                principalTable: "Users",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropForeignKey(
                name: "FK_VerifyEmails_Users_UserId",
                table: "VerifyEmails");

            migrationBuilder.DropPrimaryKey(
                name: "PK_VerifyEmails",
                table: "VerifyEmails");

            migrationBuilder.RenameTable(
                name: "VerifyEmails",
                newName: "VerifyEmail");

            migrationBuilder.RenameIndex(
                name: "IX_VerifyEmails_UserId",
                table: "VerifyEmail",
                newName: "IX_VerifyEmail_UserId");

            migrationBuilder.AlterColumn<string>(
                name: "Code",
                table: "VerifyEmail",
                type: "text",
                nullable: false,
                oldClrType: typeof(string),
                oldType: "character varying(10)",
                oldMaxLength: 10);

            migrationBuilder.AddPrimaryKey(
                name: "PK_VerifyEmail",
                table: "VerifyEmail",
                column: "Id");

            migrationBuilder.AddForeignKey(
                name: "FK_VerifyEmail_Users_UserId",
                table: "VerifyEmail",
                column: "UserId",
                principalTable: "Users",
                principalColumn: "Id",
                onDelete: ReferentialAction.Cascade);
        }
    }
}
