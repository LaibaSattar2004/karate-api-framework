Feature: Create a new booking

  Background:
    * url baseUrl

  Scenario: Create booking
    * def CreateBooking =
    """
    {
      "firstname": "Jim",
      "lastname": "Brown",
      "totalprice": 111,
      "depositpaid": true,
      "bookingdates": {
        "checkin": "2018-01-01",
        "checkout": "2019-01-01"
      },
      "additionalneeds": "Breakfast"
    }
    """
    * configure headers = { 'Content-Type': 'application/json', 'Accept': 'application/json' }
    Given path '/booking'
    And request CreateBooking
    When method POST
    Then status 200
    * def bookingid = response.bookingid
    * def result = { bookingid: bookingid }
      # Store the result object (containing the token) in Karate's global context for access in other feature files or scenarios
    * karate.set('result', result)
