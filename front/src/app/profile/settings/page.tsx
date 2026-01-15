'use client';

import { useEffect } from 'react';
import { useRouter } from 'next/navigation';
import { User, CreditCard, Globe, Shield } from 'lucide-react';

import { Header } from '@/components/layout/Header';
import { Footer } from '@/components/layout/Footer';
import { Container } from '@/components/layout/Container';

import { ProfileSidebar } from '@/components/features/ProfileSidebar';
import { useAuth } from '@/components/hooks/useAuth';

const settingsCards = [
    {
        id: 'personal',
        title: 'Personal informations',
        icon: User,
        path: '/profile/settings/personal',
        color: 'text-text-pink'
    },
    {
        id: 'preferences',
        title: 'Global preferences',
        icon: Globe,
        path: '/profile/settings/preferences',
        color: 'text-text-blue'
    },
    {
        id: 'payments',
        title: 'Payment methods',
        icon: CreditCard,
        path: '/profile/settings/payments',
        color: 'text-text-pink'
    },
    {
        id: 'security',
        title: 'Security',
        icon: Shield,
        path: '/profile/settings/security',
        color: 'text-text-blue'
    }
];

export default function SettingsPage() {
    const router = useRouter();
    const { user, isLoading, logout } = useAuth();

    useEffect(() => {
        if (!isLoading && !user) {
            router.push('/auth/login');
        }
    }, [user, isLoading, router]);

    if (isLoading) {
        return (
            <>
                <Header user={null} />
                <main className="min-h-screen flex items-center justify-center">
                    <div className='text-center'>
                        <div className='animate-spin rounded-full h-12 w-12 border-b-2 border-text-pink mx-auto mb-4'></div>
                        <p className='text-text-blue font-yaldevi'>Loading...</p>
                    </div>
                </main>
                <Footer />
            </>
        );
    }

    if (!user) return null;

    return (
        <>
            <Header 
                user={user ? {
                    id: user.id,
                    name: `${user.firstName} ${user.lastName}`,
                    avatar: user.profilePicture,
                    isHost: user.isHost
                } : null}
                showSearch={false}
            />

            <main className="min-h-screen py-8">
                <Container>
                    <div className='grid desktop:grid-cols-4 gap-8'>
                        {/* Sidebar */}
                        <aside className='hidden desktop:block'>
                            <ProfileSidebar onLogout={logout} />
                        </aside>

                        {/* Main Content */}
                        <div className='desktop:col-span-3'>
                            <h1 className='font-Yaldevi text-4xl font-thin mb-8 pl-4'>Account Settings</h1>

                            {/* Settings Grid */}
                            <div className='grid mobile:grid-cols-1 tablet:grid-cols-2 desktop:grid-cols-2 gap-6'>
                                {settingsCards.map((card) => {
                                    const Icon = card.icon;
                                    return (
                                        <button
                                            key={card.id}
                                            onClick={() => router.push(card.path)}
                                            className='bg-white rounded-xl p-6 border-2 border-border-black hover:shadow-lg transition-all duration-200 text-left group'
                                        >
                                            <div className='flex items-start gap-4'>
                                                <div className={`p-3 rounded-full bg-background-light-purple border-2 border-border-black ${card.color}`}>
                                                    <Icon className='w-6 h-6' />
                                                </div>
                                                <div className='flex-1'>
                                                    <h3 className='font-yrsa text-xl font-bold mb-2 group-hover:text-text-pink transition-colors'>
                                                        {card.title}
                                                    </h3>
                                                </div>
                                            </div>
                                        </button>
                                    );
                                })}
                            </div>
                        </div>
                    </div>
                </Container>
            </main>

            <Footer />
        </>
    );
}