Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798408178;
	b=QKS1MvlUJnlJa9xeYSDKhsH0gR/E8h/iV2QcdJSqegz9uAQzhytDe3C7DfM8/sCBbXOG
	 zhzZzMocITQ1GLhVNN77NgHBEySKkc1ceawxtwGQohgxTrKamEkZj+BuXiRtnCBgRcs6N
	 BpEQsi86RzZKAa1pYdOPbGtoUsRpPwPq62hs0aJzt6eh75wFqlSshi8kEMvImra1dzLaN
	 iGi17u/YrKdlYlyjM34u9Vvpyel1N+hKXeqnCYVT6G+YRbPD/qQ8HVu2ZEQLdtzTQyT1m
	 BbrA+li0GPGghJ+HT7z5Z+HTcUyGnXWskpDeNejwazq+9X21YBciwBQNtt1OblIiUCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798408178;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tjdP9Vfn3TMDoPF34AP4S70gIS+QBuPaqW1a4m+Nvtw=;
	b=RTv991U5af9wc0SxeU2g8sHompBWvJPmbCq9zMAInDIIcB5Y5P08e8EwRhX8WRxQMcBI
	 VXBjli9zYqci6bRkcStLv3DqrGXHx89iSsWM2DMJfz00fS2lCLvWWz8LTrZihRrNUbcX5
	 4AbK5ObJWN+WfcdrPVDghcDgpoW//sdy82hTUWmJgZ5oaMB3RP3u4q86ZBOp9eKWB1WpG
	 eJIsQnyr96NQtT0RiZJ3Kf+eRfXDJni8dh1eaROTbvDF2TqPv2iIiXxfyu4MlruFY5B+Y
	 uROIs6w3jMiM6gQmGDwVPoROS+tDZTDeeEZ65qdBtdtdA4kjW8w04YrQfUaftHj39tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="krU5/MFa";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92DE8606A31F
	for <ntfs@lists.linux.dev>; Sun, 27 Dec 2026 21:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krU5/MFa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 239E51F000D9;
	Sun, 27 Dec 2026 21:49:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798408178;
	bh=tjdP9Vfn3TMDoPF34AP4S70gIS+QBuPaqW1a4m+Nvtw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=krU5/MFaTicQMWjNB9vRH3sic9IBB2BY/VX7FG0Mb8xJ0pFHJgKjaTYQdhVPmbFrJ
	 kLN86YWja67jYC1h4TmqgdmvcH2CUqos1yhaffbVL1SQ8gJgVgwjV78GI92Uud2nTp
	 qx/UapDBwWFPQ4em76qGM/69G/2sDI0P6aDdBMQw9ZBCsgrfLmMJIfrhWpY3mLJ11I
	 Ep3V2pbUfjYFDNz15IH9PJbfJQ0hj6+Fvgir8c0rwQe4kSLxOAQ8sFR8mArs9m9rlv
	 7pp6zxiRH5BnqC4sbKp0f2KIGSTuo61oj1sUl/yNHVbqeZ2ff5hM1MKhjfP+MjxLsy
	 urSWFd8TRnIkQ==
Message-ID: <sashiko-outbox-289813@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] ntfs: refuse FIEMAP on compressed files
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luciano Nery" <luciano@lucianonery.dev>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261227213641.1851627-3-luciano@lucianonery.dev>
References: <20261227213641.1851627-1-luciano@lucianonery.dev>
 <20261227213641.1851627-3-luciano@lucianonery.dev>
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
Date: Sun, 27 Dec 2026 21:49:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: TOCTOU race bypasses compressed check in ntfs_fiemap()
--

commit e02ff8d50d73b19134dde4d25843bd2bce72e3e5
Author: Luciano Nery <luciano@lucianonery.dev>

ntfs: refuse FIEMAP on compressed files

This commit returns -EOPNOTSUPP from ntfs_fiemap() for non-resident
compressed files so that trailing sparse clusters in compression blocks are
not reported as holes.

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 2b13a00572eac..98be4fb299d52 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -1315,7 +1315,11 @@ int ntfs_file_mmap_prepare(struct vm_area_desc *de=
sc)
>  int ntfs_fiemap(struct inode *inode, struct fiemap_extent_info *fieinfo,
>  		u64 start, u64 len)
>  {
> -	if (NInoWofCompressed(NTFS_I(inode)))
> +	struct ntfs_inode *ni =3D NTFS_I(inode);
> +
> +	/* Sparse clusters at the end of a compression block are not holes */
> +	if ((NInoNonResident(ni) && NInoCompressed(ni)) ||
> +	    NInoWofCompressed(ni))
>  		return -EOPNOTSUPP;
> =20
>  	return iomap_fiemap(inode, fieinfo, start, len, ntfs_read_iomap_next);

[Severity: Medium]
Can a concurrent write bypass this check because ntfs_fiemap() does not hold
inode_lock_shared()?

ioctl_fiemap() calls ->fiemap() without locking the inode.  On a small
resident compressed file, NInoNonResident(ni) is initially false, so a
concurrent extending write can convert the file to non-resident before
iomap_fiemap() maps it:

CPU0                              CPU1
ioctl_fiemap()
  ntfs_fiemap()
    NInoNonResident(ni) =3D=3D false
    iomap_fiemap()
      ...
                                  ntfs_file_write_iter()
                                    inode_lock(vi)
                                    ntfs_expand_for_write()
                                      ...
                                      NInoSetNonResident(ni)
                                    ntfs_compress_write()
                                    inode_unlock(vi)
      __ntfs_read_iomap_begin()
        NInoNonResident(ni) =3D=3D true  <-- maps compressed runlist

When __ntfs_read_iomap_begin() re-reads NInoNonResident(ni), it enters
ntfs_read_iomap_begin_non_resident() and reports the trailing sparse cluste=
rs
of the compressed blocks as holes, defeating this check.

Holding inode_lock_shared(inode) across both the check and iomap_fiemap(), =
as
ntfs_file_llseek() does around iomap_seek_hole() and iomap_seek_data(), wou=
ld
serialize this against residency transitions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227213641.1851=
627-1-luciano@lucianonery.dev?part=3D2
