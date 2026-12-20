using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.RazorPages;
using Microsoft.EntityFrameworkCore;
using SchoolAppCoreRazor.Models;

namespace SchoolAppCoreRazor.Pages.DepartmentPages;

public class DeleteModel : PageModel
{
    private readonly SchoolContext _context;

    public DeleteModel(SchoolContext context)
    {
        _context = context;
    }

    [BindProperty]
    public Department Department { get; set; } = default!;

    public async Task<IActionResult> OnGetAsync(int? id)
    {
        if (id is null)
        {
            return NotFound();
        }

        var department = await _context.Departments.FirstOrDefaultAsync(m => m.DepartmentID == id);
        if (department is null)
        {
            return NotFound();
        }
        else
        {
            Department = department;
        }

        return Page();
    }

    public async Task<IActionResult> OnPostAsync(int? id)
    {
        if (id is null)
        {
            return NotFound();
        }

        var department = await _context.Departments.FindAsync(id);
        if (department != null)
        {
            Department = department;
            _context.Departments.Remove(Department);
            await _context.SaveChangesAsync();

            await _context.Database.ExecuteSqlRawAsync(@"
                DECLARE @maxId INT;
                SELECT @maxId = ISNULL(MAX(DepartmentID), 0) FROM dbo.Departments;
                DBCC CHECKIDENT ('dbo.Departments', RESEED, @maxId);
            ");
        }

        return RedirectToPage("./Index");
    }
}
