import React from "react";
import Link from "next/link";
import { Instagram, Facebook, Twitter } from "lucide-react";

export const Footer : React.FC = () => {
    const currentYear = new Date().getFullYear();

    const socialLinks = [
        { icon: Instagram, href: 'https://instagram.com', label: 'Instagram' },
        { icon: Facebook, href: 'https://facebook.com', label: 'Facebook' },
        { icon: Twitter, href: 'https://twitter.com', label: 'Twitter' },
    ];

    return (
        <footer className="bg-background-yellow-light border-t-2 border-border-black mt-auto">
            <div className="container mx-auto px-4 py-8">
                
                {/* Desktop Layout */}
                <div className="hidden tablet:block">
                    <div className="text-center">                        
                            <h3 className="font-yrsa font-bold text-lg mb-3">Follow us</h3>
                            <div className="flex gap-4 justify-center">
                                {socialLinks.map((social) => (
                                    <a
                                    key={social.label}
                                    href={social.href}
                                    target="_blank"
                                    rel="noopener noreferrer"
                                    className="text-text-black hover:text-text-pink transition-colors"
                                    aria-label={social.label}
                                    >
                                        <social.icon className="w-5 h-5" />
                                    </a>
                                ))}
                            </div>
                    </div>
                </div>
            
                {/* Mobile Layout */}
                <div className="tablet:hidden space-y-6 text-center">
                    <h3 className="font-yrsa font-bold text-lg">Follow us</h3>                    
                        <div className="flex justify-center gap-6">
                            {socialLinks.map((social) => (
                                <a
                                key={social.label}
                                href={social.href}
                                target="_blank"
                                rel="noopener noreferrer"
                                className="text-text-black hover:text-text-pink transition-colors"
                                aria-label={social.label}
                                >
                                    <social.icon className="w-6 h-6" />
                            </a>
                            ))}
                        </div>                    
                </div>
            
                {/* Bottom Bar */}
                <div className="mt-8 pt-6 border-t border-border-black">
                    <div className="flex flex-col mobile:flex-row items-center justify-between gap-3 text-sm text-text-black">
                        <p>© {currentYear} Etna - R. All rights reserved.</p>
                        <div className="flex gap-4">
                            <Link href="/privacy" className="hover:text-text-pink transition-colors">
                                Privacy
                            </Link>
                            <Link href="/terms" className="hover:text-text-pink transition-colors">
                                Terms
                            </Link>
                            <Link href="/privacy-choices" className="hover:text-text-pink transition-colors">
                                Your Privacy Choices
                            </Link>
                        </div>
                    </div>
                </div>

            </div>
        </footer>
    );
};