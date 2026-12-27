Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798408158;
	b=2JdbpzA0vigPkP5qmmG0feLBGJnF14udg5IeqCd6fpsgV+fC+4PI49+Lxn/0ysqZP23V
	 i9LZcTBr6z3wJX6bY+sJ1+Ku9ap1xrxLqrSEKOVmbmW3gCGbsXbYXfaChQsvM2WW9lVMz
	 HGsybaTuzKzKWPtDl35gG9/JBjCCYLrNxKjn/NOVc1L8pbc+fDo1mQlFZocf+Hn16m6eB
	 niXtjPptcfK80yfQPpOc3ke/kH8+U3jtcM8Heli2J5H+w73icW2jYYAADdOouHumHns1n
	 i7bay8ZRd2shbiBDFyBRja5fVnk05IfkQAbpwc5n6MQhaMOzCAUqUtyj7ccQKCkNdGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798408158;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jyKo8kNuRfHbRn+V6rTEa52HF0myoTdjZyj08f32Ayc=;
	b=GTjLxE8ho8RuRuFirsaCW7qk0sBDeQeC2LVLyhD8CRx7h0nnHj19YOwgvqd53zPnhVwn
	 xaPmDlaMWYzbbk5aCU6lkM3TuEvzdGxlq6II8KhyvP5zS4fTwn3jAsfthtaOkmFH22nuW
	 PrPddN9/68N4GKzwT0QBCgxi1zS0btCHmvHFRMxYN7yeemBG9yyp101b1qWqJiXH8tNAN
	 Hg/uZ8kkPlRva5aYzSOv1LfSrb3bFpSUKEIoxzmC9yCaRSbAXNBa86Ry7hNIvW9nrORIU
	 kOvEsRFta4Ma2CLUQeuJSreUA214hIjozzQjHNI2j7RY4OFbGaplELXuGUvutwN+muw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddKezbDB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F367606A31F
	for <ntfs@lists.linux.dev>; Sun, 27 Dec 2026 21:49:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ddKezbDB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E0FF1F000D9;
	Sun, 27 Dec 2026 21:49:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798408157;
	bh=jyKo8kNuRfHbRn+V6rTEa52HF0myoTdjZyj08f32Ayc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ddKezbDB8t9E3Ndw9IjhGYxRX/Lsjx9bSnFEMhh5PPNfMRVZWQDoZoaAXFiUFgnBX
	 AcvmlJM036m+3xahnVCFPJs8M6D/DpgKNPO8VklWhjYnOZZeaxN4ubXDpDfvwpO0Qi
	 /qogNJ4sfIZ4gTqNlfElKaPG1xBpUXIlq6nziTjpqJGedNKisuszqPsf3UW95BBNSH
	 Yd9M4qbRJZI52ikj2TyCejHj1QzQQVNIAi4+iUC4kX/Kpd0TVEKdXs67tBrlktXNGk
	 ddiC5yIotxiwhJlUz3tSnvwy25A6yH6XyRlk5OuumoyNO1JXpWzl8eQ0x4+6WHykYm
	 FohaidMAhWZzQ==
Message-ID: <sashiko-outbox-289812@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] ntfs: do not report the data of compressed files as
 holes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luciano Nery" <luciano@lucianonery.dev>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261227213641.1851627-2-luciano@lucianonery.dev>
References: <20261227213641.1851627-1-luciano@lucianonery.dev>
 <20261227213641.1851627-2-luciano@lucianonery.dev>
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
Date: Sun, 27 Dec 2026 21:49:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: TOCTOU race on NInoCompressed() check in
  ntfs_file_llseek()
--

commit 0bfc4ab074c982bfe02b8181a199557caf13e2a1
Author: Luciano Nery <luciano@lucianonery.dev>

ntfs: do not report the data of compressed files as holes

This patch makes ntfs_file_llseek() delegate compressed files to
generic_file_llseek_size() so that SEEK_HOLE and SEEK_DATA treat the
entire file as data rather than inspecting the runlist via iomap.

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 0e168ed348be4..2b13a00572eac 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -720,6 +720,17 @@ loff_t ntfs_file_llseek(struct file *file, loff_t of=
fset, int whence)
>  	    (whence =3D=3D SEEK_HOLE || whence =3D=3D SEEK_DATA))
>  		return -EOPNOTSUPP;
>
> +	/*
> +	 * A block that got smaller is stored as its compressed clusters
> +	 * followed by sparse ones, which are not a hole. Only a block that
> +	 * starts with a sparse cluster is a hole, but iomap does not know
> +	 * about blocks. Report the whole file as data.
> +	 */
> +	if (NInoCompressed(NTFS_I(inode)))
> +		return generic_file_llseek_size(file, offset, whence,
> +						inode->i_sb->s_maxbytes,
> +						i_size_read(inode));
> +
>  	switch (whence) {
>  	case SEEK_HOLE:
>  		inode_lock_shared(inode);

[Severity: Medium]
Can this NInoCompressed() check race with enabling compression via
setxattr()?

NInoCompressed() is checked before inode_lock_shared(inode) is acquired
in the SEEK_HOLE and SEEK_DATA cases.  On an empty regular file, another
thread can set FILE_ATTR_COMPRESSED via setxattr() and write compressed
data before lseek() takes the lock:

CPU0                                CPU1
ntfs_file_llseek(SEEK_DATA)
  NInoCompressed() -> false
                                    vfs_setxattr("system.ntfs_attrib")
                                      inode_lock(inode)
                                      ntfs_new_attr_flags()
                                        NInoSetCompressed(ni)
                                      inode_unlock(inode)
                                    ntfs_file_write_iter()
                                      inode_lock(inode)
                                      ntfs_compress_write()
                                      inode_unlock(inode)
  inode_lock_shared(inode)
  iomap_seek_data()                 <-- sees sparse tail as hole

iomap_seek_hole() or iomap_seek_data() then runs on the compressed file
and reports the trailing sparse clusters of compressed blocks as holes,
defeating the fix.

Checking NInoCompressed() after acquiring inode_lock_shared(inode)
inside the SEEK_HOLE and SEEK_DATA cases, as ntfs_fallocate() does
under inode_lock(), closes the race while keeping the other whence
cases lockless.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227213641.1851=
627-1-luciano@lucianonery.dev?part=3D1
