# classpath:features/users/getBookingIds.feature
Feature: Get Booking IDs

Background:
    * url baseUrl
    * def queryParam = { "checkIn": "2014-03-13", "checkOut": "2014-05-21" }


  Scenario: Fetch booking ids with checkin/checkout filter
    * configure headers = { 'Content-Type': 'application/json', 'Accept': 'application/json' }
    * path '/booking'
    * params queryParam
    * method GET
    * status 200
    * def ids = response.map(x => x.bookingid)
    * print 'Booking IDs:', ids
    * match ids[0] == '#number'
    # Assert that the list is not empty
    * assert karate.sizeOf(ids) > 0
    # Set the bookingIds variable
    * karate.set('bookingIds', ids)
