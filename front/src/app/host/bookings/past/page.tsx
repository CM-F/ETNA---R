'use client';

import React, { useEffect, useState } from 'react';

import { useRouter } from 'next/navigation';
import { useAuth } from '@/components/hooks/useAuth';
import { useReviews } from '@/components/hooks/useReviews';

import { Header } from '@/components/layout/Header';
import { EnrichedGuestBooking, useHost } from '@/components/hooks/useHost';
import { HostSidebar } from '@/components/features/HostSidebar';
import { Card, CardContent } from '@/components/ui/Card';
import { BookingRequestModal } from '@/components/modals/BookingRequestModal';
import { HostResponseModal } from '@/components/modals/HostResponseModal';

import { AlertCircle, Calendar, MapPin, User, Euro, MessageSquare, Star } from 'lucide-react';
import { api } from '@/lib/api';
import type { Review } from '@/types';


export default function PastBookingsPage() {
    const router = useRouter();
    const { user, isLoading: authLoading, logout } = useAuth();
    const { bookings, isLoading: hostLoading, error } = useHost(user?.id || 0);
    const { addHostResponse } = useReviews();
    const [selectedBooking, setSelectedBooking] = useState<EnrichedGuestBooking | null>(null);
    const [isModalOpen, setIsModalOpen] = useState(false);

    // Host response modal state
    const [isResponseModalOpen, setIsResponseModalOpen] = useState(false);
    const [selectedReview, setSelectedReview] = useState<Review | null>(null);
    const [bookingReviews, setBookingReviews] = useState<Map<number, Review>>(new Map());

    // Redirect if not authenticated or not a host
    useEffect(() => {
        if (!authLoading && !user) {
            router.push('/auth/login');
        }
        if (!authLoading && user && !user.isHost) {
            router.push('/profile');
        }
    }, [user, authLoading, router]);

    // Fetch reviews for past bookings
    useEffect(() => {
        async function fetchReviews() {
            if (!bookings.past.length) return;

            const reviewsMap = new Map<number, Review>();
            for (const booking of bookings.past) {
                const review = await api.reviews.getByBooking(booking.id);
                if (review) {
                    reviewsMap.set(booking.id, review);
                }
            }
            setBookingReviews(reviewsMap);
        }

        if (!hostLoading) {
            fetchReviews();
        }
    }, [bookings.past, hostLoading]);

    if (authLoading || hostLoading) {
        return (
            <main className="min-h-screen flex items-center justify-center">
                <div className='text-center'>
                    <div className='animate-spin rounded-full h-12 w-12 border-b-2 border-text-pink mx-auto mb-4'></div>
                    <p className='text-text-blue font-yaldevi'>Loading...</p>
                </div>
            </main>
        );
    }

    if (!user || !user.isHost) {
        return null;
    }

    const handleViewDetails = (booking: EnrichedGuestBooking) => {
        setSelectedBooking(booking);
        setIsModalOpen(true);
    };

    const handleCloseModal = () => {
        setIsModalOpen(false);
        setSelectedBooking(null);
    }

    const handleOpenResponseModal = (review: Review) => {
        setSelectedReview(review);
        setIsResponseModalOpen(true);
    };

    const handleSubmitResponse = async (response: string) => {
        if (!selectedReview) return;

        try {
            const updatedReview = await addHostResponse({
                reviewId: selectedReview.id,
                response
            });

            // Update local state
            setBookingReviews(prev => new Map(prev).set(selectedReview.bookingId, updatedReview));
        } catch (err) {
            throw err;
        }
    };

    return (
        <>
            <Header 
                user={user ? {
                    id: user.id,
                    name: `${user.firstName} ${user.lastName}`,
                    avatar: user.profilePicture,
                    isHost: user.isHost
                } : null}
                showSearch={false}
            />
        <div className='max-w-7xl mx-auto px-4 py-8'>
            <div className='flex flex-col desktop:flex-row gap-8'>
                {/* Sidebar */}
                <aside className='desktop:w-64 desktop:flex-shrink-0'>
                    <HostSidebar onLogout={logout} />
                </aside>

                {/* Main Content */}
                <main className='flex-1'>
                    <div className='mb-6'>
                        <h2 className='text-3xl font-Yaldevi font-light mb-2'>Past Bookings</h2>
                        <p className='text-gray-600'>Review your completed reservations</p>
                    </div>

                    {/* Error message */}
                    {error && (
                        <div className='mb-6 p-4 bg-red-50 border border-red-200 rounded-lg flex items-center gap-2 text-red-700'>
                            <AlertCircle className='w-5 h-5' />
                            <span>{error}</span>
                        </div>
                    )}

                    {/* Bookings List */}
                    {bookings.past.length === 0 ? (
                        <Card variant='default'>
                            <CardContent className='py-12 text-center'>
                                <Calendar className='w-16 h-16 text-gray-300 mx-auto mb-4' />
                                <h3 className='text-xl font-semibold mb-2'>No past bookings</h3>
                                <p className='text-gray-600'>You have no past bookings yet.</p>
                            </CardContent>
                        </Card>
                    ) : (
                        <div className='space-y-4'>
                            {bookings.past.map(booking => {
                                const review = bookingReviews.get(booking.id);
                                
                                return (
                                    <Card key={booking.id} variant='default'>
                                        <CardContent className='p-6'>
                                            <div className='flex flex-col desktop:flex-row gap-4'>
                                                {/* Booking Info */}
                                                <div className='flex-1'>
                                                    <div className='flex items-start justify-between mb-3'>
                                                        <div>
                                                            <h3 className='font-semibold text-lg mb-1'>{booking.propertyTitle}</h3>
                                                            <div className='flex items-center gap-2 text-sm text-gray-600'>
                                                                <MapPin className='w-4 h-4' />
                                                                <span>{booking.propertyCity}</span>
                                                            </div>
                                                        </div>
                                                        <span className='px-3 py-1 text-xs font-medium rounded-full bg-blue-100 text-blue-700'>
                                                            Completed
                                                        </span>
                                                    </div>

                                                    <div className='grid grid-cols-2 gap-4 text-sm'>
                                                        <div className='flex items-center gap-2 text-gray-600'>
                                                            <User className='w-4 h-4' />
                                                            <span>{booking.guestName}</span>
                                                        </div>
                                                        <div className='flex items-center gap-2 text-gray-600'>
                                                            <Calendar className='w-4 h-4' />
                                                            <span>
                                                                {new Date(booking.checkInDate).toLocaleDateString()} - {new Date(booking.checkOutDate).toLocaleDateString()}
                                                            </span>
                                                        </div>
                                                        <div className='flex items-center gap-2 text-gray-600'>
                                                            
                                                            <span className='font-semibold text-gray-900'>{booking.totalPrice} €</span>
                                                        </div>
                                                        <div className='text-gray-600'>
                                                            <span>{booking.numberOfGuests} {booking.numberOfGuests === 1 ? 'guest' : 'guests'}</span>
                                                        </div>
                                                    </div>

                                                    {/* Review Section */}
                                                    {review && (
                                                        <div className='mt-4 p-3 bg-gray-50 rounded-lg border border-gray-200'>
                                                            <div className='flex items-center gap-2 mb-2'>
                                                                <div className='flex gap-1'>
                                                                    {[...Array(5)].map((_, i) => (
                                                                        <Star
                                                                            key={i}
                                                                            className={`w-4 h-4 ${
                                                                                i < review.rating
                                                                                    ? 'fill-yellow-400 text-yellow-400'
                                                                                    : 'text-gray-300'
                                                                            }`}
                                                                        />
                                                                    ))}
                                                                </div>
                                                                <span className='text-sm font-medium text-gray-700'>Guest Review</span>
                                                            </div>
                                                            <p className='text-sm text-gray-700 mb-2'>{review.comment}</p>
                                                            
                                                            {review.hostResponse ? (
                                                                <div className='mt-2 pl-3 border-l-2 border-text-pink'>
                                                                    <p className='text-xs text-gray-600 mb-1'>Your Response:</p>
                                                                    <p className='text-sm text-gray-700'>{review.hostResponse}</p>
                                                                </div>
                                                            ) : (
                                                                <button
                                                                    onClick={() => handleOpenResponseModal(review)}
                                                                    className='mt-2 text-sm text-text-pink hover:text-pink-700 font-medium flex items-center gap-1'
                                                                >
                                                                    <MessageSquare className='w-4 h-4' />
                                                                    Respond to review
                                                                </button>
                                                            )}
                                                        </div>
                                                    )}
                                                </div>

                                                {/* Actions */}
                                                <div className='flex desktop:flex-col gap-2 desktop:w-40 desktop:justify-end'>
                                                    <button
                                                        onClick={() => handleViewDetails(booking)}
                                                        className='flex-1 desktop:flex-none px-4 py-2 border-2  border-blue-500 text-blue-500 rounded-lg hover:bg-gray-50 transition-colors text-sm font-medium'
                                                    >
                                                        View Details
                                                    </button>
                                                </div>
                                            </div>
                                        </CardContent>
                                    </Card>
                                );
                            })}
                            {/* Booking Details Modal (view only) */}
                            <BookingRequestModal
                                booking={selectedBooking}
                                isOpen={isModalOpen}
                                onClose={handleCloseModal}
                                showActions={false}
                            />
                            
                            {/* Host Response Modal */}
                            <HostResponseModal
                                review={selectedReview}
                                isOpen={isResponseModalOpen}
                                onClose={() => {
                                    setIsResponseModalOpen(false);
                                    setSelectedReview(null);
                                }}
                                onSubmit={handleSubmitResponse}
                            />
                        </div>
                    )}
                </main>
            </div>
        </div>
        </>
    );
}