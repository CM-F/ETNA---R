import React, { forwardRef } from 'react';

export interface InputProps extends React.InputHTMLAttributes<HTMLInputElement> {
    label?: string;
    error?: string;
    helperText?: string;
    fullWidth?: boolean;
};

export const Input = forwardRef<HTMLInputElement, InputProps>(
    ({ label, error, helperText, fullWidth = false, className = '', disabled, ...props }, ref) => {
		// ===================== HERE NEED TO CUSTOMIZE THE STYLES OF THE INPUT COMPONENT =====================
		const baseInputStyles = 'font-yaldevi px-4 py-2.5 border-2 border-border-black rounded-lg bg-background-blue-gray-light text-text-black placeholder:text-gray-400 focus:outline-none focus:ring-2 focus:ring-background-darker-purple focus:border-background-darker-purple disabled:opacity-50 disabled:cursor-not-allowed transition-all duration-200';
		const errorStyles = error ? 'border-red-500 focus:ring-red-500 focus:border-red-500' : '';
		const widthClass = fullWidth ? 'w-full' : '';

    	return (
			<div className={`${fullWidth ? 'w-full' : ''}`}>
				
				{label && (
				<label className="block text-sm font-medium text-text-black mb-1.5 font-yaldevi">
					{label}
				</label>
				)}
				
				<input
					ref={ref}
					className={`${baseInputStyles} ${errorStyles} ${widthClass} ${className}`}
					disabled={disabled}
					{...props}
				/>
				
				{error && (
				<p className="mt-1.5 text-sm text-red-500 font-yaldevi">{error}</p>
				)}
				
				{helperText && !error && (
				<p className="mt-1.5 text-sm text-gray-500 font-yaldevi">{helperText}</p>
				)}
			</div>
			
    	);
    }
);

Input.displayName = 'Input'; // ---- with forwardRef, loosing the component name, so we set it explicitly