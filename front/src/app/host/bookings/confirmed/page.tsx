// filepath: /Users/clementmafa/Documents/PRO/IT/ETNA/ETNA_3/piscine/utmshare/C2W-CBI1/EtnAir/group-1068668/front/src/app/host/bookings/confirmed/page.tsx
'use client';

import React, { useEffect, useState } from 'react';
import { useRouter } from 'next/navigation';

import { useAuth } from '@/components/hooks/useAuth';
import { EnrichedGuestBooking, useHost } from '@/components/hooks/useHost';

import { Header } from '@/components/layout/Header';
import { HostSidebar } from '@/components/features/HostSidebar';
import { Card, CardContent } from '@/components/ui/Card';
import { BookingRequestModal } from '@/components/modals/BookingRequestModal';

import { AlertCircle, Calendar, MapPin, User, Euro } from 'lucide-react';


export default function ConfirmedBookingsPage() {
    const router = useRouter();
    const { user, isLoading: authLoading, logout } = useAuth();
    const { bookings, isLoading: hostLoading, error } = useHost(user?.id || 0);
    const [selectedBooking, setSelectedBooking] = useState<EnrichedGuestBooking | null>(null);
    const [isModalOpen, setIsModalOpen] = useState(false);

    // Redirect if not authenticated or not a host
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
    }

    return (
            <>
            {/* Sidebar */}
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
                        <h2 className='text-3xl font-Yaldevi font-light mb-2'>Confirmed Bookings</h2>
                        <p className='text-gray-600'>View your upcoming confirmed reservations</p>
                    </div>

                    {/* Error message */}
                    {error && (
                        <div className='mb-6 p-4 bg-red-50 border border-red-200 rounded-lg flex items-center gap-2 text-red-700'>
                            <AlertCircle className='w-5 h-5' />
                            <span>{error}</span>
                        </div>
                    )}

                    {/* Bookings List */}
                    {bookings.confirmed.length === 0 ? (
                        <Card variant='default'>
                            <CardContent className='py-12 text-center'>
                                <Calendar className='w-16 h-16 text-gray-300 mx-auto mb-4' />
                                <h3 className='text-xl font-semibold mb-2'>No confirmed bookings</h3>
                                <p className='text-gray-600'>You have no confirmed bookings at the moment.</p>
                            </CardContent>
                        </Card>
                    ) : (
                        <div className='space-y-4'>
                            {bookings.confirmed.map(booking => (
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
                                                    <span className='px-3 py-1 text-xs font-medium rounded-full bg-green-100 text-green-700'>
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
                                                        <span className='font-semibold text-gray-900'>{booking.totalPrice} €</span>
                                                    </div>
                                                    <div className='text-gray-600'>
                                                        <span>{booking.numberOfGuests} {booking.numberOfGuests === 1 ? 'guest' : 'guests'}</span>
                                                    </div>
                                                </div>
                                            </div>
                                    
                                            {/* Actions */}
                                            <div className='flex desktop:flex-col gap-2 desktop:w-40 desktop:justify-end'>
                                                <button
                                                    onClick={() => handleViewDetails(booking)}
                                                    className='flex-1 desktop:flex-none px-4 py-2 border-2 border-blue-500 text-blue-500 rounded-lg hover:bg-blue-50 transition-colors text-sm font-medium'
                                                >
                                                    View Details
                                                </button>
                                            </div>
                                        </div>
                                    </CardContent>
                                </Card>
                            ))}
                        </div>
                    )}
                    {/* Booking Details Modal */}
                    <BookingRequestModal
                        booking={selectedBooking}
                        isOpen={isModalOpen}
                        onClose={handleCloseModal}
                        showActions={false}
                    />
                </main>
            </div>
        </div>
        </>
    );
}