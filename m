Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798132097;
	b=mqYcKCvCrgtvPb0JCf71jd+iKDlok3ykItB1epUPjMm1AG+GZX1a/v7pr0DZThwGJ0J5
	 p4fDkY+xY/WxlN4qcwAqA/PE5kQVjlX2RETfYy4gDWyh2U5MaaTHVSHgTfNEk7L4W7k9M
	 h1lkGZgxVBf/6sczdN944AwNQ4NLbgFB5gwoQ4j8uOntTniktrK5sK68rwhX9+RX3fml9
	 BZPYi/5WvCuP96Odnm1AgNqGT89BB5xj/sIlL26FyKTBD0y37UeQNfA6vH6wIum82Aiyg
	 BppEsTV5ty5habogQ44iqQPMSW+L3w7ySZHh3vrTInMsgfmDOBkpcrK6fUmQS3Bv2nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132097;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3QwE00NxvuA0jAbDfmnmXQ3O17opRvUEywVcmGqj3Uo=;
	b=TtbWdc8maRhLt1hyoLFxEkWZJvntv559Af4gPJB6Urk/Cm2+VS647riFHF+LtYgKMeog
	 azUMcfyFPieviATHVHfybBVVxjCcpnqhNEpdNIZU7fH4YfNt2WN52hYryy+JqWorbJOVI
	 t7ARzrBgZqxj1J1Q7WJhblgXSZWz9pl7bUL8beTDrdHJxHWxC1yllVh0Hp6wjFIWZ9s23
	 yh7cf/6yjb7JMp0Mu6Xgn7tnmU4rDEMuwV/ApUjd2+5Ddskr7j9JCGwgImy76HXDYv5Fc
	 ZQKzT9KOl4jDUY+fVHjOUSyP10RI4GeTdhSGcPObHxaOA9dB5Yx2EvBv2jiYVPiLcTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7XuAQc3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F933606A31A
	for <ntfs@lists.linux.dev>; Thu, 24 Dec 2026 17:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7XuAQc3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A9381F000D9;
	Thu, 24 Dec 2026 17:08:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798132097;
	bh=3QwE00NxvuA0jAbDfmnmXQ3O17opRvUEywVcmGqj3Uo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=b7XuAQc3KnNS8TiugkVlOBBNnwwysenY6NcbFsn0TTpbXqiRJrwF5Vdg0vlhc6nSK
	 5ys7YPedtMbXpxFFBaDrrtqf/2ixBcbdPatliFJQUJmFrNh8//x35VAsVjeLMg2D5Q
	 Ia63OapN1tT7MhSLXOv0D3eYT0IdfLQhUBx3AOeZ3Ml6gSLCGu6B85jCBvyNXQwE5r
	 s8urick0DOaEV0ExiPTgLIHw8R98bdcPtx0ZZQIZ1TrzJUDhL6WOdtjdeA3ZZgr1c9
	 Xzq7U78bKgxE7fWaOIlHfFYWeBiD3v7mgqlYLsHCbCS+yUOqqsoW279baVnqd2f+ph
	 rNMS4z40idthA==
Message-ID: <sashiko-outbox-287551@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 09/10] ntfs: invalidate the page cache before
 fallocate changes the extents
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261224163956.715504-10-baolin.liu@linux.dev>
References: <20261224163956.715504-1-baolin.liu@linux.dev>
 <20261224163956.715504-10-baolin.liu@linux.dev>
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
Date: Thu, 24 Dec 2026 17:08:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: early residency check returns -EOPNOTSUPP instead of
  -EINVAL
- [Medium] ntfs: signed 64-bit overflow in ntfs_punch_hole()
  round_up(end_offset, PAGE_SIZE)
--

commit fcf2e6ee3a225f000421e9888ce5ceba3f6b880f
Author: Baolin Liu <liubaolin@kylinos.cn>

ntfs: invalidate the page cache before fallocate changes the extents

This commit switches ntfs_punch_hole(), ntfs_collapse_range(), and
ntfs_insert_range() from truncate_pagecache() to
invalidate_inode_pages2_range() on non-resident attributes, and returns
-EOPNOTSUPP for resident attributes in collapse and insert range.

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index e1b077d320f9f..6993fa1e3f4c4 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c

[ ... ]

> @@ -1558,10 +1577,32 @@ static int ntfs_punch_hole(struct ntfs_inode *ni,=
 int mode, loff_t offset,
>  	else
>  		end_offset =3D offset + len;
> =20
> -	err =3D filemap_write_and_wait_range(vi->i_mapping, offset_down, LLONG_=
MAX);
> -	if (err)
> -		goto out;
> -	truncate_pagecache(vi, offset_down);
> +	if (NInoNonResident(ni)) {
> +		/*
> +		 * Only the extents up to @end_offset change.  Leave the
> +		 * folios past them alone: a GUP pin holder may have dirtied
> +		 * one of them again, and failing with -EBUSY on its account
> +		 * would be spurious.
> +		 */
> +		loff_t end =3D round_up(end_offset, PAGE_SIZE);
> +
> +		err =3D filemap_write_and_wait_range(vi->i_mapping,
> +						   offset_down, end - 1);
> +		if (err)
> +			goto out;
> +		err =3D ntfs_invalidate_pagecache(vi, offset_down, end);
> +		if (err)
> +			goto out;

[Severity: Medium]
Can round_up(end_offset, PAGE_SIZE) overflow signed loff_t when
vol->cluster_size < PAGE_SIZE?

With sb->s_maxbytes set to MAX_LFS_FILESIZE, a sparse file can extend
past LLONG_MAX - PAGE_SIZE + 1 (e.g., 512-byte clusters on 4 KiB pages).
Punching a hole to ni->data_size overflows end to LLONG_MIN, causing
signed underflow in end - 1 here and in ntfs_invalidate_pagecache().

On kernels built with CONFIG_UBSAN_SIGNED_WRAP this triggers overflow
warnings or traps.  Computing the inclusive end directly or clamping end
at LLONG_MAX avoids the overflow.

[ ... ]

> @@ -1620,6 +1661,12 @@ static int ntfs_collapse_range(struct ntfs_inode *=
ni, loff_t offset, loff_t len)
>  	loff_t offset_down =3D round_down(offset,
>  			max_t(unsigned long, vol->cluster_size, PAGE_SIZE));
> =20
> +	/* Only a non-resident attribute has extents to collapse. */
> +	if (!NInoNonResident(ni)) {
> +		err =3D -EOPNOTSUPP;
> +		goto out;
> +	}
> +
>  	if ((offset & vol->cluster_size_mask) ||
>  	    (len & vol->cluster_size_mask) ||
>  	    offset >=3D ni->allocated_size) {

[Severity: Medium]
Does checking !NInoNonResident(ni) before the alignment and range checks
change the error returned on empty and small resident files from -EINVAL
to -EOPNOTSUPP?

Newly created 0-byte files and small files fitting in the MFT record
start with a resident AT_DATA attribute.  Returning -EOPNOTSUPP ahead of
validation in ntfs_collapse_range() and ntfs_insert_range() can break
userspace and test suites like xfstests that probe mode support.

In ntfs_insert_range(), this also rejects valid calls on small non-empty
resident files instead of converting the attribute to non-resident.
Moving the residency check after the alignment and range validation
avoids the -EINVAL regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224163956.7155=
04-1-baolin.liu@linux.dev?part=3D9
