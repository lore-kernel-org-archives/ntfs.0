Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812496;
	b=rdtT7f3ZUb3kji2ofM98j5CXnOXKN2VAkahDO8oWK4IL0zP3iUKFXOSCtcSEmOOhQAlc
	 NydyAs52WXtNcGbtweD6ivjbzXL3MKyb/Hwm+K5Bb+6O9fhdCQH0JQwSKGWp3Mq4mjJQw
	 yOru3CLCFqsqeOuI6C0l/8E7Ljbh74mMZKq4m6ZZoXf0MZisM1UXdXeAvLFgu4TzaxrgK
	 +KJ5q83QtvhR3fI3ouSX4TYIxF1G6klptrAmjkdxP9mk9jar9rLVUDDYkew32H5HW66Rs
	 n6+TFJgRiQZdOgJwd0yjc59mSuvN+wbKjP9kjtvcImV9l4HQcwnv5gtMARRcFNqaCHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812496;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NXrTMWQOWV5FcxLnFoQaF1BKgOH6dup+rMPtvmFTa9Y=;
	b=XJ0U6GkLF9YOncYiafkUM0a2UDnadEbXueFv53xIM1CINtRtcHvpLvAqR+W7MeoKHO7s
	 tCh04AdRa+vZ0E95cBPe7dUVkq2HGPwm5x9FUOEc2tf3W6NwkkGDozLSfIJZ/z0+Vb9Yt
	 NcxsLrTVzNkHAR/9v+I6+l0bh65MNiErXrGnmNPZ1Yyx/bf4JWWsKtIbdVAt67FDyBrMW
	 MQouGeEikOaSwAzUTdc9fSVJwcEhy51CVinq5e0VZVGPWmk5ypvMmR81cS8J06Pzh1RKg
	 bAJ/3mDbjq/oy4Cra/elRmgn/XL559P37CkHbamRTSAwMaLvTdvpeGy404tjB4cLUXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JrzFxNPh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E55606A335
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 00:21:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JrzFxNPh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EA4B1F000D9;
	Mon, 21 Dec 2026 00:21:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797812496;
	bh=NXrTMWQOWV5FcxLnFoQaF1BKgOH6dup+rMPtvmFTa9Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JrzFxNPhEwN40M4bNkrjhDV9Y7mFIwlKXS4uDV07iwOrdmYC29bAtAht0NCxuFncP
	 BGcOqKz9DupG2IIeEGuNzO9bgQcUW2zfemMM7nSJAhYy5Dj4AEsRCyWM6BJZu0sxzs
	 tQ/JRjJb4Z6piQHzPZG9xk2sK0dY7cVROc6Sr4rnrZ9ETKIoFRGurKBBXDi3C6QKhW
	 3+NuSNhiRdjN/CUxDPtWYwnuWCxvdDKPLN2XOJXzTzZtutgF+MvJ5f2XbLi/hhBUUg
	 CeeYr3IlHmtWcaVVj9VvfPa6vGhXK8txZDQdVqlG+spozTOZYhcVC4KF4b1P6EVVZJ
	 Gi7igP0e+hvHw==
Message-ID: <sashiko-outbox-280744@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] ntfs: keep readdir out of filesystem reclaim
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261221-ntfs-metadata-folio-nofs-v2-3-ca82a275acf3@proton.me>
References: <20261221-ntfs-metadata-folio-nofs-v2-0-ca82a275acf3@proton.me>
 <20261221-ntfs-metadata-folio-nofs-v2-3-ca82a275acf3@proton.me>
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
Date: Mon, 21 Dec 2026 00:21:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ntfs: mrec_lock deadlocks persist across dir_emit() faults in
  ntfs_readdir()
- [Low] ntfs: missing Fixes trailer for ntfs_readdir() reclaim fix
--

commit 1617349477779a9a9575a6be51e56cfa922fdfc3
Author: Ernest Borowski <ernest.borowski.git@proton.me>

> ntfs: keep readdir out of filesystem reclaim
>
> ntfs_readdir() holds the directory's mrec_lock while it allocates
> the file's private data, the readahead records and the saved key with
> GFP_KERNEL, while page_cache_sync_readahead() reads ahead mft records
> with the gfp mask of the mapping, and while ntfs_filldir() copies names
> to the user buffer, where a page fault can allocate with __GFP_FS.
> Reclaim from any of these can evict an inode whose mft record is still
> dirty and take its mrec_lock inside reclaim.
>
> Run the locked part of ntfs_readdir() in a memalloc_nofs_save() scope
> instead of changing each gfp mask, so that the allocations of user page
> faults stay out of filesystem reclaim as well.
>
> Reported-by: Baolin Liu <liubaolin12138@163.com>
> Closes: https://lore.kernel.org/all/377e2874-b139-4bb4-8b2b-fbaf2b4b3843@=
163.com/
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>

[Severity: Low]
This fixes a deadlock introduced when ntfs_readdir() started holding
ndir->mrec_lock.  Should this include:

  Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")

> diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
> index 2ff90852bccc8..50e0c6700397a 100644
> --- a/fs/ntfs/dir.c
> +++ b/fs/ntfs/dir.c

[ ... ]

> @@ -798,9 +800,17 @@ static int ntfs_readdir(struct file *file, struct di=
r_context *actor)
>  		return -ENOMEM;
> =20
>  	mutex_lock_nested(&ndir->mrec_lock, NTFS_INODE_MUTEX_PARENT);
> +	/*
> +	 * Reclaim takes an mrec_lock when it evicts an inode whose mft record
> +	 * is still dirty. Keep every allocation made under the lock out of the
> +	 * filesystem, including those of the readahead below and of the page
> +	 * faults when ntfs_filldir() copies names to the user buffer.
> +	 */
> +	nofs_flags =3D memalloc_nofs_save();

[Severity: High]
Does holding ndir->mrec_lock across dir_emit() still deadlock through
mm->mmap_lock even with memalloc_nofs_save()?

memalloc_nofs_save() only sets PF_MEMALLOC_NOFS on the current task, so a
user-buffer fault in dir_emit() still takes mmap_read_lock(mm) under
ndir->mrec_lock.  Another thread holding mmap_write_lock(mm) in mmap() can
enter reclaim and evict a dirty child inode, taking ndir->mrec_lock:

CPU0                              CPU1
----                              ----
lock(&ndir->mrec_lock)
                                  lock(&mm->mmap_lock)
lock(&mm->mmap_lock)
                                  fs_reclaim
                                  lock(&ndir->mrec_lock)

 *** DEADLOCK ***

CPU0: ntfs_readdir() -> ntfs_filldir() -> dir_emit() -> page fault
CPU1: mmap() -> ... -> ntfs_evict_big_inode() -> ntfs_commit_inode() ->
      __ntfs_write_inode() -> ntfs_inode_sync_filename()

A direct ABBA deadlock also remains without reclaim when the user buffer is
an mmap of a file in ndir: the fault in dir_emit() takes the file's
mrec_lock (e.g. in ntfs_read_iomap_begin_resident()), while a concurrent
ntfs_file_fsync() holds the file's mrec_lock and waits for ndir->mrec_lock.

Rather than relying on memalloc_nofs_save() across the user copy,
ntfs_readdir() should drop ndir->mrec_lock before calling dir_emit().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-ntfs-metad=
ata-folio-nofs-v2-0-ca82a275acf3@proton.me?part=3D3
