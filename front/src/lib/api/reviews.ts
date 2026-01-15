// ============= GOT TO ERASE WHEN API WILL OPERATE
import { dbReviews, dbBookings } from '@/lib/mockData';
import { delay, generateId } from './utils';
import type { CreateReviewData, CreateHostResponseData, Review } from '@/types';

export const reviewService = {
      create: async (data: CreateReviewData): Promise<Review> => {
        await delay(400);
        
        // Check the related booking exists
        const booking = dbBookings.find(b => b.id === data.bookingId);
        if (!booking) throw new Error('Related booking not found');
        
        // Check that the booking is completed
        if (booking.status !== 'completed') {
            throw new Error('The booking must be completed to leave a review');
        }
        
        // Check that a review does not already exist for this booking
        const existingReview = dbReviews.find(r => r.bookingId === data.bookingId);
        if (existingReview) {
            throw new Error('You have already left a review for this booking');
        }

        const newReview: Review = {
            id: generateId(dbReviews),
            propertyId: booking.propertyId,
            bookingId: booking.id,
            guestId: booking.guestId,
            rating: data.rating,
            comment: data.comment,
            createdAt: new Date()
        };

        dbReviews.push(newReview);
        return newReview;
    },

    // Get all reviews for a property
    getByProperty: async (propertyId: number): Promise<Review[]> => {
        await delay(300);
        return dbReviews
            .filter(r => r.propertyId === propertyId)
            .sort((a, b) => b.createdAt.getTime() - a.createdAt.getTime());
    },

    // Get a review by bookingId
    getByBooking: async (bookingId: number): Promise<Review | null> => {
        await delay(300);
        return dbReviews.find(r => r.bookingId === bookingId) || null;
    },

    // Check if a guest can review a booking
    canReview: async (bookingId: number): Promise<boolean> => {
        await delay(200);
        const booking = dbBookings.find(b => b.id === bookingId);
        if (!booking || booking.status !== 'completed') return false;
        
        const existingReview = dbReviews.find(r => r.bookingId === bookingId);
        return !existingReview;
    },

    // Add a host response
    addHostResponse: async (data: CreateHostResponseData): Promise<Review> => {
        await delay(400);
        
        const review = dbReviews.find(r => r.id === data.reviewId);
        if (!review) throw new Error('Review not found');
        
        if (review.hostResponse) {
            throw new Error('You have already responded to this review');
        }

        review.hostResponse = data.response;
        review.hostResponseDate = new Date();
        
        return review;
    },

    // Get reviews by guest
    getByGuest: async (guestId: number): Promise<Review[]> => {
        await delay(300);
        return dbReviews
            .filter(r => r.guestId === guestId)
            .sort((a, b) => b.createdAt.getTime() - a.createdAt.getTime());
    },

    // Get all reviews for a host (all properties owned by the host)
    getByHost: async (hostId: number): Promise<Review[]> => {
        await delay(300);
        const { dbProperties } = await import('@/lib/mockData');
        const hostPropertyIds = dbProperties
            .filter(p => p.hostId === hostId)
            .map(p => p.id);
        
        return dbReviews
            .filter(r => hostPropertyIds.includes(r.propertyId))
            .sort((a, b) => b.createdAt.getTime() - a.createdAt.getTime());
    }
};