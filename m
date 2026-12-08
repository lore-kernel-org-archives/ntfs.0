Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719372;
	b=3tRMnM+W67l4DGHlCpuHruESDyHsDFqGpxm9hBgZBNBusce0Z6F9Y2jmeLXIUgSaupOf
	 Hb1/RbEZWrRdGV+klurX7NjkIrXXu9Nxfs/aguZbMLZS5yTmHNIm/8K0do3d3SCbogUj5
	 30Q2MQJQ1bbz5D3Uskir146G2MkSbRMS7g3T3ZMRIqeuCjn8nVu+lROdvs9jqnHzek3Lb
	 oN7yrukOKbuLKYy6PISkSrqnnIhZtatVX4tzIMH4wPPRb21T1pVwgTMIyPHKXyq+Chc63
	 NJ5i6VFZ60WlPNjCxwUepjXsXAClJgXwGFtXRnKvUq9dMS7QoE7206WOzV8FEcnBbTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719372;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ep0qmcRAedHq+lqVDiTC0grVfQBKPM7zSqzaybGzSfY=;
	b=nKredFInk6OsEnMaRFiyauPJnE9xLcl/u8rhh/zfvkCg79RQ9gzJog1v5iTHqxFnuBuS
	 pIkMojDw0Vc+TuvY44zYIuuoAsC8fLagxy2p5+yLQQjssdu35n3IztFIgun9Xg2C9HkHp
	 q7TvUWTcaK/z5Y5A+GWiddaaQLLNnp/ySjXxgltoHdNDm3A2igrd3NR96ksr0U5i6thNk
	 C+dHKsbKfGNwyvf+jLdOKZBmjLq+XvGoIE4yxCpQijo+r+0r1qlbuFfUE0tGFj9ZUpY2g
	 TomvB7c4WoZxrD2S2oytUCKMixtmHPIcJNdECgDhU9xDwD52kiSZ8CEI+oE6xlkIsyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AUd6pc1l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F93E606A32D
	for <ntfs@lists.linux.dev>; Tue,  8 Dec 2026 08:42:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AUd6pc1l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B758B1F00936;
	Tue,  8 Dec 2026 08:42:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796719372;
	bh=ep0qmcRAedHq+lqVDiTC0grVfQBKPM7zSqzaybGzSfY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AUd6pc1llZS2Kk+A/RwpuOU9C+kHfaoowgWPFvBda2iaRhJPs2VbL4t66m6pmuIuk
	 dfzLEDmGbyHbvJPF8xjCwoi57TH1xTD+B93JGlG5WkRaJlRFCmG2TIrKF8kqWtwkIW
	 04Oyc2V3ePQyVEkfmCHVmpWHYqq0n3bkMKPzJiYhmPyyQoNdtVVLntdICVCEs22jVl
	 14AJ6tnrrLpoBp/suJoVwrF2KsunPhV1if0j7CoCyXob0KEsqNapWVFpV4rlcPYc1E
	 ujXDgFQumpiUFBwPC0fE7J2a7yfSUygbcBoRM100veSDMhy3kED8LFrBUOCKmzrLpV
	 kDhx9ublzgXwA==
Message-ID: <sashiko-outbox-255997@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ntfs: enforce the immutable flag on writes through
 open files
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: ntfs@lists.linux.dev
In-Reply-To: <ae0d2c4a624b152c3062da0173cc1f3ecbe6c89e.1796703929.git.shawnq1@163.com>
References: <20261207144346.4092768-1-shawnq1@163.com>
 <f994094a-ea7c-432e-9d2b-154ec5348e0e@163.com>
 <ae0d2c4a624b152c3062da0173cc1f3ecbe6c89e.1796703929.git.shawnq1@163.com>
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
Date: Tue, 08 Dec 2026 08:42:51 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ntfs: named-stream writes and fallocate race with
  ntfs_fileattr_set()
- [Medium] ntfs: unlocked IS_IMMUTABLE check in ntfs_file_mmap_prepare()
  races
- [Medium] ntfs: stale stream i_flags and ntfs_fallocate() order return
  wrong errno
--

commit 47b51bc99769641dd0736ff72647e27f39a7c9c4
Author: Shawn Shao <shawnq1@163.com>

ntfs: enforce the immutable flag on writes through open files

This commit checks IS_IMMUTABLE() on the base inode in write, mmap,
page_mkwrite, fallocate, and named-stream mutation paths so already-open
file descriptors cannot modify an NTFS file after FS_IMMUTABLE_FL is set.

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 5ab0e3437d671..64b3246254fb0 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c

[ ... ]

> @@ -1040,10 +1051,14 @@ int ntfs_file_mmap_prepare(struct vm_area_desc *d=
esc)
>  		return -EOPNOTSUPP;
> =20
>  	if (vma_desc_test_all(desc, VMA_SHARED_BIT, VMA_MAYWRITE_BIT)) {
> -		struct inode *inode =3D file_inode(file);
> +		struct ntfs_inode *ni =3D NTFS_I(inode);
>  		loff_t from, to;
>  		int err;
> =20
> +		/* page_mkwrite runs too late for initialized-size extension. */
> +		if (IS_IMMUTABLE(VFS_I(ntfs_base_inode(ni))))
> +			return -EPERM;
> +
>  		from =3D ((loff_t)desc->pgoff << PAGE_SHIFT);
>  		to =3D min_t(loff_t, i_size_read(inode),
>  			   from + desc->end - desc->start);

[Severity: Medium]
Can this unlocked IS_IMMUTABLE() check race with ntfs_fileattr_set() and
still extend initialized_size on an immutable file?

CPU0                                CPU1
ntfs_file_mmap_prepare()
  IS_IMMUTABLE(base) =3D=3D false
                                    vfs_fileattr_set()
                                      ntfs_fileattr_set()
                                        inode_set_flags(..., S_IMMUTABLE)
                                      return 0
  ntfs_extend_initialized_size()
    iomap_zero_range()              <-- zeroes blocks on disk
    ntfs_attr_set_initialized_size()
  return 0                          <-- installs shared writable VMA

ntfs_file_mmap_prepare() runs under mm->mmap_lock without holding the base
inode lock or mrec_lock, and __ntfs_extend_initialized_size() does not
re-check IS_IMMUTABLE() before zeroing uninitialized ranges and updating
initialized_size in the MFT.

[ ... ]

> @@ -1472,6 +1487,8 @@ long ntfs_fallocate(struct file *file, int mode, lo=
ff_t offset, loff_t len)
> =20
>  	if (mode & ~(NTFS_FALLOC_FL_SUPPORTED))
>  		return -EOPNOTSUPP;
> +	if (IS_IMMUTABLE(VFS_I(base_ni)))
> +		return -EPERM;
> =20
>  	if (NInoCompressed(ni) || NInoEncrypted(ni) || NInoWofCompressed(ni))
>  		return -EOPNOTSUPP;

[Severity: Medium]
Should the IS_IMMUTABLE() check precede the NTFS_FALLOC_FL_SUPPORTED check
here, and what about VFS checks that read stream_vi->i_flags directly?

For a base file, vfs_fallocate() rejects IS_IMMUTABLE() with -EPERM before
reaching ntfs_fallocate().  Because ntfs_fileattr_set() only updates
base_vi->i_flags and does not propagate S_IMMUTABLE to cached named-stream
inodes, an already-open stream reaches ntfs_fallocate() and gets -EOPNOTSUPP
instead of -EPERM for VFS-valid modes such as FALLOC_FL_ZERO_RANGE.

The stale stream i_flags also bypasses VFS IS_IMMUTABLE() checks in
generic_copy_file_checks() and fcntl_set_rw_hint(), allowing zero-length
copy_file_range() to return 0 and fcntl(F_SET_RW_HINT) to succeed on an
immutable stream.

> diff --git a/fs/ntfs/named_stream.c b/fs/ntfs/named_stream.c
> index 70c5892077133..1857f02015327 100644
> --- a/fs/ntfs/named_stream.c
> +++ b/fs/ntfs/named_stream.c
> @@ -764,7 +764,10 @@ int ntfs_stream_validate_for_mutation(struct inode *=
inode, bool nowait)
>  	} else {
>  		mutex_lock(&base_ni->mrec_lock);
>  	}
> -	err =3D ntfs_stream_inode_validate(inode);
> +	if (IS_IMMUTABLE(VFS_I(base_ni)))
> +		err =3D -EPERM;
> +	else
> +		err =3D ntfs_stream_inode_validate(inode);
>  	mutex_unlock(&base_ni->mrec_lock);
>  	return err;
>  }

[Severity: Medium]
Does holding base_ni->mrec_lock here actually serialize named-stream
mutations against ntfs_fileattr_set()?

vfs_fileattr_set() holds inode_lock(base_vi), while ntfs_fileattr_set()
releases base_ni->mrec_lock right before setting S_IMMUTABLE via
inode_set_flags().  Named-stream writes and fallocate() only lock the stream
inode, so they share no lock with inode_set_flags(), and
ntfs_stream_validate_for_mutation() drops mrec_lock before the mutation run=
s:

CPU0                                CPU1
ntfs_file_write_iter(stream_vi)
  inode_lock(stream_vi)
  IS_IMMUTABLE(base_vi) =3D=3D false
  ntfs_stream_validate_for_mutation()
    mutex_lock(&base_ni->mrec_lock)
    IS_IMMUTABLE(base_vi) =3D=3D false
    mutex_unlock(&base_ni->mrec_lock)
                                    vfs_fileattr_set(base_vi)
                                      inode_lock(base_vi)
                                      ntfs_fileattr_set()
                                        inode_set_flags(..., S_IMMUTABLE)
                                      inode_unlock(base_vi)
                                      return 0
  iomap_file_buffered_write()       <-- mutates immutable stream

Separately, ntfs_fallocate() calls ntfs_set_volume_flags(vol, VOLUME_IS_DIR=
TY)
after its unlocked IS_IMMUTABLE() check and before acquiring inode_lock(vi),
so a racing fallocate() on a base file or stream can mark the volume dirty =
on
disk before failing with -EPERM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/ae0d2c4a624b152c306=
2da0173cc1f3ecbe6c89e.1796703929.git.shawnq1@163.com?part=3D1
