Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565506;
	b=YfsYsOCeHVX1kYZt+14L6ojmV4FpWe64mlf9GZrOVtyc7E6u+pTk8NoCRyzuGhHgwM0J
	 +ofNOBwbAgm3TVTAxEoyUjLnQ5PNnUtvYF9eImWnjFUjejV6X8kl4UxCXCdbQRF5RCzQ5
	 vdeFzMLq0ySjo1ae7JDJkzk2eWHwkdm18h7rh4AONlYkVJq+73Ur/dzihwZf9dMtNkfCn
	 PYs1OTAzydy8VGcuxiIaSkotc7Pf4fb/yUtrJhnbiI0sG/EPnV+B2Wd57ZYxi4AGXkQl3
	 iEZef9KaWc8pMVzX7cAI+gChKD/isCtWl7XxZ1GQjL9Q3RJP29WBWP3w3kkrHmzriQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565506;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uLkbCX1Ckr79ikg4CNuc+C/3gkFfZar+8PCwU+IGPI8=;
	b=lTLrDF2hEeQHRKNGh8Y4tafl0qPlkkElHW1oVqiLk5zRaEh/zP+RfMPeu9Vbhjirwmia
	 3hq1B2vs2nASnM0tTjJlmB3bMkv8xVr0LtmEf3kgUKZe22BWn6fkwqKeJV5nB9aHGxjHR
	 CkgSTivnsyv+/aFg0tVPKq1PCUA2me02sry/L3zzeDYx6p9ly0RSipYUz6kPVja7skiD3
	 w9fcr0wcsqgSdv997CdLrvMERocQm2tlFx5MGDt69XgGC6UHpKPxofbtbKsCMnuKEIuIK
	 rjdGdlnhgCXAJSfvr4S9RwPqnT9fTikmzsQ4/2tmIW/VInpZm2gXn9E+YH9eVxC/+0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHBoK1mE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6621606A32F
	for <ntfs@lists.linux.dev>; Fri, 18 Dec 2026 03:45:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHBoK1mE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 399B91F000DA;
	Fri, 18 Dec 2026 03:45:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797565506;
	bh=uLkbCX1Ckr79ikg4CNuc+C/3gkFfZar+8PCwU+IGPI8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gHBoK1mEXV/4OUwILkCvLXrjrpuubCTZREw6oqEc081YUe2GRSvXsHYVZD3Vn2b2S
	 nTvBtVxW8aH2vBgEs30xpq6LO0XJAauRluA7iLdyKhqSjnDOEluuPEefnVjIUrFV4m
	 SvecGh6XdnDyPt92ya+sOJ/jI6MBteirIQyBD7+qXffLGVM9tWSPZ7tkzeShSiuBr8
	 oi7Wfalq43I64xsK2zp1vU/2yLS251SWYlAmQnxwf6vPd+nbCvBzd0BJej6T/1U+y2
	 jubXUeb82BHYJbQw03NVT1hO9pzK7DKpRLRjpQMVvkOi3b1fSBxmIjyo3qiWP8vl1F
	 YfzokP11vs6vA==
Message-ID: <sashiko-outbox-276665@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 6/6] ntfs: share the size trim between the write path
 rollbacks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261218032125.2106955-7-zenghongling@kylinos.cn>
References: <20261218032125.2106955-1-zenghongling@kylinos.cn>
 <20261218032125.2106955-7-zenghongling@kylinos.cn>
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
Date: Fri, 18 Dec 2026 03:45:00 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ntfs: no-op filemap_write_and_wait_range() with lend =3D -1 in
  rollback
- [Low] ntfs: inaccurate page-cache and precondition comment on
  ntfs_attr_trim_size()
- [Low] ntfs: ntfs_attr_set_data_size() left non-static and declared in
  attrib.h
--

commit 3c6a475a2d458006878d26d58e7c111e55f2a0f0
Author: Hongling Zeng <zenghongling@kylinos.cn>

ntfs: share the size trim between the write path rollbacks

This commit extracts the non-resident attribute size trimming logic shared =
by
ntfs_write_rollback() and ntfs_inode_rollback_enlarge() into a new
ntfs_attr_trim_size() helper.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index 169627138eb08..46def5bc2031d 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c
> @@ -5396,6 +5396,28 @@ int __ntfs_attr_truncate_vfs(struct ntfs_inode *ni=
, const s64 newsize,
>  	return err;
>  }
> =20
> +/*
> + * ntfs_attr_trim_size - trim a non-resident attribute to @new_data_size
> + * without freeing the allocation that predates the update
> + *
> + * Free only the clusters allocated beyond @old_alloc_size, such as
> + * space reserved with FALLOC_FL_KEEP_SIZE, then set the data size.
> + * The caller holds mrec_lock and has dropped the page cache beyond
> + * @new_data_size if it shrinks the attribute.
> + */
> +int ntfs_attr_trim_size(struct ntfs_inode *ni, loff_t new_data_size,
> +		loff_t old_alloc_size)

[Severity: Low]
Is this comment accurate for internal-attribute callers?
ntfs_inode_rollback_enlarge() keeps page-cache folios for internal attribut=
es
instead of dropping them, and only attempts to drain writeback past
max(old_data_size, old_alloc_size).

The comment could also clarify which mrec_lock must be held
(ntfs_base_inode(ni)->mrec_lock for regular files and named streams versus
ni->mrec_lock under the caller's base mrec_lock for internal attributes).
Callers also have to guarantee !NInoCompressed(ni) and
ni->initialized_size <=3D new_data_size, since ntfs_attr_set_data_size()
returns -EINVAL otherwise.

[ ... ]

> diff --git a/fs/ntfs/attrib.h b/fs/ntfs/attrib.h
> index 0415f817dcf5f..fd53347647803 100644
> --- a/fs/ntfs/attrib.h
> +++ b/fs/ntfs/attrib.h
> @@ -103,6 +103,8 @@ int ntfs_attr_set(struct ntfs_inode *ni, const s64 of=
s, const s64 cnt,
>  		const u8 val);
>  int ntfs_attr_set_initialized_size(struct ntfs_inode *ni, loff_t new_siz=
e);
>  int ntfs_attr_set_data_size(struct ntfs_inode *ni, loff_t new_size);
> +int ntfs_attr_trim_size(struct ntfs_inode *ni, loff_t new_data_size,
> +		loff_t old_alloc_size);

[Severity: Low]
Now that ntfs_attr_trim_size() is the only remaining caller of
ntfs_attr_set_data_size(), can ntfs_attr_set_data_size() be made static in
fs/ntfs/attrib.c and removed from attrib.h?

[ ... ]

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 01aec8e3d9d01..3baba1c171322 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c
> @@ -4194,17 +4194,9 @@ static void ntfs_inode_rollback_enlarge(struct ino=
de *vi,
>  	read_lock_irqsave(&ni->size_lock, flags);
>  	current_data_size =3D ni->data_size;
>  	read_unlock_irqrestore(&ni->size_lock, flags);
> -	if (current_data_size =3D=3D new_data_size) {
> -		/* Free only what the write allocated. */
> -		s64 keep =3D max(old_data_size, old_alloc_size);
> -
> -		if (ni->allocated_size > keep)
> -			rollback_err =3D __ntfs_attr_truncate_vfs(ni, keep,
> -					keep);
> -		if (!rollback_err && ni->data_size !=3D old_data_size)
> -			rollback_err =3D ntfs_attr_set_data_size(ni,
> -					old_data_size);
> -	}
> +	if (current_data_size =3D=3D new_data_size)
> +		rollback_err =3D ntfs_attr_trim_size(ni, old_data_size,
> +				old_alloc_size);

[Severity: Medium]
Does ntfs_inode_rollback_enlarge() actually drain in-flight writeback before
ntfs_attr_trim_size() frees clusters?

fs/ntfs/inode.c:ntfs_inode_rollback_enlarge() {
    ...
		filemap_write_and_wait_range(vi->i_mapping,
				max(old_data_size, old_alloc_size), -1);
    ...
}

filemap_write_and_wait_range() takes signed loff_t bounds and returns 0
immediately when lend < lstart.  Because max(old_data_size, old_alloc_size)
is non-negative, passing -1 as lend turns the drain into a no-op.

ntfs_attr_trim_size() then calls __ntfs_attr_truncate_vfs() ->
ntfs_non_resident_attr_shrink() with pagecache_truncated =3D true and frees
clusters past keep while bios may still be writing to them, which can corru=
pt
reallocated clusters on disk.  Passing LLONG_MAX as lend would drain the
range as intended.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218032125.2106=
955-1-zenghongling@kylinos.cn?part=3D6
