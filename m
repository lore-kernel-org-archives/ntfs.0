Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027837;
	b=HS+eZmSJRFTA4szdAkRr13c6Tkp6SV2vl88tbSuvxinYX40iyWiNNnuRrxp9axQ5v76N
	 a/ZH2BpTRLdqyfYUIn0Co9ZC7QpIIYNm9J9iWxAeLKUTAwQvROFrkI/aggBv0dJan2Ir5
	 lzrktQrWvcNgeOXtBTyds2xLnGC83wwHDN8I7rUgz+VAg12+JzxcwZVgzE2PBQqqR+/1t
	 4Kav45QCoibZe2oiH8ooOxjpLhv2zNhatdIut78bKsRhrHohzD2hiWgnMMAU89M+5Wh9d
	 bz2AFwPG8sFd/oX9b3dhQ8xNrRg+ivY5UvyK51PcM5qshmBEQfdDgew2LRW4KlwbwVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027837;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=A2XsQmmV8L4+jZPV4O2zNNl+PWhp59cagCDGYFlbi1Y=;
	b=HXrw5Kqu4qet/IlcdzQCUjhTwOqwk0fZIhEmvFO1w8m/XwuUySRpJkaRMATa8GtJWVhD
	 gxfAETJfYFgKicOqd0G6UE4aLWJOTZfk0aH3INWbXzeBeEq0l+UGbzWp6mVltatE3Glms
	 23XVh2F/7QqGUOUi+kj0Fqqmy98k9B1reEZaHGGKM8/6/Ed16BY2Y9FExGlj4Sp6vz5Rw
	 gfzmmlEJuVOyWwqNX3iaI9fFTUTOKUM/xO1mH7hxTg1ZMppHb53zU+gCAdvZ3PDtwSfK6
	 uJ3+HOGg8bZghQenHvrND94isq+EUPbQNEfHV5YoEYBLJojHMqpl2S2sPvXvthH3/2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RgUnLSCe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75974606A31A
	for <ntfs@lists.linux.dev>; Fri, 11 Dec 2026 22:23:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RgUnLSCe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4023D1F01562;
	Fri, 11 Dec 2026 22:23:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797027837;
	bh=A2XsQmmV8L4+jZPV4O2zNNl+PWhp59cagCDGYFlbi1Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RgUnLSCe3rICobUGRWy+GRmZWr6mwGwVNAVPE+hwK+dle59Jbr+Mda13d4BncNE+u
	 W4LXlpkEIRT49zMHdgMajMymemn6UvRifjHPOmUX78t7VW3nk2sfg88Ofl1roaW80M
	 AD+T212/vQpgTREHucgc+qfF+nYy4H15Bbl8Ga4lTBjiFJ2zvgcQTgFC2o+iakOGzw
	 m/1sPLMZ9bSRwIoLTk+2nM29ni8BFksWmYq9OU5HmAunb5RK+8u65Ke4Iu9OrL3a8X
	 9Ke+vpfie+IU4H/0/KICBtLDrFNOIrEmFbdLba2MHwOYhWFw/fSAC3XyXnPrmh0xqJ
	 6UauIYf1ga47g==
Message-ID: <sashiko-outbox-264671@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 06/18] ntfs: release the delalloc reservations of an
 evicted inode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ernest Borowski" <ernest.borowski.git@proton.me>
Cc: ntfs@lists.linux.dev
In-Reply-To: <20261211-b4-ntfs-delalloc-fixes-v9-6-989a44664d2d@proton.me>
References: <20261211-b4-ntfs-delalloc-fixes-v9-0-989a44664d2d@proton.me>
 <20261211-b4-ntfs-delalloc-fixes-v9-6-989a44664d2d@proton.me>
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
Date: Fri, 11 Dec 2026 22:23:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ntfs: unconditional linear runlist scan on eviction in
  ntfs_evict_big_inode()
--

commit 6f627cb89a75e882f1edc3a1e22c4d6843ab4ad9
Author: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs: release the delalloc reservations of an evicted inode

This commit releases delayed-allocation cluster reservations from the
runlist during ntfs_evict_big_inode() and removes the counter-based
release from ntfs_non_resident_dealloc_clusters().

> diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
> index 9ce6d028ebe06..a3a114d854278 100644
> --- a/fs/ntfs/inode.c
> +++ b/fs/ntfs/inode.c

[ ... ]

> @@ -2484,6 +2483,14 @@ void ntfs_evict_big_inode(struct inode *vi)
> =20
>  	truncate_inode_pages_final(&vi->i_data);
> =20
> +	/*
> +	 * The dirty folios dropped above never reach writeback.  Give back
> +	 * the reservations of the delalloc runs they had, for named streams
> +	 * and attribute inodes as well as for base inodes.
> +	 */
> +	if (NInoNonResident(ni) && ni->runlist.rl)
> +		ntfs_release_delalloc_evicted(ni);
> +
>  	if (!vi->i_nlink) {
>  		if (!NInoAttr(ni)) {
>  			/* Never called with extent inodes */

[Severity: Medium]
Does this unconditionally walk ni->runlist.rl on every evicted
non-resident inode, even when it never had delayed allocation?

Because ntfs_file_release() keeps ni->runlist.rl mapped until eviction,
icache reclaim or unmount now faults cold runlist buffers into cache and
linearly scans them in __ntfs_release_delalloc_from() right before
__ntfs_clear_inode() frees ni->runlist.rl via kvfree().

Only ntfs_write_simple_iomap_begin_non_resident() inserts LCN_DELALLOC
runs, so read-mostly files and indexed directories never need this scan.
Gating ntfs_release_delalloc_evicted() on a ni->state bit set when adding
a delalloc run would keep eviction O(1) without taking ni->runlist.lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-b4-ntfs-de=
lalloc-fixes-v9-0-989a44664d2d@proton.me?part=3D6
