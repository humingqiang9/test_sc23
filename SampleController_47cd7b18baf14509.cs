using Microsoft.AspNetCore.Mvc;

namespace WebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class SampleController_47cd7b18baf14509 : ControllerBase
    {
        private readonly ILogger<SampleController_47cd7b18baf14509> _logger;

        public SampleController_47cd7b18baf14509(ILogger<SampleController_47cd7b18baf14509> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var result = new { 
                Id = Guid.NewGuid(),
                Name = "Sample Data",
                Count = new Random().Next(1, 100),
                Timestamp = DateTime.UtcNow 
            };
            
            return Ok(result);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            var result = new { 
                Id = id, 
                Name = $"Item {id}",
                Description = "Sample description",
                CreatedAt = DateTime.UtcNow 
            };
            
            return Ok(result);
        }

        [HttpPost]
        public IActionResult Post([FromBody] dynamic data)
        {
            var result = new { 
                Success = true,
                Message = "Data created successfully",
                CreatedAt = DateTime.UtcNow,
                Id = new Random().Next(1, 1000)
            };
            
            return Ok(result);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] dynamic data)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            var result = new { 
                Success = true,
                Message = $"Item {id} updated successfully",
                UpdatedAt = DateTime.UtcNow
            };
            
            return Ok(result);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            var result = new { 
                Success = true,
                Message = $"Item {id} deleted successfully",
                DeletedAt = DateTime.UtcNow
            };
            
            return Ok(result);
        }
    }
}