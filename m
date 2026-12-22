Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920673;
	b=PbmusT3fyQVKURflKTEl2SS53z9vXqK2RIL8pLkWJ2vGyNsBYPhLOjudwb0B42mErHIM
	 Bp4R+rVtr5qHmiDeByx14tgxpoGdFV71edJ3bUelbvNd0Z3ScjYSD4tkgDUWEg/ryAK3E
	 8p1Dbtiy3tgPcFBMkw9KisjhLDeA+28Y+l/8/9qtM/suRROx+91uhEhuVHxvjTAHNJ4KY
	 wK33yTRIvKpnFlFeWW3nI/Gp5uet+1nqP1O3p8kbdvfGWz9SMhRh+mSt0L/xQoVDmzHzX
	 L3ZCP4O1Xmb7t4NUbhA8dKYlWYQkAHXeV2UFtoYtEiVqSP4Z07vgCMsMWKW5bdmu98g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920673;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3QYvQtO4VqQKlPrL2W8wpvLMtufB9ez4FQ6p1Wg/Nc0=;
	b=ry7r3vQHabNJMaq4NY6wrxaY3uSORCyOzbXwn+vvYLvdCBvnm5eVQRZOcpsiHeS4D3EI
	 n4Qc9gpnBawWAX+lvHOVWSbfrE+n1j35fLC58EOUyL+9vSZ5R5qUzR+EdFOr3hEjL2w9c
	 emuL2YPozv29K0OOikftqMiRF8Aw5pvEw199eIhl0y92ef8bJsz9vPWFW4w29IApjOQFI
	 HV6lwqk7nwrZwSDEeD0MFsKOXyN0PJCgtiwuV+BOe/AO1V8t8rnXvr7tcO4sPocA13r1B
	 By4mA6XfFPFkxn04Rgbg/2hpNtZCBseMkAibarq47nvHUp2x3llROi2L8ZK4k8gJeNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0fcQnLz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52406606A31A
	for <ntfs@lists.linux.dev>; Tue, 22 Dec 2026 06:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M0fcQnLz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D06031F000D9;
	Tue, 22 Dec 2026 06:24:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797920672;
	bh=3QYvQtO4VqQKlPrL2W8wpvLMtufB9ez4FQ6p1Wg/Nc0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M0fcQnLz9C7q0OhgtfMRr8Z7Nz1wjn5meysZ9q0xziOJjV0rQIKNtqAFQ+yP5uKBZ
	 R5gz9cjzu7UdGGiipuvWx8iR9lHMPFDlcVLxmqUhLeZUXHCO+w4Ij0TzM/oKKi4NND
	 D7QjW0sf9Gw4VbPH6oisg0Dr5nnFZBW4hwCjR7ciQh7ER3VLp/AMpMQHYx7xniGL6R
	 rW98+0YLGpLfFEcp+Zd/PeTE7tuCGirTN3svDe/6o7DRP3n5mMkW0UwvUOI86zX/Ot
	 VgedU59AtPwlRNmPCOJJAsWCcLkqX1YawQTJh5xSFTs3Yojf7DXcwFiYsEXuSMZNTv
	 gLhyjN+lHwt+g==
Message-ID: <sashiko-outbox-283855@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 6/6] ntfs: share the size trim between the write
 path rollbacks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261222060504.1385651-7-zenghongling@kylinos.cn>
References: <20261222060504.1385651-1-zenghongling@kylinos.cn>
 <20261222060504.1385651-7-zenghongling@kylinos.cn>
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
Date: Tue, 22 Dec 2026 06:24:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ntfs: ntfs_attr_trim_size() docs contradict pagecache and
  locking contracts
--

commit ab077646607532d46b92c98f2e984c16fef18f58
Author: Hongling Zeng <zenghongling@kylinos.cn>

ntfs: share the size trim between the write path rollbacks

This commit extracts the shared non-resident attribute shrink and data
size rollback logic from ntfs_write_rollback() and
ntfs_inode_rollback_enlarge() into ntfs_attr_trim_size(), and makes
ntfs_attr_set_data_size() static.

> diff --git a/fs/ntfs/attrib.c b/fs/ntfs/attrib.c
> index b5a0f4114ab7c..711b027ef2a60 100644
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
> + * The caller holds the mft record lock of the record owning the attribu=
te,
> + * and has dealt with the folios beyond @new_data_size: a named stream d=
rops
> + * them, an internal attribute drains the writeback instead.  Not for a
> + * compressed attribute, and @new_data_size must not be below
> + * ni->initialized_size.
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
Does this comment (and the commit message) accurately state the page
cache and locking preconditions for ntfs_attr_trim_size()?

__ntfs_attr_truncate_vfs() calls ntfs_non_resident_attr_shrink() with
pagecache_truncated set to true, so ntfs_attr_trim_size() skips
truncating the page cache before freeing clusters beyond keep.  Draining
writeback alone is not enough for an internal attribute.

ntfs_inode_rollback_enlarge() also drops folios from keep onward with
truncate_inode_pages_range() and re-checks for writeback under
mrec_lock.  ntfs_write_rollback() drops folios for regular unnamed data
files as well as named streams.

The locking contract is also incomplete for internal attributes.
ntfs_inode_attr_pwrite() and ntfs_write_iomap_begin_non_resident()
serialize on ni->mrec_lock rather than base_ni->mrec_lock, and
ntfs_inode_rollback_enlarge() acquires ni->mrec_lock itself.

A future caller following the comment could leave stale folios over
freed clusters or race with writeback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222060504.1385=
651-1-zenghongling@kylinos.cn?part=3D6
