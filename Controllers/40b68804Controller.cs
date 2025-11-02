using Microsoft.AspNetCore.Mvc;

namespace WebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class Random40b68804Controller : ControllerBase
    {
        private readonly ILogger<Random40b68804Controller> _logger;

        public Random40b68804Controller(ILogger<Random40b68804Controller> logger)
        {
            _logger = logger;
        }

        // GET: api/40b68804
        [HttpGet]
        public IActionResult Get()
        {
            _logger.LogInformation("GET request received for Random40b68804Controller");
            return Ok(new { message = "Hello from the Random40b68804Controller!", timestamp = DateTime.UtcNow });
        }

        // GET: api/40b68804/5
        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            _logger.LogInformation($"GET request received for Random40b68804Controller with ID: {id}");
            return Ok(new { id = id, name = $"Item {id}", description = "This is a sample item" });
        }

        // POST: api/40b68804
        [HttpPost]
        public IActionResult Post([FromBody] object value)
        {
            _logger.LogInformation("POST request received for Random40b68804Controller");
            return CreatedAtAction(nameof(GetById), new { id = 1 }, value);
        }

        // PUT: api/40b68804/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object value)
        {
            _logger.LogInformation($"PUT request received for Random40b68804Controller with ID: {id}");
            return NoContent();
        }

        // DELETE: api/40b68804/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            _logger.LogInformation($"DELETE request received for Random40b68804Controller with ID: {id}");
            return NoContent();
        }
    }
}