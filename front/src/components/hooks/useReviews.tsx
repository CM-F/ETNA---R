import { useState, useEffect } from 'react';
import { api } from '@/lib/api';
import type { Review, CreateReviewData, CreateHostResponseData } from '@/types';

export function useReviews(propertyId?: number, guestId?: number) {
    const [reviews, setReviews] = useState<Review[]>([]);
    const [isLoading, setIsLoading] = useState(false);
    const [error, setError] = useState<string | null>(null);

    // Load reviews on mount or when propertyId/guestId changes
    useEffect(() => {
        if (propertyId) {
            fetchPropertyReviews(propertyId);
        } else if (guestId) {
            fetchGuestReviews(guestId);
        }
    }, [propertyId, guestId]);

    // Pick a property reviews
    async function fetchPropertyReviews(propId: number) {
        setIsLoading(true);
        setError(null);
        try {
            const data = await api.reviews.getByProperty(propId);
            setReviews(data);
        } catch (err) {
            setError(err instanceof Error ? err.message : 'Erreur lors du chargement des avis');
        } finally {
            setIsLoading(false);
        }
    }

    // Pick a guest reviews
    async function fetchGuestReviews(gId: number) {
        setIsLoading(true);
        setError(null);
        try {
            const data = await api.reviews.getByGuest(gId);
            setReviews(data);
        } catch (err) {
            setError(err instanceof Error ? err.message : 'Erreur lors du chargement des avis');
        } finally {
            setIsLoading(false);
        }
    }

    // Create a review
    async function createReview(data: CreateReviewData) {
        setError(null);
        try {
            const newReview = await api.reviews.create(data);
            setReviews(prev => [newReview, ...prev]);
            return newReview;
        } catch (err) {
            const errorMsg = err instanceof Error ? err.message : 'Erreur lors de la création de l\'avis';
            setError(errorMsg);
            throw new Error(errorMsg);
        }
    }

    // Add a host response to a review
    async function addHostResponse(data: CreateHostResponseData) {
        setError(null);
        try {
            const updatedReview = await api.reviews.addHostResponse(data);
            setReviews(prev => prev.map(r => r.id === updatedReview.id ? updatedReview : r));
            return updatedReview;
        } catch (err) {
            const errorMsg = err instanceof Error ? err.message : 'Erreur lors de l\'ajout de la réponse';
            setError(errorMsg);
            throw new Error(errorMsg);
        }
    }

    // Check if a guest can leave a review
    async function canReview(bookingId: number): Promise<boolean> {
        try {
            return await api.reviews.canReview(bookingId);
        } catch (err) {
            return false;
        }
    }

    // Get a review by bookingId
    async function getReviewByBooking(bookingId: number): Promise<Review | null> {
        try {
            return await api.reviews.getByBooking(bookingId);
        } catch (err) {
            return null;
        }
    }

    return {
        reviews,
        isLoading,
        error,
        createReview,
        addHostResponse,
        canReview,
        getReviewByBooking,
        refreshReviews: propertyId ? () => fetchPropertyReviews(propertyId) : guestId ? () => fetchGuestReviews(guestId) : () => {}
    };
}