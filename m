Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498805;
	b=WNNeH81W+ayMdtsAdEoaG9it315kv+pZAuLYt6HMjPocgLwcorO2Nk4RwBrGdOldLZaM
	 IWMBzqNlQMQsRjPhsTpHjcAkfqF0V3wsM09gdhat5Ff3VpJ8nWwM162y7Cp8oaLFQUW5c
	 U9+GUaNkcoiUYc9YMriCF497/QFPEB+13gmeTJBXlfk7hFTsS2kqv9N3Z2t7buz6XPyVd
	 pPN+kl6G7Z09xCTHPe7q2jpdaceiu2vi8tYPcsW8IT+QF4y3XbVGSxP7oM3K57YJ9NNPP
	 eUC9u95IewwW1ZDtEaAmLhdhMn7eGiw5VsQ/JhbvjSJ914dUkyBtAMfz1ZxYTYZs+Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498805;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=423unqGvPNv9s05NnmHg5WsuchkcOjFyp+paioWsiZE=;
	b=FYr7mLZHQEBqxKYOuY8O1cX3YksBW16EO0IY4L/+/LgDGJwuCeqpRgYz+16U3mu239WL
	 zz9pfHh+XG46g3pgnIQqgmVi/KnbISia/j/fsnkI/q7I6Ifziy1Yvb9CUFAMr0VoP41Sq
	 sxkuWh0KGNJOFpw4rxINaEqQ0Z3FwCzE1gRgYCw2NqBsujGoJb9cZGACu7j9Q14cSBwtv
	 Nc1CCoRRxMpyk/FuMhezLvhxuV7AZVxljAU0RVnjp8kyj2di3hzYREr89G9Do4cWLVa79
	 EuDs8e+nsYeYveHNVDUFs8zNKM4mH3e68EkbDUHwMKmJQOsSjk9980bM+dVz06+jjOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kLrk75VP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 228DE606A32E
	for <ntfs@lists.linux.dev>; Thu, 17 Dec 2026 09:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kLrk75VP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84E051F01569;
	Thu, 17 Dec 2026 09:13:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797498804;
	bh=423unqGvPNv9s05NnmHg5WsuchkcOjFyp+paioWsiZE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kLrk75VPqgvyL/JGxhek7r1USvB94k1pD8tVh94S2U9WA/JpC45fQ8QUITpfPCwU2
	 JSNcwPHn3xosy260Y8h61wtvWRbHuNzDftNC7rAWSN5HqB5buA3Cr0wC/9c/nbIhq1
	 F4Ihsa81/ioMw9gIGFd6281wCf3kRyvO2Y1C7bJzMRizrfF5yulRuib3Q1lgEjk67P
	 89OoQ5XMNpwzTbY/aGp9EyZNaKAJaMrsuQ9JzowuyTmdYVE1LXAmrmN8TZMgJJTyvg
	 r/tbCXLI7K9ebF2eMuvbxmuphX1iSBUgNpuCGaB4DrKpS9sm1sPTe2pKM5QjQVqR60
	 bLRKcMgpALuHA==
Message-ID: <sashiko-outbox-274869@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 5/7] ntfs: serialize the mmap write fault initialized
 size update
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongling Zeng" <zenghongling@kylinos.cn>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261217085822.1713956-6-zenghongling@kylinos.cn>
References: <20261217085822.1713956-1-zenghongling@kylinos.cn>
 <20261217085822.1713956-6-zenghongling@kylinos.cn>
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
Date: Thu, 17 Dec 2026 09:13:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: unconditional second mrec_lock and size_lock on
  fast-path page_mkwrite
--

commit 5226950b2388ff3c53e952620459334e7e41bdcc
Author: Hongling Zeng <zenghongling@kylinos.cn>

ntfs: serialize the mmap write fault initialized size update

This commit acquires mrec_ni->mrec_lock and reads ni->initialized_size under
ni->size_lock in ntfs_write_da_iomap_begin_non_resident() before updating
the initialized size on mmap write faults, and documents the locking
requirement on ntfs_attr_set_initialized_size().

> diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
> index 3f470157e9ff0..8472249b508d3 100644
> --- a/fs/ntfs/iomap.c
> +++ b/fs/ntfs/iomap.c
> @@ -674,10 +674,17 @@ static int ntfs_write_da_iomap_begin_non_resident(s=
truct inode *inode,
>  			return err;
>  	}
> =20
> -	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE &&
> -	    iomap->offset + iomap->length > ni->initialized_size) {
> -		err =3D ntfs_attr_set_initialized_size(ni,
> -				iomap->offset + iomap->length);
> +	if (ntfs_iomap_flags & NTFS_IOMAP_FLAGS_MKWRITE) {
> +		loff_t initialized_size;
> +
> +		mutex_lock(&mrec_ni->mrec_lock);
> +		read_lock_irqsave(&ni->size_lock, irqflags);
> +		initialized_size =3D ni->initialized_size;
> +		read_unlock_irqrestore(&ni->size_lock, irqflags);
> +		if (iomap->offset + iomap->length > initialized_size)
> +			err =3D ntfs_attr_set_initialized_size(ni,
> +					iomap->offset + iomap->length);
> +		mutex_unlock(&mrec_ni->mrec_lock);
>  	}
> =20
>  	return err;

[Severity: Medium]
Can this avoid re-acquiring mrec_ni->mrec_lock and taking ni->size_lock on
every page_mkwrite fault?

ntfs_write_iomap_begin_non_resident() already locks mrec_ni->mrec_lock
before calling ntfs_write_da_iomap_begin_non_resident(), which drops it
right after ntfs_attr_map_cluster().  When balloc is false, nothing between
that unlock and this block sleeps, does I/O, or takes locks.

Because ntfs_file_mmap_prepare() extends initialized_size at mmap() time,
steady-state page_mkwrite faults usually have balloc =3D=3D false and
iomap->offset + iomap->length <=3D initialized_size.

Under concurrent shared mmap writes, re-acquiring mrec_lock and taking
ni->size_lock unconditionally doubles mutex contention per fault.  It also
bounces cacheline 0 of struct ntfs_inode across CPUs, where size_lock sits
next to read-mostly fields like state, flags, and vol.

Keeping mrec_ni->mrec_lock held across the !balloc path, or checking
initialized_size before taking the second mrec_lock (since
ntfs_filemap_page_mkwrite() holds filemap_invalidate_lock_shared() while
shrinkers hold it exclusively), would avoid the extra lock round-trip.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217085822.1713=
956-1-zenghongling@kylinos.cn?part=3D5
