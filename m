Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797849276;
	b=UqsGi7AxqgcGdF4a3CGbbHI+BGgW5Q9GUwRwoBKBv3JdX88UdQlpXm/6r+/nKfaiJ2aa
	 HkyVSVhDfdTZdwtecKtm/gukuvRKoSy/TM5Us1QrCc6cUT1nWOhVMJhgXfY9n9M36J2Pn
	 jkbImVcc0BeYHTwKW69gk+dF0oWoCWRHyePa1a1X+LdU4/0+DynzhvosPYBoH++OaNI1B
	 G2J/DADcYrU+SxiIM5ujvJ9WiQ0u90RtOO2JIaI5PXFbglBShJSDoAHz3HQAyF4n4DDkC
	 KsNakezb3nWIF9hT0sH7IjlDW6oq9H9gJwEEjfBPFAeqiTqahY96dZuxB9R86WDYcNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849276;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RN9uMOEzJ4Uaa4TrFQF6cd8vUrKzNJhM+MEt4wYtHQk=;
	b=NlD+WwNT8g9GO1RKjW6GQW0eiITuREmqRxHs6djhAk5sHoQvw4bCEhpMv9MRM19HCRoR
	 WaxZPxbZZlZl8gg7zCV5mlc690SmN2VgB0It96V8t4ptM+iJEEPJniYmPDL4GfA/5p32u
	 5UDw34snqUYaDG+bhfSFY3OGiq4/vs4cEQapx+r6yWL2UWqbIekRI2ZQsnC1ZLWVqdgrU
	 scXeyrMWw6PzmfhZ94QkI7tF4TkUWwTf9z7b0vU86X3SB//d8RWBAjrYHy6VPQz1QW9zF
	 E/nluov82nYFY/vYDCrjZuK2v1xa3bf3iMgHjZ0oGPb0QkPAwwEaZo4Di96rxmqeoPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bwnP/gqU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E561606A31A
	for <ntfs@lists.linux.dev>; Mon, 21 Dec 2026 10:34:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bwnP/gqU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 375FA1F000D9;
	Mon, 21 Dec 2026 10:34:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849276;
	bh=RN9uMOEzJ4Uaa4TrFQF6cd8vUrKzNJhM+MEt4wYtHQk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bwnP/gqUaISxxaZLcsIUb2bij4L1IDXtLqQ0bBnp6MJgXLifwZMZMRjSfZgmQ+fIL
	 wcofguUr00kdtU2bkaENRQ+9qHB+mhmmYPqIdG7liMlUzw7Qq5TQi4Gh9EExUqSeQv
	 r1WQCFhdhS5Uo2k5AjCBpmd9CyojxRy/4OgEwueSTZvEDM8e7ET+PDvZLKAybQdM6L
	 8OzIMe8BAAzTwnSXHKzLa18NGz3BhxRKlbm5nQM7oOH2SQ2tJNBuVcIJoh/jumMoX6
	 xZ3Y/vdmRK7usABKgy3S02CUcg8SHKj9N4yxRqv5AJOXa4wVKE+RUx/H/mT6MOufTQ
	 5P5Oye2n/er/g==
Message-ID: <sashiko-outbox-281489@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 09/10] ntfs: invalidate the page cache before
 fallocate changes the extents
Reply-To: sashiko-reviews@lists.linux.dev
To: baolin.liu@linux.dev
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261221100654.1774911-10-baolin.liu@linux.dev>
References: <20261221100654.1774911-1-baolin.liu@linux.dev>
 <20261221100654.1774911-10-baolin.liu@linux.dev>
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
Date: Mon, 21 Dec 2026 10:34:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ntfs: unbounded EOF invalidation in ntfs_punch_hole() causes
  spurious -EBUSY
- [Medium] ntfs: persistent -EBUSY in ntfs_punch_hole() on mmap-dirtied
  resident inodes
--

commit 92b80797f2ec7f3529b1bb43f773daea97821297
Author: Baolin Liu <liubaolin@kylinos.cn>

ntfs: invalidate the page cache before fallocate changes the extents

This commit adds ntfs_invalidate_pagecache() using
invalidate_inode_pages2_range() and replaces truncate_pagecache() with it
in ntfs_punch_hole(), ntfs_collapse_range(), and ntfs_insert_range().

> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 40ad460148341..a64b3515a4858 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -1507,6 +1507,21 @@ static int ntfs_allocate_range(struct ntfs_inode *=
ni, int mode, loff_t offset,
>  	return err;
>  }
> =20
> +/*
> + * Drop the page cache from @offset on before the extents of @vi change.
> + * The caller holds the inode lock and the invalidate lock and has writt=
en
> + * the range back, but a GUP pin holder can dirty a folio again with nei=
ther
> + * of them.  truncate_pagecache() keeps a dirty large folio that straddl=
es
> + * @offset, zeroed from @offset on, and reports nothing; writeback would=
 then
> + * write it over the changed extents.  Invalidation removes whole folios,
> + * changes no data and fails with -EBUSY when a dirty folio has to stay.
> + */
> +static int ntfs_invalidate_pagecache(struct inode *vi, loff_t offset)
> +{
> +	return invalidate_inode_pages2_range(vi->i_mapping, offset >> PAGE_SHIF=
T,
> +					     -1);
> +}
> +

[Severity: Medium]
Should ntfs_invalidate_pagecache() take an end offset instead of
hardcoding -1?

Unlike ntfs_collapse_range() and ntfs_insert_range(), ntfs_punch_hole()
only modifies extents up to end_offset.  Flushing and invalidating through
EOF means a concurrent GUP write pin dirtying an unrelated folio past
end_offset now fails hole punching with -EBUSY.

Bounding both filemap_write_and_wait_range() and invalidation to the
rounded-up end_offset in ntfs_punch_hole() would avoid this regression.

>  static int ntfs_punch_hole(struct ntfs_inode *ni, int mode, loff_t offse=
t,
>  		loff_t len)
>  {
> @@ -1536,7 +1551,9 @@ static int ntfs_punch_hole(struct ntfs_inode *ni, i=
nt mode, loff_t offset,
>  	err =3D filemap_write_and_wait_range(vi->i_mapping, offset_down, LLONG_=
MAX);
>  	if (err)
>  		goto out;
> -	truncate_pagecache(vi, offset_down);
> +	err =3D ntfs_invalidate_pagecache(vi, offset_down);
> +	if (err)
> +		goto out;
> =20
>  	start_vcn =3D ntfs_bytes_to_cluster(vol, offset);
>  	end_vcn =3D ntfs_bytes_to_cluster(vol, end_offset - 1) + 1;

[Severity: Medium]
Can ntfs_invalidate_pagecache() fail permanently with -EBUSY on resident
files?

On a small resident file, a store through a shared writable mmap runs
ntfs_filemap_page_mkwrite() -> iomap_page_mkwrite(), which maps
IOMAP_INLINE and marks folio 0 dirty.  ntfs_writepages() returns 0
immediately when !NInoNonResident(ni) without cleaning folio 0.

filemap_write_and_wait_range() then leaves folio 0 dirty even after
munmap() and fsync().  Previously truncate_pagecache() dropped it and
ntfs_punch_hole() succeeded; now invalidate_inode_pages2_range() returns
-EBUSY until the inode is truncated or evicted.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221100654.1774=
911-1-baolin.liu@linux.dev?part=3D9
