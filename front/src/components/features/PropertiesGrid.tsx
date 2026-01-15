'use client';

import React from "react";
import { PropertyCard } from "./PropertyCard";
import { Section } from "@/components/layout/Section"
import type { Property } from "@/types";

export interface PropertiesGridProps {
    properties: Property[],
    title?: string,
    emptyMessage? : string,
    onPropertyClick: (propertyId: number) => void,
    columns?: {
        mobile?: number,
        tablet?: number,
        desktop?: number
    };
}

export const PropertiesGrid: React.FC<PropertiesGridProps> = ({
    properties,
    title,
    emptyMessage = 'No property found.',
    onPropertyClick,
    columns = {
        mobile: 1,
        tablet: 2,
        desktop: 4
    },
}) => {
    function getGridClasss () {
        const mobileClass = columns.mobile === 1 ? 'grid-cols-1' : columns.mobile === 2 ? 'grid-cols-2' : 'grid-cols-3';
        const tabletClass = columns.tablet === 2 ? 'tablet:grid-cols-2' : columns.tablet === 3 ? 'tablet:grid-cols-3' : 'tablet:grid-cols-4';
        const desktopClass = columns.desktop === 3 ? 'desktop:grid-cols-3' : columns.desktop === 4 ? 'desktop:grid-cols-4' : 'desktop:grid-cols-5';

        return `${mobileClass} ${tabletClass} ${desktopClass}`;
    };

    if (properties.length === 0) {
        return (
            <div className="text-center py-12">
                <p className="text-gray-500 text-lg font-yaldevi">{emptyMessage}</p>
            </div>
        );
    }

    return (
        <div>
            {title && (
                <h2 className="font-yrsa text-2xl tablet:text-3xl desktop:text-4xl font-bold mb-6 tablet:mb-8">
                    {title}
                </h2>
            )}

            <div className={`grid ${getGridClasss()} gap-4 tablet:gap-6`}>
                {properties.map((property) => (
                    <PropertyCard 
                        key={property.id}
                        property={property}
                        onClick={onPropertyClick}
                    />
                ))}
            </div>
        </div>
    )
};

export const PropertiesSection: React.FC<{
    children: React.ReactNode;
    background?: 'white' | 'cream' | 'yellow';
    className?: string;
}> = ({ children, background = 'white', className = '' }) => {
        const backgrounds = {
        white: 'bg-white',
        cream: 'bg-background-light',
        yellow: 'bg-background-yellow-light',
    };

    return (
        <section className={`py-8 tablet:py-12 ${backgrounds[background]} ${className}`}>
            {children}
        </section>
    );
}