import React from 'react';

export interface ButtonProps extends React.ButtonHTMLAttributes<HTMLButtonElement> {
	variant?: 'purple' | 'icon' | 'outline' | 'ghost' | 'danger';
	size?: 'sm' | 'md' | 'lg';
	fullWidth?: boolean;
	isLoading?: boolean;
	children: React.ReactNode;
}

export const Button: React.FC<ButtonProps> = ({
	variant = 'purple',
	size = 'md',
	fullWidth = false,
	isLoading = false,
	disabled,
	children,
	className = '',
	...props
}) => {
  	const baseStyles = 'inline-flex items-center justify-center font-yaldevi font-medium transition-all duration-200 disabled:opacity-50 disabled:cursor-not-allowed'; // ---------- Yaldevi font doesn't work
  
  	const variants = { // ================ CHANGE THE STYLE HERE OR IN THE TAILWIND CONFIG
		purple: 'bg-background-light-purple hover:bg-background-darker-purple text-text-black border-2 border-border-pink',
		icon: 'bg-background-pink hover:bg-background-light-purple text-text-pink border-2 border-border-pink rounded-full', // ------------ rounded-full doesn't work after install lucide-react
		outline: 'bg-transparent border-2 border-border-black text-text-black hover:bg-background-blue-gray-light',
		ghost: 'bg-transparent text-text-black hover:bg-background-blue-gray-light',
		danger: 'bg-red-500 hover:bg-red-600 text-white border-2 border-red-700',
  	};
  
  	const sizes = {
		sm: 'px-3 py-1.5 text-sm rounded-md',
		md: 'px-5 py-2.5 text-base rounded-lg',
		lg: 'px-7 py-3.5 text-lg rounded-xl',
  	};
  
  	const widthClass = fullWidth ? 'w-full' : '';
  
	return (
		<button
		className={`${baseStyles} ${variants[variant]} ${sizes[size]} ${widthClass} ${className}`}
		disabled={disabled || isLoading}
		{...props}
		>
		{isLoading ? ( // ----------------- Basic oading spinner
			<>
			<svg className="animate-spin -ml-1 mr-2 h-4 w-4" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24">
				<circle className="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" strokeWidth="4"></circle>
				<path className="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
			</svg>
			Loading...
			</>
		) : children}
		</button>
	);
};