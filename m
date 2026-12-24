Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798127967;
	b=Kgb8Cno2CbA7bvV8tI3bv0LJ2ikEFd4TIOws0gic7sqIZVpYEsN8UOonWlutCcHejKBh
	 lplDdgDnNB6TIMAIe6Hc3fgwkNUJBTj1cSjEzKlFqunOTeKAndH390TZXGLLoJJfgv0Hm
	 EIxQCdOqMv7VBbxzuJ69XAzSD+ftcQ6S2B4Y6i8+K02q0zw2DoGBwE5nkzCeZSmb/cNQ5
	 UlK+Jv/9id322nQpoce2ct/0naXP6lQxOerr/h1v8yF9K/XiGh5a+6a5dEhAQ47NwPmFO
	 w8suD+zPsrhDpiqKHUE9pwA8OjeJC4rXhlt18N4j1iDNUddM3KwZ/+9cKPQYzq6Oh8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798127967;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Qowqo3/+5dLGpvjRBdEaFLm00EVdRTtwRuwZhomWTyA=;
	b=3VGgPda1ErbdScscc45+ndTcewBt6y5lxdlnyPZtaUvrdfvHfrsC4o+8/g3lbMfZP2tR
	 nSRvA4nQH3DKVeO7MSC4Xj+QbzujXKp/cNYiLNdOkdlDoUxyfSCZh4oq1O81zmDGgyGr1
	 Z3hQT8eW1PrgNl9LdCacW/Lx3YQGZbxNqqzMZegqQc6PfpddR3JGCanwYbGaRVYv0LpSN
	 YRXwHo0qVW3Kz0r159RHipgNCzbtXQL8X3pc0H2d/NL5t2lJlDd+7mhDLBF8jxkWSNTkS
	 WNpq7e5dH5VHF3OPNmW6Z8SegOGYexOa/D0co7DCIFlJrpm393om6+c7NOBZgK0xoSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N3uRtH7I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 565AD606A321
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 15:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N3uRtH7I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 108841F000DC;
	Thu, 24 Dec 2026 15:59:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798127967;
	bh=Qowqo3/+5dLGpvjRBdEaFLm00EVdRTtwRuwZhomWTyA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N3uRtH7IWBYzbveNHQ5z450Y2gabcG90Q8NmWBe12FstoKl2xdlmKVDyb1rx6KCJf
	 e+oIA7JtQXA4XlwDU9otSJ6f/SI1trmwmdJxQlQZ8bJtz1SiIhpMccoUg878+vMz2x
	 b5EQqvtZ3xIQTsyYBanmzowjABXF3CkZemzsg3C1tgLbdvNwdA6hIiBOV4SHIbnJR7
	 GNW/pq5RGR3P9nNChz+WgA3yvYh+QjXsZywCr2HHaGHsuiQdhMF2z/sVwEwMoI2C5S
	 zNCh27aFQoYV18ylFSTxp/JWx/rpd2B++i+Ki4NVHfX4mvRtFQqL4SYnAJjWEurAoy
	 OStCpxSqkVN6g==
Message-ID: <sashiko-outbox-287485@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ntfs: flush directory index allocation in
 ntfs_dir_fsync()
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261224151735.665840-1-baolin.liu@linux.dev>
References: <20261224151735.665840-1-baolin.liu@linux.dev>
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
Date: Thu, 24 Dec 2026 15:59:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: write_inode_now() in ntfs_dir_fsync() drops prior
  writeback errors
- [Low] ntfs: ntfs_dir_fsync() duplicates ntfs_attr_ilookup() with
  ilookup5()
--

commit 7873835ff94c104cc2b9c316258112a0adf86aba
Author: Baolin Liu <liubaolin@kylinos.cn>

ntfs: flush directory index allocation in ntfs_dir_fsync()

This commit flushes the directory's index allocation attribute inode
synchronously in ntfs_dir_fsync(), switches the bitmap attribute inode
writeback to synchronous mode, and propagates writeback errors.

> diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
> index 3cf5274ed3402..7122c5ca3ae59 100644
> --- a/fs/ntfs/dir.c
> +++ b/fs/ntfs/dir.c

[ ... ]

> @@ -1189,19 +1189,35 @@ static int ntfs_dir_fsync(struct file *filp, loff=
_t start, loff_t end,
>  		return err;
>  	inode_lock(vi);
> =20
> -	/* If the bitmap attribute inode is in memory sync it, too. */
> +	/* If the index allocation attribute inode is in memory sync it, too. */
>  	na.mft_no =3D vi->i_ino;
> -	na.type =3D AT_BITMAP;
> +	na.type =3D AT_INDEX_ALLOCATION;
>  	na.name =3D I30;
>  	na.name_len =3D 4;
> +	ia_vi =3D ilookup5(vi->i_sb, vi->i_ino, ntfs_test_inode, &na);

[Severity: Low]
Could this and the AT_BITMAP lookup below use ntfs_attr_ilookup() from
fs/ntfs/inode.c instead of open-coding struct ntfs_attr and ilookup5()?
That would avoid duplicating the lookup and allow dropping the local na
variable.

> +	if (ia_vi) {
> +		err =3D write_inode_now(ia_vi, 1);
> +		iput(ia_vi);
> +		if (err && !ret)
> +			ret =3D err;
> +	}
> +
> +	/* If the bitmap attribute inode is in memory sync it, too. */
> +	na.type =3D AT_BITMAP;
>  	bmp_vi =3D ilookup5(vi->i_sb, vi->i_ino, ntfs_test_inode, &na);
>  	if (bmp_vi) {
> -		write_inode_now(bmp_vi, !datasync);
> +		err =3D write_inode_now(bmp_vi, 1);
>  		iput(bmp_vi);
> +		if (err && !ret)
> +			ret =3D err;
>  	}

[Severity: Medium]
Can write_inode_now() on ia_vi and bmp_vi drop prior writeback errors?

If background writeback of dirty ia_vi or bmp_vi folios fails before
fsync() runs, iomap_finish_ioend_buffered_write() records the error on
i_mapping and clears writeback state.

Once I_DIRTY_ALL and PAGECACHE_TAG_WRITEBACK are clear, write_inode_now()
-> writeback_single_inode() returns 0 early without calling
filemap_check_errors(), so ntfs_dir_fsync() reports success.

Using filemap_write_and_wait() on ia_vi->i_mapping and bmp_vi->i_mapping,
as ntfs_file_fsync() does, would both flush dirty folios and check
mapping errors.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224151735.6658=
40-1-baolin.liu@linux.dev?part=3D1
