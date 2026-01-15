import type { Config } from 'tailwindcss'

const config: Config = {
  	content: [
    	'./src/pages/**/*.{js,ts,jsx,tsx,mdx}',
    	'./src/components/**/*.{js,ts,jsx,tsx,mdx}',
    	'./src/app/**/*.{js,ts,jsx,tsx,mdx}',
  	],

  	theme: {
      	extend: {
			colors: {
				background: {
					DEFAULT: '#ffffff',
					'yellow-light': '#fff9da',
					'sky-blue': '#10b981',
					'light-purple': '#eadaf3',
					'darker-purple': '#d4c6dc',
					'pink': '#ffe3ee',
					'blue-gray-light': '#dfe1f6',
					'golden-yellow': '#ffe245'
				},
				text: {
					DEFAULT: '#000000',
					'pink': '#e34fc1',
					'blue': '#45a8ff'
				},
				border: {
					DEFAULT: '#000000',
					'pink': '#dd90cb',
					'blue': '#45a8ff'
        		},
    	  	},
			fontFamily: {
				yaldevi: ['var(--font-yaldevi)', 'sans-serif'],
    			yrsa: ['var(--font-yrsa)', 'serif'],
    			mono: ['var(--font-ibm-plex-mono)', 'monospace']
			},
			maxWidth: {
        		'container': '1280px',
        		'content': '1024px',
      		},
			boxShadow: {
				'card': '4px 4px 3px 0px rgba(255, 200, 221, 0.75)', // Pink shadow
				'reserve-card': '0px 13px 21px 0px rgba(213, 199, 221)' // Purple shadow
			},
			keyframes: { // ----------------- Starts and ends for animations
				'scale-up': {
				'0%': { transform: 'scale(1)' },
				'100%': { transform: 'scale(1.03)' }, 
				},
				'fade-in': {
				'0%': { opacity: '0' },
				'100%': { opacity: '1' }, 
				},
				'slide-down': {
				'0%': { transform: 'translateY(-10px)', opacity: '0' }, // Slight upward offset at start
				'100%': { transform: 'translateY(0)', opacity: '1' }, // Original position at end
				},
			},
			animation: { // ----------------- Animation definitions
				'scale-up': 'scale-up 0.2s ease-out forwards',
				'fade-in': 'fade-in 0.2s ease-out',
				'slide-down': 'slide-down 0.3s ease-out',
			},
			screens: {
				'mobile': {'max': '425px'},
				'tablet': {'min': '426px', 'max': '768px'},
				'desktop': {'min': '769px'},
  			}
		},
	},
	plugins: [],
};

export default config;