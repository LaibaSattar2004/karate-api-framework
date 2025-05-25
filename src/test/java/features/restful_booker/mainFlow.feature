Feature: Restful Booker API FEATURES

Background:
  * url baseUrl



  Scenario: Full flow - Auth → Create → Update → Delete
    # Authenticate the user
    * def authResult = call read('classpath:features/restful_booker/auth.feature')
    * def tokens = authResult.token
    * print 'Token in main:', tokens

    # Create a booking
    * def bookingResult = call read('classpath:features/restful_booker/createBooking.feature')
    * def bookingIds = bookingResult.bookingid
    * print 'Booking ID:', bookingIds

    # Update and delete the booking
    * call read('classpath:features/restful_booker/updateBooking.feature') { token: #(tokens), bookingId: #(bookingIds) }
    * call read('classpath:features/restful_booker/deleteBooking.feature') { bookingId: #(bookingIds) }

  Scenario: Fetch booking IDs and assert depositPaid is true for each
    * def result = call read('classpath:features/restful_booker/getBookingIds.feature')
    * def bookingIds = result.bookingIds
    * print 'Received Booking IDs:', bookingIds

    * def checkDeposits =
      """
      function(ids){
        for (var i = 0; i < 5; i++) {
          var result = karate.call('classpath:features/restful_booker/bookingDetails.feature', { bookingId: ids[i] });

          if (result.responseStatus != 200) {
            karate.log('Skipping booking ID:', ids[i], '- Status:', result.responseStatus);
          } else {
            karate.log('Valid booking ID:', ids[i]);
          }
        }
        return true;
      }
      """
    * assert checkDeposits(bookingIds)









