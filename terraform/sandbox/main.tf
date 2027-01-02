resource "aws_ssm_parameter" "sandbox_state_test" {
  name        = "/workout-platform/sandbox/test"
  description = "Just a hello world tutorial"
  type        = "String"
  value       = "harmless2"

  tags = {
    Project = "workout-platform"
  }
}