'use client';

import React from 'react';
import Image from 'next/image';
import { Card, CardContent, CardHeader } from '@/components/ui/Card';
import { X, MapPin, Calendar, User, Mail, Euro, Users, CheckCircle, XCircle } from 'lucide-react';
import type { EnrichedGuestBooking } from '@/components/hooks/useHost';

export interface BookingRequestModalProps {
    booking: EnrichedGuestBooking | null;
    isOpen: boolean;
    onClose: () => void;
    onAccept?: (bookingId: number) => Promise<void>;
    onReject?: (bookingId: number) => Promise<void>;
    isLoading?: boolean;
    showActions?: boolean; // Show accept/reject buttons (for pending only)
}

export const BookingRequestModal: React.FC<BookingRequestModalProps> = ({
    booking,
    isOpen,
    onClose,
    onAccept,
    onReject,
    isLoading = false,
    showActions = true
}) => {
    if (!isOpen || !booking) return null;

    const handleAccept = async () => {
        if (onAccept) {
            await onAccept(booking.id);
            onClose();
        }
    };

    const handleReject = async () => {
        if (window.confirm('Are you sure you want to reject this booking?')) {
            if (onReject) {
                await onReject(booking.id);
                onClose();
            }
        }
    };

    const getStatusColor = (status: string) => {
        const colors = {
            pending: 'bg-orange-100 text-orange-700',
            confirmed: 'bg-green-100 text-green-700',
            cancelled: 'bg-red-100 text-red-700',
            completed: 'bg-blue-100 text-blue-700'
        };
        return colors[status as keyof typeof colors] || 'bg-gray-100 text-gray-700';
    };

    return (
        <>
            {/* Backdrop */}
            <div 
                className='fixed inset-0 bg-black bg-opacity-50 z-40 transition-opacity'
                onClick={onClose}
            />

            {/* Modal */}
            <div className='fixed inset-0 z-50 flex items-center justify-center p-4'>
                <Card variant='elevated' className='w-full max-w-3xl max-h-[90vh] overflow-y-auto'>
                    {/* Header */}
                    <CardHeader className='sticky top-0 bg-white border-b border-gray-200 p-6 flex items-center justify-between'>
                        <div>
                            <h2 className='text-2xl font-Yaldevi font-light'>Booking Details</h2>
                            <span className={`inline-block mt-2 px-3 py-1 text-xs font-medium rounded-full ${getStatusColor(booking.status)}`}>
                                {booking.status}
                            </span>
                        </div>
                        <button
                            onClick={onClose}
                            className='p-2 hover:bg-gray-100 rounded-lg transition-colors'
                        >
                            <X className='w-6 h-6' />
                        </button>
                    </CardHeader>

                    <CardContent className='p-6'>
                        {/* Property Info */}
                        <div className='mb-6'>
                            <h3 className='text-lg font-semibold mb-3'>Property</h3>
                            <div className='flex gap-4'>
                                {booking.propertyImage && (
                                    <div className='relative w-32 h-32 rounded-lg overflow-hidden flex-shrink-0'>
                                        <Image
                                            src={booking.propertyImage}
                                            alt={booking.propertyTitle}
                                            fill
                                            className='object-cover'
                                        />
                                    </div>
                                )}
                                <div>
                                    <h4 className='font-semibold text-xl mb-2'>{booking.propertyTitle}</h4>
                                    <div className='flex items-center gap-2 text-gray-600'>
                                        <MapPin className='w-4 h-4' />
                                        <span>{booking.propertyCity}</span>
                                    </div>
                                </div>
                            </div>
                        </div>

                        {/* Guest Info */}
                        <div className='mb-6'>
                            <h3 className='text-lg font-semibold mb-3'>Guest Information</h3>
                            <div className='space-y-3'>
                                <div className='flex items-center gap-3'>
                                    {booking.guestAvatar ? (
                                        <div className='relative w-12 h-12 rounded-full overflow-hidden'>
                                            <Image
                                                src={booking.guestAvatar}
                                                alt={booking.guestName}
                                                fill
                                                className='object-cover'
                                            />
                                        </div>
                                    ) : (
                                        <div className='w-12 h-12 rounded-full bg-gray-200 flex items-center justify-center'>
                                            <User className='w-6 h-6 text-gray-500' />
                                        </div>
                                    )}
                                    <div>
                                        <p className='font-semibold'>{booking.guestName}</p>
                                        {booking.guestEmail && (
                                            <div className='flex items-center gap-1 text-sm text-gray-600'>
                                                <Mail className='w-3 h-3' />
                                                <span>{booking.guestEmail}</span>
                                            </div>
                                        )}
                                    </div>
                                </div>
                            </div>
                        </div>

                        {/* Booking Details */}
                        <div className='mb-6'>
                            <h3 className='text-lg font-semibold mb-3'>Reservation Details</h3>
                            <div className='grid grid-cols-2 gap-4'>
                                <div className='flex items-start gap-3'>
                                    <Calendar className='w-5 h-5 text-gray-500 mt-0.5' />
                                    <div>
                                        <p className='text-sm text-gray-600'>Check-in</p>
                                        <p className='font-semibold'>{new Date(booking.checkInDate).toLocaleDateString('en-US', { weekday: 'short', year: 'numeric', month: 'short', day: 'numeric' })}</p>
                                    </div>
                                </div>
                                <div className='flex items-start gap-3'>
                                    <Calendar className='w-5 h-5 text-gray-500 mt-0.5' />
                                    <div>
                                        <p className='text-sm text-gray-600'>Check-out</p>
                                        <p className='font-semibold'>{new Date(booking.checkOutDate).toLocaleDateString('en-US', { weekday: 'short', year: 'numeric', month: 'short', day: 'numeric' })}</p>
                                    </div>
                                </div>
                                <div className='flex items-start gap-3'>
                                    <Users className='w-5 h-5 text-gray-500 mt-0.5' />
                                    <div>
                                        <p className='text-sm text-gray-600'>Guests</p>
                                        <p className='font-semibold'>{booking.numberOfGuests} {booking.numberOfGuests === 1 ? 'guest' : 'guests'}</p>
                                    </div>
                                </div>
                                <div className='flex items-start gap-3'>
                                    <Euro className='w-5 h-5 text-gray-500 mt-0.5' />
                                    <div>
                                        <p className='text-sm text-gray-600'>Total Price</p>
                                        <p className='font-semibold text-xl text-text-pink'>€{booking.totalPrice}</p>
                                    </div>
                                </div>
                            </div>
                        </div>

                        {/* Actions */}
                        {showActions && (
                            <div className='flex gap-3 pt-4 border-t border-gray-200'>
                                <button
                                    onClick={onClose}
                                    disabled={isLoading}
                                    className='flex-1 px-6 py-3 border-2 border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors font-medium disabled:opacity-50'
                                >
                                    Close
                                </button>
                                {onReject && (
                                    <button
                                        onClick={handleReject}
                                        disabled={isLoading}
                                        className='flex-1 px-6 py-3 border-2 border-red-500 text-red-500 rounded-lg hover:bg-red-50 transition-colors font-medium disabled:opacity-50 flex items-center justify-center gap-2'
                                    >
                                        <XCircle className='w-5 h-5' />
                                        <span>Reject</span>
                                    </button>
                                )}
                                {onAccept && (
                                    <button
                                        onClick={handleAccept}
                                        disabled={isLoading}
                                        className='flex-1 px-6 py-3 bg-green-500 text-white rounded-lg hover:bg-green-600 transition-colors font-medium disabled:opacity-50 flex items-center justify-center gap-2'
                                    >
                                        <CheckCircle className='w-5 h-5' />
                                        <span>{isLoading ? 'Processing...' : 'Accept'}</span>
                                    </button>
                                )}
                            </div>
                        )}

                        {!showActions && (
                            <div className='pt-4 border-t border-gray-200'>
                                <button
                                    onClick={onClose}
                                    className='w-full px-6 py-3 border-2 border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-colors font-medium'
                                >
                                    Close
                                </button>
                            </div>
                        )}
                    </CardContent>
                </Card>
            </div>
        </>
    );
};