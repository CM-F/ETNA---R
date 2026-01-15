'use client';

import { useEffect, useState } from 'react';

import { useRouter } from 'next/navigation';
import { useAuth } from '@/components/hooks/useAuth';

import { Header } from '@/components/layout/Header';
import { Footer } from '@/components/layout/Footer';
import { Container } from '@/components/layout/Container';

import { ProfileSidebar } from '@/components/features/ProfileSidebar';

import { ReviewCard } from '@/components/ui/ReviewCard';
import { Pagination } from '@/components/ui/Pagination';

import { MessageSquare } from 'lucide-react';

import { api } from '@/lib/api';
import type { Review, Property } from '@/types';

const ITEMS_PER_PAGE = 10;

export default function CommentsPage() {
    const router = useRouter();
    const { user, isLoading: authLoading, logout } = useAuth();
    const [comments, setComments] = useState<Review[]>([]);
    const [properties, setProperties] = useState<Map<number, Property>>(new Map());
    const [isLoading, setIsLoading] = useState(true);
    const [currentPage, setCurrentPage] = useState(1);

    // Redirect if not authenticated
    useEffect(() => {
        if (!authLoading && !user) {
            router.push('/auth/login');
        }
    }, [user, authLoading, router]);

    // Fetch comments (reviews written BY the user as a guest)
    useEffect(() => {
        async function fetchComments() {
            if (!user) return;

            try {
                setIsLoading(true);
                const userComments = await api.reviews.getByGuest(user.id);
                setComments(userComments);

                // Fetch properties for each comment
                const propertiesMap = new Map<number, Property>();
                for (const comment of userComments) {
                    if (!propertiesMap.has(comment.propertyId)) {
                        const property = await api.properties.getById(comment.propertyId);
                        if (property) {
                            propertiesMap.set(comment.propertyId, property);
                        }
                    }
                }
                setProperties(propertiesMap);
            } catch (err) {
                console.error('Failed to load comments:', err);
            } finally {
                setIsLoading(false);
            }
        }

        if (!authLoading) {
            fetchComments();
        }
    }, [user, authLoading]);

    // Pagination logic
    const totalPages = Math.ceil(comments.length / ITEMS_PER_PAGE);
    const startIndex = (currentPage - 1) * ITEMS_PER_PAGE;
    const endIndex = startIndex + ITEMS_PER_PAGE;
    const currentComments = comments.slice(startIndex, endIndex);

    // Loading state
    if (authLoading || isLoading) {
        return (
            <>
                <Header user={null} />
                <main className="min-h-screen flex items-center justify-center">
                    <div className='text-center'>
                        <div className='animate-spin rounded-full h-12 w-12 border-b-2 border-text-pink mx-auto mb-4'></div>
                        <p className='text-text-blue font-yaldevi'>Loading your comments...</p>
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
                                    My Comments
                                </h1>
                                <p className='text-gray-600'>
                                    All the reviews you've written on properties ({comments.length})
                                </p>
                            </div>

                            {/* Comments List */}
                            {comments.length === 0 ? (
                                <div className='text-center py-16'>
                                    <MessageSquare className='w-16 h-16 text-gray-300 mx-auto mb-4' />
                                    <h3 className='text-xl font-semibold mb-2'>No comments yet</h3>
                                    <p className='text-gray-600 mb-6'>
                                        Complete a booking to leave your first review
                                    </p>
                                </div>
                            ) : (
                                <>
                                    <div className='space-y-6'>
                                        {currentComments.map(comment => {
                                            const property = properties.get(comment.propertyId);
                                            
                                            return (
                                                <div key={comment.id} className='space-y-3'>
                                                    {/* Property Info */}
                                                    {property && (
                                                        <div 
                                                            className='flex items-center gap-3 cursor-pointer hover:opacity-80'
                                                            onClick={() => router.push(`/properties/${property.id}`)}
                                                        >
                                                            {property.images?.[0] && (
                                                                <img
                                                                    src={property.images[0]}
                                                                    alt={property.title}
                                                                    className='w-16 h-16 rounded-lg object-cover border-2 border-border-black'
                                                                />
                                                            )}
                                                            <div>
                                                                <h3 className='font-semibold text-text-blue hover:text-text-pink'>
                                                                    {property.title}
                                                                </h3>
                                                                <p className='text-sm text-gray-600'>
                                                                    {property.city}, {property.country}
                                                                </p>
                                                            </div>
                                                        </div>
                                                    )}
                                                    
                                                    {/* Comment Card */}
                                                    <ReviewCard
                                                        review={comment}
                                                        guest={user}
                                                        showHostResponse={true}
                                                    />
                                                </div>
                                            );
                                        })}
                                    </div>

                                    {/* Pagination */}
                                    <Pagination
                                        currentPage={currentPage}
                                        totalPages={totalPages}
                                        onPageChange={setCurrentPage}
                                        itemsPerPage={ITEMS_PER_PAGE}
                                        totalItems={comments.length}
                                    />
                                </>
                            )}
                        </div>
                    </div>
                </Container>
            </main>

            <Footer />
        </>
    );
}