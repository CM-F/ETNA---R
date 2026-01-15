import { useState, useEffect, useCallback } from 'react';
import { favoriteService } from '@/lib/api/properties';

export function useFavorites(userId: number | undefined) {
    const [favorites, setFavorites] = useState<number[]>([]);
    const [isLoading, setIsLoading] = useState(false);
    const [error, setError] = useState<string | null>(null);

    // Charger les favoris au montage
    useEffect(() => {
        if (!userId) return;

        const loadFavorites = async () => {
            setIsLoading(true);
            try {
                const favIds = await favoriteService.getAll(userId);
                setFavorites(favIds);
                setError(null);
            } catch (err) {
                setError('Failed to load favorites');
                console.error(err);
            } finally {
                setIsLoading(false);
            }
        };

        loadFavorites();
    }, [userId]);

    // Ajouter aux favoris
    const addFavorite = useCallback(async (propertyId: number) => {
        if (!userId) return;

        try {
            await favoriteService.add(userId, propertyId);
            setFavorites(prev => [...prev, propertyId]);
            setError(null);
        } catch (err) {
            setError('Failed to add favorite');
            console.error(err);
        }
    }, [userId]);

    // Retirer des favoris
    const removeFavorite = useCallback(async (propertyId: number) => {
        if (!userId) return;

        try {
            await favoriteService.remove(userId, propertyId);
            setFavorites(prev => prev.filter(id => id !== propertyId));
            setError(null);
        } catch (err) {
            setError('Failed to remove favorite');
            console.error(err);
        }
    }, [userId]);

    // Toggle favori
    const toggleFavorite = useCallback(async (propertyId: number) => {
        if (favorites.includes(propertyId)) {
            await removeFavorite(propertyId);
        } else {
            await addFavorite(propertyId);
        }
    }, [favorites, addFavorite, removeFavorite]);

    // Vérifier si une propriété est favorite
    const isFavorite = useCallback((propertyId: number) => {
        return favorites.includes(propertyId);
    }, [favorites]);

    return {
        favorites,
        isLoading,
        error,
        addFavorite,
        removeFavorite,
        toggleFavorite,
        isFavorite
    };
}