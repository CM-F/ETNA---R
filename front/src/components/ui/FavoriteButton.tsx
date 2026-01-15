'use client';

import { useState } from 'react';
import { Heart } from 'lucide-react';
import { useFavorites } from '@/components/hooks/useFavorites';

export interface FavoriteButtonProps {
    propertyId: number;
    userId: number | undefined;
    variant?: 'card' | 'detail';
    onToggle?: (isFavorite: boolean) => void;
}

export const FavoriteButton: React.FC<FavoriteButtonProps> = ({
    propertyId,
    userId,
    variant = 'card',
    onToggle
}) => {
    const { isFavorite, toggleFavorite } = useFavorites(userId);
    const [isLoading, setIsLoading] = useState(false);
    const [showToast, setShowToast] = useState(false);
    const [toastMessage, setToastMessage] = useState('');

    const favorite = isFavorite(propertyId);

    const handleClick = async (e: React.MouseEvent) => {
        e.stopPropagation(); // Prevent card click event

        if (!userId) {
            alert('Please log in to save favorites.');
            return;
        }

        setIsLoading(true);

        try {
            await toggleFavorite(propertyId);
            
            // Show toast notification
            setToastMessage(favorite ? 'Removed from favorites' : 'Added to favorites');
            setShowToast(true);
            setTimeout(() => setShowToast(false), 3000);

            // Callback
            if (onToggle) {
                onToggle(!favorite);
            }
        } catch (error) {
            console.error('Failed to toggle favorite:', error);
            alert('Failed to update favorites. Please try again.');
        } finally {
            setIsLoading(false);
        }
    };

    const baseStyles = 'flex items-center justify-center transition-all duration-200';
    
    const variants = {
        card: 'absolute top-3 right-3 w-8 h-8 bg-white/90 hover:bg-white rounded-full shadow-md hover:shadow-lg z-10',
        detail: 'w-10 h-10 bg-white/90 hover:bg-white rounded-full shadow-md hover:shadow-lg'
    };

    return (
        <>
            <button
                onClick={handleClick}
                disabled={isLoading}
                className={`${baseStyles} ${variants[variant]} ${isLoading ? 'opacity-50 cursor-not-allowed' : ''}`}
                aria-label={favorite ? 'Remove from favorites' : 'Add to favorites'}
            >
                <Heart
                    className={`w-5 h-5 transition-all ${
                        favorite 
                            ? 'fill-red-500 text-red-500' 
                            : 'text-gray-600 hover:text-red-500'
                    }`}
                />
            </button>

            {/* Toast Notification */}
            {showToast && (
                <div className="fixed bottom-4 right-4 bg-black text-white px-6 py-3 rounded-lg shadow-lg z-50 
                    animate-in fade-in slide-in-from-bottom-4 duration-500">
                    {toastMessage}
                </div>
            )}
        </>
    );
};