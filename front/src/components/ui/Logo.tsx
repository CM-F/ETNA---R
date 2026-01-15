import React from 'react';
import Link from 'next/link';

export interface LogoProps {
    size?: 'sm' | 'md' | 'lg';
    showText?: boolean;
    href?: string;
    className?: string;
}

const sizeClasses = {
    sm: {img: 'w-12', text: 'text-lg'},
    md: {img: 'w-16', text: 'text-2xl'},
    lg: {img: 'w-20', text: 'text-3xl'},
};

export const Logo: React.FC<LogoProps> = ({
    size = 'md',
    showText = true,
    href = '/',
    className = ''
}) => {
    const content = (
        <div className={`flex items-center gap-2 ${className}`}>
            <img className={sizeClasses[size].img} src="/images/logo.svg" alt="logo" />
            {showText && <span className={`font-yaldevi ${sizeClasses[size].text} text-text-blue drop-shadow-[2px_2px_0px_rgba(227,79,193,0.5)]`}>ETNA R</span>}
        </div>
    );
        
    return href ? (
        <Link href={href}>
            {content}
        </Link>
    ) : content;
};
    