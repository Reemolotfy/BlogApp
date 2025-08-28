// src/components/Navbar.jsx
import Link from "next/link";
import { useRouter } from "next/router";

export default function Navbar() {
  const router = useRouter();

  const logout = () => {
    localStorage.removeItem("token");
    router.push("/login");
  };

  return (
    <nav className="bg-black text-white p-4 flex justify-between items-center sticky top-0 z-50">
      <h1 className="font-bold text-xl">BlogApp</h1>
      <div className="flex gap-4">
        <Link href="/">🏠 Home</Link>
        <Link href="/post/new">✍️ New Post</Link>
        <Link href="/profile">👤 Profile</Link>
      </div>
      <button onClick={logout} className="bg-red-600 px-3 py-1 rounded">Logout</button>
    </nav>
  );
}
