import React from 'react';
import { Star, MessageSquare } from 'lucide-react';
import { Card, CardContent } from '@/components/ui/Card';
import type { Review, User } from '@/types';

interface ReviewCardProps {
    review: Review;
    guest?: User;
    showHostResponse?: boolean;
    onRespond?: () => void;
}

export const ReviewCard: React.FC<ReviewCardProps> = ({
    review,
    guest,
    showHostResponse = true,
    onRespond
}) => {
    const formatDate = (date: Date) => {
        return new Date(date).toLocaleDateString('en-US', {
            year: 'numeric',
            month: 'long',
            day: 'numeric'
        });
    };

    return (
        <Card variant="default" className="mb-4">
            <CardContent>
                {/* Guest Info & Rating */}
                <div className="flex items-start justify-between mb-3">
                    <div className="flex items-center gap-3">
                        {guest && (
                            <div className="w-12 h-12 rounded-full bg-gray-200 overflow-hidden">
                                {guest.profilePicture ? (
                                    <img 
                                        src={guest.profilePicture} 
                                        alt={`${guest.firstName} ${guest.lastName}`}
                                        className="w-full h-full object-cover"
                                    />
                                ) : (
                                    <div className="w-full h-full flex items-center justify-center text-gray-500 font-semibold">
                                        {guest.firstName[0]}{guest.lastName[0]}
                                    </div>
                                )}
                            </div>
                        )}
                        <div>
                            <h4 className="font-semibold text-text-blue">
                                {guest ? `${guest.firstName} ${guest.lastName}` : 'Guest'}
                            </h4>
                            <p className="text-sm text-gray-500">{formatDate(review.createdAt)}</p>
                        </div>
                    </div>
                    
                    {/* Rating Stars */}
                    <div className="flex items-center gap-1">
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
                </div>

                {/* Review Comment */}
                <p className="text-gray-700 mb-4">{review.comment}</p>

                {/* Host Response */}
                {showHostResponse && review.hostResponse && (
                    <div className="mt-4 pl-4 border-l-4 border-text-pink bg-gray-50 p-4 rounded-r-lg">
                        <div className="flex items-center gap-2 mb-2">
                            <MessageSquare className="w-4 h-4 text-text-pink" />
                            <span className="font-semibold text-text-blue text-sm">Host Response</span>
                            {review.hostResponseDate && (
                                <span className="text-xs text-gray-500 ml-auto">
                                    {formatDate(review.hostResponseDate)}
                                </span>
                            )}
                        </div>
                        <p className="text-gray-700 text-sm">{review.hostResponse}</p>
                    </div>
                )}

                {/* Respond Button for Host */}
                {showHostResponse && !review.hostResponse && onRespond && (
                    <button
                        onClick={onRespond}
                        className="mt-3 text-sm text-text-pink hover:text-pink-700 font-medium flex items-center gap-2"
                    >
                        <MessageSquare className="w-4 h-4" />
                        Respond to this review
                    </button>
                )}
            </CardContent>
        </Card>
    );
};