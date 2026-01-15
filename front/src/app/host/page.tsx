'use client';

import React, { useEffect } from 'react';
import { useRouter } from 'next/navigation';

import { Header } from '@/components/layout/Header';
import { useAuth } from '@/components/hooks/useAuth';
import { useHost } from '@/components/hooks/useHost';
import { HostSidebar } from '@/components/features/HostSidebar';

import { Card, CardHeader, CardContent } from '@/components/ui/Card';

import { Home, Calendar, Euro, AlertCircle } from 'lucide-react';


export default function HostDashboardPage() {
    const router = useRouter();
    const { user, isLoading: authLoading, logout } = useAuth();
    const { stats, bookings, isLoading: hostLoading, error } = useHost(user?.id || 0);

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
            <div className='flex items-center justify-center min-h-screen'>
        		<main className="min-h-screen flex items-center justify-center">
					<div className='text-center'>
						<div className='animate-spin rounded-full h-12 w-12 border-b-2 border-text-pink mx-auto mb-4'></div>
						<p className='text-text-blue font-yaldevi'>Loading...</p>
					</div>
                </main>
            </div>
        );
    }

    if (!user || !user.isHost) {
        return null;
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
                            <h2 className='text-3xl font-Yaldevi font-light mb-2'>
                                Welcome back, {user.firstName} {user.lastName} !
                            </h2>
                            <p className='text-gray-600'>Here's an overview of your hosting activity.</p>
                        </div>

                        {/* Error message */}
                        {error && (
                            <div className='mb-6 p-4 bg-red-50 border border-red-200 rounded-lg flex items-center gap-2 text-red-700'>
                                <AlertCircle className='w-5 h-5' />
                                <span>{error}</span>
                            </div>
                        )}

                        {/* Stats Cards */}
                        <div className='grid grid-cols-1 tablet:grid-cols-3 gap-4 mb-8'>
                            {/* Active Properties */}
                            <Card variant='default'>
                                <CardHeader>
                                    <div className='flex items-center justify-between'>
                                        <span className='text-gray-600 text-sm font-medium'>Active Properties</span>
                                        <Home className='w-5 h-5 text-text-pink' />
                                    </div>
                                </CardHeader>
                                <CardContent>
                                    <p className='text-3xl font-bold text-gray-900'>{stats.activeProperties}</p>
                                    <button 
                                        onClick={() => router.push('/host/properties')}
                                        className='mt-2 text-sm text-text-pink hover:text-text-pink-dark font-medium'
                                    >
                                        Manage properties
                                    </button>
                                </CardContent>
                            </Card>

                            {/* Pending Bookings */}
                            <Card variant='default'>
                                <CardHeader>
                                    <div className='flex items-center justify-between'>
                                        <span className='text-gray-600 text-sm font-medium'>Pending Requests</span>
                                        <Calendar className='w-5 h-5 text-text-pink' />
                                    </div>
                                </CardHeader>
                                <CardContent>
                                    <p className='text-3xl font-bold text-gray-900'>{stats.pendingBookings}</p>
                                    <button 
                                        onClick={() => router.push('/host/bookings?tab=pending')}
                                        className='mt-2 text-sm text-text-pink hover:text-text-pink-dark font-medium'
                                    >
                                        Review requests
                                    </button>
                                </CardContent>
                            </Card>

                            {/* Monthly Revenue */}
                            <Card variant='default'>
                                <CardHeader>
                                    <div className='flex items-center justify-between'>
                                        <span className='text-gray-600 text-sm font-medium'>Monthly Revenue</span>
                                        <Euro className='w-5 h-5 text-text-pink' />
                                    </div>
                                </CardHeader>
                                <CardContent>
                                    <p className='text-3xl font-bold text-gray-900'>{stats.monthlyRevenue} €</p>
                                    <p className='mt-2 text-sm text-gray-500'>This month's earnings</p>
                                </CardContent>
                            </Card>
                        </div>

                        {/* Recent Pending Bookings */}
                        {bookings.pending.length > 0 && (
                            <div className='mb-8'>
                                <div className='flex items-center justify-between mb-4'>
                                    <h3 className='text-xl font-semibold'>Recent Requests</h3>
                                    <button 
                                        onClick={() => router.push('/host/bookings?tab=pending')}
                                        className='text-sm text-blue-600 hover:text-blue-700 font-medium'
                                    >
                                        View all
                                    </button>
                                </div>
                                <div className='space-y-4'>
                                    {bookings.pending.slice(0, 3).map(booking => (
                                        <Card key={booking.id} variant='default'>
                                            <CardContent className='flex items-center justify-between'>
                                                <div>
                                                    <p className='font-semibold'>{booking.propertyTitle}</p>
                                                    <p className='text-sm text-gray-600'>
                                                        {booking.guestName} • {new Date(booking.checkInDate).toLocaleDateString()} - {new Date(booking.checkOutDate).toLocaleDateString()}
                                                    </p>
                                                </div>
                                                <div className='text-right'>
                                                    <p className='font-semibold text-lg'>${booking.totalPrice}</p>
                                                    <span className='text-xs px-2 py-1 bg-orange-100 text-orange-700 rounded-full'>
                                                        Pending
                                                    </span>
                                                </div>
                                            </CardContent>
                                        </Card>
                                    ))}
                                </div>
                            </div>
                        )}

                        {/* Quick Actions */}
                        <div>
                            <h3 className='text-xl font-semibold mb-4'>Quick Actions</h3>
                            <div className='grid grid-cols-1 tablet:grid-cols-2 gap-4'>
                                <button
                                    onClick={() => router.push('/host/properties')}
                                    className='p-4 border-2 border-gray-200 rounded-lg hover:border-blue-400 hover:bg-blue-50 transition-all text-left'
                                >
                                    <Home className='w-6 h-6 text-blue-500 mb-2' />
                                    <p className='font-semibold'>Add New Property</p>
                                    <p className='text-sm text-gray-600'>List a new space for guests</p>
                                </button>
                                <button
                                    onClick={() => router.push('/host/bookings?tab=confirmed')}
                                    className='p-4 border-2 border-gray-200 rounded-lg hover:border-blue-400 hover:bg-blue-50 transition-all text-left'
                                >
                                    <Calendar className='w-6 h-6  text-blue-500 mb-2' />
                                    <p className='font-semibold'>View Confirmed Bookings</p>
                                    <p className='text-sm text-gray-600'>Check upcoming reservations</p>
                                </button>
                            </div>
                        </div>
                    </main>
                </div>
            </div>
        </>
    );
}