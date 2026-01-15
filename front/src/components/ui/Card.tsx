import React from 'react';

export interface CardProps {
	children: React.ReactNode;
	variant?: 'default' | 'reserve' | 'elevated' | 'property';
	onClick?: () => void;
	className?: string;
	
}

export const Card: React.FC<CardProps> = ({
	children,
	variant = 'default',
	onClick,
	className = '',
	
	}) => {
		const baseStyles = 'rounded-xl transition-all duration-200';
	
		const variants = {
			default: 'border-2 border-border-black bg-white shadow-card hover:shadow-card p-4',
			reserve: 'shadow-reserve-card p-4',
			elevated: 'bg-white shadow-lg p-4',
			property: ' bg-white shadow-card cursor-pointer hover:shadow-reserve-card hover:scale-[1.01] active:scale-[0.98] p-0',

		};

		return (
			<div
			className={`${baseStyles} ${variants[variant]} ${className}`}
			onClick={onClick}
			role={onClick ? 'button' : undefined}
			tabIndex={onClick ? 0 : undefined}
			>
			{children}
			</div>
		);
	};

export const CardHeader: React.FC<{ children: React.ReactNode; className?: string }> = ({
	children,
	className = '',
	}) => {
		return <div className={`mb-3 ${className}`}>{children}</div>;
};

export const CardContent: React.FC<{ children: React.ReactNode; className?: string }> = ({
	children,
	className = '',
	}) => {
  		return <div className={className}>{children}</div>;
};

export const CardFooter: React.FC<{ children: React.ReactNode; className?: string }> = ({
	children,
	className = '',
	}) => {
  		return <div className={`mt-3 pt-3 border-t border-border-blue ${className}`}>{children}</div>;
};
