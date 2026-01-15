import { fa } from "@faker-js/faker";
import React from "react";

export interface ContainerProps {
    children: React.ReactNode;
    size?: 'sm' | 'md' | 'lg' | 'full';
    className?: string;
    noPadding?: boolean;
}

export const Container: React.FC<ContainerProps> = ({
    children,
    size = 'lg',
    className = '',
    noPadding = false
    }) => {
        const sizes = {
            sm: 'max-w-3xl', // -------------- 768px
            md: 'max-w-content', // ------------- 1024px
            lg: 'max-w-container', // ------------- 1280px
            full: 'max-w-full',
        };
    
    const paddingClass = noPadding ? '' : 'px-4 mobile:px-6 tablet:px-8';

    return (
        <div className={`mx-auto ${sizes[size]} ${paddingClass} ${className}`}>
            {children}
        </div>
    );
};