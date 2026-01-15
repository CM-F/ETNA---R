'use client';

import { useEffect, useState } from 'react';
import { useRouter } from 'next/navigation';

import { useAuth } from '@/components/hooks/useAuth';
import { useFavorites } from '@/components/hooks/useFavorites';

import { Header } from '@/components/layout/Header';
import { Footer } from '@/components/layout/Footer';
import { Container } from '@/components/layout/Container';

import { ProfileSidebar } from '@/components/features/ProfileSidebar';
import { PropertyCard } from '@/components/features/PropertyCard';

import { Heart } from 'lucide-react';

import { api } from '@/lib/api';
import type { Property } from '@/types';

export default function FavoritesPage() {
    const router = useRouter();
    const { user, isLoading: authLoading, logout } = useAuth();
    const { favorites, isLoading: favoritesLoading } = useFavorites(user?.id);
    const [properties, setProperties] = useState<Property[]>([]);
    const [isLoadingProperties, setIsLoadingProperties] = useState(true);

    // Redirect if not authenticated
    useEffect(() => {
        if (!authLoading && !user) {
            router.push('/auth/login');
        }
    }, [user, authLoading, router]);

    // Fetch properties for favorites
    useEffect(() => {
        async function fetchProperties() {
            if (favorites.length === 0) {
                setIsLoadingProperties(false);
                setProperties([]);
                return;
            }

            try {
                setIsLoadingProperties(true);
                const fetchedProperties: Property[] = [];

                for (const propertyId of favorites) {
                    const property = await api.properties.getById(propertyId);
                    if (property) {
                        fetchedProperties.push(property);
                    }
                }

                setProperties(fetchedProperties);
            } catch (err) {
                console.error('Failed to load favorite properties:', err);
            } finally {
                setIsLoadingProperties(false);
            }
        }

        if (!favoritesLoading) {
            fetchProperties();
        }
    }, [favorites, favoritesLoading]);

    const handlePropertyClick = (propertyId: number) => {
        router.push(`/properties/${propertyId}`);
    };

    // Loading state
    if (authLoading || favoritesLoading || isLoadingProperties) {
        return (
            <>
                <Header user={null} />
                <main className="min-h-screen flex items-center justify-center">
                    <div className='text-center'>
                        <div className='animate-spin rounded-full h-12 w-12 border-b-2 border-text-pink mx-auto mb-4'></div>
                        <p className='text-text-blue font-yaldevi'>Loading your favorites...</p>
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
                user={{
                    id: user.id,
                    name: `${user.firstName} ${user.lastName}`,
                    avatar: user.profilePicture,
                    isHost: user.isHost
                }}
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
                            <div className='mb-8'>
                                <h1 className='font-Yaldevi text-4xl mobile:text-3xl font-thin mb-2'>
                                    My Favorites
                                </h1>
                                <p className='text-gray-600'>
                                    Properties you've saved ({properties.length})
                                </p>
                            </div>

                            {/* Favorites Grid */}
                            {properties.length === 0 ? (
                                <div className='text-center py-16'>
                                    <Heart className='w-16 h-16 text-gray-300 mx-auto mb-4' />
                                    <h3 className='text-xl font-semibold mb-2'>No favorites yet</h3>
                                    <p className='text-gray-600 mb-6'>
                                        Start exploring and save your favorite properties
                                    </p>
                                    <button
                                        onClick={() => router.push('/')}
                                        className='px-6 py-3 bg-text-pink text-white rounded-lg hover:bg-pink-600 transition-colors font-yaldevi'
                                    >
                                        Discover Properties
                                    </button>
                                </div>
                            ) : (
                                <div className='grid grid-cols-1 tablet:grid-cols-2 desktop:grid-cols-3 gap-6'>
                                    {properties.map(property => (
                                        <PropertyCard
                                            key={property.id}
                                            property={property}
                                            onClick={handlePropertyClick}
                                        />
                                    ))}
                                </div>
                            )}
                        </div>
                    </div>
                </Container>
            </main>

            <Footer />
        </>
    );
}