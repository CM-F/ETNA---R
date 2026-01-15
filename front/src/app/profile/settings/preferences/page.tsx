'use client';

import { useEffect } from 'react';
import { useRouter } from 'next/navigation';
import { Globe, ArrowLeft } from 'lucide-react';

import { Header } from '@/components/layout/Header';
import { Footer } from '@/components/layout/Footer';
import { Container } from '@/components/layout/Container';
import { Button } from '@/components/ui/Button';

import { ProfileSidebar } from '@/components/features/ProfileSidebar';
import { useAuth } from '@/components/hooks/useAuth';

export default function PreferencesPage() {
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
                            <h1 className='font-Yaldevi text-4xl font-thin mb-8 pl-4'>Global Preferences</h1>

                            {/* Work in Progress Content */}
                            <div className='flex flex-col items-center justify-center py-16 px-4'>
                                <div className='w-32 h-32 rounded-full bg-background-light-purple border-2 border-border-black flex items-center justify-center mb-6'>
                                    <Globe className='w-16 h-16 text-text-blue' />
                                </div>
                                
                                <h2 className='font-yrsa text-3xl font-bold mb-4 text-center'>Work in Progress</h2>
                                <p className='text-gray-600 text-center max-w-md mb-8'>
                                    We're working on bringing you preference settings. Check back soon!
                                </p>

                                <Button 
                                    variant='purple'
                                    onClick={() => router.push('/profile/settings')}
                                    className='flex items-center gap-2'
                                >
                                    <ArrowLeft className='w-4 h-4' />
                                    Back to Settings
                                </Button>
                            </div>
                        </div>
                    </div>
                </Container>
            </main>

            <Footer />
        </>
    );
}