import { authService } from './auth';
import { propertyService } from './properties';
import { bookingService } from './bookings';
import { reviewService } from './reviews';

export const api = {
 	auth: authService,
  	properties: propertyService,
  	bookings: bookingService,
  	reviews: reviewService
};