import React from 'react';
import Image from 'next/image';

export interface AvatarProps {
	src?: string;
	alt?: string;
	initials?: string;
	size?: 'xs' | 'sm' | 'md' | 'lg' | 'xl';
	status?: 'online' | 'offline' | 'away' | 'busy';
	className?: string;
	onClick?: () => void;
};

export const Avatar: React.FC<AvatarProps> = ({
	src,
	alt = 'Avatar',
	initials,
	size = 'md',
	status,
	className = '',
	onClick,
	}) => {
		const sizes = {
			xs: 'w-6 h-6 text-xs',
			sm: 'w-8 h-8 text-sm',
			md: 'w-10 h-10 text-base',
			lg: 'w-14 h-14 text-lg',
			xl: 'w-20 h-20 text-2xl',
		};
	
		const statusColors = {
			online: 'bg-green-500',
			offline: 'bg-gray-400',
			away: 'bg-yellow-500',
			busy: 'bg-red-500',
		};
	
		const statusSizes = {
			xs: 'w-1.5 h-1.5',
			sm: 'w-2 h-2',
			md: 'w-2.5 h-2.5',
			lg: 'w-3 h-3',
			xl: 'w-4 h-4',
		};
		// ==================== HERE TO CHANGE THE STYLE =====================
		const baseStyles = 'relative inline-flex items-center justify-center rounded-full overflow-hidden border-2 border-border-blue bg-background-light-purple font-yaldevi font-semibold text-text-black';
		const clickableStyles = onClick ? 'cursor-pointer hover:opacity-80 transition-opacity' : '';
	
		const getInitials = (name?: string) => {
			if (!name) return '??';
			const parts = name.split(' ');
			if (parts.length >= 2) {
			return `${parts[0][0]}${parts[1][0]}`.toUpperCase();
			}
			return name.substring(0, 2).toUpperCase();
  	};

	return (
		<div className="relative inline-block">
			<div
				className={`${baseStyles} ${sizes[size]} ${clickableStyles} ${className}`}
				onClick={onClick}
				role={onClick ? 'button' : undefined}
				tabIndex={onClick ? 0 : undefined}
			>
				{src ? (
					<Image
						src={src}
						alt={alt}
						fill
						className="object-cover"
						sizes={sizes[size]}
					/>
				) : (
					<span>{initials || getInitials(alt)}</span>
					)}
			</div>
			
			{/* {status && (
				<span
				className={`absolute bottom-1.5 right-1.5 block rounded-full ${statusColors[status]} ${statusSizes[size]}`}
				aria-label={`Status: ${status}`}
				/>
			)} */}
			</div>
	);
}