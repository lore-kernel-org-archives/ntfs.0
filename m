Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988232;
	b=wmiYWxeCkLD/uRAUW5inj1VL8Jrca1LV6wiOBNWk1xM3Q3nbr2+uxX9m5YBFmu4zh12e
	 fnrc8pX8s9HatArVamWhDD0qoDYRwgZ+fPq1ulB7bfMV3YTAYXM0y0a/Zpq1uW2h7cC61
	 AjkOOjFSG033ttHJWxbRyku1wpjllgKrZqL7cejxFwwSftUuJl3X+pax1orW9RCtUw+yh
	 Klfj7uOMYBP4uqa4rEynyiBrYML7+eUx8zDAZwce53c849CvJoqbGBOqXmR4HWq82P7H3
	 XSMvOs7RY0WRq9BN25hDF20wzBw0ME+GbL/vjXVLnFqMoMH3GxJX9p02Is+sMLTo9kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988232;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AkH1cBkRWeF2HtjE4CTPXDgomu9qeQeADlJr3zKMxLI=;
	b=Ixyi6QRC4rvN31j4g9Ioln1H3N8qiQvjWmLTKb8DdqH9+iwNOoZ/WOZF9CMUzfSVf2EK
	 g0eym4yCjVVlDnhosVS1vG1FCMH3xMjK2XKZpI1uZ/y7syfLlWBbNpQvuv2Zl7v/9/X+f
	 LmpWR+em5XiT8861pjC9VA9zRcP5rNjafkwG5XfPlgk6jmzZ02+/98gmUcOdhJjkLwSgS
	 G6Q1inFzghF2q7BCgqKBnuEqnjp7yD7RLKyCx3eylZzOKv+PEw5eDAlWYiNZHYUCnw1//
	 YVvVrXocpHJel5to70H3PFstHTdStj+uzHSJG+QYiVqu2nqydjL1mnrEF15LMIQAixg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hTDzGj9H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 774FF606A335
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 11:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hTDzGj9H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E17691F0092B;
	Fri, 11 Dec 2026 11:23:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796988232;
	bh=AkH1cBkRWeF2HtjE4CTPXDgomu9qeQeADlJr3zKMxLI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hTDzGj9HMCpsArLEejgIXbR6+4UyxFSvkoiR8C5gBnvadGQ+Ijlp/1Zo8nunjWhRW
	 FX/Inrkvon9/iSrYglO4bQp8ZlgSGgK3iZKTbZGBMJ6j58N2hNqG6H3JxvUmZYVSkm
	 4opkQD6Ar3q2aHIAXH5jX5q8pJcmkNmOT7d+E6JR3dkqylSzMjWQMtdT3QAZr0sJ4O
	 fJM6rhVE5W5S88JjA9dMkFQf2UzI4N7Y5XP1F5DKX641O6W5cS7g4c72fy71KoDQCE
	 oYaXfExVemrA37RlaG6TsmN5Df7Gz+fMLQZ6L5gCKRwNHPdbhniBISIs2nP6Hvcc82
	 rqt0m2pzjO5LQ==
Message-ID: <sashiko-outbox-263257@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 09/18] ntfs: zero new delalloc clusters even when
 writeback allocates them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v8-9-41e2bcd7b099@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v8-0-41e2bcd7b099@proton.me>
 <20261211-b4-ntfs-delalloc-fixes-v8-9-41e2bcd7b099@proton.me>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: ntfs@lists.linux.dev
List-Id: <ntfs.lists.linux.dev>
List-Post: <mailto:ntfs@lists.linux.dev>
List-Help: <mailto:ntfs+help@lists.linux.dev>
List-Subscribe: <mailto:ntfs+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ntfs+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ntfs+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 11:23:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: unconditional invalidate_lock in
  ntfs_write_iomap_begin_non_resident()
--

commit e9a3cfe6e854bc7c7d3049a41ccfa1d3fd03c5de
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: zero new delalloc clusters even when writeback allocates them

This commit holds mapping->invalidate_lock across non-resident buffered
write ->iomap_begin() calls and removes the ->iomap_valid() check from
ntfs_zero_range(), so that partial-cluster zeroing completes even if
writeback allocates the delalloc run concurrently.

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 45c9881c1edb0..dab827fff0ef0 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c

[ ... ]

> @@ -770,16 +733,27 @@ static int ntfs_write_iomap_begin_non_resident(stru=
ct inode *inode, loff_t offse
>  	struct ntfs_inode *mrec_ni =3D ntfs_inode_is_named_stream(ni) ?
>  			ntfs_base_inode(ni) : ni;
> =20
> -	mutex_lock(&mrec_ni->mrec_lock);
> +	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_BEGIN) {
> +		int err;
> +
> +		/*
> +		 * A hole becomes delalloc here and the rest of its partial
> +		 * clusters is zeroed after the locks below are dropped: keep
> +		 * page faults, which could write into those clusters, out
> +		 * until then.
> +		 */
> +		filemap_invalidate_lock(inode->i_mapping);
> +		mutex_lock(&mrec_ni->mrec_lock);
> +		err =3D ntfs_write_simple_iomap_begin_non_resident(inode, offset,
> +								 length, iomap);
> +		filemap_invalidate_unlock(inode->i_mapping);
> +		return err;
> +	}

[Severity: Medium]
Does this need to take mapping->invalidate_lock exclusively on every
non-resident buffered write?

Overwrites of already-mapped extents and cluster-aligned writes never call
ntfs_zero_range(), yet they now contend with concurrent filemap_fault(),
ntfs_filemap_page_mkwrite(), splice_read, and readahead, which take
invalidate_lock shared across I/O without inode_lock.

Because invalidate_lock is a writer-fair rw_semaphore, cached buffered
overwrites stall behind in-flight faults or reads, while holding it
exclusively across runlist mapping I/O and balance_dirty_pages_ratelimited()
in ntfs_zero_range() blocks concurrent faults and reads in return.

Could the runlist be checked under mrec_lock and runlist.lock first,
dropping them to take filemap_invalidate_lock() and retrying only when a
hole actually needs partial-cluster zeroing?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-ntfs-de=
lalloc-fixes-v8-0-41e2bcd7b099@proton.me?part=3D9
