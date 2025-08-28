"use client";
import { useState } from "react";
import { useRouter } from "next/navigation";
import axios from "axios";
import Navbar from "../../components/Navbar";

export default function NewPost() {
  const [title, setTitle] = useState("");
  const [content, setContent] = useState("");
  const [tags, setTags] = useState("");
  const router = useRouter();

  const handleSubmit = async () => {
    const token = localStorage.getItem("token");
    if (!token) {
      alert("You must be logged in");
      router.push("/login");
      return;
    }

    if (!title.trim() || !content.trim()) {
      alert("Title and content cannot be empty");
      return;
    }

    const tagNames = tags.split(",").map(t => t.trim()).filter(t => t);

    try {
      await axios.post(
        "http://localhost:3000/posts",
        { post: { title, content, tag_names: tagNames } },
        { headers: { Authorization: `Bearer ${token}` } }
      );
      router.push("/"); // Redirect to home/feed
    } catch (err) {
      console.error(err.response?.data || err);
      alert("Failed to create post: " + (err.response?.data?.errors || err.message));
    }
  };

  return (
    <div className="min-h-screen bg-black text-white">
      <Navbar />
      <div className="max-w-3xl mx-auto p-4 flex flex-col gap-4">
        <h2 className="text-2xl font-bold">New Post</h2>

        <input
          placeholder="Title"
          value={title}
          onChange={e => setTitle(e.target.value)}
          className="p-2 rounded bg-gray-800 border border-gray-600 text-white"
        />

        <textarea
          placeholder="What's on your mind?"
          value={content}
          onChange={e => setContent(e.target.value)}
          className="p-2 rounded bg-gray-800 border border-gray-600 text-white"
          rows={5}
        />

        <input
          placeholder="Tags (comma separated)"
          value={tags}
          onChange={e => setTags(e.target.value)}
          className="p-2 rounded bg-gray-800 border border-gray-600 text-white"
        />

        <button
          onClick={handleSubmit}
          className="bg-blue-500 hover:bg-blue-600 transition-colors text-white p-2 rounded"
        >
          Post
        </button>
      </div>
    </div>
  );
}
