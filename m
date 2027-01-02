Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798890040;
	b=3HxuEUu4eB4d3YWsr37GetSMwrrfJXqdTaiEVYDoQJ/5N8/ycFY0JxbM/wNKijVokaXQ
	 cGLacPuYQNE8UPhteCcEGWU4qpa7olu1PNkuMkGXvH/ocLjZy54+DbevIsQLHRbIVXXUQ
	 tPOOYGyobKlqjmyoM5JCMMvXDzGxrpV2GC7e2LXuv//wugmbUN76xYBfNIdgrgoOf6kQP
	 ZKsKXqnaR89HpCNUr6s7udhOy1BKzkvufLe0ywKomZ0H6jbtjm5K6W7Uhj+1xuJKSwEYn
	 jo9BVj9uFqehwxEd5eWoluOg7iaywWphOTGwPyKpz0sYkE23Va5zlbB71zN5HjhdyUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890040;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f/wIcGerukkw2GUPwWWLH+7YQwhEiXl+YEsjGkXkZiw=;
	b=xcwS4V3Tt9DrjWfDcPDtVjEa+mrJgB2/QvwQxh4T+KG64J5T3ho/6pA/q5mrfkpZXCJY
	 nwVGmgPVLeyAYArVDbzU+BFn5AH74uiE9MbRZfRXHNkOjYqwrO1Qr85t83ktnjcmrLYi7
	 V4Y9KLQje7+ELdr+EKaGTk6LVUnaFs93XC+ZgLqW514HhtXmhHfz+iNCoVJOt1nqVpp1B
	 BOl5eonnHR6RH1xye5n0eekAwNwwH5BAvzxdptzsIQLRevbBjSnuj7u1bUG49C30rF525
	 BGQMWRcNt8QYWeFISILocPyQ7TGU1qSZ2eYmQjm7S4pJWvZ27NZ44Ix6fd1LTbVJXoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JnQO14WQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38993606A31F
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 11:40:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JnQO14WQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 008651F000C4;
	Sat,  2 Jan 2027 11:40:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798890040;
	bh=f/wIcGerukkw2GUPwWWLH+7YQwhEiXl+YEsjGkXkZiw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JnQO14WQazxRncSHYUC3q3b0jfhvwONFlaoz/jry0D0NGkvsU7inY4D+zXupmlmj9
	 LImPlu1bX9lZjRTGIEusi48JkEM//SNyNaBdd8qJZymcqhqXc7HZK9OE4CgbhxD7Qi
	 vqPqlu9bd8jqT5YCUguw6JhtSc47M8fqaFvJhNlLbz5v4VbCv8EDC0SI8dhdAOAuBV
	 zoHsQSpgbf1ABCG5Jq7NQeBpB95UEiES+6epGA1t0x9ExSQvgoCdsODoNvSujJKw8u
	 rstWbyXO45IHFGUmyc7d8WriEDhFC2nGFTViu1Q171covW+MmFpGQV7pIr/SarLZav
	 j2wxVImD2vQfA==
Message-ID: <sashiko-outbox-295358@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ntfs: flush directory index allocation in
 ntfs_dir_fsync()
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <20270102112634.3930480-1-baolin.liu@linux.dev>
References: <20261224151735.665840-1-baolin.liu@linux.dev>
 <20270102112634.3930480-1-baolin.liu@linux.dev>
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
Date: Sat, 02 Jan 2027 11:40:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: ntfs_dir_fsync() can still lose prior attribute
  writeback errors
--

commit 0307de157c9bcf8927dc6cf5e7824ac84ec5a5fe
Author: Baolin Liu <liubaolin@kylinos.cn>

ntfs: flush directory index allocation in ntfs_dir_fsync()

This commit updates ntfs_dir_fsync() to look up the $INDEX_ALLOCATION
and $BITMAP attribute inodes with ntfs_attr_ilookup(), flush them with
filemap_write_and_wait() before writing the MFT record, and propagate
errors from those writes.

> diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
> index 3cf5274ed3402..9f7c312ca36c5 100644
> --- a/fs/ntfs/dir.c
> +++ b/fs/ntfs/dir.c
[ ... ]
> @@ -1189,19 +1188,35 @@ static int ntfs_dir_fsync(struct file *filp, loff=
_t start, loff_t end,
>  		return err;
>  	inode_lock(vi);
> =20
> +	/* If the index allocation attribute inode is in memory sync it, too. */
> +	ia_vi =3D ntfs_attr_ilookup(vi, AT_INDEX_ALLOCATION, I30, 4);
> +	if (ia_vi) {
> +		/*
> +		 * Besides flushing the folios, this reports errors that an
> +		 * earlier writeback of the mapping left behind, which
> +		 * write_inode_now() misses once the inode is clean.
> +		 */
> +		err =3D filemap_write_and_wait(ia_vi->i_mapping);
> +		iput(ia_vi);
> +		if (err && !ret)
> +			ret =3D err;
> +	}
> +
>  	/* If the bitmap attribute inode is in memory sync it, too. */
> -	na.mft_no =3D vi->i_ino;
> -	na.type =3D AT_BITMAP;
> -	na.name =3D I30;
> -	na.name_len =3D 4;
> -	bmp_vi =3D ilookup5(vi->i_sb, vi->i_ino, ntfs_test_inode, &na);
> +	bmp_vi =3D ntfs_attr_ilookup(vi, AT_BITMAP, I30, 4);
>  	if (bmp_vi) {
> -		write_inode_now(bmp_vi, !datasync);
> +		err =3D filemap_write_and_wait(bmp_vi->i_mapping);
>  		iput(bmp_vi);
> +		if (err && !ret)
> +			ret =3D err;
>  	}

[Severity: Medium]
Can ntfs_dir_fsync() still miss earlier writeback errors on ia_vi or
bmp_vi?

When background writeback of ia_vi or bmp_vi fails,
iomap_finish_ioend_buffered_write() records the error on the attribute
inode's mapping rather than on vi->i_mapping.

Because ntfs_dir_open() does not pin ia_vi or bmp_vi, memory reclaim can
evict the clean attribute inode before fsync() runs.  ntfs_attr_ilookup()
then returns NULL and fsync() returns 0 even though the directory update
was not persisted.

Even while the attribute inode remains cached, filemap_write_and_wait()
clears AS_EIO on the first caller via filemap_check_errors(), so a
concurrent fsync() on another open directory fd consumes the error before
other open fds see it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102112634.3930=
480-1-baolin.liu@linux.dev?part=3D1
