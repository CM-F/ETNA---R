import { useState, useEffect } from "react";
import { useRouter } from "next/navigation";

import type { User } from "@/types";

import { dbUsers } from "@/lib/mockData";

export function useAuth () {
    
    const [user, setUser] = useState<User | null>(null);
    const [isLoading, setIsLoading] = useState(true);
    const router = useRouter();

    useEffect(() => {
        const storedUser = localStorage.getItem('currentUser');
        if (storedUser) {
            try {
                setUser(JSON.parse(storedUser));
            } catch (error) {
                console.error("Error parsing user data:", error);
                localStorage.removeItem('currentUser');
            }
        }
        setIsLoading(false);
    }, []);

    async function refreshUser() {
        try {
            const token = localStorage.getItem('authToken');
            const storedUser = localStorage.getItem('currentUser');

            if (token && storedUser) {
                const parsedUser: User = JSON.parse(storedUser);
                const updatedUser = dbUsers.find(user => user.id === parsedUser.id);

                if (updatedUser) {
                    const { password, ...safeUser } = updatedUser;
                    setUser(safeUser as User);
                    localStorage.setItem('currentUser', JSON.stringify(safeUser));
                }
            }
        } catch (error) {
            console.error("Error refreshing user data:", error);
        }
    };

    function logout() {
        localStorage.removeItem('currentUser');
        setUser(null);
        router.push('/auth/login');
        router.refresh();
    };

    function updateUser(updatedUser: User) {
        setUser(updatedUser);
        localStorage.setItem('currentUser', JSON.stringify(updatedUser));
    };

    

    return { user, isLoading, logout, updateUser, refreshUser };
}