Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626811;
	b=c1fMs5eKysm/84LhD4DJ8nxEEhNAlcUWRbjQGkqoIr4WmDavubBwebkqIGE7FnNp8HPj
	 IJ3XN2FlOY3gxU0r/5riENJrSQE04V2wSwLJbWh8q2T9sUO3/upLHTF+y+YtxoDbcE8FS
	 d1Nm+rBjFiVU/QDIXTiP2xjALHNc25VmmlWnVr4jBXd4Q8iEdY6NpYyvS3x8H9scB2CbM
	 82naawblzUdgh+jC1wF09I+SaqeKHOjxrh6ql3e6K3pBqKsrFVRZBsoMmQHXnsBhwpP2Z
	 Xn0fE9YPK/sNKFUc7+De2gcXKeOgaaBE/IQZ8lZwDftBxMqYvsc9jwRwwdjZ9kfh30g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626811;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CEIUsA/G6YApnibPqdSrA6aImk9qrLObzTwUxlp+M80=;
	b=VKGAmqpl9210fUyvqKmZPcUvhBtWzq7U0v7YBPrR5SRMZc/QeGbP2xLOBP9+h+3CIdAZ
	 8lVShQHZVQxQyj3k6zJpYqzZZTaQYsKBk7ivISOZajHRGqUL9UhPYZbBExiI3qorz3+2+
	 Tup3MSjJcvcRtd+37MjRrLAlnxXYzt+y2G/odfRUv/r3rARa98DbXvlKR0G8nkefYHVq+
	 ZNY7WA4SgX1MqLqKqnmbZMF99HnAF0Vgd7+QM5b/ttu6RE11eP8DjGKkf/nGohCHhrNLa
	 AiE4fZKM3xFXMBA2Ln+Kl56PxmplmqJMm0aKTPr3iWhheeqDPKCACN/XrVpSmwzaqjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H60k1jbL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 951AE606A31F
	for <ntfs@lists.linux.dev>; Wed, 30 Dec 2026 10:33:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H60k1jbL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D7DE1F000DA;
	Wed, 30 Dec 2026 10:33:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798626811;
	bh=CEIUsA/G6YApnibPqdSrA6aImk9qrLObzTwUxlp+M80=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H60k1jbLUu6PKwX+rFOOVhGOmd0qQ9skaUmN6RBtq9ALHQe0ALEo0SfI/uypHuIF1
	 dOjdrKxoVWgbKoRNbrEN2DQI/FFQM6iW7SrF3yL//KwxObY5ioD9osFXTaW1RwDy+I
	 svbs6CofsnGVaXv9oU7smM5UzwXLVfepzC5df0WqD6kgCafRiT1lLfDInkrT3k6waG
	 98nGheAYHiVOzxGO5pzWridTWxcpg1MrbeRhxpMV4qG8ipm3kbST5nXgLmMfnSOahJ
	 AAb40p4/IGflkFnPEolOZ1gTvTDiHumKv0SngHihQA1gQakbvNhYZABt5hRl53WoX7
	 8mJDaKg5IijBA==
Message-ID: <sashiko-outbox-292699@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: lock named streams and base inodes in rename
 order
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namjae Jeon" <linkinjeon@kernel.org>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261230101525.7293-1-linkinjeon@kernel.org>
References: <20261230101525.7293-1-linkinjeon@kernel.org>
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
Date: Wed, 30 Dec 2026 10:33:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: unconditional exclusive base lock on named-stream
  writes
- [Medium] ntfs: base i_rwsem held across stream I/O and writeback
--

commit c90928794f1227a2f2abada2cf5d04ad3292ea27
Author: Namjae Jeon <linkinjeon@kernel.org>

ntfs: lock named streams and base inodes in rename order

This commit locks named streams and their base inodes in VFS rename order
across truncate, fallocate, write, and stream ioctl paths to avoid an ABBA
deadlock with vfs_rename().  It also moves base timestamp updates during
stream removal under mrec_lock and restricts posix_acl_chmod() to mode
changes.

[ ... ]

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index ab3cf142a0055..7d6540a1b4302 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c

[ ... ]

> @@ -1121,8 +1137,13 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, s=
truct iov_iter *from)
>  	if (iocb->ki_flags & IOCB_NOWAIT) {
>  		if (!inode_trylock(vi))
>  			return -EAGAIN;
> -	} else
> +	} else if (ntfs_inode_is_named_stream(ni)) {
> +		/* Keep the append offset stable through privilege removal. */
> +		ntfs_stream_lock_pair(vi);
> +		base_locked =3D true;
> +	} else {
>  		inode_lock(vi);
> +	}
> =20
>  	ret =3D generic_write_checks(iocb, from);
>  	if (ret <=3D 0)
> @@ -1144,6 +1165,10 @@ ssize_t ntfs_file_write_iter(struct kiocb *iocb, s=
truct iov_iter *from)
>  	}
> =20
>  	err =3D ntfs_file_modified(iocb);
> +	if (base_locked) {
> +		ntfs_stream_unlock_base(vi);
> +		base_locked =3D false;
> +	}
>  	if (err) {
>  		ret =3D err;
>  		goto out_lock;

[Severity: Medium]
Does ntfs_file_write_iter() need to take the base inode's exclusive i_rwsem
on every blocking named-stream write?

ntfs_stream_lock_pair() acquires base_vi->i_rwsem exclusively even when
IOCB_APPEND is not set, IS_NOSEC(vi) is already set (so privilege removal
will not invoke ->setattr), or the base inode is a directory.

Because ntfs_file_read_iter() holds base_vi->i_rwsem shared across reads,
every blocking stream write now stalls behind concurrent base-file I/O,
serializes sibling-stream writes, and blocks concurrent directory
operations on a directory base inode.

Only taking the base lock when privilege removal is actually needed (or
when IOCB_APPEND requires a stable offset across it) would avoid this
contention on the common write path.

[ ... ]

> diff --git a/fs/ntfs/named_stream.c b/fs/ntfs/named_stream.c
> index e3e745556ce78..4cb02f7856670 100644
> --- a/fs/ntfs/named_stream.c
> +++ b/fs/ntfs/named_stream.c

[ ... ]

> @@ -956,23 +998,31 @@ static int ntfs_stream_setattr(const struct mnt_idm=
ap *idmap,
>  {
>  	struct inode *inode =3D d_inode(dentry);
>  	struct ntfs_inode *ni =3D NTFS_I(inode);
> -	bool claimed =3D false;
> +	bool base_locked =3D ni->stream_base_locked;
> +	bool claim =3D !(attr->ia_valid & ATTR_FILE);
>  	int err;
> =20
>  	err =3D ntfs_emergency_state(ni->vol);
>  	if (err)
>  		return err;
> =20
> -	if (!(attr->ia_valid & ATTR_FILE)) {
> +	if (!base_locked)
> +		ntfs_stream_lock_for_setattr(inode);
> +
> +	/* Let unlink finish while we wait. Open files already hold the stream.=
 */
> +	if (claim)
>  		err =3D ntfs_stream_claim(inode);
> -		if (err)
> -			return err;
> -		claimed =3D true;
> -	}
> +	else
> +		err =3D ntfs_stream_validate_for_mutation(inode, false);
> +	if (err)
> +		goto out_unlock;
> =20
>  	err =3D ntfs_stream_setattr_common(idmap, inode, attr);
> -	if (claimed)
> +	if (claim)
>  		ntfs_stream_put(inode);
> +out_unlock:
> +	if (!base_locked)
> +		ntfs_stream_unlock_base(inode);
>  	return err;
>  }

[Severity: Medium]
Can ntfs_stream_setattr() release base_vi->i_rwsem before calling
ntfs_setattr_size()?

Previously ntfs_stream_setattr_common() unlocked base_vi before truncation;
now exclusive base_vi->i_rwsem stays held across inode_dio_wait(),
filemap_write_and_wait(), and cluster truncation.  ntfs_fallocate() and
ntfs_ioctl_stream() similarly hold it across extent I/O and 16 MiB writes.

While that stream disk I/O runs, concurrent I/O on a regular-file base
inode and directory operations on a directory base inode stall on
base_vi->i_rwsem.

Since ntfs_stream_finish_remove() already serializes base timestamp updates
under mrec_lock without base_vi->i_rwsem, releasing the base lock before
stream I/O (as ntfs_file_write_iter() does) would avoid blocking the base
inode across writeback and allocation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230101525.7293=
-1-linkinjeon@kernel.org?part=3D1
