// filepath: /Users/clementmafa/Documents/PRO/IT/ETNA/ETNA_3/piscine/utmshare/C2W-CBI1/EtnAir/group-1068668/front/src/app/host/bookings/pending/page.tsx
'use client';

import React, { useEffect, useState } from 'react';
import { useRouter } from 'next/navigation';

import { useAuth } from '@/components/hooks/useAuth';
import { EnrichedGuestBooking, useHost } from '@/components/hooks/useHost';

import { Header } from '@/components/layout/Header';
import { BookingRequestModal } from '@/components/modals/BookingRequestModal';
import { HostSidebar } from '@/components/features/HostSidebar';
import { Card, CardContent } from '@/components/ui/Card';

import { AlertCircle, Calendar, MapPin, User, Euro } from 'lucide-react';
import { el, sr_RS_latin } from '@faker-js/faker';


export default function PendingBookingsPage() {
    const router = useRouter();
    const { user, isLoading: authLoading, logout } = useAuth();
    const { bookings, isLoading: hostLoading, error, acceptBooking, rejectBooking } = useHost(user?.id ?? 0);
    const [selectedBooking, setSelectedBooking] = useState<EnrichedGuestBooking | null>(null);
    const [isModalOpen, setIsModalOpen] = useState(false);
    const [isProcessing, setIsProcessing] = useState(false);
    
    // ------------------ Redirect if not authenticated or not a host
    useEffect(() => {
        if (!authLoading && !user) {
            router.push('/auth/login');
        }
        if (!authLoading && user && !user.isHost) {
            router.push('/profile');
        }
    }, [user, authLoading, router]);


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
    };

    const handleAccept = async (bookingId: number) => {
        setIsProcessing(true);
        const result = await acceptBooking(bookingId);
        setIsProcessing(false);

        if (result && result.success) {
            alert('Booking accepted successfully!');
            handleCloseModal();
        } else {
            alert('Failed to accept booking.');
        }
    };

    const handleReject = async (bookingId: number) => {
        setIsModalOpen(true);
        const result = await rejectBooking(bookingId);
        setIsModalOpen(false);
        
        if (result && result.success) {
            alert('Booking rejected successfully!');
            handleCloseModal();
        } else {
            alert('Failed to reject booking.');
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
                        <h2 className='text-3xl font-Yaldevi font-light mb-2'>Pending Requests</h2>
                        <p className='text-gray-600'>Review and respond to booking requests</p>
                    </div>

                    {/* Error message */}
                    {error && (
                        <div className='mb-6 p-4 bg-red-50 border border-red-200 rounded-lg flex items-center gap-2 text-red-700'>
                            <AlertCircle className='w-5 h-5' />
                            <span>{error}</span>
                        </div>
                    )}

                    {/* Bookings List */}
                    {bookings.pending.length === 0 ? (
                        <Card variant='default'>
                            <CardContent className='py-12 text-center'>
                                <Calendar className='w-16 h-16 text-gray-300 mx-auto mb-4' />
                                <h3 className='text-xl font-semibold mb-2'>No pending requests</h3>
                                <p className='text-gray-600'>You have no pending booking requests at the moment.</p>
                            </CardContent>
                        </Card>
                    ) : (
                        <div className='space-y-4'>
                            {bookings.pending.map(booking => (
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
                                                    <span className='px-3 py-1 text-xs font-medium rounded-full bg-orange-100 text-orange-700'>
                                                        {booking.status}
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
                                                        <Euro className='w-4 h-4' />
                                                        <span className='font-semibold text-gray-900'>€{booking.totalPrice}</span>
                                                    </div>
                                                    <div className='text-gray-600'>
                                                        <span>{booking.numberOfGuests} {booking.numberOfGuests === 1 ? 'guest' : 'guests'}</span>
                                                    </div>
                                                </div>
                                            </div>

                                            {/* Actions */}
                                            <div className='flex desktop:flex-col gap-2 desktop:w-40'>
                                                <button
                                                    onClick={() => handleViewDetails(booking)}
                                                    className='flex-1 px-4 py-2 border-2 border-blue-500 text-blue-500 rounded-lg hover:bg-blue-50 transition-colors text-sm font-medium'
                                                >
                                                    View Details
                                                </button>
                                                <button
                                                    onClick={() => handleAccept(booking.id)}
                                                    className='flex-1 px-4 py-2 bg-green-500 text-white rounded-lg hover:bg-green-600 transition-colors text-sm font-medium'
                                                >
                                                    Accept
                                                </button>
                                                <button
                                                    onClick={() => handleReject(booking.id)}
                                                    className='flex-1 px-4 py-2 border-2 border-red-500 text-red-500 rounded-lg hover:bg-red-50 transition-colors text-sm font-medium'
                                                >
                                                    Reject
                                                </button>
                                            </div>
                                        </div>
                                    </CardContent>
                                </Card>
                            ))}
                        </div>
                    )}
                    <BookingRequestModal
                        booking={selectedBooking}
                        isOpen={isModalOpen}
                        onClose={handleCloseModal}
                        onAccept={handleAccept}
                        onReject={handleReject}
                        isLoading={isProcessing}
                        showActions={true}
                    />
                </main>
            </div>
        </div>
        </>
    );
}