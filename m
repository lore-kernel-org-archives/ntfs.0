Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896627;
	b=aZk3nnbyU5yrcZaCn3UYYUupDeL4AxWjR3eK3UNXnf37aesEU1ULCOeckkJE5L82jwGf
	 PfOQMmvUrT62tWmu/KJzZ0laAyzaLbibZnWEFvODLDMUwR0TIognKiJcrxPxuknvNVZiC
	 N9ScPaA1VYyFRbmHdYHEgd8tb2cGdbRGIMfoDhUNQ4+EBjJYjIHTJ8McMD9fF9XejFQCm
	 OAviaw4leQGfAazRBjzV2s7Ue/tjyfK+Kj6lvn4sqZ9fen1u1ljqXdWOzq2ztuiJDhwX6
	 tMGX4LQr/fK2wtwivAaxmEBMPIMSwUQYnqhNhBkBI7OnaC8352/4o6NiXYpUGQtK5VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896627;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WDZ4uHOGZnyBtKGrLJdyE05167jtm/oQjeBndLSlxF8=;
	b=FVtJUWFHXrDgUHgYmRI9+S7KyoVTWBSmaNiVi8MWRYW4KFn1eMfaBUcyxoK88RiyhUxY
	 1MohAWbjSuIXBc+0t2JcuvUIGFSWZjiXwAcZRfsolaeG3bkV4ohcN/0/w6GNV/+Au8cYk
	 rtBfJNo2uAj5chtFPwf+51usa3wOCFBG+lnIALafHCOUhqukqq7cWCFOwzNzDvaASvxNL
	 JV8Y72wp+/MdK7GB9tfIgy4nPg00ndFNqvze25fQinP3C4lGV0/iB4/2wl4TATrQ4PpNf
	 ZWLeqtPWrjDnoY/2CyeBo0eK8JiCe9Jiy0F+T/bgWgXBI/lz9mxjhRKQLihmA5A87gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ib0+8rB0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03222606A31F
	for <ntfs@lists.linux.dev>; Sat,  2 Jan 2027 13:30:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ib0+8rB0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A0661F000C4;
	Sat,  2 Jan 2027 13:30:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798896626;
	bh=WDZ4uHOGZnyBtKGrLJdyE05167jtm/oQjeBndLSlxF8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ib0+8rB0PkxWRc2lxiPS0KZHgtfIjrBs+AViTbIhJdtpMUdmNwiCOYbxB9qm0J7av
	 nKUB82PK5t/6qfZfY9Lcftw0/Ozgfc41UOuHTiJ44jdlN6Z5cfErpWCaClI0oO1YfQ
	 W0S7uTT2zNIU8CHLwPQwPwiQ2YFscXNBRqNCwcaC6pgrBU0kQLmJuixv7hozQR/94p
	 jllatSHW+3W5GTN9GETzuBV/c1z5e6kJrMHSqHZxDw0OUKoXwlqpafEhn0HoNmgoxi
	 9j9b8Mtw+mKl87K7sIyNzZNFYz47sP0EHyoRG+oFjzOgmhelsP+ilMxsACNxctj5+C
	 X9SlOWKiDM3WQ==
Message-ID: <sashiko-outbox-295460@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 5/9] ntfs: serialize compression changes with file
 access
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <20270102131350.4075350-6-baolin.liu@linux.dev>
References: <20270102131350.4075350-1-baolin.liu@linux.dev>
 <20270102131350.4075350-6-baolin.liu@linux.dev>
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
Date: Sat, 02 Jan 2027 13:30:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: ntfs_file_read_iter() blocks on inode_lock_shared()
  with IOCB_NOWAIT
--

commit 9673938b740e3c0d6aa8278f49f93d4c2cb46d26
Author: Baolin Liu <liubaolin@kylinos.cn>

ntfs: serialize compression changes with file access

This commit holds the mapping invalidate lock and truncates the page cache
when system.ntfs_attrib changes a file's compression state, moves the direct
I/O checks under the inode lock, and rejects write faults on compressed
files before updating timestamps.

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index a2a5fe1779c8a..f7cb7fc846379 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -771,11 +771,12 @@ ssize_t ntfs_file_read_iter(struct kiocb *iocb, str=
uct iov_iter *to)
>  	if (NVolShutdown(NTFS_SB(sb)))
>  		return -EIO;
> =20
> -	if ((NInoCompressed(NTFS_I(vi)) || NInoWofCompressed(NTFS_I(vi)) ||
> -	     NInoEncrypted(NTFS_I(vi))) && iocb->ki_flags & IOCB_DIRECT)
> -		return -EOPNOTSUPP;
> -
>  	inode_lock_shared(vi);
> +	if ((NInoCompressed(NTFS_I(vi)) || NInoWofCompressed(NTFS_I(vi)) ||
> +	     NInoEncrypted(NTFS_I(vi))) && iocb->ki_flags & IOCB_DIRECT) {
> +		ret =3D -EOPNOTSUPP;
> +		goto inode_unlock;
> +	}

[Severity: Medium]
Can ntfs_file_read_iter() now block on inode_lock_shared(vi) for IOCB_NOWAIT
direct reads on compressed, WOF-compressed, or encrypted files?

ntfs_file_open() sets FMODE_NOWAIT, so callers such as io_uring expect
-EAGAIN instead of sleeping when a writer or ntfs_setxattr() holds
inode_lock(vi).  Moving this check behind an unconditional
inode_lock_shared(vi) stalls those non-blocking reads on contention.

Checking IOCB_NOWAIT with inode_trylock_shared(vi) and returning -EAGAIN on
failure, matching inode_trylock(vi) in ntfs_file_write_iter(), would
preserve the FMODE_NOWAIT contract.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102131350.4075=
350-1-baolin.liu@linux.dev?part=3D5
