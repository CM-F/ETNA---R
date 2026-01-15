'use client';

import { useEffect, useState } from 'react';
import { useRouter } from 'next/navigation';
import Image from 'next/image';

import { Header } from '@/components/layout/Header';
import { Footer } from '@/components/layout/Footer';
import { Container } from '@/components/layout/Container';

import { Card, CardContent } from '@/components/ui/Card';
import { Button } from '@/components/ui/Button';

import { ReviewModal } from '@/components/modals/ReviewModal';
import { ProfileSidebar } from '@/components/features/ProfileSidebar';

import { useAuth } from '@/components/hooks/useAuth';
import { useReviews } from '@/components/hooks/useReviews';

import { api } from '@/lib/api';
import type { GuestBooking, Review } from '@/types';
import { Calendar, MapPin, Users, Star } from 'lucide-react';

export default function BookingsPage() {
    const router = useRouter();
    const { user, isLoading: authLoading, logout } = useAuth();
    const { createReview } = useReviews();
    
    const [upcomingBookings, setUpcomingBookings] = useState<GuestBooking[]>([]);
    const [pastBookings, setPastBookings] = useState<GuestBooking[]>([]);
    const [isLoading, setIsLoading] = useState(true);
    const [error, setError] = useState<string | null>(null);

    // Review modal state
    const [isReviewModalOpen, setIsReviewModalOpen] = useState(false);
    const [selectedBooking, setSelectedBooking] = useState<GuestBooking | null>(null);
    const [bookingReviews, setBookingReviews] = useState<Map<number, Review>>(new Map());    

    // Redirect if not authenticated
    useEffect(() => {
        if (!authLoading && !user) {
            router.push('/auth/login');
        }
    }, [user, authLoading, router]);

    // Fetch bookings
    useEffect(() => {
        async function fetchBookings() {
            if (!user) return;
            
            try {
                setIsLoading(true);
                const bookings = await api.bookings.getForGuest(user.id);
                setUpcomingBookings(bookings.upcoming);
                setPastBookings(bookings.past);

                // Fetch reviews for bookings
                const reviewsMap = new Map<number, Review>();
                for (const booking of [...bookings.past, ...bookings.upcoming]) {
                    const review = await api.reviews.getByBooking(booking.id);
                    if (review) {
                        reviewsMap.set(booking.id, review);
                    }
                }
                setBookingReviews(reviewsMap);
            } catch (err) {
                setError(err instanceof Error ? err.message : 'Failed to load bookings');
            } finally {
                setIsLoading(false);
            }
        }

        fetchBookings();
    }, [user]);

    // Cancel booking handler
    async function handleCancelBooking(bookingId: number) {
        if (!confirm('Are you sure you want to cancel this booking?')) return;

        try {
            await api.bookings.cancel(bookingId);
            // Refresh bookings
            const bookings = await api.bookings.getForGuest(user!.id);
            setUpcomingBookings(bookings.upcoming);
            setPastBookings(bookings.past);
            alert('Booking cancelled successfully');
        } catch (err) {
            alert(err instanceof Error ? err.message : 'Failed to cancel booking');
        }
    }

    // Open review modal
    function handleOpenReviewModal(booking: GuestBooking) {
        setSelectedBooking(booking);
        setIsReviewModalOpen(true);
    };

    async function handleSubmitReview(rating: number, comment: string) {
        if (!selectedBooking) return;

        try {
            const review = await createReview({
                bookingId: selectedBooking.id,
                rating,
                comment
            });

            // Update local state
            setBookingReviews(prev => new Map(prev).set(selectedBooking.id, review));
            alert('Review submitted successfully!');
        } catch (err) {
            throw err;
        }
    };            

    // Check if booking is completed
    function isBookingCompleted(booking: GuestBooking): boolean {
        return booking.status === 'completed' && new Date(booking.checkOutDate) < new Date();
    }

    // Loading state
    if (authLoading || isLoading) {
        return (
            <>
                <Header user={null} />
                <main className="min-h-screen flex items-center justify-center">
                    <div className='text-center'>
                        <div className='animate-spin rounded-full h-12 w-12 border-b-2 border-text-pink mx-auto mb-4'></div>
                        <p className='text-text-blue font-yaldevi'>Loading...</p>
                    </div>
                </main>
                <Footer />
            </>
        );
    }

    if (!user) return null;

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

            <main className="min-h-screen py-8">
                <Container>
                    <div className='grid desktop:grid-cols-4 gap-8'>
                        {/* Sidebar */}
                        <aside className='hidden desktop:block'>
                            <ProfileSidebar onLogout={logout} />
                        </aside>

                        {/* Main Content */}
                        <div className='desktop:col-span-3'>
                            <h1 className='font-Yaldevi text-4xl mobile:text-3xl font-thin mb-8 pl-4'>My Bookings</h1>

                            {error && (
                                <div className="bg-red-100 border-2 border-red-500 text-red-700 p-4 rounded-xl mb-6">
                                    {error}
                                </div>
                            )}

                            {/* =============== Upcoming Bookings =============== */}
                            <section className='mb-12 px-4'>
                                <h2 className='font-yrsa text-2xl mobile:text-xl font-bold mb-6'>Upcoming Bookings</h2>
                                
                                {upcomingBookings.length === 0 ? (
                                    <Card variant='default'>
                                        <CardContent className='text-center py-8'>
                                            <Calendar className='w-12 h-12 text-gray-400 mx-auto mb-4' />
                                            <p className='text-gray-600 mb-4'>No upcoming bookings</p>
                                            <Button 
                                                variant='purple' 
                                                onClick={() => router.push('/properties')}
                                            >
                                                Browse Properties
                                            </Button>
                                        </CardContent>
                                    </Card>
                                ) : (
                                    <div className='space-y-4'>
                                        {upcomingBookings.map(booking => (
                                            <Card key={booking.id} variant='default' className='hover:shadow-lg transition-shadow'>
                                                <CardContent>
                                                    <div className='flex flex-col desktop:flex-row gap-6'>
                                                        {/* Property Image */}
                                                        <div 
                                                            className='relative w-full desktop:w-48 h-48 rounded-lg overflow-hidden border-2 border-border-black cursor-pointer'
                                                            onClick={() => router.push(`/properties/${booking.property.id}`)}
                                                        >
                                                            <Image
                                                                src={booking.property.images?.[0] || '/placeholder-property.jpg'}
                                                                alt={booking.property.title}
                                                                fill
                                                                className='object-cover'
                                                            />
                                                        </div>

                                                        {/* -------------------------- Booking Details */}
                                                        <div className='flex-1'>
                                                            <h3 
                                                                className='font-yrsa text-xl font-bold mb-2 cursor-pointer hover:text-text-pink'
                                                                onClick={() => router.push(`/properties/${booking.property.id}`)}
                                                            >
                                                                {booking.property.title}
                                                            </h3>

                                                            <div className='space-y-2 text-sm text-gray-700 mb-4'>
                                                                <div className='flex items-center gap-2'>
                                                                    <MapPin className='w-4 h-4 text-text-blue' />
                                                                    <span>{booking.property.city}, {booking.property.country}</span>
                                                                </div>

                                                                <div className='flex items-center gap-2'>
                                                                    <Calendar className='w-4 h-4 text-text-blue' />
                                                                    <span>
                                                                        {new Date(booking.checkInDate).toLocaleDateString('en-GB')} - {new Date(booking.checkOutDate).toLocaleDateString('en-GB')}
                                                                    </span>
                                                                </div>

                                                                <div className='flex items-center gap-2'>
                                                                    <Users className='w-4 h-4 text-text-blue' />
                                                                    <span>{booking.numberOfGuests} guest{booking.numberOfGuests > 1 ? 's' : ''}</span>
                                                                </div>
                                                            </div>

                                                            <div className='flex items-center justify-between'>
                                                                <div>
                                                                    <p className='text-sm text-gray-600'>Total Price</p>
                                                                    <p className='font-bold text-xl text-text-pink'>{booking.totalPrice}€</p>
                                                                </div>

                                                                <div className='flex gap-2'>
                                                                    <span className={`px-3 py-1 rounded-full text-xs font-semibold ${
                                                                        booking.status === 'confirmed' 
                                                                            ? 'bg-green-100 text-green-700' 
                                                                            : 'bg-yellow-100 text-yellow-700'
                                                                    }`}>
                                                                        {booking.status.charAt(0).toUpperCase() + booking.status.slice(1)}
                                                                    </span>
                                                                </div>
                                                            </div>

                                                            {/* -------------------------- Leave Review Button for completed bookings */}
                                                            {isBookingCompleted(booking) && !bookingReviews.has(booking.id) && (
                                                                <Button 
                                                                    variant='purple' 
                                                                    size='sm'
                                                                    className='mt-4 flex items-center gap-2'
                                                                    onClick={() => handleOpenReviewModal(booking)}
                                                                >
                                                                    <Star className='w-4 h-4' />
                                                                    Leave a Review
                                                                </Button>
                                                            )}

                                                            {isBookingCompleted(booking) && bookingReviews.has(booking.id) && (
                                                                <div className='mt-4 flex items-center gap-2 text-sm text-green-600'>
                                                                    <Star className='w-4 h-4 fill-green-600' />
                                                                    <span>Review submitted</span>
                                                                </div>
                                                            )}

                                                            {/* -------------------------- Cancel Button */}
                                                            {booking.status !== 'cancelled' && (
                                                                <Button 
                                                                    variant='outline' 
                                                                    size='sm'
                                                                    className='mt-4 text-red-600 border-red-600 hover:bg-red-50'
                                                                    onClick={() => handleCancelBooking(booking.id)}
                                                                >
                                                                    Cancel Booking
                                                                </Button>
                                                            )}
                                                        </div>
                                                    </div>
                                                </CardContent>
                                            </Card>
                                        ))}
                                    </div>
                                )}
                            </section>

                            {/* =============== Past Bookings =============== */}
                            <section>
                                <h2 className='font-yrsa text-2xl mobile:text-xl font-bold mb-6'>Past Bookings</h2>
                                
                                {pastBookings.length === 0 ? (
                                    <Card variant='default'>
                                        <CardContent className='text-center py-8'>
                                            <p className='text-gray-600'>No past bookings</p>
                                        </CardContent>
                                    </Card>
                                ) : (
                                    <div className='space-y-4'>
                                        {pastBookings.map(booking => (
                                            <Card key={booking.id} variant='default' className='opacity-75'>
                                                <CardContent>
                                                    <div className='flex flex-col desktop:flex-row gap-6'>
                                                        {/* Property Image */}
                                                        <div 
                                                            className='relative w-full desktop:w-48 h-48 rounded-lg overflow-hidden border-2 border-border-black cursor-pointer'
                                                            onClick={() => router.push(`/properties/${booking.property.id}`)}
                                                        >
                                                            <Image
                                                                src={booking.property.images?.[0] || '/placeholder-property.jpg'}
                                                                alt={booking.property.title}
                                                                fill
                                                                className='object-cover grayscale'
                                                            />
                                                        </div>

                                                        {/* Booking Details */}
                                                        <div className='flex-1'>
                                                            <h3 
                                                                className='font-yrsa text-xl font-bold mb-2 cursor-pointer hover:text-text-pink'
                                                                onClick={() => router.push(`/properties/${booking.property.id}`)}
                                                            >
                                                                {booking.property.title}
                                                            </h3>

                                                            <div className='space-y-2 text-sm text-gray-700 mb-4'>
                                                                <div className='flex items-center gap-2'>
                                                                    <MapPin className='w-4 h-4 text-text-blue' />
                                                                    <span>{booking.property.city}, {booking.property.country}</span>
                                                                </div>

                                                                <div className='flex items-center gap-2'>
                                                                    <Calendar className='w-4 h-4 text-text-blue' />
                                                                    <span>
                                                                        {new Date(booking.checkInDate).toLocaleDateString('en-GB')} - {new Date(booking.checkOutDate).toLocaleDateString('en-GB')}
                                                                    </span>
                                                                </div>

                                                                <div className='flex items-center gap-2'>
                                                                    <Users className='w-4 h-4 text-text-blue' />
                                                                    <span>{booking.numberOfGuests} guest{booking.numberOfGuests > 1 ? 's' : ''}</span>
                                                                </div>
                                                            </div>

                                                            <div className='flex items-center justify-between'>
                                                                <div>
                                                                    <p className='text-sm text-gray-600'>Total Price</p>
                                                                    <p className='font-bold text-xl'>{booking.totalPrice}€</p>
                                                                </div>

                                                                <span className={`px-3 py-1 rounded-full text-xs font-semibold ${
                                                                    booking.status === 'cancelled' 
                                                                        ? 'bg-red-100 text-red-700' 
                                                                        : 'bg-gray-100 text-gray-700'
                                                                }`}>
                                                                    {booking.status.charAt(0).toUpperCase() + booking.status.slice(1)}
                                                                </span>
                                                            </div>

                                                            {/* Leave Review Button */}
                                                            {isBookingCompleted(booking) && !bookingReviews.has(booking.id) && (
                                                                <Button 
                                                                    variant='purple' 
                                                                    size='sm'
                                                                    className='mt-4 flex items-center gap-2'
                                                                    onClick={() => handleOpenReviewModal(booking)}
                                                                >
                                                                    <Star className='w-4 h-4' />
                                                                    Leave a Review
                                                                </Button>
                                                            )}

                                                            {isBookingCompleted(booking) && bookingReviews.has(booking.id) && (
                                                                <div className='mt-4 flex items-center gap-2 text-sm text-green-600'>
                                                                    <Star className='w-4 h-4 fill-green-600' />
                                                                    <span>Review submitted</span>
                                                                </div>
                                                            )}
                                                        </div>
                                                    </div>
                                                </CardContent>
                                            </Card>
                                        ))}
                                    </div>
                                )}
                            </section>
                        </div>
                    </div>
                </Container>
            </main>

            <Footer />

            {/* Review Modal */}
            <ReviewModal
                booking={selectedBooking}
                isOpen={isReviewModalOpen}
                onClose={() => {
                    setIsReviewModalOpen(false);
                    setSelectedBooking(null);
                }}
                onSubmit={handleSubmitReview}            
            />
        </>
    );
}