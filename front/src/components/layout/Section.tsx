import React from "react";

export const Section: React.FC<{
    children: React.ReactNode,
    className?: string,
    background?: 'white' | 'cream' | 'yellow';
}> = ({ children, className = '', background = 'white' }) => {
    const backgrounds = {
        white: 'bg-white',
        cream: 'bg-background-light',
        yellow: 'bg-background-yellow-light'
    };

    return (
        <section className={`py-8 tablet:py-12 desktop:py-16 ${backgrounds[background]} ${className}`}>
            {children}
        </section>
    );
};
