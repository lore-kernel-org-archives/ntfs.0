Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937242;
	b=jWC4NdzHydxR0ONa4LpSFFyOrlZCnnEQZtgQsDllyfFk/POcMYSK1trC6OanZxfgqQyb
	 YT8ZISIPGmOF9JGB1e6hSDIOynHRsUdTh1gpP6FOX9RffEM0g1aiz0no7uqu7j0/te9No
	 vw+unVtFBBhpysq6W6rYIc+MaGOJ3R9vg52dgCwOVsHbaHv5/v4AAmszGIdZwMwwZN9NM
	 JGpnzP6erQtvA2xeXti3jG3BnpHgenuo7m1MEQPWFh1KOzh2XYt1i33x5+f9jAt4vf+DI
	 TPp7jR+a0VxHGo/kRRtoAZdbxeAEHO0NUrBqniGuk/eYHTxcABj7xHUJGNXamcsvj1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937242;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XgwauKejeT5khvFwTvlb0iJ7NL49Cjs9teq6sM4Rr1A=;
	b=L+LkMMGz93x+rpxvIDCHBXeDhcbOcJmjLN0Z6VUIWm13Pd55KXGkjMDzzlCAjXaiU58c
	 iwp0ldiZ9enEd/VY5gr2M1cEj0lUSEzFfqDpq1N74AtW4RjnUd+CGL0Ja6q1RmsVpLOT1
	 rK//FHgW4SaoMgFoOJtFGXpZUK7EbDfyX66w2cHP9c1qeOsFr/28fBbziywUdVtTpySO4
	 WpCOgokaGFP61ieTJ4MKz2ynsAAtlCL6GAlolHe+pyrnW70N2iKFu4VfLo6kbpt9pe7YC
	 LtiZxJvRSNbKpWYY5ybYGfu5p2r27IvNkoOuH7DaNFAy0cWW1HFqQryRMVpctXJeMFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vm7KOGHi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12987606A31A
	for <ntfs@lists.linux.dev>; Thu, 10 Dec 2026 21:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vm7KOGHi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEC071F00936;
	Thu, 10 Dec 2026 21:14:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796937241;
	bh=XgwauKejeT5khvFwTvlb0iJ7NL49Cjs9teq6sM4Rr1A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vm7KOGHiZLuhUwO8F3w1bdKfZCHjXvCOu3nKhCe8gU1MbFL7YAQPPKAnhe961lP4o
	 ziXv8BLc09JMz6lH1UEdAX2E3WemfIQ7nnR5ZHjmSHw2SWdygRjV447knI336BYzoH
	 0Od24p/LXXRY8gk+8NT+/xh1DqH8PeeLvnyxOwQ5DyWMOFN3QbZA02V/8WPofPt0tH
	 +OeLx6mFEVyFddfR3EcftvCpEEq0AP2ka7ai+cUs0j47f8S0dbmJMvC7FWvnUcFzcz
	 VpX3Q5mhFAjoZG/MldxNIRyp7l+7mFLJuk0LownT5r6L6P5HwNZ0F0hn1XxBcf2kjh
	 CHVqu+kNBHPOQ==
Message-ID: <sashiko-outbox-262076@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/5] ntfs: read pages past the initialized size of a
 compressed file as zeroes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261210-b4-ntfs-compress-fix-v1-3-e47c6b90a93d@proton.me>
References: <20261210-b4-ntfs-compress-fix-v1-0-e47c6b90a93d@proton.me>
 <20261210-b4-ntfs-compress-fix-v1-3-e47c6b90a93d@proton.me>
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
Date: Thu, 10 Dec 2026 21:14:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: wasted per-page allocations before zero-fill exit in
  compressed read
--

commit af86ab7d7da4b928004e6ea15d67c715a5f72e75
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: read pages past the initialized size of a compressed file as zeroes

This commit updates ntfs_read_compressed_block() to limit reads from
compressed blocks to the smaller of i_size and initialized_size, zeroing
pages past that limit and treating compression blocks starting at or after
it as sparse.

> diff --git a/fs/ntfs/compress.c b/fs/ntfs/compress.c
> index 15c5bb6624024..485c202565a3e 100644
> --- a/fs/ntfs/compress.c
> +++ b/fs/ntfs/compress.c

[ ... ]

> @@ -552,10 +552,16 @@ int ntfs_read_compressed_block(struct folio *folio)
>  	i_size =3D i_size_read(VFS_I(ni));
>  	initialized_size =3D ni->initialized_size;
>  	read_unlock_irqrestore(&ni->size_lock, flags);
> -	max_page =3D ((i_size + PAGE_SIZE - 1) >> PAGE_SHIFT) -
> -			offset;
> -	/* Is the page fully outside i_size? (truncate in progress) */
> -	if (xpage >=3D max_page) {
> +	/*
> +	 * Data past the initialized size reads as zeroes and need not be on
> +	 * disk.  A write that extends the file reads the rest of its last
> +	 * compression block after raising i_size, so such pages must read as
> +	 * zeroes rather than be looked for in the compressed data.
> +	 */
> +	data_size =3D min_t(s64, i_size, initialized_size);
> +	data_pages =3D (data_size + PAGE_SIZE - 1) >> PAGE_SHIFT;
> +	/* Is the page fully outside the data? */
> +	if (index >=3D data_pages) {
>  		kfree(pages);
>  		kfree(completed_pages);
>  		zero_user_segments(page, 0, PAGE_SIZE, 0, 0);

[Severity: Medium]
Should the index >=3D data_pages check happen before allocating pages and
completed_pages?

Both buffers are allocated with kmalloc_objs(..., GFP_NOFS) earlier in
ntfs_read_compressed_block() and immediately freed here unused.

Because ntfs_readahead() is disabled for compressed files, reading an
uninitialized region between initialized_size and i_size now hits this
path once per page instead of zeroing up to nr_pages per call, multiplying
slab alloc/free churn by up to 16x for 64 KiB blocks on 4 KiB pages.

Moving the check before the allocations also avoids spurious -ENOMEM
failures under memory pressure when only zeroing an already-allocated
page.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-b4-ntfs-co=
mpress-fix-v1-0-e47c6b90a93d@proton.me?part=3D3
