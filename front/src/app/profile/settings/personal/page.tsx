'use client';

import { useEffect, useState } from 'react';
import { useRouter } from 'next/navigation';
import Image from 'next/image';

import { Header } from '@/components/layout/Header';
import { Footer } from '@/components/layout/Footer';
import { Container } from '@/components/layout/Container';
import { Button } from '@/components/ui/Button';
import { Avatar } from '@/components/ui/Avatar';

import { ProfileSidebar } from '@/components/features/ProfileSidebar';
import { useAuth } from '@/components/hooks/useAuth';

import { api } from '@/lib/api';
import { User as UserIcon, Mail, Phone, FileText } from 'lucide-react';

export default function PersonalPage() {
    const router = useRouter();
    const { user, isLoading: authLoading, logout, refreshUser } = useAuth();

    const [isEditing, setIsEditing] = useState(false);
    const [isSaving, setIsSaving] = useState(false);
    const [error, setError] = useState<string | null>(null);
    const [success, setSuccess] = useState(false);

    const [formData, setFormData] = useState({
        firstName: '',
        lastName: '',
        email: '',
        phoneNumber: '',
        bio: '',
        profilePicture: ''
    });

    useEffect(() => {
        if (!authLoading && !user) {
            router.push('/auth/login');
        } else if (user) {
            setFormData({
                firstName: user.firstName || '',
                lastName: user.lastName || '',
                email: user.email || '',
                phoneNumber: user.phoneNumber || '',
                bio: user.bio || '',
                profilePicture: user.profilePicture || ''
            });
        }
    }, [user, authLoading, router]);

    const handleInputChange = (e: React.ChangeEvent<HTMLInputElement | HTMLTextAreaElement>) => {
        setFormData(prev => ({
            ...prev,
            [e.target.name]: e.target.value
        }));
    };

    const handleSave = async () => {
        if (!user) return;

        try {
            setIsSaving(true);
            setError(null);
            
            await api.auth.updateProfile(user.id, formData);
            
            await refreshUser();
            
            setSuccess(true);
            setIsEditing(false);
            
            setTimeout(() => setSuccess(false), 3000);
        } catch (err) {
            setError(err instanceof Error ? err.message : 'Failed to update profile');
        } finally {
            setIsSaving(false);
        }
    };

    const handleCancel = () => {
        if (user) {
            setFormData({
                firstName: user.firstName || '',
                lastName: user.lastName || '',
                email: user.email || '',
                phoneNumber: user.phoneNumber || '',
                bio: user.bio || '',
                profilePicture: user.profilePicture || ''
            });
        }
        setIsEditing(false);
        setError(null);
    };

    if (authLoading) {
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
                            <div className='flex items-center justify-between mb-8'>
                                <h1 className='font-Yaldevi text-4xl font-thin pl-4'>Personal Informations</h1>
                            </div>

                            {/* Success Message */}
                            {success && (
                                <div className="bg-green-100 border-2 border-green-500 text-green-700 p-4 rounded-xl mb-6">
                                    Profile updated successfully!
                                </div>
                            )}

                            {/* Error Message */}
                            {error && (
                                <div className="bg-red-100 border-2 border-red-500 text-red-700 p-4 rounded-xl mb-6">
                                    {error}
                                </div>
                            )}

                            {/* Profile Picture */}
                            <div className='mb-8 pl-4'>
                                <div className='flex items-center gap-6'>
                                    <Avatar
                                        src={formData.profilePicture}
                                        alt={`${formData.firstName} ${formData.lastName}`}
                                        size='xl'
                                    />
                                    {isEditing && (
                                        <div className='flex-1'>
                                            <label className='block text-sm font-semibold mb-2 text-gray-700'>
                                                Profile Picture URL
                                            </label>
                                            <input
                                                type='text'
                                                name='profilePicture'
                                                value={formData.profilePicture}
                                                onChange={handleInputChange}
                                                className='w-full px-4 py-2 rounded-lg border-2 border-border-black focus:outline-none focus:border-text-pink'
                                            />
                                        </div>
                                    )}
                                </div>
                            </div>

                            {/* Form Fields */}
                            <div className='space-y-6 pl-4'>
                                {/* First Name */}
                                <div>
                                    <label className='font-yaldevi flex items-center gap-2 text-md font-thin mb-2 text-gray-700'>                                        
                                        First Name
                                    </label>
                                    {isEditing ? (
                                        <input
                                            type='text'
                                            name='firstName'
                                            value={formData.firstName}
                                            onChange={handleInputChange}
                                            className='w-full px-4 py-2 rounded-lg border-2 border-border-black focus:outline-none focus:border-text-pink'
                                        />
                                    ) : (
                                        <p className='text-gray-900 text-lg'>{formData.firstName}</p>
                                    )}
                                </div>

                                {/* Last Name */}
                                <div>
                                    <label className='font-yaldevi flex items-center gap-2 text-md font-thin mb-2 text-gray-700'>                                        
                                        Last Name
                                    </label>
                                    {isEditing ? (
                                        <input
                                            type='text'
                                            name='lastName'
                                            value={formData.lastName}
                                            onChange={handleInputChange}
                                            className='w-full px-4 py-2 rounded-lg border-2 border-border-black focus:outline-none focus:border-text-pink'
                                        />
                                    ) : (
                                        <p className='text-gray-900 text-lg'>{formData.lastName}</p>
                                    )}
                                </div>

                                {/* Email */}
                                <div>
                                    <label className='font-yaldevi flex items-center gap-2 text-md font-thin mb-2 text-gray-700'>

                                        Email
                                    </label>
                                    {isEditing ? (
                                        <input
                                            type='email'
                                            name='email'
                                            value={formData.email}
                                            onChange={handleInputChange}
                                            className='w-full px-4 py-2 rounded-lg border-2 border-border-black focus:outline-none focus:border-text-pink'
                                        />
                                    ) : (
                                        <p className='text-gray-900 text-lg'>{formData.email}</p>
                                    )}
                                </div>

                                {/* Phone Number */}
                                <div>
                                    <label className='font-yaldevi flex items-center gap-2 text-md font-thin mb-2 text-gray-700'>
                                        Phone Number
                                    </label>
                                    {isEditing ? (
                                        <input
                                            type='tel'
                                            name='phoneNumber'
                                            value={formData.phoneNumber}
                                            onChange={handleInputChange}
                                            className='w-full px-4 py-2 rounded-lg border-2 border-border-black focus:outline-none focus:border-text-pink'
                                        />
                                    ) : (
                                        <p className='text-gray-900 text-lg'>{formData.phoneNumber || 'Not provided'}</p>
                                    )}
                                </div>

                                {/* Bio */}
                                <div>
                                    <label className='font-yaldevi flex items-center gap-2 text-md font-thin mb-2 text-gray-700'>
                                        Bio
                                    </label>
                                    {isEditing ? (
                                        <textarea
                                            name='bio'
                                            value={formData.bio}
                                            onChange={handleInputChange}
                                            rows={4}
                                            className='w-full px-4 py-2 rounded-lg border-2 border-border-black focus:outline-none focus:border-text-pink resize-none'
                                        />
                                    ) : (
                                        <p className='text-gray-900 text-lg'>{formData.bio || 'No bio available.'}</p>
                                    )}
                                </div>
                            </div>

                            {/* Action Buttons */}
                            {!isEditing && (
                                <div className='flex gap-4 mt-8 pl-4'>
                                    <Button 
                                        variant='purple' 
                                        onClick={() => setIsEditing(true)}
                                    >
                                        Edit Profile
                                    </Button>
                                </div>
                                )}

                            {isEditing && (
                                <div className='flex gap-4 mt-8 pl-4'>
                                    <Button
                                        variant='purple'
                                        onClick={handleSave}
                                        disabled={isSaving}
                                    >
                                        {isSaving ? 'Saving...' : 'Save Changes'}
                                    </Button>
                                    <Button
                                        variant='outline'
                                        onClick={handleCancel}
                                        disabled={isSaving}
                                    >
                                        Cancel
                                    </Button>
                                </div>
                            )}
                        </div>
                    </div>
                </Container>
            </main>

            <Footer />
        </>
    );
}