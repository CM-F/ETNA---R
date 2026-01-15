'use client';

import { useEffect, useState } from 'react';
import { useRouter, useParams } from 'next/navigation';
import { useAuth } from '@/components/hooks/useAuth';
import { useReviews } from '@/components/hooks/useReviews';
import { Header } from '@/components/layout/Header';
import { Footer } from '@/components/layout/Footer';
import { Container } from '@/components/layout/Container';
import { ReviewCard } from '@/components/ui/ReviewCard';
import { HostResponseModal } from '@/components/modals/HostResponseModal';
import { Pagination } from '@/components/ui/Pagination';
import { Star, MessageSquare, ArrowLeft } from 'lucide-react';
import { Button } from '@/components/ui/Button';
import { api } from '@/lib/api';
import type { Review, Property, User } from '@/types';

const ITEMS_PER_PAGE = 10;

export default function PropertyReviewsPage() {
    const router = useRouter();
    const params = useParams();
    const propertyId = parseInt(params.id as string);
    
    const { user, isLoading: authLoading } = useAuth();
    const { addHostResponse } = useReviews();
    
    const [property, setProperty] = useState<Property | null>(null);
    const [reviews, setReviews] = useState<Review[]>([]);
    const [guests, setGuests] = useState<Map<number, User>>(new Map());
    const [isLoading, setIsLoading] = useState(true);
    const [currentPage, setCurrentPage] = useState(1);

    // Host response modal state
    const [isResponseModalOpen, setIsResponseModalOpen] = useState(false);
    const [selectedReview, setSelectedReview] = useState<Review | null>(null);

    // Fetch property and reviews
    useEffect(() => {
        async function fetchData() {
            try {
                setIsLoading(true);
                
                // Fetch property
                const propertyData = await api.properties.getById(propertyId);
                if (!propertyData) {
                    router.push('/properties');
                    return;
                }
                setProperty(propertyData);

                // Fetch reviews
                const propertyReviews = await api.reviews.getByProperty(propertyId);
                setReviews(propertyReviews);

                // Fetch guests for each review
                const guestsMap = new Map<number, User>();
                for (const review of propertyReviews) {
                    if (!guestsMap.has(review.guestId)) {
                        const guest = await api.auth.getUserById(review.guestId);
                        if (guest) {
                            guestsMap.set(review.guestId, guest);
                        }
                    }
                }
                setGuests(guestsMap);
            } catch (err) {
                console.error('Failed to load reviews:', err);
            } finally {
                setIsLoading(false);
            }
        }

        fetchData();
    }, [propertyId, router]);

    // Handle open response modal
    const handleOpenResponseModal = (review: Review) => {
        setSelectedReview(review);
        setIsResponseModalOpen(true);
    };

    // Handle submit response
    const handleSubmitResponse = async (response: string) => {
        if (!selectedReview) return;

        try {
            const updatedReview = await addHostResponse({
                reviewId: selectedReview.id,
                response
            });

            // Update local state
            setReviews(prev => prev.map(r => r.id === updatedReview.id ? updatedReview : r));
        } catch (err) {
            throw err;
        }
    };

    // Check if user is the host of this property
    const isPropertyHost = user && property && user.id === property.hostId;

    // Pagination logic
    const totalPages = Math.ceil(reviews.length / ITEMS_PER_PAGE);
    const startIndex = (currentPage - 1) * ITEMS_PER_PAGE;
    const endIndex = startIndex + ITEMS_PER_PAGE;
    const currentReviews = reviews.slice(startIndex, endIndex);

    // Calculate average rating
    const averageRating = reviews.length > 0
        ? (reviews.reduce((sum, r) => sum + r.rating, 0) / reviews.length).toFixed(1)
        : '0.0';

    // Calculate rating distribution
    const ratingDistribution = [5, 4, 3, 2, 1].map(rating => ({
        rating,
        count: reviews.filter(r => r.rating === rating).length,
        percentage: reviews.length > 0 
            ? (reviews.filter(r => r.rating === rating).length / reviews.length) * 100 
            : 0
    }));

    // Loading state
    if (authLoading || isLoading) {
        return (
            <>
                <Header user={null} />
                <main className="min-h-screen flex items-center justify-center">
                    <div className='text-center'>
                        <div className='animate-spin rounded-full h-12 w-12 border-b-2 border-text-pink mx-auto mb-4'></div>
                        <p className='text-text-blue font-yaldevi'>Loading reviews...</p>
                    </div>
                </main>
                <Footer />
            </>
        );
    }

    if (!property) return null;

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
                    {/* Back button */}
                    <Button
                        variant='ghost'
                        onClick={() => router.push(`/properties/${propertyId}`)}
                        className='mb-6 flex items-center gap-2'
                    >
                        <ArrowLeft className='w-4 h-4' />
                        Back to property
                    </Button>

                    {/* Property Info */}
                    <div className='mb-8'>
                        <h1 className='font-Yaldevi text-4xl mobile:text-3xl font-thin mb-2'>
                            Reviews for {property.title}
                        </h1>
                        <p className='text-gray-600'>
                            {property.city}, {property.country}
                        </p>
                    </div>

                    <div className='grid desktop:grid-cols-3 gap-8'>
                        {/* Rating Summary */}
                        <aside className='desktop:col-span-1'>
                            <div className='sticky top-8 space-y-6'>
                                {/* Overall Rating */}
                                <div className='bg-white rounded-xl border-2 border-border-black p-6'>
                                    <h2 className='font-semibold text-lg mb-4'>Overall Rating</h2>
                                    <div className='flex items-center gap-3 mb-2'>
                                        <Star className='w-8 h-8 fill-yellow-400 text-yellow-400' />
                                        <span className='text-4xl font-bold'>{averageRating}</span>
                                    </div>
                                    <p className='text-gray-600 text-sm'>
                                        Based on {reviews.length} {reviews.length === 1 ? 'review' : 'reviews'}
                                    </p>
                                </div>

                                {/* Rating Distribution */}
                                {reviews.length > 0 && (
                                    <div className='bg-white rounded-xl border-2 border-border-black p-6'>
                                        <h2 className='font-semibold text-lg mb-4'>Rating Distribution</h2>
                                        <div className='space-y-3'>
                                            {ratingDistribution.map(({ rating, count, percentage }) => (
                                                <div key={rating} className='flex items-center gap-3'>
                                                    <span className='text-sm font-medium w-8'>{rating} ★</span>
                                                    <div className='flex-1 bg-gray-200 rounded-full h-2'>
                                                        <div
                                                            className='bg-yellow-400 h-2 rounded-full transition-all'
                                                            style={{ width: `${percentage}%` }}
                                                        />
                                                    </div>
                                                    <span className='text-sm text-gray-600 w-8 text-right'>{count}</span>
                                                </div>
                                            ))}
                                        </div>
                                    </div>
                                )}
                            </div>
                        </aside>

                        {/* Reviews List */}
                        <div className='desktop:col-span-2'>
                            <h2 className='font-semibold text-2xl mb-6'>
                                All Reviews ({reviews.length})
                            </h2>

                            {reviews.length === 0 ? (
                                <div className='text-center py-16 bg-white rounded-xl border-2 border-border-black'>
                                    <MessageSquare className='w-16 h-16 text-gray-300 mx-auto mb-4' />
                                    <h3 className='text-xl font-semibold mb-2'>No reviews yet</h3>
                                    <p className='text-gray-600'>
                                        Be the first to review this property
                                    </p>
                                </div>
                            ) : (
                                <>
                                    <div className='space-y-6'>
                                        {currentReviews.map(review => {
                                            const guest = guests.get(review.guestId);
                                            
                                            return (
                                                <ReviewCard
                                                    key={review.id}
                                                    review={review}
                                                    guest={guest}
                                                    showHostResponse={true}
                                                    onRespond={
                                                        isPropertyHost && !review.hostResponse 
                                                            ? () => handleOpenResponseModal(review) 
                                                            : undefined
                                                    }
                                                />
                                            );
                                        })}
                                    </div>

                                    {/* Pagination */}
                                    <Pagination
                                        currentPage={currentPage}
                                        totalPages={totalPages}
                                        onPageChange={setCurrentPage}
                                        itemsPerPage={ITEMS_PER_PAGE}
                                        totalItems={reviews.length}
                                    />
                                </>
                            )}
                        </div>
                    </div>
                </Container>
            </main>

            <Footer />

            {/* Host Response Modal */}
            {isPropertyHost && (
                <HostResponseModal
                    review={selectedReview}
                    isOpen={isResponseModalOpen}
                    onClose={() => {
                        setIsResponseModalOpen(false);
                        setSelectedReview(null);
                    }}
                    onSubmit={handleSubmitResponse}
                />
            )}
        </>
    );
}