def lambda_handler(event, context=None):
    name = event.get("name", "Guest")
    return {
        "statusCode": 200,
        "body": f"Hello {name}, this is a simulated Lambda function"
    }

test_event = {"name": "Rishi"}
print(lambda_handler(test_event))