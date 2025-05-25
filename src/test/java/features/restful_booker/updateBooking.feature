Feature: Update an existing booking

  Background:
    * url baseUrl

  Scenario: Update the booking using token and booking ID
    * def updatedData =
    """
    {
      "firstname": "James",
      "lastname": "Brown",
      "totalprice": 111,
      "depositpaid": true,
      "bookingdates": {
        "checkin": "2018-01-01",
        "checkout": "2019-01-01"
      },
      "additionalneeds": "Lunch"
    }
    """

    * def cookieValue = 'token=' + token
    * configure headers = { "Content-Type": "application/json", "Accept": "application/json", "Cookie": #(cookieValue) }

    * print 'Token:', token
    * print 'Booking ID:', bookingId
    * print 'Cookie header:', cookieValue

    Given path '/booking/', bookingId
    And request updatedData
    When method PUT
    Then status 200
    * match response.firstname == "James"
