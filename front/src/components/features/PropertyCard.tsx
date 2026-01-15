'use client';

import { useRouter } from 'next/navigation';
import Image from 'next/image';
import { Card, CardContent } from '@/components/ui/Card';
import { FavoriteButton } from '@/components/ui/FavoriteButton';
import { useAuth } from '@/components/hooks/useAuth';
import type { Property } from '@/types';
import { MapPin, Star } from 'lucide-react';

export interface PropertyCardProps {
    property: Property;
    onClick?: (propertyId: number) => void;
}

export const PropertyCard: React.FC<PropertyCardProps> = ({
    property,
    onClick
}) => {
    const router = useRouter();
    const { user } = useAuth();

    const handleClick = () => {
        if (onClick) {
            onClick(property.id);
        } else {
            router.push(`/properties/${property.id}`);
        }
    };

    const pricePerNight = property.pricePerNight

    return (
        <Card
            variant='property'
            onClick={handleClick}
            className='group overflow-hidden p-0'
        >
            {/* --------------- Image container ------------ */}
            <div className='relative w-full h-48'>
                <Image
                    src={property.images && property.images.length > 0 ? property.images[0] : '/placeholder-property.jpg'}
                    alt={property.title}
                    fill
                    className='object-cover group-hover:scale-105 transition-transform duration-300'
                    sizes="(max-width: 425px) 100vw, (max-width: 768px) 50vw, 25vw"
                />
                <FavoriteButton
                    propertyId={property.id}
                    userId={user?.id}
                    variant="card"
                />                
            </div>

            <CardContent className='mt-3 space-y-2 p-4'>
                {/* Title */}
                <h3 className="font-yrsa text-lg font-bold line-clamp-1 group-hover:text-text-pink transition-colors">
                    {property.title}
                </h3>

                {/* Location */}
                <p className="text-sm text-gray-600 line-clamp-1">
                    {property.city}
                </p>

                {/* Details */}
                <div className="flex items-center justify-between text-sm">
                <div className="text-gray-600">
                    {property.maxGuests} guest{property.maxGuests > 1 ? 's' : ''} • {property.bedrooms} bed{property.bedrooms > 1 ? 's' : ''}
                </div>
                
                {/* Rating */}
                {property.rating && (
                    <div className="flex items-center gap-1">
                        <Star className="w-4 h-4 fill-background-golden-yellow text-background-golden-yellow" />
                        <span className="font-semibold">{property.rating.toFixed(1)}</span>
                    </div>
                )}
                </div>

                {/* Price */}
                <div className="pt-2 border-t border-gray-200">
                    <p className="font-semibold text-base">
                        {pricePerNight} € <span className="font-normal text-gray-600">/ night</span>
                    </p>
                </div>
            </CardContent>
        </Card>
    )
}