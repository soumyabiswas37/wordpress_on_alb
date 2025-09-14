resource "aws_sns_topic" "web_app_topic" {
  name = "SNS_Topic_For_WebApp"
}

resource "aws_sns_topic_subscription" "web_app_subscription" {
  for_each = toset(var.sns_endpoint)
  topic_arn = aws_sns_topic.web_app_topic.arn
  protocol = "email"
  endpoint = each.value
  depends_on = [aws_sns_topic.web_app_topic]
}