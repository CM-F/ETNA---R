import './globals.css';
import type { Metadata } from 'next';
import { Yaldevi, Yrsa, IBM_Plex_Mono } from 'next/font/google';

// ------------------ Fonts ------------------
const yaldevi = Yaldevi({
	subsets: ['latin'],
	weight: ['400', '500', '600', '700'],
	variable: '--font-yaldevi',
	display: 'swap',
})

const yrsa = Yrsa({
	subsets: ['latin'],
	weight: ['400', '500', '600', '700'],
	variable: '--font-yrsa',
	display: 'swap',
})

const ibmPlexMono = IBM_Plex_Mono({
	subsets: ['latin'],
	weight: ['400', '500', '600', '700'],
	variable: '--font-ibm-plex-mono',
	display: 'swap',
})

// ------------------ Metadata ------------------
export const metadata: Metadata = {
	title: 'ETNA - R',
	description: 'Accommodation booking platform',
	icons:{
		icon: "/favicon.svg"
	}
}

export default function RootLayout({
	children,
	}: {
		children: React.ReactNode
	}) {
		return (
			<html lang="fr" className={`${yaldevi.variable} ${yrsa.variable} ${ibmPlexMono.variable}`}>
				<body>{children}</body>
			</html>
	)
}