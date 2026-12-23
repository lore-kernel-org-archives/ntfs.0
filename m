Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007970;
	b=e+nXy3YL2r13jvjHGcDIvpUQyjPCBN69trJ3RhQBlgxJPYISNidXbMLqcKbrVRtzrXb2
	 ardTfPGMsWfKKIq1U/VNmI1cd11jDibOxJHjOjeRMyKUyCRLrIZCyYS/BexcK4PAkrxXI
	 /mTuomO8IYAleGwvAFN3/ASsRx61nfMDNVOSY0i6fJK/uW74atQj4vO3GCB842LyJLNbZ
	 i2IQaTbNYxC1djOkzjm0REOWDzfhrBl0s6CV0ltQsXybngTLrlxuYnkrhzx9pRZ/ZIHj6
	 GLzcsdgqeG+b+hHjCmC//Gpv05SUHy7VF/HqRISarst9FMRHzK1hFiyHuO6Rgub16/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007970;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yhaDkMy61sovrxUNhgW1yGeJcKRxRr1NekQzvw9JmD4=;
	b=KHOP1fSUch5mmVPz/i6+KdkJFuiGEStfzOpcqQm1qygDCACit3MlBA844U2o9pAcGNSA
	 /P/dkLvUbSo1znW47s0ObCpSHQtAqYhshjJaT1cojoQI9TZ/00V5qZyWERI8bwjAuFGT+
	 mbTEVrPN8KmHpIsVQMI5xXDuYCYtArB1EM1pnrpZ7NEYMK4tnZvh0eOCjrHONYDI+F2so
	 upP7H2NrygXt8Oxl1XQOGuOBfRn5Il8jqrlfnntdaEj2UULrh0Eg67rrhXNcSm1/rzBD4
	 flL0nKKo1R+yn5TNMt4oGXvMNo2tUIU4vSYhGK5R0/45KTiRd+rvYrAEzJZeLofBSkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZiOXOhux;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68258606A31A
	for <ntfs@lists.linux.dev>; Wed, 23 Dec 2026 06:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZiOXOhux
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE60B1F000D9;
	Wed, 23 Dec 2026 06:39:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798007970;
	bh=yhaDkMy61sovrxUNhgW1yGeJcKRxRr1NekQzvw9JmD4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZiOXOhuxebCvyBZ5jHh3we4nGysCKpgwPc4/kkGlsFTvNqfg4TjuWu9fPFA1vHoac
	 ltQ6PEd0O+KyN7yqu5afQseN/LdiCOP+F9KNR8t1AbehW1AgiYjg6MlubxRi91WAHs
	 OvjRpicEDDmGIgaA3yStdwu57Jr/3I8TNvWrD9b0sa2g63u4xhP/lqqx0lAjaQKHdq
	 E9rRL9KD161PUXclkYTFtA3rKr4GSttUk8+U+NQdjB2tbR5XQG2GJUZLs+RfEX6h0e
	 O6199WTRKIcsCQUNGxa45ZuLF3enI1qyFxrTxOAHA+/7DUNaXu8owD9zRHJg8qiGc6
	 I6zy1ZapzUB2g==
Message-ID: <sashiko-outbox-285653@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] ntfs: factor the size trim out of
 ntfs_write_rollback()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261223063104.1954641-6-zenghongling@kylinos.cn>
References: <20261223063104.1954641-1-zenghongling@kylinos.cn>
 <20261223063104.1954641-6-zenghongling@kylinos.cn>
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
Date: Wed, 23 Dec 2026 06:39:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: incomplete locking preconditions documented for
  ntfs_attr_trim_size()
--

commit 1434ec3bac0aab5d4f18cc4ba3c335fbdebb3a53
Author: Hongling Zeng <zenghongling@kylinos.cn>

ntfs: factor the size trim out of ntfs_write_rollback()

This commit factors the cluster-trimming and data-size rollback out of
ntfs_write_rollback() into a new ntfs_attr_trim_size() helper and makes
ntfs_attr_set_data_size() static.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index b5a0f4114ab7c..41a890f779dc5 100644
> --- a/fs/ntfs/attrib.c
> +++ b/fs/ntfs/attrib.c

[ ... ]

> @@ -5397,6 +5397,32 @@ int __ntfs_attr_truncate_vfs(struct ntfs_inode *ni=
, const s64 newsize,
>  	return err;
>  }
> =20
> +/*
> + * ntfs_attr_trim_size - trim a non-resident attribute without freeing t=
he
> + * allocation that predates the update
> + *
> + * Free only the clusters allocated beyond @old_alloc_size, then set the
> + * data size to @new_data_size.
> + *
> + * The caller holds the mft record lock of the record that owns the attr=
ibute,
> + * and has dropped the folios at and beyond max(@new_data_size,
> + * @old_alloc_size), since __ntfs_attr_truncate_vfs() is called with the=
 page
> + * cache already truncated.  Not for a compressed attribute, and
> + * @new_data_size must not be below ni->initialized_size.
> + */
> +int ntfs_attr_trim_size(struct ntfs_inode *ni, loff_t new_data_size,
> +			loff_t old_alloc_size)
> +{
> +	loff_t keep =3D max(new_data_size, old_alloc_size);
> +	int err =3D 0;
> +
> +	if (ni->allocated_size > keep)
> +		err =3D __ntfs_attr_truncate_vfs(ni, keep, keep);
> +	if (!err && ni->data_size !=3D new_data_size)
> +		err =3D ntfs_attr_set_data_size(ni, new_data_size);
> +	return err;
> +}

[Severity: Low]
Should this comment also document the remaining locking preconditions for
ntfs_attr_trim_size()?

Because __ntfs_attr_truncate_vfs() calls ntfs_non_resident_attr_shrink() wi=
th
pagecache_truncated =3D true, callers must hold filemap_invalidate_lock()
across both dropping the folios and ntfs_attr_trim_size(); otherwise a
concurrent page fault can repopulate folios pointing to freed clusters.

Also, ntfs_non_resident_attr_shrink() acquires down_write(&ni->runlist.lock)
here, so callers must not hold ni->runlist.lock or they will self-deadlock.

Finally, both ntfs_attr_set_data_size() and ntfs_non_resident_attr_shrink()
search ntfs_base_inode(ni), so the required lock is
ntfs_base_inode(ni)->mrec_lock rather than an extent record's mrec_lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223063104.1954=
641-1-zenghongling@kylinos.cn?part=3D5
